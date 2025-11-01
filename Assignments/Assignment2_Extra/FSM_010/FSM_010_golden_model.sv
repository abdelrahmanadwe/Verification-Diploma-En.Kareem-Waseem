import FSM_package::*;

module FSM_010_golden_model(clk, rst, x, y, users_count);
	input clk, rst, x;
	output logic y;
	output logic [9:0] users_count;

	state_e cs, ns;

	always @(*) begin
		case (cs)
			IDLE: 
				ns = x ? IDLE : ZERO;
			ZERO:
				ns = x ? ONE : ZERO;
			ONE: 
				ns = x ? IDLE : STORE;
			STORE: 
				ns = x ? IDLE : ZERO;
			default: 	ns = IDLE;
		endcase
        y = (cs == STORE)? 1:0;
	end

	always @(posedge clk or posedge rst) begin
		if(rst) begin
			cs <= IDLE;
            users_count <= 0;
		end
		else begin
            if (cs == STORE)begin
				users_count <= users_count + 1;
            end
			cs <= ns;
		end
	end

endmodule