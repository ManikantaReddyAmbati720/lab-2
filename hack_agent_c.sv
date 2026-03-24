// This file is part of CSCE-416
// Texas A&M University 2025
// File name: uvm/hack_agent_c.sv

//Extend hack_agent_c class from uvm_agent
class hack_agent_c extends uvm_agent;

//Declare a protected field is_active of type uvm_active_passive_enum
//this field determines whether an agent is active or passive
    protected uvm_active_passive_enum is_active = UVM_ACTIVE;

//Declare handles for driver, monitor and sequencer
    hack_driver_c    driver;
//  no monitor at this time
    hack_sequencer_c sequencer;

//Declare component utility macro for cpu_agent_c and set flag as UVM_ALL_ON for the field is_active which is of type uvm_active_passive_enum
    `uvm_component_utils_begin(hack_agent_c)
        `uvm_field_enum(uvm_active_passive_enum, is_active, UVM_ALL_ON)
    `uvm_component_utils_end

//Constructor
    function new (string name, uvm_component parent);
        super.new(name, parent);
    endfunction : new

//Define build_phase()
    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
//Create a driver, monitor and sequencer
        if(is_active == UVM_ACTIVE) begin
            driver = hack_driver_c::type_id::create("driver", this);
//  no monitor at this time
            sequencer = hack_sequencer_c::type_id::create("sequencer", this);
        end
    endfunction : build_phase

//Define connect_phase()
    function void connect_phase(uvm_phase phase);
//Connect sequence_item_port of driver with sequence_item_port of sequencer
        if(is_active == UVM_ACTIVE) begin
            driver.seq_item_port.connect(sequencer.seq_item_export);
        end
    endfunction : connect_phase

endclass: hack_agent_c