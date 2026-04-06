package counter_pkg;

  `include "uvm_macros.svh"
   
   import uvm_pkg::*;

   // transation
    `include "trans.sv"
     
   //configarations 
    `include "in_agent_config.sv"
    `include "out_agent_config.sv"
    `include "env_config.sv"
   //input agent

    `include "sequencer.sv"
    `include "driver.sv"
    `include "monitor.sv"
    `include "seq.sv"
    `include "in_agent.sv"
    `include "in_agent_top.sv"

    //output agent 
    `include "sequencer1.sv"
    `include "driver1.sv"
    `include "monitor1.sv"
    `include "out_agent.sv"
    `include "out_agent_top.sv"

     `include "scoreboard.sv"
     `include "env.sv"

      `include "test.sv"

    
endpackage