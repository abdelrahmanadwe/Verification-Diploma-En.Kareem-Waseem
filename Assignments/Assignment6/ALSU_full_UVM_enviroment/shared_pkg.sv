package shared_pkg;
    typedef enum {OR, XOR, ADD, MULT, SHIFT, ROTATE, INVALID_6, INVALID_7}opcode_e;
    typedef enum {MAXPOS = 3, ZERO = 0, MAXNEG = -4}corner_t;
    parameter INPUT_PRIORITY = "A";
    parameter FULL_ADDER = "ON";
endpackage