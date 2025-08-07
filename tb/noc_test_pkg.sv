// noc_test_pkg.sv

package noc_test_pkg;

  typedef struct packed {
    logic [1:0] src;
    logic [1:0] dest;
    logic [7:0] payload;
  } packet_t;

endpackage