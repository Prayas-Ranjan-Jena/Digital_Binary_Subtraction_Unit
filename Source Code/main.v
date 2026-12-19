module full_subtractor (
    input a_btn,
    input b_btn,
    input bin_btn,
    output diff,
    output diff_oe,
    output bout,
    output bout_oe
);

wire a, b, bin;

assign a = ~a_btn;
assign b = ~b_btn;
assign bin = ~bin_btn;

assign diff = a ^ b ^ bin;

assign bout = (~a & b) |
              (~a & bin) |
              (b & bin);

assign diff_oe = 1'b1;
assign bout_oe = 1'b1;

endmodule