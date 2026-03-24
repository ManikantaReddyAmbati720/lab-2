class HACK_MULT extends base_test;
    `uvm_component_utils(HACK_MULT)

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    task run_phase(uvm_phase phase);
        hack_mult_trans_seq seq;
        super.run_phase(phase);
        `uvm_info(get_type_name(), "Executing HACK_MULT test", UVM_LOW)
        seq = hack_mult_trans_seq::type_id::create("seq");
        seq.start(tb.hack.sequencer);
    endtask

endclass