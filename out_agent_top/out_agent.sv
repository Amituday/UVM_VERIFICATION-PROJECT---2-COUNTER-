class out_agent extends uvm_agent;
    `uvm_component_utils(out_agent)
      out_agent_config out_config;
      driver1 drv1; 
      monitor1 mon1; 
      sequencer1 seq1;


    function new(string name = "out_agent",uvm_component parent = null);
        super.new(name,parent);
    endfunction
    
    function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if(!uvm_config_db#(out_agent_config)::get(this,"","out_agent_config",out_config))
     `uvm_fatal(get_type_name(),"unable to get the signal")

     mon1 = monitor1 ::type_id::create("monitor1",this);

     if(out_config.is_active == UVM_ACTIVE)begin 
        drv1 = driver1::type_id::create("driver1",this);
        seq1 = sequencer1::type_id::create("sequencer1",this);
     end 
endfunction
     function void connect_phase(uvm_phase phase);
     super.connect_phase(phase);
     
     if(out_config.is_active ==UVM_ACTIVE)begin
      drv1.seq_item_port.connect(seq1.seq_item_export);
     end 
    endfunction 


     
endclass
