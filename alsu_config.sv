package config_pkgg;
  import uvm_pkg::*;
  `include "uvm_macros.svh"
  class alsu_config_obj extends uvm_object;
    `uvm_object_utils(alsu_config_obj);
    virtual alsuif alsu_config_vif;
    function new(string name = "alsu_config");
      super.new(name);
    endfunction  //new()
  endclass
endpackage
