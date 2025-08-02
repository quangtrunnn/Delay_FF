module delay_ff(
	input wire a,
	input wire clk,
	input wire rst_n,
	output reg c
);

reg b;
always @(posedge clk or negedge rst_n) begin
	if(!rst_n) begin
		b <= 1'b0;
	end else begin 
		b <= a;
	end
end

always @(posedge clk or negedge rst_n) begin
	if(!rst_n) begin
		c <=1'b0;
	end else begin 
		c <= b;
	end
end
endmodule
