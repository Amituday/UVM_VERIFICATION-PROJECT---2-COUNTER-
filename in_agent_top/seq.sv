class seq extends uvm_sequence #(trans);
   `uvm_object_utils(seq);
    
     function new(string name = "seq");
     super.new(name);
     endfunction

    task body();
    repeat(2)begin
     req = trans::type_id::create("req");
     start_item(req);
     if (!req.randomize() with { rst == 1; load == 0; up_down == 0; })
        `uvm_fatal("SEQ", "Reset randomization failed")
     finish_item(req); 
    end

    repeat(40)begin
    req = trans ::type_id::create("req");
    start_item(req);
    assert(req.randomize());
    finish_item(req);
    end 
    endtask 

endclass