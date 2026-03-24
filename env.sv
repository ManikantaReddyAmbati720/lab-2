// This file is part of CSCE-416
// Texas A&M University 2025
// File name: uvm/env.sv

//Include any monitor files
//  none at this time

class env extends uvm_env;

//component macro
    `uvm_component_utils(env)

//Declare handles of components within the tb, that we have created till now
    hack_agent_c hack;

//Constructor
    function new (string name, uvm_component parent);
        super.new(name, parent);
    endfunction : new

//UVM build phase method
    function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    hack = hack_agent_c::type_id::create("hack", this);
//LAB7: TO-DO: Create "hack" agent
        //HINT  <agent_name> = <agent_name>_agent_c::type_id::create("<agent_name>", this);
    endfunction : build_phase

//UVM connect phase method
    function void connect_phase(uvm_phase phase);
//Connect monitors and checkers
//  none at this time
    endfunction : connect_phase

endclass: env
