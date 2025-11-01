module my_struct();

   typedef bit [6:0] uint7_t;
   typedef struct {
        uint7_t crc; 
        uint7_t data;
        uint7_t cmd;
        uint7_t header;
   }packet;

   packet my_packet;
   initial begin
        my_packet.header = 7'h5A;
   end

endmodule 