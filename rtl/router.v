// router.v
`include "packet.vh"

module router (
  input  logic clk,
  input  logic rst,

  input  packet_t in_ring,
  input  packet_t in_local,

  output packet_t out_ring,
  output packet_t out_local
);

  // Flatten packet for FIFO
  logic [17:0] in_ring_flat, in_local_flat;
  assign in_ring_flat  = {in_ring.src, in_ring.dest, in_ring.payload};
  assign in_local_flat = {in_local.src, in_local.dest, in_local.payload};

  logic [17:0] ring_out_flat, local_out_flat;
  logic ring_fifo_empty, local_fifo_empty;

  // FIFOs for input buffering
  fifo #(.WIDTH(18), .DEPTH(4)) fifo_ring (
    .clk(clk), .rst(rst),
    .wr_en(1'b1), .rd_en(!ring_fifo_empty),
    .din(in_ring_flat), .dout(ring_out_flat),
    .full(), .empty(ring_fifo_empty)
  );

  fifo #(.WIDTH(18), .DEPTH(4)) fifo_local (
    .clk(clk), .rst(rst),
    .wr_en(1'b1), .rd_en(!local_fifo_empty),
    .din(in_local_flat), .dout(local_out_flat),
    .full(), .empty(local_fifo_empty)
  );

  // Unpack packets from FIFO
  packet_t ring_pkt, local_pkt;
  assign ring_pkt  = ring_out_flat;
  assign local_pkt = local_out_flat;

  // Output logic (priority to local)
  always_ff @(posedge clk or posedge rst) begin
    if (rst) begin
      out_ring  <= '{default:0};
      out_local <= '{default:0};
    end else begin
      out_ring  <= '{default:0};
      out_local <= '{default:0};

      if (!local_fifo_empty) begin
        if (local_pkt.dest == local_pkt.src)
          out_local <= local_pkt;
        else
          out_ring  <= local_pkt;
      end else if (!ring_fifo_empty) begin
        if (ring_pkt.dest == ring_pkt.src)
          out_local <= ring_pkt;
        else
          out_ring  <= ring_pkt;
      end
    end
  end

endmodule