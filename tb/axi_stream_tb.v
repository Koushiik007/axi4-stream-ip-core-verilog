`timescale 1ns/1ps

module axi_stream_tb;

// Clock and reset
reg clk;
reg reset;

// AXI Stream input signals
reg [31:0] s_axis_tdata;
reg s_axis_tvalid;
wire s_axis_tready;

// AXI Stream output signals
wire [31:0] m_axis_tdata;
wire m_axis_tvalid;
reg m_axis_tready;

// Instantiate the DUT
axi_stream_processor DUT (
    .clk(clk),
    .reset(reset),

    .s_axis_tdata(s_axis_tdata),
    .s_axis_tvalid(s_axis_tvalid),
    .s_axis_tready(s_axis_tready),

    .m_axis_tdata(m_axis_tdata),
    .m_axis_tvalid(m_axis_tvalid),
    .m_axis_tready(m_axis_tready)
);

// Clock generation (10 ns period / 100 MHz)
always #5 clk = ~clk;

// Stimulus
initial begin

    clk = 0;
    reset = 1;

    s_axis_tdata = 0;
    s_axis_tvalid = 0;
    m_axis_tready = 1;

    #20 reset = 0;

    // Send first data (10 -> 11)
    #10
    s_axis_tdata = 32'd10;
    s_axis_tvalid = 1;

    #10
    s_axis_tvalid = 0;

    // Send second data (20 -> 21)
    #20
    s_axis_tdata = 32'd20;
    s_axis_tvalid = 1;

    #10
    s_axis_tvalid = 0;

    // Send third data (30 -> 31)
    #20
    s_axis_tdata = 32'd30;
    s_axis_tvalid = 1;

    #10
    s_axis_tvalid = 0;

    #50 $finish;

end

// Generate waveform file
initial begin
    $dumpfile("axi_wave.vcd");
    $dumpvars(0, axi_stream_tb);
end

endmodule
