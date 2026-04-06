class out_agent_top extends uvm_component;
    `uvm_component_utils(out_agent_top)
    
    out_agent agent1[];
    env_config en_con;


    function new(string name = "out_agent_top",uvm_component parent = null);
        super.new(name,parent);
    endfunction 

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        if(!uvm_config_db#(env_config)::get(this,"","env_config",en_con))
           `uvm_fatal(get_type_name(),"the signal couldnot get ")

            agent1=new[en_con.no_out_agent];

            foreach(agent1[i]) begin
        uvm_config_db#(out_agent_config)::set(this,$sformatf("agent1[%0d]*",i),"out_agent_config",en_con.out_config[i]);
        agent1[i] = out_agent::type_id::create($sformatf("agent1[%0d]",i), this);
        end 

    endfunction
endclass

