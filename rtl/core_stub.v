// core_stub.v
`include "packet.vh"

module core_stub #(
  parameter CORE_ID = 0
)(
  input logic clk,
  input logic rst,

  // Input packet from router
  input packet_t in_pkt,

  // Output packet to router
  output packet_t out_pkt
);

  packet_t pkt_out;
  assign out_pkt = pkt_out;

  always_ff @(posedge clk or posedge rst) begin
    if (rst) begin
      pkt_out <= '{src: CORE_ID, dest: (CORE_ID + 1) % 4, payload: 8'hA0 + CORE_ID};
    end else begin
      // Optionally cycle to next destination every few cycles
      pkt_out <= pkt_out;
    end
  end

  // Optional: monitor incoming packet
  always_ff @(posedge clk) begin
    if (!rst && in_pkt.dest == CORE_ID) begin
      $display("[CORE %0d] Received packet from %0d: payload = %h", CORE_ID, in_pkt.src, in_pkt.payload);
    end
  end

endmodule