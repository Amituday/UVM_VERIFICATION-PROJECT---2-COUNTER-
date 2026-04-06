class base_test extends uvm_component;
	`uvm_component_utils(base_test)
	env_config env_mcf;
	env envh;
	//virtual apb_if vif1;
	apb_agent_config apb_agt_mcf[];
	uart_agent_config uart_agt_mcf[];
	
	apb_base_seq apb_base_seqh;

	bit has_apbagt=1;
	bit has_uartagt=1;
	int no_of_apb=5;
	int no_of_uart=1;
	
	function new(string name="base_test",uvm_component parent);
		super.new(name,parent);
	endfunction
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		
		env_mcf=env_config::type_id::create("env_mcf");

		env_mcf.has_apbagt=has_apbagt;
		env_mcf.has_uartagt=has_uartagt;
		env_mcf.no_of_apb=no_of_apb;
		env_mcf.no_of_uart=no_of_uart;
		
		apb_agt_mcf=new[no_of_apb];
		uart_agt_mcf=new[no_of_uart];
			
		env_mcf.apb_agt_mcf=new[no_of_apb];
		env_mcf.uart_agt_mcf=new[no_of_uart];

		if(has_apbagt) begin
		apb_agt_mcf=new[no_of_apb];
		foreach(apb_agt_mcf[i]) begin
		
		if(!uvm_config_db#(virtual apb_if)::get(this,"","apb_if",env_mcf.apb_agt_mcf[i].vif1))
			`uvm_fatal(get_type_name(),"not able to get virtual_interface")

		apb_agt_mcf[i]=apb_agent_config::type_id::create($sformatf("apb_agt_mcf[%0d]",i));
			env_mcf.apb_agt_mcf[i]=apb_agt_mcf[i];
			
			apb_agt_mcf[i].is_active=UVM_ACTIVE;
			
					end
			end
		if(has_uartagt) begin
		uart_agt_mcf=new[no_of_uart];
		foreach(uart_agt_mcf[i]) begin
		/*if(!uvm_config_db#(virtual apb_if)::get(this,"","apb_if",env_mcf[i].vif1))
			`uvm_fatal(get_type_name(),"not able to get virtual_interface")*/

		uart_agt_mcf[i]=uart_agent_config::type_id::create($sformatf("uart_agt_mcf[%0d]",i));
			env_mcf.uart_agt_mcf[i]=uart_agt_mcf[i];
			
	
		uart_agt_mcf[i].is_active=UVM_ACTIVE;
			
		end
	end
		uvm_config_db#(env_config)::set(this,"*","env_config",env_mcf);
		envh=env::type_id::create("envh",this);
		
		apb_base_seqh=apb_base_seq::type_id::create("apb_base_seqh");
	endfunction
	function void end_of_elaboration_phase(uvm_phase phase);
		super.end_of_elaboration_phase(phase);
		uvm_top.print_topology;
	endfunction
endclass