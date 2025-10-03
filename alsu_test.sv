package alsu_test_pkg;
  import uvm_pkg::*;
  `include "uvm_macros.svh"
  import alsu_env_pkg::*;
  import config_pkgg::*;
  import seq_rand_pkg::*;
  class alsu_test extends uvm_test;
    `uvm_component_utils(alsu_test)
    alsu_env alsu_env_comp;  //handling env
    alsu_config_obj alsu_config_obj_test;  //handling config
    seq_rand randd;
    function new(string name = "alsu_test", uvm_component parent = null);
      super.new(name, parent);
    endfunction
    function void build_phase(uvm_phase phase);
      super.build_phase(phase);
      alsu_env_comp =
          alsu_env::type_id::create("alsu_env_comp", this);  //here we create the component 
      alsu_config_obj_test = alsu_config_obj::type_id::create("alsu_config_comp", this);
      randd = seq_rand::type_id::create("randd");
      if (~uvm_config_db#(virtual alsuif)::get(
              this, "", "KEY", alsu_config_obj_test.alsu_config_vif
          ))
        `uvm_fatal("build_phase", "Test -Unable to get into virtual interface");
      uvm_config_db#(alsu_config_obj)::set(this, "*", "KEY", alsu_config_obj_test);
    endfunction  //new()
    task run_phase(uvm_phase phase);
      super.run_phase(phase);
      phase.raise_objection(this);
      `uvm_info("run_phase","rannd_begin",UVM_LOW);
      randd.start(alsu_env_comp.agent.sqr);
      `uvm_info("run_phase","rannd_end",UVM_LOW);
      phase.drop_objection(this);
    endtask
  endclass  //alsu_test
endpackage
