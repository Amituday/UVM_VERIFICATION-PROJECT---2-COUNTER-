class trans extends uvm_sequence_item; 
  `uvm_object_utils(trans)

    rand logic load; 
    rand logic rst; 
    rand logic [3:0] data_in;
    rand logic up_down;
    logic [3:0]count; 
    
    constraint c1{load dist{0:=90,1:=10};
                rst    dist{1:=10,0:=90};
                 up_down dist{1:=40,0:=60};}

    constraint c2{data_in inside {[0:11]};}
   
   function new(string name="trans");
    super.new(name);
   endfunction

  function void do_print(uvm_printer printer);
    super.do_print(printer);

    printer.print_field("load",this.load,1,UVM_DEC);
    printer.print_field("rst",this.rst,1,UVM_DEC);
    printer.print_field("up_down",this.up_down,1,UVM_DEC);
    printer.print_field("data_in",this.data_in,4,UVM_DEC);
    printer.print_field("count",this.count,4,UVM_DEC);
    endfunction 

endclass

   
    
