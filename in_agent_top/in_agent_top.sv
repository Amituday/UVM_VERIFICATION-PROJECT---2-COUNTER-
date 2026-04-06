class in_agent_top extends uvm_component;

    `uvm_component_utils(in_agent_top)
    
    in_agent agent[];
    env_config en_con;



    function new(string name = "in_agent_top",uvm_component parent = null);
        super.new(name,parent);
       
    endfunction 


    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        if(!uvm_config_db#(env_config)::get(this,"","env_config",en_con))
          `uvm_fatal(get_type_name(),"the values couldnot get ")
        
           agent=new[en_con.no_in_agent];
            foreach (agent[i]) begin
            uvm_config_db #(in_agent_config)::set(this,$sformatf("agent[%0d]*",i),"in_agent_config",en_con.in_config[i]);
            agent[i] = in_agent::type_id::create($sformatf("agent[%0d]",i), this);
        end 
    
        
    endfunction

    
endclass

