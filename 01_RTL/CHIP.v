//----------------------------- DO NOT MODIFY THE I/O INTERFACE!! ------------------------------//
module CHIP #(                                                                                  //
    parameter BIT_W = 32                                                                        //
)(                                                                                              //
    // clock                                                                                    //
        input               i_clk,                                                              //
        input               i_rst_n,                                                            //
    // instruction memory                                                                       //
        input  [BIT_W-1:0]  i_IMEM_data,                                                        //
        output [BIT_W-1:0]  o_IMEM_addr,                                                        //
        output              o_IMEM_cen,                                                         //
    // data memory                                                                              //
        input               i_DMEM_stall,                                                       //
        input  [BIT_W-1:0]  i_DMEM_rdata,                                                       //
        output              o_DMEM_cen,                                                         //
        output              o_DMEM_wen,                                                         //
        output [BIT_W-1:0]  o_DMEM_addr,                                                        //
        output [BIT_W-1:0]  o_DMEM_wdata,                                                       //
    // finnish procedure                                                                        //
        output              o_finish,                                                           //
    // cache                                                                                    //
        input               i_cache_finish,                                                     //
        output              o_proc_finish                                                       //
);                                                                                              //
//----------------------------- DO NOT MODIFY THE I/O INTERFACE!! ------------------------------//

// ------------------------------------------------------------------------------------------------------------------------------------------------------
// Parameters
// ------------------------------------------------------------------------------------------------------------------------------------------------------

    // TODO: any declaration

    // Finite State Machine 
    parameter S_IDLE = 2'd0;
    parameter S_WORKING = 2'd1;
    parameter S_STALL = 2'd2;



// ------------------------------------------------------------------------------------------------------------------------------------------------------
// Wires and Registers
// ------------------------------------------------------------------------------------------------------------------------------------------------------
    
    // TODO: any declaration
        reg [1:0]         state, state_nxt;
        reg [BIT_W-1:0]   PC, next_PC;

        reg [7:0]         control;

        wire              mem_cen, mem_wen;
        wire [BIT_W-1:0]  mem_addr, mem_wdata, mem_rdata;
        wire mem_stall;

        // IF/ID reg
        reg [BIT_W-1:0]   reg_IF_ID_inst;

        // ID/EX reg
        reg [BIT_W-1:0]   reg_ID_EX_inst, reg_ID_EX_inst_nxt;
        reg [BIT_W-1:0]   reg_ID_EX_rd1, reg_ID_EX_rd1_nxt;
        reg [BIT_W-1:0]   reg_ID_EX_rd2, reg_ID_EX_rd2_nxt;
        reg [2:0]         reg_ID_EX_ex, reg_ID_EX_ex_nxt;
        reg [3:0]         reg_ID_EX_m, reg_ID_EX_m_nxt;
        reg [2:0]         reg_ID_EX_wb, reg_ID_EX_wb_nxt;

        // EX/ME reg
        reg [BIT_W-1:0]   reg_EX_ME_inst, reg_EX_ME_inst_nxt;
        reg [2*BIT_W-1:0] reg_EX_ME_ALUR, reg_EX_ME_ALUR_nxt;
        reg [3:0]         reg_EX_ME_m, reg_EX_ME_m_nxt;
        reg [2:0]         reg_EX_ME_wb, reg_EX_ME_wb_nxt;

        // ME/WB reg
        reg [BIT_W+2-1:0] reg_ME_WB_inst, reg_ME_WB_inst_nxt;
        reg [2:0]         reg_ME_WB_wb, reg_ME_WB_wb_nxt;


// ------------------------------------------------------------------------------------------------------------------------------------------------------
// Continuous Assignment
// ------------------------------------------------------------------------------------------------------------------------------------------------------

    // TODO: any wire assignment
    

// ------------------------------------------------------------------------------------------------------------------------------------------------------
// Submoddules
// ------------------------------------------------------------------------------------------------------------------------------------------------------

    // TODO: Reg_file wire connection
    Reg_file reg0(            
        // input   
        .i_clk   (i_clk),             
        .i_rst_n (i_rst_n),         
        .wen     (reg_ME_WB_wb[0]),          
        .rs1     (reg_IF_ID_inst[19:15]),                
        .rs2     (reg_IF_ID_inst[24:20]),                
        .rd      (reg_IF_ID_inst[11:7]),
        //output             
        .wdata   (),             
        .rdata1  (reg_ID_EX_rd1_nxt),           
        .rdata2  (reg_ID_EX_rd2_nxt)
    );

    // ALU wire connection
    ALU alu0(
        //input
        .i_clk   (i_clk),
        .i_rst_n (i_rst_n),
        .i_valid (),
        .i_A     (reg_ID_EX_rd1),
        .i_B     (reg_ID_EX_rd2),
        .i_inst  (),
        //output
        .o_data  (reg_EX_ME_ALUR),
        .o_done  (),

    )

// ------------------------------------------------------------------------------------------------------------------------------------------------------
// Always Blocks
// ------------------------------------------------------------------------------------------------------------------------------------------------------
    
    // Todo: any combinational/sequential circuit

    // State Control
    always @(*) begin
        case(state)
            S_IDLE           : begin

            end

            S_WORKING   : begin
                if (i_DMEM_stall) state_nxt = S_STALL;
            end
                
            S_STALL : begin
                if (!i_DMEM_stall) state_nxt = S_WORKING;
            end

            default : state_nxt = S_IDLE;
        endcase
    end

    // Instruction Fetch
    always @(*) begin
        if ( state == S_WORKING ) begin
            reg_IF_ID_inst = i_IMEM_data;
            next_PC = PC + 4;
        end
        else if ( state == S_STALL )begin
            next_PC = PC;
        end
    end

    always @(*) begin
        case( reg_IF_ID_inst[6:0] )
            7'b0110011: control = 8'b00100010;
        endcase
    end

    // Instruction Decode


    // Execution

    // Memory

    // Write Back


    // Update Pipeline Register 
    always @(*) begin
        reg_ID_EX_inst_nxt <= reg_IF_ID_inst;
        reg_EX_ME_inst_nxt <= reg_ID_EX_inst;
        reg_ME_WB_inst_nxt <= reg_EX_ME_inst;
        reg_EX_ME_m_nxt <= reg_ID_EX_m;
        reg_EX_ME_wb_nxt <= reg_ID_EX_wb;
        reg_ME_WB_wb_nxt <= reg_EX_ME_wb;  
    end
      

    // Update Next State
    always @(posedge i_clk or negedge i_rst_n) begin
        if (!i_rst_n) begin
            PC <= 32'h00010000; // Do not modify this value!!!
            reg_IF_ID_inst_nxt <= 0;
        end
        else begin
            PC <= next_PC;
            reg_IF_ID_inst_nxt <= reg_IF_ID_inst;
        end
    end
endmodule

module Reg_file(i_clk, i_rst_n, wen, rs1, rs2, rd, wdata, rdata1, rdata2);
   
    parameter BITS = 32;
    parameter word_depth = 32;
    parameter addr_width = 5; // 2^addr_width >= word_depth
    
    input i_clk, i_rst_n, wen; // wen: 0:read | 1:write
    input [BITS-1:0] wdata;
    input [addr_width-1:0] rs1, rs2, rd;

    output [BITS-1:0] rdata1, rdata2;

    reg [BITS-1:0] mem [0:word_depth-1];
    reg [BITS-1:0] mem_nxt [0:word_depth-1];

    integer i;

    assign rdata1 = mem[rs1];
    assign rdata2 = mem[rs2];

    always @(*) begin
        for (i=0; i<word_depth; i=i+1)
            mem_nxt[i] = (wen && (rd == i)) ? wdata : mem[i];
    end

    always @(posedge i_clk or negedge i_rst_n) begin
        if (!i_rst_n) begin
            mem[0] <= 0;
            for (i=1; i<word_depth; i=i+1) begin
                case(i)
                    32'd2: mem[i] <= 32'hbffffff0;
                    32'd3: mem[i] <= 32'h10008000;
                    default: mem[i] <= 32'h0;
                endcase
            end
        end
        else begin
            mem[0] <= 0;
            for (i=1; i<word_depth; i=i+1)
                mem[i] <= mem_nxt[i];

        end       
    end
endmodule

module ALU (
    // TODO: port declaration


    );
    // Todo: HW2
endmodule

module Cache#(
        parameter BIT_W = 32,
        parameter ADDR_W = 32
    )(
        input i_clk,
        input i_rst_n,
        // processor interface
            input i_proc_cen,
            input i_proc_wen,
            input [ADDR_W-1:0] i_proc_addr,
            input [BIT_W-1:0]  i_proc_wdata,
            output [BIT_W-1:0] o_proc_rdata,
            output o_proc_stall,
            input i_proc_finish,
            output o_cache_finish,
        // memory interface
            output o_mem_cen,
            output o_mem_wen,
            output [ADDR_W-1:0] o_mem_addr,
            output [BIT_W*4-1:0]  o_mem_wdata,
            input [BIT_W*4-1:0] i_mem_rdata,
            input i_mem_stall,
            output o_cache_available,
        // others
        input  [ADDR_W-1: 0] i_offset
    );

    assign o_cache_available = 0; // change this value to 1 if the cache is implemented

    //------------------------------------------//
    //          default connection              //
    assign o_mem_cen = i_proc_cen;              //
    assign o_mem_wen = i_proc_wen;              //
    assign o_mem_addr = i_proc_addr;            //
    assign o_mem_wdata = i_proc_wdata;          //
    assign o_proc_rdata = i_mem_rdata[0+:BIT_W];//
    assign o_proc_stall = i_mem_stall;          //
    //------------------------------------------//

    // Todo: BONUS

endmodule