class driver1 extends uvm_driver#(trans);
  `uvm_component_utils(driver1)

   virtual count_if.RD_DRV vif; 

   out_agent_config out_config;

   
   function new(string name="driver",uvm_component parent);
   super.new(name,parent);
   endfunction 

   function void build_phase(uvm_phase phase);
   super.build_phase(phase);

   if(!uvm_config_db #(out_agent_config)::get(this,"","out_agent_config",out_config))
      `uvm_fatal(get_type_name(),"unable to get the signal to the driver")

   endfunction 
  
    function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
     vif=out_config.vif;
    endfunction
    
   task run_phase(uvm_phase phase);
  
    forever begin
   seq_item_port.get_next_item(req);
  
   send_to_dut(req);
   seq_item_port.item_done();
    end 
   endtask

   task send_to_dut(trans req);
   @(vif.rd_drv)
   vif.rd_drv.rst     <=  req.rst;
   vif.rd_drv.load    <=  req.load;
   vif.rd_drv.up_down <=  req.up_down;
   vif.rd_drv.data_in <=  req.data_in;
   endtask


endclass