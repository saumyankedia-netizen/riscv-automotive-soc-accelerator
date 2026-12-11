module sync_fifo #(
    parameter DATA_WIDTH = 8,
    parameter DEPTH = 16,
    parameter ALMOST_FULL_LEVEL = DEPTH - 2,
    parameter ALMOST_EMPTY_LEVEL = 2,
    parameter PTR_WIDTH = (DEPTH <= 2) ? 1 : $clog2(DEPTH),
    parameter COUNT_WIDTH = $clog2(DEPTH + 1)
) (
    input  wire                  clk,
    input  wire                  rst_n,
    input  wire                  wr_en,
    input  wire                  rd_en,
    input  wire [DATA_WIDTH-1:0] data_in,
    output wire [DATA_WIDTH-1:0] data_out,
    output wire                  full,
    output wire                  empty,
    output wire                  almost_full,
    output wire                  almost_empty
);

    reg [DATA_WIDTH-1:0] mem [0:DEPTH-1];
    reg [PTR_WIDTH-1:0] write_ptr;
    reg [PTR_WIDTH-1:0] read_ptr;
    reg [COUNT_WIDTH-1:0] count;

    wire write_accept = wr_en && !full;
    wire read_accept  = rd_en && !empty;

    assign full         = (count == DEPTH);
    assign empty        = (count == 0);
    assign almost_full  = (count >= ALMOST_FULL_LEVEL);
    assign almost_empty = (count <= ALMOST_EMPTY_LEVEL);
    assign data_out     = empty ? {DATA_WIDTH{1'b0}} : mem[read_ptr];

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            write_ptr <= {PTR_WIDTH{1'b0}};
            read_ptr  <= {PTR_WIDTH{1'b0}};
            count     <= {COUNT_WIDTH{1'b0}};
        end else begin
            if (write_accept) begin
                mem[write_ptr] <= data_in;
                if (write_ptr == DEPTH - 1)
                    write_ptr <= {PTR_WIDTH{1'b0}};
                else
                    write_ptr <= write_ptr + 1'b1;
            end

            if (read_accept) begin
                if (read_ptr == DEPTH - 1)
                    read_ptr <= {PTR_WIDTH{1'b0}};
                else
                    read_ptr <= read_ptr + 1'b1;
            end

            case ({write_accept, read_accept})
                2'b10: count <= count + 1'b1;
                2'b01: count <= count - 1'b1;
                default: count <= count;
            endcase
        end
    end

endmodule
