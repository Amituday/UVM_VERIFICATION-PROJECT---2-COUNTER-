`include "uvm_macros.svh"

 import uvm_pkg::*;

import counter_pkg::*;


module top;

bit clk=0;

always #5 clk=~clk;


count_if vif(clk); 

counter dut(
     .clk(vif.clk),
     .rst(vif.rst),
     .load(vif.load),
     .data_in(vif.data_in),
     .up_down(vif.up_down),
     .count(vif.count)
);

initial begin
    uvm_config_db#(virtual count_if)::set(null,"","vif",vif);
    run_test("test");
end

endmodule

