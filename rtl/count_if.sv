interface  count_if(input bit clk);

    logic rst; 
    logic load; 
    logic up_down;
    logic [3:0]data_in;
    logic [3:0]count; 
    
    clocking rd_drv @(posedge clk);
     default input #1 output #0;
     output rst;
     output load;
     output up_down;
     output data_in;
    endclocking

    clocking rd_mon @(posedge clk);
     default input #1 output #0;
      input rst; 
      input load; 
      input up_down;
      input data_in;
    endclocking

    clocking wr_mon @(posedge clk);
     default input #1 output #0;
     input count; 
    endclocking 

    modport RD_DRV(clocking rd_drv);
    modport RD_MON(clocking rd_mon);
    modport WR_MON(clocking wr_mon);



endinterface