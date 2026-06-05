`include "mycpu.vh"

module wb_stage(
    input  wire                     clk           ,
    input  wire                     reset         ,
    //allowin
    output wire                     ws_allowin    ,
    //from ms
    input  wire                     ms_to_ws_valid,
    input  wire [`MS_TO_WS_BUS_WD -1:0]  ms_to_ws_bus  ,
    //to rf: for write back
    output wire [`WS_TO_RF_BUS_WD -1:0]  ws_to_rf_bus  ,
    //trace debug interface
    output wire [31:0] debug_wb_pc     ,
    output wire [31:0] debug_wb_inst   ,
    output wire [ 3:0] debug_wb_rf_we  ,
    output wire [ 4:0] debug_wb_rf_wnum,
    output wire [31:0] debug_wb_rf_wdata,
    output wire        diff_inst_valid,
    output wire [31:0] diff_inst_pc,
    output wire [31:0] diff_inst_instr,
    output wire        diff_inst_is_TLBFILL,
    output wire [ 3:0] diff_inst_TLBFILL_index,
    output wire        diff_inst_is_CNTinst,
    output wire [63:0] diff_inst_timer_64_value,
    output wire        diff_inst_wen,
    output wire [ 4:0] diff_inst_wdest,
    output wire [31:0] diff_inst_wdata,
    output wire        diff_inst_csr_rstat,
    output wire [31:0] diff_inst_csr_data,
    output wire [ 7:0] diff_store_valid,
    output wire [31:0] diff_store_paddr,
    output wire [31:0] diff_store_vaddr,
    output wire [31:0] diff_store_data,
    output wire [ 7:0] diff_load_valid,
    output wire [31:0] diff_load_paddr,
    output wire [31:0] diff_load_vaddr,
    // 写回级目的操作数寄存器号
    output wire [4:0] ws_to_ds_dest,
    // 数据前递
    output wire [31:0] ws_to_ds_result
);

reg         ws_valid;
wire        ws_ready_go;

reg [`MS_TO_WS_BUS_WD -1:0] ms_to_ws_bus_r;
wire        ws_gr_we;
wire [ 4:0] ws_dest;
wire [31:0] ws_final_result;
wire [31:0] ws_pc;
wire [31:0] ws_inst;
wire [ 7:0] ws_store_valid;
wire [31:0] ws_store_paddr;
wire [31:0] ws_store_vaddr;
wire [31:0] ws_store_data;
wire [ 7:0] ws_load_valid;
wire [31:0] ws_load_paddr;
wire [31:0] ws_load_vaddr;
wire        ws_is_cntinst;
wire [63:0] ws_timer_64_value;
wire        ws_is_tlbfill;
wire [ 3:0] ws_tlbfill_index;
wire        ws_csr_rstat;
wire [31:0] ws_csr_data;
assign {ws_inst,
        ws_store_valid,
        ws_store_paddr,
        ws_store_vaddr,
        ws_store_data,
        ws_load_valid,
        ws_load_paddr,
        ws_load_vaddr,
        ws_is_cntinst,
        ws_timer_64_value,
        ws_is_tlbfill,
        ws_tlbfill_index,
        ws_csr_rstat,
        ws_csr_data,
        ws_gr_we,
        ws_dest        ,  //68:64
        ws_final_result,  //63:32
        ws_pc             //31:0
       } = ms_to_ws_bus_r;

wire        rf_we;
wire [4 :0] rf_waddr;
wire [31:0] rf_wdata;
reg  [31:0] debug_wb_pc_r;
wire        ws_pc_known;
wire        ws_debug_valid;
assign ws_to_rf_bus = {rf_we   ,  //37:37
                       rf_waddr,  //36:32
                       rf_wdata   //31:0
                      };

assign ws_ready_go = 1'b1;
assign ws_allowin  = !ws_valid || ws_ready_go;
always @(posedge clk) begin
    if (reset) begin
        ws_valid <= 1'b0;
    end
    else if (ws_allowin) begin
        ws_valid <= ms_to_ws_valid;
    end

    if (ms_to_ws_valid && ws_allowin) begin
        ms_to_ws_bus_r <= ms_to_ws_bus;
    end
end

assign rf_we    = ws_gr_we && ws_valid;
assign rf_waddr = ws_dest;
assign rf_wdata = ws_final_result;

// debug info generate
assign ws_pc_known    = (ws_pc === ws_pc);
assign ws_debug_valid = (ws_valid === 1'b1) && ws_pc_known;

always @(posedge clk) begin
    if (reset) begin
        debug_wb_pc_r <= 32'b0;
    end
    else if (ws_debug_valid) begin
        debug_wb_pc_r <= ws_pc;
    end
end

assign debug_wb_pc       = ws_debug_valid ? ws_pc : debug_wb_pc_r;
assign debug_wb_inst     = ws_debug_valid ? ws_inst : 32'b0;
assign debug_wb_rf_we    = ws_debug_valid ? {4{rf_we}}      : 4'b0;
assign debug_wb_rf_wnum  = ws_debug_valid ? ws_dest         : 5'b0;
assign debug_wb_rf_wdata = ws_debug_valid ? ws_final_result : 32'b0;

assign diff_inst_valid          = ws_debug_valid;
assign diff_inst_pc             = ws_pc;
assign diff_inst_instr          = ws_inst;
assign diff_inst_is_TLBFILL     = ws_is_tlbfill;
assign diff_inst_TLBFILL_index  = ws_tlbfill_index;
assign diff_inst_is_CNTinst     = ws_is_cntinst;
assign diff_inst_timer_64_value = ws_timer_64_value;
assign diff_inst_wen            = rf_we;
assign diff_inst_wdest          = ws_dest;
assign diff_inst_wdata          = ws_final_result;
assign diff_inst_csr_rstat      = ws_csr_rstat;
assign diff_inst_csr_data       = ws_csr_data;
assign diff_store_valid         = ws_debug_valid ? ws_store_valid : 8'b0;
assign diff_store_paddr         = ws_store_paddr;
assign diff_store_vaddr         = ws_store_vaddr;
assign diff_store_data          = ws_store_data;
assign diff_load_valid          = ws_debug_valid ? ws_load_valid : 8'b0;
assign diff_load_paddr          = ws_load_paddr;
assign diff_load_vaddr          = ws_load_vaddr;

assign ws_to_ds_dest = ws_dest & {5{ws_valid}} & {5{ws_gr_we}};
assign ws_to_ds_result = ws_final_result;

endmodule
