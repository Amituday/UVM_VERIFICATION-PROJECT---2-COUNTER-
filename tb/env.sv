class env extends uvm_env; 

  `uvm_component_utils(env)

    scoreboard sc; 

    in_agent_top in_top;
    out_agent_top out_top;

    
    function new(string name="env",uvm_component parent);
    super.new(name,parent);
    endfunction 
    
    function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    sc = scoreboard::type_id::create("sc",this);
    in_top = in_agent_top::type_id::create("in_top",this);
    out_top = out_agent_top::type_id::create("out_top",this);

    endfunction 


    function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    in_top.agent[0].mon.a_port.connect(sc.fifoin.analysis_export);
    out_top.agent1[0].mon1.a1_port.connect(sc.fifoout.analysis_export);
    endfunction

    endclass


