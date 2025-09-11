`include "src/riscv32i_defs.svh"
module decoder
(
  input logic clk,
  input logic reset,
  input logic [31:0] pc,
  input logic [31:0] op,
  input logic [31:0] rd1, rd2,
  output logic [4:0] ra1, ra2,
  output ex_pkg decoded
);

wire [6:0] opcode = op[6:0];
wire [2:0] func3 = op[14:12];
wire [6:0] func7 = op[31:25];

logic [3:0] optype_reg;
logic [3:0] op_reg;

always_comb begin
  case (opcode) 
    `OPCODE_RTYPE : begin
      optype_reg = `OPTYPE_RALU;
      case (func3)
        3'b000 : begin
          case (func7)
            7'b0 : begin
              op_reg = `RALU_ADD;
            end
            7'b0100000 : begin
              op_reg = `RALU_SUB;
            end
          endcase
        end

        3'b001 : begin
          op_reg = `RALU_SLL;
        end

        3'b010 : begin
          op_reg = `RALU_SLT;
        end

        3'b011 : begin
          op_reg = `RALU_SLTU;
        end

        3'b100 : begin
          op_reg = `RALU_XOR;
        end

        3'b101 : begin
          case (func7)
            7'b0 : begin
              op_reg = `RALU_SRL;
            end
            7'b0100000 : begin
              op_reg = `RALU_SRA;
            end
          endcase
        end

        3'b110 : begin
          op_reg = `RALU_OR;
        end

        3'b111 : begin
          op_reg = `RALU_AND;
        end

      endcase
    end

    `OPCODE_ITYPE : begin
      optype_reg = `OPTYPE_IALU;
      case (func3)
        3'd0 : begin
          op_reg = `IALU_ADDI;
        end
        3'd1 : begin
          op_reg = `IALU_SLLI;
        end
        3'd2 : begin
          op_reg = `IALU_SLTI;
        end
        3'd3 : begin
          op_reg = `IALU_SLTIU;
        end
        3'd4 : begin
          op_reg = `IALU_XORI;
        end
        3'd5 : begin
          case (func7)
            7'b0 : begin
              op_reg = `IALU_SRLI;
            end
            7'b0100000 : begin
              op_reg = `IALU_SRAI; 
            end
          endcase
        end
        3'd6 : begin
          op_reg = `IALU_ORI;
        end
        3'd7 : begin
          op_reg = `IALU_ANDI;
        end
      endcase
    end

    `OPCODE_LOAD : begin
      optype_reg = `OPTYPE_LOAD;
      case (func3)
        3'd0 : begin
          op_reg = `LOAD_LB;
        end
        3'd1 : begin
          op_reg = `LOAD_LH;
        end
        3'd2 : begin
          op_reg = `LOAD_LW;
        end
        3'd3 : begin
          op_reg = `LOAD_LBU;
        end
        3'd4 : begin
          op_reg = `LOAD_LHU;
        end
      endcase
    end

    `OPCODE_STORE : begin
      optype_reg = `OPTYPE_STORE;
      case (func3)
        3'd0 : begin
          op_reg = `STORE_SB;
        end
        3'd1 : begin
          op_reg = `STORE_SH;
        end
        3'd2 : begin
          op_reg = `STORE_SW;
        end
      endcase
    end

    `OPCODE_BRANCH : begin
      optype_reg = `OPTYPE_BRANCH;
      case (func3)
        3'd0 : begin
          op_reg = `BRANCH_BEQ;
        end
        3'd1 : begin
          op_reg = `BRANCH_BNE;
        end
        3'd2 : begin
          op_reg = `BRANCH_BLI;
        end
        3'd3 : begin
          op_reg = `BRANCH_BGE;
        end
        3'd4 : begin
          op_reg = `BRANCH_BLIU;
        end
        3'd5 : begin
          op_reg = `BRANCH_BGEU;
        end
      endcase
    end

    `OPCODE_JAL : begin
      optype_reg = `OPTYPE_JAL;
    end

    `OPCODE_JALR : begin
      optype_reg = `OPTYPE_JALR;
    end

    `OPCODE_LUI : begin
      optype_reg = `OPTYPE_LUI;
    end

    `OPCODE_AUIPC : begin
      optype_reg = `OPTYPE_AUIPC;
    end

    `OPCODE_FENCE : begin
      optype_reg = `OPTYPE_IGNORE;
    end

    `OPCODE_ECALLBREAK : begin
      optype_reg = `OPTYPE_IGNORE;
    end

    default : begin
    end
  endcase
end

  assign decoded.optype = optype_reg;
  assign decoded.op = op_reg;
  assign decoded.pc = pc; 
  assign decoded.rs1 = rd1;
  assign decoded.rs2 = rd2;
  assign decoded.rd = op[11:7];

endmodule : decoder
