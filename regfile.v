module regfile(
    input  wire        clk,
    // READ PORT 1
    input  wire [ 4:0] raddr1,
    output wire [31:0] rdata1,
    // READ PORT 2
    input  wire [ 4:0] raddr2,
    output wire [31:0] rdata2,
    // WRITE PORT
    input  wire        we,       //write enable, HIGH valid
    input  wire [ 4:0] waddr,
    input  wire [31:0] wdata,
    output wire [31:0] debug_gpr_0,
    output wire [31:0] debug_gpr_1,
    output wire [31:0] debug_gpr_2,
    output wire [31:0] debug_gpr_3,
    output wire [31:0] debug_gpr_4,
    output wire [31:0] debug_gpr_5,
    output wire [31:0] debug_gpr_6,
    output wire [31:0] debug_gpr_7,
    output wire [31:0] debug_gpr_8,
    output wire [31:0] debug_gpr_9,
    output wire [31:0] debug_gpr_10,
    output wire [31:0] debug_gpr_11,
    output wire [31:0] debug_gpr_12,
    output wire [31:0] debug_gpr_13,
    output wire [31:0] debug_gpr_14,
    output wire [31:0] debug_gpr_15,
    output wire [31:0] debug_gpr_16,
    output wire [31:0] debug_gpr_17,
    output wire [31:0] debug_gpr_18,
    output wire [31:0] debug_gpr_19,
    output wire [31:0] debug_gpr_20,
    output wire [31:0] debug_gpr_21,
    output wire [31:0] debug_gpr_22,
    output wire [31:0] debug_gpr_23,
    output wire [31:0] debug_gpr_24,
    output wire [31:0] debug_gpr_25,
    output wire [31:0] debug_gpr_26,
    output wire [31:0] debug_gpr_27,
    output wire [31:0] debug_gpr_28,
    output wire [31:0] debug_gpr_29,
    output wire [31:0] debug_gpr_30,
    output wire [31:0] debug_gpr_31
);
reg [31:0] rf[31:0];

//WRITE
always @(posedge clk) begin
    if (we) rf[waddr] <= wdata;
end

wire write_valid = we && (waddr != 5'b0);

//READ OUT 1
assign rdata1 = (raddr1==5'b0) ? 32'b0 :
                (write_valid && (waddr == raddr1)) ? wdata : rf[raddr1];

//READ OUT 2
assign rdata2 = (raddr2==5'b0) ? 32'b0 :
                (write_valid && (waddr == raddr2)) ? wdata : rf[raddr2];

assign debug_gpr_0  = 32'b0;
assign debug_gpr_1  = (write_valid && (waddr == 5'd1 )) ? wdata : rf[1 ];
assign debug_gpr_2  = (write_valid && (waddr == 5'd2 )) ? wdata : rf[2 ];
assign debug_gpr_3  = (write_valid && (waddr == 5'd3 )) ? wdata : rf[3 ];
assign debug_gpr_4  = (write_valid && (waddr == 5'd4 )) ? wdata : rf[4 ];
assign debug_gpr_5  = (write_valid && (waddr == 5'd5 )) ? wdata : rf[5 ];
assign debug_gpr_6  = (write_valid && (waddr == 5'd6 )) ? wdata : rf[6 ];
assign debug_gpr_7  = (write_valid && (waddr == 5'd7 )) ? wdata : rf[7 ];
assign debug_gpr_8  = (write_valid && (waddr == 5'd8 )) ? wdata : rf[8 ];
assign debug_gpr_9  = (write_valid && (waddr == 5'd9 )) ? wdata : rf[9 ];
assign debug_gpr_10 = (write_valid && (waddr == 5'd10)) ? wdata : rf[10];
assign debug_gpr_11 = (write_valid && (waddr == 5'd11)) ? wdata : rf[11];
assign debug_gpr_12 = (write_valid && (waddr == 5'd12)) ? wdata : rf[12];
assign debug_gpr_13 = (write_valid && (waddr == 5'd13)) ? wdata : rf[13];
assign debug_gpr_14 = (write_valid && (waddr == 5'd14)) ? wdata : rf[14];
assign debug_gpr_15 = (write_valid && (waddr == 5'd15)) ? wdata : rf[15];
assign debug_gpr_16 = (write_valid && (waddr == 5'd16)) ? wdata : rf[16];
assign debug_gpr_17 = (write_valid && (waddr == 5'd17)) ? wdata : rf[17];
assign debug_gpr_18 = (write_valid && (waddr == 5'd18)) ? wdata : rf[18];
assign debug_gpr_19 = (write_valid && (waddr == 5'd19)) ? wdata : rf[19];
assign debug_gpr_20 = (write_valid && (waddr == 5'd20)) ? wdata : rf[20];
assign debug_gpr_21 = (write_valid && (waddr == 5'd21)) ? wdata : rf[21];
assign debug_gpr_22 = (write_valid && (waddr == 5'd22)) ? wdata : rf[22];
assign debug_gpr_23 = (write_valid && (waddr == 5'd23)) ? wdata : rf[23];
assign debug_gpr_24 = (write_valid && (waddr == 5'd24)) ? wdata : rf[24];
assign debug_gpr_25 = (write_valid && (waddr == 5'd25)) ? wdata : rf[25];
assign debug_gpr_26 = (write_valid && (waddr == 5'd26)) ? wdata : rf[26];
assign debug_gpr_27 = (write_valid && (waddr == 5'd27)) ? wdata : rf[27];
assign debug_gpr_28 = (write_valid && (waddr == 5'd28)) ? wdata : rf[28];
assign debug_gpr_29 = (write_valid && (waddr == 5'd29)) ? wdata : rf[29];
assign debug_gpr_30 = (write_valid && (waddr == 5'd30)) ? wdata : rf[30];
assign debug_gpr_31 = (write_valid && (waddr == 5'd31)) ? wdata : rf[31];

endmodule
