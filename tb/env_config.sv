class env_config extends uvm_object;
  `uvm_object_utils(env_config)

  uvm_active_passive_enum is_active ;
  virtual count_if vif;

  in_agent_config in_config[];
  out_agent_config out_config[];

  int no_in_agent;
  int no_out_agent; 
  int  no_socreborad;

   
   
  
  function new(string name ="env_config");
  super.new(name);
 
  endfunction


endclass 


