class scoreboard extends uvm_scoreboard; 
   `uvm_component_utils(scoreboard)
    
    uvm_tlm_analysis_fifo #(trans)fifoin;
    uvm_tlm_analysis_fifo #(trans)fifoout;
     
    trans in ,out; 
    
    logic [3:0]count; 

    // cover group 

    covergroup counter;
    
    option.per_instance = 1;
    
    cp_rst : coverpoint in.rst{
        bins r_0 ={0};
        bins r_1 ={1};
    }

    cp_load:coverpoint in.load{

    bins load_0 = {0};
    bins load_1 = {1};
    }

    cp_up_down : coverpoint in.up_down{

    bins up_down_0 = {0};
    bins up_down_1 = {1};

    }

    cp_count : coverpoint out.count { 

    bins low []= {[0:5]};
    bins high[]={[6:11]};
    illegal_bins values[]={[12:15]};

    }

    cp_cross : cross cp_load , cp_rst ,cp_up_down ;
    


    endgroup



   function new(string name="scoreboard",uvm_component parent);
   super.new(name,parent);
   fifoin=new("fifoin",this);
   fifoout=new("fifoout",this);
   counter=new();
   
   endfunction 

   task run_phase(uvm_phase phase);
    forever begin 
     fifoin.get(in);
     fifoout.get(out);   
     
  
      if (in.rst) begin
            count <= 4'd0;
        end
        else if (in.load) begin
            count <= in.data_in;
        end
        else begin
            case (in.up_down)
                1'b0: count <= (count == 4'd11) ? 4'd0  : count + 1'b1; 
                1'b1: count <= (count == 4'd0)  ? 4'd11 : count - 1'b1; 
            endcase
        end
    

      if (count == out.count) begin
        `uvm_info("SCOREBOARD",
          $sformatf("MATCHED | expected = %0d, actual = %0d", count, out.count),
          UVM_LOW)
      end
      else begin
        `uvm_error("SCOREBOARD",
          $sformatf("MISMATCH | expected = %0d, actual = %0d", count, out.count))
      end

      counter.sample();


    end
    endtask

endclass
