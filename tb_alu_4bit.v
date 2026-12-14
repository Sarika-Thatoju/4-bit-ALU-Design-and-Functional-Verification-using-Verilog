`timescale 1ns/1ps

module tb_alu_4bit;
    reg  [3:0] a, b;
    reg  [2:0] sel;
    wire [3:0] result;
    wire carry, zero;
    integer errors;

    alu_4bit dut (
        .a(a), .b(b), .sel(sel),
        .result(result), .carry(carry), .zero(zero)
    );

    task check;
        input [3:0] expected_result;
        input expected_carry;
        input [160:1] test_name;
        begin
            #1;
            if (result !== expected_result || carry !== expected_carry) begin
                $display("FAIL: %0s | A=%h B=%h SEL=%b RESULT=%h CARRY=%b",
                         test_name, a, b, sel, result, carry);
                errors = errors + 1;
            end else begin
                $display("PASS: %0s", test_name);
            end
        end
    endtask

    initial begin
        errors = 0;
        a = 4'd5; b = 4'd3; sel = 3'b000; check(4'd8, 0, "ADD");
        a = 4'd9; b = 4'd4; sel = 3'b000; check(4'd13, 0, "ADD boundary");
        a = 4'd2; b = 4'd5; sel = 3'b001; check(4'd13, 1, "SUB borrow indication");
        a = 4'd12; b = 4'd10; sel = 3'b010; check(4'd8, 0, "AND");
        a = 4'd12; b = 4'd10; sel = 3'b011; check(4'd14, 0, "OR");
        a = 4'd12; b = 4'd10; sel = 3'b100; check(4'd6, 0, "XOR");
        a = 4'd5; b = 4'd0; sel = 3'b101; check(4'd10, 0, "NOT A");
        a = 4'd15; b = 4'd0; sel = 3'b110; check(4'd0, 1, "INCREMENT overflow");
        a = 4'd0; b = 4'd0; sel = 3'b111; check(4'd15, 1, "DECREMENT underflow");

        if (errors == 0)
            $display("ALL ALU TESTS PASSED");
        else
            $display("ALU TESTS FAILED: %0d error(s)", errors);

        $finish;
    end
endmodule
