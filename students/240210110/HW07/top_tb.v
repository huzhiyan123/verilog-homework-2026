
module top_tb;
    reg clk;
    wire led_slow;
    wire led_fast;

    // 例化两次，位置映射，不带点
    clk_gen_o u_slow(clk, 25'd9, led_slow);
    clk_gen_o u_fast(clk, 25'd4, led_fast);

    initial begin
        $dumpfile("done");
        $dumpvars();
        clk = 1'b0;
    end

    // 50MHz 时钟，20ns 周期
    always #10 clk = ~clk;

    // 只仿真 2000 ns，不要跑到几千万！
    initial begin
        #2000;
        $finish;
    end
endmodule