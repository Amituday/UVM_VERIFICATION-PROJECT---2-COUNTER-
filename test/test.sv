class test extends uvm_test; 
  `uvm_component_utils(test)
   env en;
   seq s1;
  env_config e1; 
  in_agent_config i2[]; 
  out_agent_config o3[]; 

  int no_in_agent=2;
  int no_out_agent=2;


  virtual count_if vif; 

    function new(string name="test",uvm_component parent);
    super.new(name,parent);
    endfunction 
  
     function  void build_phase(uvm_phase phase);
    super.build_phase(phase);
     en = env::type_id::create("env",this);
     e1= env_config::type_id::create("e1");
     
    
     
     if(!uvm_config_db#(virtual count_if)::get(this,"","vif",vif))
        `uvm_fatal(get_type_name(),"could not get the signal")
  
        uvm_config_db#(env_config)::set(this,"*","env_config",e1);
         e1.no_in_agent=no_in_agent;
         e1.no_out_agent=no_out_agent;
         e1.in_config    = new[no_in_agent];
          e1.out_config   = new[no_out_agent];

        i2=new[no_in_agent];
        foreach (i2[i]) begin
           i2[i]= in_agent_config::type_id::create($sformatf("i2[%0d]",i));
             e1.in_config[i] = i2[i];
             i2[i].vif = vif;
             i2[i].is_active = UVM_ACTIVE;
         end 

         o3= new[no_out_agent];

          foreach (o3[i]) begin
           o3[i]= out_agent_config::type_id::create($sformatf("o3[%0d]",i));
             e1.out_config[i] = o3[i];
             o3[i].vif = vif;
             o3[i].is_active = UVM_PASSIVE;
         end 
      
          

      endfunction

       



     function void end_of_elaboration_phase(uvm_phase phase);
     super.end_of_elaboration_phase(phase);
     uvm_top.print_topology();
     endfunction


     task run_phase(uvm_phase phase);
     super.run_phase(phase);
      phase.raise_objection(this);
      s1=seq::type_id::create("s1");
      s1.start(en.in_top.agent[0].seqr);
      #10;
      phase.drop_objection(this);

     endtask

     endclass