class monitor extends uvm_monitor; 
    
   `uvm_component_utils(monitor)

    uvm_analysis_port #(trans) a_port;
    virtual count_if.RD_MON vif;
    in_agent_config in_config1;
     trans rx;
     
    function new(string name = "monitor",uvm_component parent);
    super.new(name,parent);
    a_port = new("a_port",this);
    endfunction 

    function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    if(!uvm_config_db#(in_agent_config)::get(this,"","in_agent_config",in_config1))
       `uvm_fatal(get_type_name(),"enable to get the virtual signal")

    endfunction 

    function void connect_phase(uvm_phase phase);
     super.connect_phase(phase);
     vif = in_config1.vif; 
     endfunction 

    task run_phase(uvm_phase phase);
     forever begin 
        collect();
     end
    endtask 

    task collect ();
      rx = trans ::type_id :: create("rx");
     @(vif.rd_mon)
       rx.rst     = vif.rd_mon.rst; 
       rx.load    = vif.rd_mon.load; 
       rx.up_down = vif.rd_mon.up_down;
       rx.data_in = vif.rd_mon.data_in;

       a_port.write(rx);
       
    endtask 

endclass