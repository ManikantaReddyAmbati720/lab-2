class HACK_DIV extends base_test;
    `uvm_component_utils(HACK_DIV)

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    task run_phase(uvm_phase phase);
        hack_div_trans_seq seq;
        super.run_phase(phase);
        `uvm_info(get_type_name(), "Executing HACK_DIV test", UVM_LOW)
        seq = hack_div_trans_seq::type_id::create("seq");
        seq.start(tb.hack.sequencer);
    endtask

endclass