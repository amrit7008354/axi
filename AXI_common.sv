
parameter ADDR_WIDTH=32;
parameter DATA_WIDTH=32;
parameter ID_WIDTH=4;
parameter STRB_WIDTH= DATA_WIDTH/8;
parameter BURST_LENGTH=3;

typedef enum bit[1:0]{
  FIXED=2'b00,
  INCR,
  WRAP,
  RSVD_BURST_TYPE
}burst_type_t;

class common;
  static int count=1;
  static int match;
  static int mismatch;
endclass
