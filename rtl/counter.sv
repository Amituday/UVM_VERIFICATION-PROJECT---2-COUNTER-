module counter(rst, clk, count, load, up_down, data_in);

    input        rst;
    input        clk;
    input        load;
    input        up_down;
    input  [3:0] data_in;

    output reg [3:0] count;

    always @(posedge clk) begin
        if (rst) begin
            count <= 4'd0;
        end
        else if (load) begin
            count <= data_in;
        end
        else begin
            case (up_down)
                1'b0: count <= (count == 4'd11) ? 4'd0  : count + 1'b1; 
                1'b1: count <= (count == 4'd0)  ? 4'd11 : count - 1'b1; 
            endcase
        end
    end

endmodule