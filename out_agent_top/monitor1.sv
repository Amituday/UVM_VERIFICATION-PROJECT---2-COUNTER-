class monitor1 extends uvm_monitor; 
  `uvm_component_utils(monitor1)
   uvm_analysis_port#(trans)a1_port;
   virtual count_if.WR_MON vif; 
   out_agent_config out_config;
   

   function new(string name="monitor1",uvm_component parent);
    super.new(name,parent);
    a1_port=new("a1_port",this);
    endfunction 

     function void build_phase(uvm_phase phase);
     super.build_phase(phase);
     if(!uvm_config_db #(out_agent_config)::get(this,"","out_agent_config",out_config))
        `uvm_fatal(get_type_name(),"the error in getting the vif signals ")
    
     endfunction

     function void connect_phase(uvm_phase phase);
     super.connect_phase(phase);
     vif=out_config.vif; 
     endfunction

     task run_phase(uvm_phase phase);
      trans tx; 
      forever begin 
        @(vif.wr_mon)
        tx = trans ::type_id::create("tx");
         tx.count = vif.wr_mon.count;
         a1_port.write(tx);
         
      end 

endtask

endclass
