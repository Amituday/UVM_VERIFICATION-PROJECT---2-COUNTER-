class scoreboard extends uvm_scoreboard; 
   `uvm_component_utils(scoreboard)
    
    uvm_tlm_analysis_fifo #(trans)fifoin;
    uvm_tlm_analysis_fifo #(trans)fifoout;
     
    trans in ,out; 
    
    logic [3:0]count; 

   function new(string name="scoreboard",uvm_component parent);
   super.new(name,parent);
   fifoin=new("fifoin",this);
   fifoout=new("fifoout",this);
   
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

    end
    endtask

endclass