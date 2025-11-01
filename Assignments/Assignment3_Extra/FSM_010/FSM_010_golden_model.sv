import FSM_package::*;

module FSM_010_golden_model(clk, rst, x, y, users_count);
	input clk, rst, x;
	output logic y;
	output logic [9:0] users_count;

	state_e cs, ns;

	always @(*) begin
		case (cs)
			IDLE: 
				if (x)
					ns = IDLE;
				else 
					ns = ZERO;
			ZERO:
				if (x)
					ns = ONE;
				else 
					ns = ZERO;
			ONE: 
				if (x)
					ns = IDLE;
				else 
					ns = STORE;
			STORE: 
				if (x)
					ns = IDLE;
				else 
					ns = ZERO;
			default: 	ns = IDLE;
		endcase
	end

	assign y = (cs == STORE)? 1:0;
	always @(posedge clk or posedge rst) begin
		if(rst) begin
			cs <= IDLE;
		end
		else begin
			cs <= ns;
		end
	end

	always @(posedge clk or posedge rst) begin
		if(rst) begin
			users_count <= 0;
		end
		else begin
			if (cs == STORE)
				users_count <= users_count + 1;
		end
	end


endmodule