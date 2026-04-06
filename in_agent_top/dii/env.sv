class apb_agent_top extends uvm_component;
	`uvm_component_utils(apb_agent_top)
	apb_agent apb_agth[];
	env_config env_mcf;
	function new(string name="apb_agent_top",uvm_component parent);
		super.new(name,parent);
	endfunction

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		if(!uvm_config_db#(env_config)::get(this,"","env_config",env_mcf))
		`uvm_fatal(get_type_name(),"not get env config ")
		
		
	if(env_mcf.has_apbagt)
	begin
        apb_agth = new[env_mcf.no_of_apb];	
        
         foreach(apb_agth[i]) begin
		uvm_config_db#(apb_agent_config)::set(this,$sformatf("apb_agth[%0d]*",i),"apb_agent_config",env_mcf.apb_agt_mcf[i]);
		apb_agth[i]=apb_agent::type_id::create($sformatf("apb_agth[%0d]",i),this);
		end
	end
	endfunction
endclass



//envcongif

class env_config extends uvm_object;
	`uvm_object_utils(env_config)
	uvm_active_passive_enum is_active;
	virtual apb_if vif1;
//	virtual uart_if vif2;
	bit has_apbagt=1;
	bit has_uartagt=1;
	int no_of_apb;
	int no_of_uart;
	bit has_scoreboard=1;
	apb_agent_config apb_agt_mcf[];
	uart_agent_config uart_agt_mcf[];
	function new(string name="env_config");
		super.new(name);
	endfunction
endclass