// noc_top.v
`include "packet.vh"

module noc_top (
  input logic clk,
  input logic rst
);

  // Packet wires for ring connections between routers
  packet_t router_to_next[3:0];
  packet_t router_to_core[3:0];
  packet_t core_to_router[3:0];

  genvar i;
  generate
    for (i = 0; i < 4; i++) begin : router_core_nodes

      // Instantiate core stub
      core_stub #(.CORE_ID(i)) core_inst (
        .clk(clk),
        .rst(rst),
        .in_pkt(router_to_core[i]),
        .out_pkt(core_to_router[i])
      );

      // Instantiate router
      router router_inst (
        .clk(clk),
        .rst(rst),
        .in_ring(router_to_next[(i + 3) % 4]),   // Receive from previous node
        .in_local(core_to_router[i]),            // Local packet from core
        .out_ring(router_to_next[i]),            // Send to next node
        .out_local(router_to_core[i])            // Packet to core
      );

    end
  endgenerate

endmodule