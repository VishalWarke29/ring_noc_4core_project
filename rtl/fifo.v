// fifo.v
module fifo #(
  parameter WIDTH = 18,     // Size of packet_t (2+2+8 = 12 bits; padded)
  parameter DEPTH = 4
)(
  input  logic clk,
  input  logic rst,

  input  logic wr_en,
  input  logic rd_en,
  input  logic [WIDTH-1:0] din,
  output logic [WIDTH-1:0] dout,

  output logic full,
  output logic empty
);

  logic [WIDTH-1:0] mem [0:DEPTH-1];
  logic [$clog2(DEPTH):0] wr_ptr, rd_ptr;
  logic [$clog2(DEPTH+1):0] count;

  assign full  = (count == DEPTH);
  assign empty = (count == 0);
  assign dout  = (!empty) ? mem[rd_ptr] : '0;

  always_ff @(posedge clk or posedge rst) begin
    if (rst) begin
      wr_ptr <= 0;
      rd_ptr <= 0;
      count  <= 0;
    end else begin
      if (wr_en && !full) begin
        mem[wr_ptr] <= din;
        wr_ptr <= wr_ptr + 1;
        count <= count + 1;
      end
      if (rd_en && !empty) begin
        rd_ptr <= rd_ptr + 1;
        count <= count - 1;
      end
    end
  end

endmodule