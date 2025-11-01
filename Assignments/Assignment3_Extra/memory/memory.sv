module processor_memory;

    // Define the word width and address space
    localparam WORD_WIDTH = 24;
    localparam ADDR_SPACE = 2**20;  
    
    typedef bit [19:0] address_t;

    logic [WORD_WIDTH-1:0] memory [address_t];    
    initial begin

        memory[0] = 24'hA50400; 

        // Program instructions starting at 0x400
        memory[16'h0400] = 24'h123456; 
        memory[16'h0401] = 24'h789ABC; 

        // Interrupt Service Routine (ISR) at the maximum possible address (2^20)-1
        memory[ADDR_SPACE-1] = 24'h0F1E2D;    
        
        $display("Number of elements in the memory array: %0d", memory.num());

        foreach (memory[addr]) begin
          $display("Address: 0x%0h, Data: 0x%0h", addr, memory[addr]);
        end
    end

endmodule