module config_reg_tb();

    typedef enum logic [2:0] {  adc0_reg, // the most significant bit is always one
                                adc1_reg, // the data order is wrong {data_in[7:0], data_in[15:8]}
                                temp_sensor0_reg, // it is always shifted left by 1
                                temp_sensor1_reg, // it doesn't get reset
                                analog_test, //error : reset_value is (16'habcc) instead of (16'habcd)
                                digital_test, // it can be read but if you try to write it the amp_gain_reg will be written instead
                                amp_gain,     // it can be read but if you try to write it the digital_test_reg will be written instead
                                digital_config /* the most significant bit is always zero*/}reg_address_t;

    
    logic [15:0] reset_assoc[reg_address_t];
	logic clk;
	logic reset;
	logic write;
	logic [15:0] data_in;
	reg_address_t address;
	logic [15:0] data_out;

    int correct_cout, error_cout;
    config_reg DUT(clk,reset,write,data_in,address,data_out);
    initial begin
        clk = 0;
        forever begin
            #5 clk = ~clk;
        end
    end

    initial begin
        set_assoc_values();
        assert_reset();
        //check_extreme_values();
        //check_zeros();
        //check_extreme_values();
//
        //check_digital_test();
        //check_amp_gain();
        //check_analog_test();
        //check_temp_sensor0();
        check_digital_config();
        //check_adc0_reg();
        //check_adc1_reg();
        //check_temp_sensor1();
        $display("at the end of the test : correct_cout = 0d%0d, error_cout = 0d%0d", correct_cout, error_cout);
        $stop;
    end
    task set_assoc_values();
        reset_assoc[adc0_reg] = 16'hFFFF;
        reset_assoc[adc1_reg] = 16'h0;
        reset_assoc[temp_sensor0_reg] = 16'h0;
        reset_assoc[temp_sensor1_reg] = 16'h0;
        reset_assoc[analog_test] = 16'hABCD;
        reset_assoc[digital_test] = 16'h0;
        reset_assoc[amp_gain] = 16'h0;
        reset_assoc[digital_config] = 16'h1;
    endtask

    task assert_reset();
        reset = 1;
        check_reset_values();
        reset = 0;
    endtask

    task check_reset_values();
        foreach (reset_assoc[i]) begin
            address = i;
            check_result(reset_assoc[address]);
        end
    endtask

    task check_extreme_values();
        write = 1;
        data_in = 16'hFFFF;
        for (address = adc0_reg; address < address.last(); address = address.next()) begin
            check_result(data_in);
        end
        check_result(data_in);
    endtask

    task check_zeros();
        write = 1;
        data_in = 16'h0000;
        for (address = adc0_reg; address < address.last(); address = address.next()) begin
            check_result(data_in);
        end
        check_result(data_in);
        write = 0;
    endtask
    task check_digital_test();
        
        $display("---------------digital_test checking-------------------");
        $display("----errors----");
        for (int i=0; i<10; ++i) begin
            write = 1;
            address = digital_test;
            data_in = $random();
            check_result(data_in);
        end //error
        $display("----no errors------");
        for (int i=0; i<10; ++i) begin
            write = 1;
            address = amp_gain;
            data_in = $random();
            @(negedge clk);
            write = 0;
            address = digital_test;
            check_result(data_in);
            $display("----no errors------");
        end //no error
        $display("------errors again-----");
        for (int i=0; i<10; ++i) begin
            write = 1;
            address = digital_test;
            data_in = $random();
            check_result(data_in);
        end //error

    endtask

    task check_amp_gain();
        $display("---------------amp_gain checking-------------------");
        $display("----errors----");
        for (int i=0; i<10; ++i) begin
            write = 1;
            address = amp_gain;
            data_in = $random();
            check_result(data_in);
        end //error
        $display("----no errors------");
        for (int i=0; i<10; ++i) begin
            write = 1;
            address = digital_test;
            data_in = $random();
            @(negedge clk);
            write = 0;
            address = amp_gain;
            check_result(data_in);
        end //no error

        $display("------errors again-----");
        for (int i=0; i<10; ++i) begin
            write = 1;
            address = amp_gain;
            data_in = $random();
            check_result(data_in);
        end //error
    endtask

    task check_analog_test();
        $display("---------------analog_test checking-------------------");
        $display("----error----");
        reset = 1;
        address = analog_test;
        check_result(reset_assoc[analog_test]); 
        reset = 0;
        $display("----no errors----");
        for (int i=0; i<10; ++i) begin
            write = 1;
            address = analog_test;
            data_in = $random();
            check_result(data_in);
        end
        $display("------errors again-----");
        reset = 1;
        address = analog_test;
        check_result(reset_assoc[analog_test]); //error
        reset = 0;
    endtask

    task check_temp_sensor0();
    $display("---------------temp_sesor0 checking-------------------");
        for (int i=1; i<16'hFFFF; i <<=1) begin
            write = 1;
            address = temp_sensor0_reg;
            data_in = i;
            check_result(data_in);
        end
    endtask
    task check_digital_config();
        $display("---------------digital_config checking-------------------");
        for (int i=0; i<10; ++i) begin
            write = 1;
            address = digital_config;
            data_in = $urandom_range(16'h8000, 16'hFFFF);
            check_result(data_in);
        end
    endtask

    task check_adc0_reg();
    $display("---------------adc0 checking-------------------");
        for (int i=0; i<10; ++i) begin
            write = 1;
            address = adc0_reg;
            data_in = $urandom_range(16'h0000, 16'h7FFF);
            check_result(data_in);
        end
    endtask

    task check_adc1_reg();
    $display("---------------adc1 checking-------------------");
        for (int i=0; i<10; ++i) begin
            write = 1;
            address = adc1_reg;
            data_in = $random;
            check_result(data_in);
        end
    endtask

    task check_temp_sensor1();
    $display("---------------temp_sesor1 checking-------------------");
        for (int i=0; i<10; i++) begin
            write = 1;
            address = temp_sensor1_reg;
            data_in = $random;
            check_result(data_in);
        end
        $display("error when reset");
        reset = 1;
        address = temp_sensor1_reg;
        check_result(reset_assoc[temp_sensor1_reg]);
        reset = 0;
        for (int i=0; i<10; i++) begin
            write = 1;
            address = temp_sensor1_reg;
            data_in = $random;
            check_result(data_in);
        end
        $display("error when reset");
        reset = 1;
        address = temp_sensor1_reg;
        check_result(reset_assoc[temp_sensor1_reg]);
        reset = 0;
    endtask

    task check_result( logic [15:0] Expected_output);

        @(negedge clk);
        if(Expected_output === data_out)begin
            correct_cout++;
        end
        else begin
            error_cout++;
            $display("@time : %0t in register : %s the output is : 0h%4h while the expected output is : 0h%4h", $time -5, address, data_out, Expected_output);
        end

    endtask

endmodule 