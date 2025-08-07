`define PAYLOAD_WIDTH 8
`define ADDR_WIDTH 2

typedef struct packed {
  logic [`ADDR_WIDTH-1:0] src;
  logic [`ADDR_WIDTH-1:0] dest;
  logic [`PAYLOAD_WIDTH-1:0] payload;
} packet_t;