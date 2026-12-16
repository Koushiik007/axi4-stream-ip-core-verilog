module axi_stream_processor(
    input clk,
    input reset,

    input [31:0] s_axis_tdata,
    input s_axis_tvalid,
    output reg s_axis_tready,

    output reg [31:0] m_axis_tdata,
    output reg m_axis_tvalid,
    input m_axis_tready
);

always @(posedge clk) begin

    if(reset) begin
        s_axis_tready <= 0;
        m_axis_tvalid <= 0;
        m_axis_tdata <= 0;
    end

    else begin
        s_axis_tready <= 1;

        if(s_axis_tvalid && s_axis_tready) begin
            m_axis_tdata <= s_axis_tdata + 1;
            m_axis_tvalid <= 1;
        end

        if(m_axis_tvalid && m_axis_tready) begin
            m_axis_tvalid <= 0;
        end
    end

end

endmodule
