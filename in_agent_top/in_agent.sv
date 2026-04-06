class in_agent extends uvm_agent;
    `uvm_component_utils(in_agent)
   
     driver drv;
     monitor mon;   
     sequencer seqr;

     in_agent_config cfg;

    function new(string name = "in_agent",uvm_component parent);
        super.new(name,parent);
    endfunction 
  
    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        mon = monitor::type_id::create("mon",this);
        if(!uvm_config_db#(in_agent_config)::get(this, "", "in_agent_config", cfg)) begin
            `uvm_fatal("NOVALCFG", "Configuration object not found") 
        end
         if(cfg.is_active==UVM_ACTIVE) begin
            drv = driver::type_id::create("drv",this);
            seqr = sequencer::type_id::create("seqr",this);
            end
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        if(cfg.is_active) begin
        drv.seq_item_port.connect(seqr.seq_item_export);
        end
    endfunction

endclass 
