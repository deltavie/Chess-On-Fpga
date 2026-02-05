// Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2020.2 (win64) Build 3064766 Wed Nov 18 09:12:45 MST 2020
// Date        : Wed Feb 26 23:53:23 2025
// Host        : DESKTOP-UALMIG6 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ design_1_vga_controller_0_0_sim_netlist.v
// Design      : design_1_vga_controller_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg484-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "design_1_vga_controller_0_0,vga_controller,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* ip_definition_source = "package_project" *) 
(* x_core_info = "vga_controller,Vivado 2020.2" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
   (VGA_R,
    VGA_G,
    VGA_B,
    VGA_HS,
    VGA_VS,
    clk,
    pixel_clk,
    rstn,
    pixel_rstn,
    fifo_rst,
    rfifo_count,
    switch_buffer,
    switch_buffer_ack,
    M_AXI_AWID,
    M_AXI_AWADDR,
    M_AXI_AWLEN,
    M_AXI_AWSIZE,
    M_AXI_AWBURST,
    M_AXI_AWLOCK,
    M_AXI_AWCACHE,
    M_AXI_AWPROT,
    M_AXI_AWQOS,
    M_AXI_AWUSER,
    M_AXI_AWVALID,
    M_AXI_AWREADY,
    M_AXI_WID,
    M_AXI_WDATA,
    M_AXI_WSTRB,
    M_AXI_WLAST,
    M_AXI_WVALID,
    M_AXI_WREADY,
    M_AXI_BID,
    M_AXI_BRESP,
    M_AXI_BVALID,
    M_AXI_BREADY,
    M_AXI_ARID,
    M_AXI_ARADDR,
    M_AXI_ARLEN,
    M_AXI_ARSIZE,
    M_AXI_ARBURST,
    M_AXI_ARLOCK,
    M_AXI_ARCACHE,
    M_AXI_ARPROT,
    M_AXI_ARQOS,
    M_AXI_ARUSER,
    M_AXI_ARVALID,
    M_AXI_ARREADY,
    M_AXI_RID,
    M_AXI_RDATA,
    M_AXI_RRESP,
    M_AXI_RLAST,
    M_AXI_RVALID,
    M_AXI_RREADY);
  output [3:0]VGA_R;
  output [3:0]VGA_G;
  output [3:0]VGA_B;
  output VGA_HS;
  output VGA_VS;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME clk, ASSOCIATED_RESET rstn, ASSOCIATED_BUSIF M_AXI, FREQ_HZ 125000000, FREQ_TOLERANCE_HZ 0, PHASE 0.000, CLK_DOMAIN design_1_processing_system7_0_2_FCLK_CLK0, INSERT_VIP 0" *) input clk;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 pixel_clk CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME pixel_clk, ASSOCIATED_RESET pixel_rstn, FREQ_HZ 108000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0" *) input pixel_clk;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 rstn RST" *) (* x_interface_parameter = "XIL_INTERFACENAME rstn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input rstn;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 pixel_rstn RST" *) (* x_interface_parameter = "XIL_INTERFACENAME pixel_rstn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input pixel_rstn;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 fifo_rst RST" *) (* x_interface_parameter = "XIL_INTERFACENAME fifo_rst, POLARITY ACTIVE_HIGH, INSERT_VIP 0" *) input fifo_rst;
  input [7:0]rfifo_count;
  input switch_buffer;
  output switch_buffer_ack;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M_AXI AWID" *) (* x_interface_parameter = "XIL_INTERFACENAME M_AXI, DATA_WIDTH 64, PROTOCOL AXI3, FREQ_HZ 125000000, ID_WIDTH 3, ADDR_WIDTH 32, AWUSER_WIDTH 5, ARUSER_WIDTH 5, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 1, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 1, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 1, NUM_READ_OUTSTANDING 2, NUM_WRITE_OUTSTANDING 2, MAX_BURST_LENGTH 16, PHASE 0.000, CLK_DOMAIN design_1_processing_system7_0_2_FCLK_CLK0, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *) output [2:0]M_AXI_AWID;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M_AXI AWADDR" *) output [31:0]M_AXI_AWADDR;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M_AXI AWLEN" *) output [3:0]M_AXI_AWLEN;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M_AXI AWSIZE" *) output [2:0]M_AXI_AWSIZE;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M_AXI AWBURST" *) output [1:0]M_AXI_AWBURST;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M_AXI AWLOCK" *) output [1:0]M_AXI_AWLOCK;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M_AXI AWCACHE" *) output [3:0]M_AXI_AWCACHE;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M_AXI AWPROT" *) output [2:0]M_AXI_AWPROT;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M_AXI AWQOS" *) output [3:0]M_AXI_AWQOS;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M_AXI AWUSER" *) output [4:0]M_AXI_AWUSER;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M_AXI AWVALID" *) output M_AXI_AWVALID;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M_AXI AWREADY" *) input M_AXI_AWREADY;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M_AXI WID" *) output [5:0]M_AXI_WID;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M_AXI WDATA" *) output [63:0]M_AXI_WDATA;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M_AXI WSTRB" *) output [7:0]M_AXI_WSTRB;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M_AXI WLAST" *) output M_AXI_WLAST;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M_AXI WVALID" *) output M_AXI_WVALID;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M_AXI WREADY" *) input M_AXI_WREADY;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M_AXI BID" *) input [2:0]M_AXI_BID;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M_AXI BRESP" *) input [1:0]M_AXI_BRESP;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M_AXI BVALID" *) input M_AXI_BVALID;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M_AXI BREADY" *) output M_AXI_BREADY;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M_AXI ARID" *) output [2:0]M_AXI_ARID;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M_AXI ARADDR" *) output [31:0]M_AXI_ARADDR;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M_AXI ARLEN" *) output [3:0]M_AXI_ARLEN;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M_AXI ARSIZE" *) output [2:0]M_AXI_ARSIZE;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M_AXI ARBURST" *) output [1:0]M_AXI_ARBURST;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M_AXI ARLOCK" *) output [1:0]M_AXI_ARLOCK;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M_AXI ARCACHE" *) output [3:0]M_AXI_ARCACHE;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M_AXI ARPROT" *) output [2:0]M_AXI_ARPROT;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M_AXI ARQOS" *) output [3:0]M_AXI_ARQOS;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M_AXI ARUSER" *) output [4:0]M_AXI_ARUSER;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M_AXI ARVALID" *) output M_AXI_ARVALID;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M_AXI ARREADY" *) input M_AXI_ARREADY;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M_AXI RID" *) input [2:0]M_AXI_RID;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M_AXI RDATA" *) input [63:0]M_AXI_RDATA;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M_AXI RRESP" *) input [1:0]M_AXI_RRESP;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M_AXI RLAST" *) input M_AXI_RLAST;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M_AXI RVALID" *) input M_AXI_RVALID;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M_AXI RREADY" *) output M_AXI_RREADY;

  wire \<const0> ;
  wire \<const1> ;
  wire [31:0]\^M_AXI_ARADDR ;
  wire M_AXI_ARREADY;
  wire M_AXI_ARVALID;
  wire M_AXI_RREADY;
  wire M_AXI_RVALID;
  wire clk;
  wire fifo_rst;
  wire pixel_clk;
  wire [7:0]rfifo_count;
  wire rstn;
  wire switch_buffer;
  wire switch_buffer_ack;

  assign M_AXI_ARADDR[31:6] = \^M_AXI_ARADDR [31:6];
  assign M_AXI_ARADDR[5] = \<const0> ;
  assign M_AXI_ARADDR[4] = \<const0> ;
  assign M_AXI_ARADDR[3] = \<const0> ;
  assign M_AXI_ARADDR[2] = \<const0> ;
  assign M_AXI_ARADDR[1] = \<const0> ;
  assign M_AXI_ARADDR[0] = \^M_AXI_ARADDR [0];
  assign M_AXI_ARBURST[1] = \<const0> ;
  assign M_AXI_ARBURST[0] = \<const1> ;
  assign M_AXI_ARCACHE[3] = \<const0> ;
  assign M_AXI_ARCACHE[2] = \<const0> ;
  assign M_AXI_ARCACHE[1] = \<const1> ;
  assign M_AXI_ARCACHE[0] = \<const1> ;
  assign M_AXI_ARID[2] = \<const0> ;
  assign M_AXI_ARID[1] = \<const0> ;
  assign M_AXI_ARID[0] = \<const0> ;
  assign M_AXI_ARLEN[3] = \<const1> ;
  assign M_AXI_ARLEN[2] = \<const1> ;
  assign M_AXI_ARLEN[1] = \<const1> ;
  assign M_AXI_ARLEN[0] = \<const1> ;
  assign M_AXI_ARLOCK[1] = \<const0> ;
  assign M_AXI_ARLOCK[0] = \<const0> ;
  assign M_AXI_ARPROT[2] = \<const0> ;
  assign M_AXI_ARPROT[1] = \<const0> ;
  assign M_AXI_ARPROT[0] = \<const0> ;
  assign M_AXI_ARQOS[3] = \<const0> ;
  assign M_AXI_ARQOS[2] = \<const0> ;
  assign M_AXI_ARQOS[1] = \<const0> ;
  assign M_AXI_ARQOS[0] = \<const0> ;
  assign M_AXI_ARSIZE[2] = \<const0> ;
  assign M_AXI_ARSIZE[1] = \<const1> ;
  assign M_AXI_ARSIZE[0] = \<const1> ;
  assign M_AXI_ARUSER[4] = \<const0> ;
  assign M_AXI_ARUSER[3] = \<const0> ;
  assign M_AXI_ARUSER[2] = \<const0> ;
  assign M_AXI_ARUSER[1] = \<const0> ;
  assign M_AXI_ARUSER[0] = \<const0> ;
  assign M_AXI_AWADDR[31] = \<const0> ;
  assign M_AXI_AWADDR[30] = \<const0> ;
  assign M_AXI_AWADDR[29] = \<const0> ;
  assign M_AXI_AWADDR[28] = \<const0> ;
  assign M_AXI_AWADDR[27] = \<const0> ;
  assign M_AXI_AWADDR[26] = \<const0> ;
  assign M_AXI_AWADDR[25] = \<const0> ;
  assign M_AXI_AWADDR[24] = \<const0> ;
  assign M_AXI_AWADDR[23] = \<const0> ;
  assign M_AXI_AWADDR[22] = \<const0> ;
  assign M_AXI_AWADDR[21] = \<const0> ;
  assign M_AXI_AWADDR[20] = \<const0> ;
  assign M_AXI_AWADDR[19] = \<const0> ;
  assign M_AXI_AWADDR[18] = \<const0> ;
  assign M_AXI_AWADDR[17] = \<const0> ;
  assign M_AXI_AWADDR[16] = \<const0> ;
  assign M_AXI_AWADDR[15] = \<const0> ;
  assign M_AXI_AWADDR[14] = \<const0> ;
  assign M_AXI_AWADDR[13] = \<const0> ;
  assign M_AXI_AWADDR[12] = \<const0> ;
  assign M_AXI_AWADDR[11] = \<const0> ;
  assign M_AXI_AWADDR[10] = \<const0> ;
  assign M_AXI_AWADDR[9] = \<const0> ;
  assign M_AXI_AWADDR[8] = \<const0> ;
  assign M_AXI_AWADDR[7] = \<const0> ;
  assign M_AXI_AWADDR[6] = \<const0> ;
  assign M_AXI_AWADDR[5] = \<const0> ;
  assign M_AXI_AWADDR[4] = \<const0> ;
  assign M_AXI_AWADDR[3] = \<const0> ;
  assign M_AXI_AWADDR[2] = \<const0> ;
  assign M_AXI_AWADDR[1] = \<const0> ;
  assign M_AXI_AWADDR[0] = \<const0> ;
  assign M_AXI_AWBURST[1] = \<const0> ;
  assign M_AXI_AWBURST[0] = \<const0> ;
  assign M_AXI_AWCACHE[3] = \<const0> ;
  assign M_AXI_AWCACHE[2] = \<const0> ;
  assign M_AXI_AWCACHE[1] = \<const0> ;
  assign M_AXI_AWCACHE[0] = \<const0> ;
  assign M_AXI_AWID[2] = \<const0> ;
  assign M_AXI_AWID[1] = \<const0> ;
  assign M_AXI_AWID[0] = \<const0> ;
  assign M_AXI_AWLEN[3] = \<const0> ;
  assign M_AXI_AWLEN[2] = \<const0> ;
  assign M_AXI_AWLEN[1] = \<const0> ;
  assign M_AXI_AWLEN[0] = \<const0> ;
  assign M_AXI_AWLOCK[1] = \<const0> ;
  assign M_AXI_AWLOCK[0] = \<const0> ;
  assign M_AXI_AWPROT[2] = \<const0> ;
  assign M_AXI_AWPROT[1] = \<const0> ;
  assign M_AXI_AWPROT[0] = \<const0> ;
  assign M_AXI_AWQOS[3] = \<const0> ;
  assign M_AXI_AWQOS[2] = \<const0> ;
  assign M_AXI_AWQOS[1] = \<const0> ;
  assign M_AXI_AWQOS[0] = \<const0> ;
  assign M_AXI_AWSIZE[2] = \<const0> ;
  assign M_AXI_AWSIZE[1] = \<const0> ;
  assign M_AXI_AWSIZE[0] = \<const0> ;
  assign M_AXI_AWUSER[4] = \<const0> ;
  assign M_AXI_AWUSER[3] = \<const0> ;
  assign M_AXI_AWUSER[2] = \<const0> ;
  assign M_AXI_AWUSER[1] = \<const0> ;
  assign M_AXI_AWUSER[0] = \<const0> ;
  assign M_AXI_AWVALID = \<const0> ;
  assign M_AXI_BREADY = \<const0> ;
  assign M_AXI_WDATA[63] = \<const0> ;
  assign M_AXI_WDATA[62] = \<const0> ;
  assign M_AXI_WDATA[61] = \<const0> ;
  assign M_AXI_WDATA[60] = \<const0> ;
  assign M_AXI_WDATA[59] = \<const0> ;
  assign M_AXI_WDATA[58] = \<const0> ;
  assign M_AXI_WDATA[57] = \<const0> ;
  assign M_AXI_WDATA[56] = \<const0> ;
  assign M_AXI_WDATA[55] = \<const0> ;
  assign M_AXI_WDATA[54] = \<const0> ;
  assign M_AXI_WDATA[53] = \<const0> ;
  assign M_AXI_WDATA[52] = \<const0> ;
  assign M_AXI_WDATA[51] = \<const0> ;
  assign M_AXI_WDATA[50] = \<const0> ;
  assign M_AXI_WDATA[49] = \<const0> ;
  assign M_AXI_WDATA[48] = \<const0> ;
  assign M_AXI_WDATA[47] = \<const0> ;
  assign M_AXI_WDATA[46] = \<const0> ;
  assign M_AXI_WDATA[45] = \<const0> ;
  assign M_AXI_WDATA[44] = \<const0> ;
  assign M_AXI_WDATA[43] = \<const0> ;
  assign M_AXI_WDATA[42] = \<const0> ;
  assign M_AXI_WDATA[41] = \<const0> ;
  assign M_AXI_WDATA[40] = \<const0> ;
  assign M_AXI_WDATA[39] = \<const0> ;
  assign M_AXI_WDATA[38] = \<const0> ;
  assign M_AXI_WDATA[37] = \<const0> ;
  assign M_AXI_WDATA[36] = \<const0> ;
  assign M_AXI_WDATA[35] = \<const0> ;
  assign M_AXI_WDATA[34] = \<const0> ;
  assign M_AXI_WDATA[33] = \<const0> ;
  assign M_AXI_WDATA[32] = \<const0> ;
  assign M_AXI_WDATA[31] = \<const0> ;
  assign M_AXI_WDATA[30] = \<const0> ;
  assign M_AXI_WDATA[29] = \<const0> ;
  assign M_AXI_WDATA[28] = \<const0> ;
  assign M_AXI_WDATA[27] = \<const0> ;
  assign M_AXI_WDATA[26] = \<const0> ;
  assign M_AXI_WDATA[25] = \<const0> ;
  assign M_AXI_WDATA[24] = \<const0> ;
  assign M_AXI_WDATA[23] = \<const0> ;
  assign M_AXI_WDATA[22] = \<const0> ;
  assign M_AXI_WDATA[21] = \<const0> ;
  assign M_AXI_WDATA[20] = \<const0> ;
  assign M_AXI_WDATA[19] = \<const0> ;
  assign M_AXI_WDATA[18] = \<const0> ;
  assign M_AXI_WDATA[17] = \<const0> ;
  assign M_AXI_WDATA[16] = \<const0> ;
  assign M_AXI_WDATA[15] = \<const0> ;
  assign M_AXI_WDATA[14] = \<const0> ;
  assign M_AXI_WDATA[13] = \<const0> ;
  assign M_AXI_WDATA[12] = \<const0> ;
  assign M_AXI_WDATA[11] = \<const0> ;
  assign M_AXI_WDATA[10] = \<const0> ;
  assign M_AXI_WDATA[9] = \<const0> ;
  assign M_AXI_WDATA[8] = \<const0> ;
  assign M_AXI_WDATA[7] = \<const0> ;
  assign M_AXI_WDATA[6] = \<const0> ;
  assign M_AXI_WDATA[5] = \<const0> ;
  assign M_AXI_WDATA[4] = \<const0> ;
  assign M_AXI_WDATA[3] = \<const0> ;
  assign M_AXI_WDATA[2] = \<const0> ;
  assign M_AXI_WDATA[1] = \<const0> ;
  assign M_AXI_WDATA[0] = \<const0> ;
  assign M_AXI_WID[5] = \<const0> ;
  assign M_AXI_WID[4] = \<const0> ;
  assign M_AXI_WID[3] = \<const0> ;
  assign M_AXI_WID[2] = \<const0> ;
  assign M_AXI_WID[1] = \<const0> ;
  assign M_AXI_WID[0] = \<const0> ;
  assign M_AXI_WLAST = \<const0> ;
  assign M_AXI_WSTRB[7] = \<const0> ;
  assign M_AXI_WSTRB[6] = \<const0> ;
  assign M_AXI_WSTRB[5] = \<const0> ;
  assign M_AXI_WSTRB[4] = \<const0> ;
  assign M_AXI_WSTRB[3] = \<const0> ;
  assign M_AXI_WSTRB[2] = \<const0> ;
  assign M_AXI_WSTRB[1] = \<const0> ;
  assign M_AXI_WSTRB[0] = \<const0> ;
  assign M_AXI_WVALID = \<const0> ;
  assign VGA_B[3] = \<const0> ;
  assign VGA_B[2] = \<const0> ;
  assign VGA_B[1] = \<const0> ;
  assign VGA_B[0] = \<const0> ;
  assign VGA_G[3] = \<const0> ;
  assign VGA_G[2] = \<const0> ;
  assign VGA_G[1] = \<const0> ;
  assign VGA_G[0] = \<const0> ;
  assign VGA_HS = \<const1> ;
  assign VGA_R[3] = \<const0> ;
  assign VGA_R[2] = \<const0> ;
  assign VGA_R[1] = \<const0> ;
  assign VGA_R[0] = \<const0> ;
  assign VGA_VS = \<const1> ;
  GND GND
       (.G(\<const0> ));
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_vga_controller U0
       (.M_AXI_ARADDR({\^M_AXI_ARADDR [31:6],\^M_AXI_ARADDR [0]}),
        .M_AXI_ARREADY(M_AXI_ARREADY),
        .M_AXI_ARVALID(M_AXI_ARVALID),
        .M_AXI_RREADY(M_AXI_RREADY),
        .M_AXI_RVALID(M_AXI_RVALID),
        .clk(clk),
        .fifo_rst(fifo_rst),
        .pixel_clk(pixel_clk),
        .rfifo_count(rfifo_count),
        .rstn(rstn),
        .switch_buffer(switch_buffer),
        .switch_buffer_ack_reg_reg_0(switch_buffer_ack));
  VCC VCC
       (.P(\<const1> ));
endmodule

(* CHECK_LICENSE_TYPE = "fifo_generator_0,fifo_generator_v13_2_5,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "fifo_generator_v13_2_5,Vivado 2020.2" *) 
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fifo_generator_0
   (rst,
    wr_clk,
    rd_clk,
    din,
    wr_en,
    rd_en,
    dout,
    full,
    almost_full,
    overflow,
    empty,
    almost_empty,
    underflow,
    prog_full);
  input rst;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 write_clk CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME write_clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.000, INSERT_VIP 0" *) input wr_clk;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 read_clk CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME read_clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.000, INSERT_VIP 0" *) input rd_clk;
  (* x_interface_info = "xilinx.com:interface:fifo_write:1.0 FIFO_WRITE WR_DATA" *) input [63:0]din;
  (* x_interface_info = "xilinx.com:interface:fifo_write:1.0 FIFO_WRITE WR_EN" *) input wr_en;
  (* x_interface_info = "xilinx.com:interface:fifo_read:1.0 FIFO_READ RD_EN" *) input rd_en;
  (* x_interface_info = "xilinx.com:interface:fifo_read:1.0 FIFO_READ RD_DATA" *) output [31:0]dout;
  (* x_interface_info = "xilinx.com:interface:fifo_write:1.0 FIFO_WRITE FULL" *) output full;
  (* x_interface_info = "xilinx.com:interface:fifo_write:1.0 FIFO_WRITE ALMOST_FULL" *) output almost_full;
  output overflow;
  (* x_interface_info = "xilinx.com:interface:fifo_read:1.0 FIFO_READ EMPTY" *) output empty;
  (* x_interface_info = "xilinx.com:interface:fifo_read:1.0 FIFO_READ ALMOST_EMPTY" *) output almost_empty;
  output underflow;
  output prog_full;

  wire \<const0> ;
  wire prog_full;
  wire rd_clk;
  wire rst;
  wire wr_clk;
  wire wr_en;
  wire NLW_U0_almost_empty_UNCONNECTED;
  wire NLW_U0_almost_full_UNCONNECTED;
  wire NLW_U0_axi_ar_dbiterr_UNCONNECTED;
  wire NLW_U0_axi_ar_overflow_UNCONNECTED;
  wire NLW_U0_axi_ar_prog_empty_UNCONNECTED;
  wire NLW_U0_axi_ar_prog_full_UNCONNECTED;
  wire NLW_U0_axi_ar_sbiterr_UNCONNECTED;
  wire NLW_U0_axi_ar_underflow_UNCONNECTED;
  wire NLW_U0_axi_aw_dbiterr_UNCONNECTED;
  wire NLW_U0_axi_aw_overflow_UNCONNECTED;
  wire NLW_U0_axi_aw_prog_empty_UNCONNECTED;
  wire NLW_U0_axi_aw_prog_full_UNCONNECTED;
  wire NLW_U0_axi_aw_sbiterr_UNCONNECTED;
  wire NLW_U0_axi_aw_underflow_UNCONNECTED;
  wire NLW_U0_axi_b_dbiterr_UNCONNECTED;
  wire NLW_U0_axi_b_overflow_UNCONNECTED;
  wire NLW_U0_axi_b_prog_empty_UNCONNECTED;
  wire NLW_U0_axi_b_prog_full_UNCONNECTED;
  wire NLW_U0_axi_b_sbiterr_UNCONNECTED;
  wire NLW_U0_axi_b_underflow_UNCONNECTED;
  wire NLW_U0_axi_r_dbiterr_UNCONNECTED;
  wire NLW_U0_axi_r_overflow_UNCONNECTED;
  wire NLW_U0_axi_r_prog_empty_UNCONNECTED;
  wire NLW_U0_axi_r_prog_full_UNCONNECTED;
  wire NLW_U0_axi_r_sbiterr_UNCONNECTED;
  wire NLW_U0_axi_r_underflow_UNCONNECTED;
  wire NLW_U0_axi_w_dbiterr_UNCONNECTED;
  wire NLW_U0_axi_w_overflow_UNCONNECTED;
  wire NLW_U0_axi_w_prog_empty_UNCONNECTED;
  wire NLW_U0_axi_w_prog_full_UNCONNECTED;
  wire NLW_U0_axi_w_sbiterr_UNCONNECTED;
  wire NLW_U0_axi_w_underflow_UNCONNECTED;
  wire NLW_U0_axis_dbiterr_UNCONNECTED;
  wire NLW_U0_axis_overflow_UNCONNECTED;
  wire NLW_U0_axis_prog_empty_UNCONNECTED;
  wire NLW_U0_axis_prog_full_UNCONNECTED;
  wire NLW_U0_axis_sbiterr_UNCONNECTED;
  wire NLW_U0_axis_underflow_UNCONNECTED;
  wire NLW_U0_dbiterr_UNCONNECTED;
  wire NLW_U0_empty_UNCONNECTED;
  wire NLW_U0_full_UNCONNECTED;
  wire NLW_U0_m_axi_arvalid_UNCONNECTED;
  wire NLW_U0_m_axi_awvalid_UNCONNECTED;
  wire NLW_U0_m_axi_bready_UNCONNECTED;
  wire NLW_U0_m_axi_rready_UNCONNECTED;
  wire NLW_U0_m_axi_wlast_UNCONNECTED;
  wire NLW_U0_m_axi_wvalid_UNCONNECTED;
  wire NLW_U0_m_axis_tlast_UNCONNECTED;
  wire NLW_U0_m_axis_tvalid_UNCONNECTED;
  wire NLW_U0_overflow_UNCONNECTED;
  wire NLW_U0_prog_empty_UNCONNECTED;
  wire NLW_U0_rd_rst_busy_UNCONNECTED;
  wire NLW_U0_s_axi_arready_UNCONNECTED;
  wire NLW_U0_s_axi_awready_UNCONNECTED;
  wire NLW_U0_s_axi_bvalid_UNCONNECTED;
  wire NLW_U0_s_axi_rlast_UNCONNECTED;
  wire NLW_U0_s_axi_rvalid_UNCONNECTED;
  wire NLW_U0_s_axi_wready_UNCONNECTED;
  wire NLW_U0_s_axis_tready_UNCONNECTED;
  wire NLW_U0_sbiterr_UNCONNECTED;
  wire NLW_U0_underflow_UNCONNECTED;
  wire NLW_U0_valid_UNCONNECTED;
  wire NLW_U0_wr_ack_UNCONNECTED;
  wire NLW_U0_wr_rst_busy_UNCONNECTED;
  wire [4:0]NLW_U0_axi_ar_data_count_UNCONNECTED;
  wire [4:0]NLW_U0_axi_ar_rd_data_count_UNCONNECTED;
  wire [4:0]NLW_U0_axi_ar_wr_data_count_UNCONNECTED;
  wire [4:0]NLW_U0_axi_aw_data_count_UNCONNECTED;
  wire [4:0]NLW_U0_axi_aw_rd_data_count_UNCONNECTED;
  wire [4:0]NLW_U0_axi_aw_wr_data_count_UNCONNECTED;
  wire [4:0]NLW_U0_axi_b_data_count_UNCONNECTED;
  wire [4:0]NLW_U0_axi_b_rd_data_count_UNCONNECTED;
  wire [4:0]NLW_U0_axi_b_wr_data_count_UNCONNECTED;
  wire [10:0]NLW_U0_axi_r_data_count_UNCONNECTED;
  wire [10:0]NLW_U0_axi_r_rd_data_count_UNCONNECTED;
  wire [10:0]NLW_U0_axi_r_wr_data_count_UNCONNECTED;
  wire [10:0]NLW_U0_axi_w_data_count_UNCONNECTED;
  wire [10:0]NLW_U0_axi_w_rd_data_count_UNCONNECTED;
  wire [10:0]NLW_U0_axi_w_wr_data_count_UNCONNECTED;
  wire [10:0]NLW_U0_axis_data_count_UNCONNECTED;
  wire [10:0]NLW_U0_axis_rd_data_count_UNCONNECTED;
  wire [10:0]NLW_U0_axis_wr_data_count_UNCONNECTED;
  wire [11:0]NLW_U0_data_count_UNCONNECTED;
  wire [31:0]NLW_U0_dout_UNCONNECTED;
  wire [31:0]NLW_U0_m_axi_araddr_UNCONNECTED;
  wire [1:0]NLW_U0_m_axi_arburst_UNCONNECTED;
  wire [3:0]NLW_U0_m_axi_arcache_UNCONNECTED;
  wire [0:0]NLW_U0_m_axi_arid_UNCONNECTED;
  wire [7:0]NLW_U0_m_axi_arlen_UNCONNECTED;
  wire [0:0]NLW_U0_m_axi_arlock_UNCONNECTED;
  wire [2:0]NLW_U0_m_axi_arprot_UNCONNECTED;
  wire [3:0]NLW_U0_m_axi_arqos_UNCONNECTED;
  wire [3:0]NLW_U0_m_axi_arregion_UNCONNECTED;
  wire [2:0]NLW_U0_m_axi_arsize_UNCONNECTED;
  wire [0:0]NLW_U0_m_axi_aruser_UNCONNECTED;
  wire [31:0]NLW_U0_m_axi_awaddr_UNCONNECTED;
  wire [1:0]NLW_U0_m_axi_awburst_UNCONNECTED;
  wire [3:0]NLW_U0_m_axi_awcache_UNCONNECTED;
  wire [0:0]NLW_U0_m_axi_awid_UNCONNECTED;
  wire [7:0]NLW_U0_m_axi_awlen_UNCONNECTED;
  wire [0:0]NLW_U0_m_axi_awlock_UNCONNECTED;
  wire [2:0]NLW_U0_m_axi_awprot_UNCONNECTED;
  wire [3:0]NLW_U0_m_axi_awqos_UNCONNECTED;
  wire [3:0]NLW_U0_m_axi_awregion_UNCONNECTED;
  wire [2:0]NLW_U0_m_axi_awsize_UNCONNECTED;
  wire [0:0]NLW_U0_m_axi_awuser_UNCONNECTED;
  wire [63:0]NLW_U0_m_axi_wdata_UNCONNECTED;
  wire [0:0]NLW_U0_m_axi_wid_UNCONNECTED;
  wire [7:0]NLW_U0_m_axi_wstrb_UNCONNECTED;
  wire [0:0]NLW_U0_m_axi_wuser_UNCONNECTED;
  wire [7:0]NLW_U0_m_axis_tdata_UNCONNECTED;
  wire [0:0]NLW_U0_m_axis_tdest_UNCONNECTED;
  wire [0:0]NLW_U0_m_axis_tid_UNCONNECTED;
  wire [0:0]NLW_U0_m_axis_tkeep_UNCONNECTED;
  wire [0:0]NLW_U0_m_axis_tstrb_UNCONNECTED;
  wire [3:0]NLW_U0_m_axis_tuser_UNCONNECTED;
  wire [12:0]NLW_U0_rd_data_count_UNCONNECTED;
  wire [0:0]NLW_U0_s_axi_bid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_bresp_UNCONNECTED;
  wire [0:0]NLW_U0_s_axi_buser_UNCONNECTED;
  wire [63:0]NLW_U0_s_axi_rdata_UNCONNECTED;
  wire [0:0]NLW_U0_s_axi_rid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_rresp_UNCONNECTED;
  wire [0:0]NLW_U0_s_axi_ruser_UNCONNECTED;
  wire [11:0]NLW_U0_wr_data_count_UNCONNECTED;

  assign almost_empty = \<const0> ;
  assign almost_full = \<const0> ;
  assign dout[31] = \<const0> ;
  assign dout[30] = \<const0> ;
  assign dout[29] = \<const0> ;
  assign dout[28] = \<const0> ;
  assign dout[27] = \<const0> ;
  assign dout[26] = \<const0> ;
  assign dout[25] = \<const0> ;
  assign dout[24] = \<const0> ;
  assign dout[23] = \<const0> ;
  assign dout[22] = \<const0> ;
  assign dout[21] = \<const0> ;
  assign dout[20] = \<const0> ;
  assign dout[19] = \<const0> ;
  assign dout[18] = \<const0> ;
  assign dout[17] = \<const0> ;
  assign dout[16] = \<const0> ;
  assign dout[15] = \<const0> ;
  assign dout[14] = \<const0> ;
  assign dout[13] = \<const0> ;
  assign dout[12] = \<const0> ;
  assign dout[11] = \<const0> ;
  assign dout[10] = \<const0> ;
  assign dout[9] = \<const0> ;
  assign dout[8] = \<const0> ;
  assign dout[7] = \<const0> ;
  assign dout[6] = \<const0> ;
  assign dout[5] = \<const0> ;
  assign dout[4] = \<const0> ;
  assign dout[3] = \<const0> ;
  assign dout[2] = \<const0> ;
  assign dout[1] = \<const0> ;
  assign dout[0] = \<const0> ;
  assign empty = \<const0> ;
  assign full = \<const0> ;
  assign overflow = \<const0> ;
  assign underflow = \<const0> ;
  GND GND
       (.G(\<const0> ));
  (* C_ADD_NGC_CONSTRAINT = "0" *) 
  (* C_APPLICATION_TYPE_AXIS = "0" *) 
  (* C_APPLICATION_TYPE_RACH = "0" *) 
  (* C_APPLICATION_TYPE_RDCH = "0" *) 
  (* C_APPLICATION_TYPE_WACH = "0" *) 
  (* C_APPLICATION_TYPE_WDCH = "0" *) 
  (* C_APPLICATION_TYPE_WRCH = "0" *) 
  (* C_AXIS_TDATA_WIDTH = "8" *) 
  (* C_AXIS_TDEST_WIDTH = "1" *) 
  (* C_AXIS_TID_WIDTH = "1" *) 
  (* C_AXIS_TKEEP_WIDTH = "1" *) 
  (* C_AXIS_TSTRB_WIDTH = "1" *) 
  (* C_AXIS_TUSER_WIDTH = "4" *) 
  (* C_AXIS_TYPE = "0" *) 
  (* C_AXI_ADDR_WIDTH = "32" *) 
  (* C_AXI_ARUSER_WIDTH = "1" *) 
  (* C_AXI_AWUSER_WIDTH = "1" *) 
  (* C_AXI_BUSER_WIDTH = "1" *) 
  (* C_AXI_DATA_WIDTH = "64" *) 
  (* C_AXI_ID_WIDTH = "1" *) 
  (* C_AXI_LEN_WIDTH = "8" *) 
  (* C_AXI_LOCK_WIDTH = "1" *) 
  (* C_AXI_RUSER_WIDTH = "1" *) 
  (* C_AXI_TYPE = "1" *) 
  (* C_AXI_WUSER_WIDTH = "1" *) 
  (* C_COMMON_CLOCK = "0" *) 
  (* C_COUNT_TYPE = "0" *) 
  (* C_DATA_COUNT_WIDTH = "12" *) 
  (* C_DEFAULT_VALUE = "BlankString" *) 
  (* C_DIN_WIDTH = "64" *) 
  (* C_DIN_WIDTH_AXIS = "1" *) 
  (* C_DIN_WIDTH_RACH = "32" *) 
  (* C_DIN_WIDTH_RDCH = "64" *) 
  (* C_DIN_WIDTH_WACH = "1" *) 
  (* C_DIN_WIDTH_WDCH = "64" *) 
  (* C_DIN_WIDTH_WRCH = "2" *) 
  (* C_DOUT_RST_VAL = "0" *) 
  (* C_DOUT_WIDTH = "32" *) 
  (* C_ENABLE_RLOCS = "0" *) 
  (* C_ENABLE_RST_SYNC = "1" *) 
  (* C_EN_SAFETY_CKT = "0" *) 
  (* C_ERROR_INJECTION_TYPE = "0" *) 
  (* C_ERROR_INJECTION_TYPE_AXIS = "0" *) 
  (* C_ERROR_INJECTION_TYPE_RACH = "0" *) 
  (* C_ERROR_INJECTION_TYPE_RDCH = "0" *) 
  (* C_ERROR_INJECTION_TYPE_WACH = "0" *) 
  (* C_ERROR_INJECTION_TYPE_WDCH = "0" *) 
  (* C_ERROR_INJECTION_TYPE_WRCH = "0" *) 
  (* C_FAMILY = "zynq" *) 
  (* C_FULL_FLAGS_RST_VAL = "1" *) 
  (* C_HAS_ALMOST_EMPTY = "1" *) 
  (* C_HAS_ALMOST_FULL = "1" *) 
  (* C_HAS_AXIS_TDATA = "1" *) 
  (* C_HAS_AXIS_TDEST = "0" *) 
  (* C_HAS_AXIS_TID = "0" *) 
  (* C_HAS_AXIS_TKEEP = "0" *) 
  (* C_HAS_AXIS_TLAST = "0" *) 
  (* C_HAS_AXIS_TREADY = "1" *) 
  (* C_HAS_AXIS_TSTRB = "0" *) 
  (* C_HAS_AXIS_TUSER = "1" *) 
  (* C_HAS_AXI_ARUSER = "0" *) 
  (* C_HAS_AXI_AWUSER = "0" *) 
  (* C_HAS_AXI_BUSER = "0" *) 
  (* C_HAS_AXI_ID = "0" *) 
  (* C_HAS_AXI_RD_CHANNEL = "1" *) 
  (* C_HAS_AXI_RUSER = "0" *) 
  (* C_HAS_AXI_WR_CHANNEL = "1" *) 
  (* C_HAS_AXI_WUSER = "0" *) 
  (* C_HAS_BACKUP = "0" *) 
  (* C_HAS_DATA_COUNT = "0" *) 
  (* C_HAS_DATA_COUNTS_AXIS = "0" *) 
  (* C_HAS_DATA_COUNTS_RACH = "0" *) 
  (* C_HAS_DATA_COUNTS_RDCH = "0" *) 
  (* C_HAS_DATA_COUNTS_WACH = "0" *) 
  (* C_HAS_DATA_COUNTS_WDCH = "0" *) 
  (* C_HAS_DATA_COUNTS_WRCH = "0" *) 
  (* C_HAS_INT_CLK = "0" *) 
  (* C_HAS_MASTER_CE = "0" *) 
  (* C_HAS_MEMINIT_FILE = "0" *) 
  (* C_HAS_OVERFLOW = "1" *) 
  (* C_HAS_PROG_FLAGS_AXIS = "0" *) 
  (* C_HAS_PROG_FLAGS_RACH = "0" *) 
  (* C_HAS_PROG_FLAGS_RDCH = "0" *) 
  (* C_HAS_PROG_FLAGS_WACH = "0" *) 
  (* C_HAS_PROG_FLAGS_WDCH = "0" *) 
  (* C_HAS_PROG_FLAGS_WRCH = "0" *) 
  (* C_HAS_RD_DATA_COUNT = "0" *) 
  (* C_HAS_RD_RST = "0" *) 
  (* C_HAS_RST = "1" *) 
  (* C_HAS_SLAVE_CE = "0" *) 
  (* C_HAS_SRST = "0" *) 
  (* C_HAS_UNDERFLOW = "1" *) 
  (* C_HAS_VALID = "0" *) 
  (* C_HAS_WR_ACK = "0" *) 
  (* C_HAS_WR_DATA_COUNT = "0" *) 
  (* C_HAS_WR_RST = "0" *) 
  (* C_IMPLEMENTATION_TYPE = "2" *) 
  (* C_IMPLEMENTATION_TYPE_AXIS = "1" *) 
  (* C_IMPLEMENTATION_TYPE_RACH = "1" *) 
  (* C_IMPLEMENTATION_TYPE_RDCH = "1" *) 
  (* C_IMPLEMENTATION_TYPE_WACH = "1" *) 
  (* C_IMPLEMENTATION_TYPE_WDCH = "1" *) 
  (* C_IMPLEMENTATION_TYPE_WRCH = "1" *) 
  (* C_INIT_WR_PNTR_VAL = "0" *) 
  (* C_INTERFACE_TYPE = "0" *) 
  (* C_MEMORY_TYPE = "1" *) 
  (* C_MIF_FILE_NAME = "BlankString" *) 
  (* C_MSGON_VAL = "1" *) 
  (* C_OPTIMIZATION_MODE = "0" *) 
  (* C_OVERFLOW_LOW = "0" *) 
  (* C_POWER_SAVING_MODE = "0" *) 
  (* C_PRELOAD_LATENCY = "0" *) 
  (* C_PRELOAD_REGS = "1" *) 
  (* C_PRIM_FIFO_TYPE = "4kx9" *) 
  (* C_PRIM_FIFO_TYPE_AXIS = "1kx18" *) 
  (* C_PRIM_FIFO_TYPE_RACH = "512x36" *) 
  (* C_PRIM_FIFO_TYPE_RDCH = "1kx36" *) 
  (* C_PRIM_FIFO_TYPE_WACH = "512x36" *) 
  (* C_PRIM_FIFO_TYPE_WDCH = "1kx36" *) 
  (* C_PRIM_FIFO_TYPE_WRCH = "512x36" *) 
  (* C_PROG_EMPTY_THRESH_ASSERT_VAL = "4" *) 
  (* C_PROG_EMPTY_THRESH_ASSERT_VAL_AXIS = "1022" *) 
  (* C_PROG_EMPTY_THRESH_ASSERT_VAL_RACH = "1022" *) 
  (* C_PROG_EMPTY_THRESH_ASSERT_VAL_RDCH = "1022" *) 
  (* C_PROG_EMPTY_THRESH_ASSERT_VAL_WACH = "1022" *) 
  (* C_PROG_EMPTY_THRESH_ASSERT_VAL_WDCH = "1022" *) 
  (* C_PROG_EMPTY_THRESH_ASSERT_VAL_WRCH = "1022" *) 
  (* C_PROG_EMPTY_THRESH_NEGATE_VAL = "5" *) 
  (* C_PROG_EMPTY_TYPE = "0" *) 
  (* C_PROG_EMPTY_TYPE_AXIS = "0" *) 
  (* C_PROG_EMPTY_TYPE_RACH = "0" *) 
  (* C_PROG_EMPTY_TYPE_RDCH = "0" *) 
  (* C_PROG_EMPTY_TYPE_WACH = "0" *) 
  (* C_PROG_EMPTY_TYPE_WDCH = "0" *) 
  (* C_PROG_EMPTY_TYPE_WRCH = "0" *) 
  (* C_PROG_FULL_THRESH_ASSERT_VAL = "3000" *) 
  (* C_PROG_FULL_THRESH_ASSERT_VAL_AXIS = "1023" *) 
  (* C_PROG_FULL_THRESH_ASSERT_VAL_RACH = "1023" *) 
  (* C_PROG_FULL_THRESH_ASSERT_VAL_RDCH = "1023" *) 
  (* C_PROG_FULL_THRESH_ASSERT_VAL_WACH = "1023" *) 
  (* C_PROG_FULL_THRESH_ASSERT_VAL_WDCH = "1023" *) 
  (* C_PROG_FULL_THRESH_ASSERT_VAL_WRCH = "1023" *) 
  (* C_PROG_FULL_THRESH_NEGATE_VAL = "2000" *) 
  (* C_PROG_FULL_TYPE = "2" *) 
  (* C_PROG_FULL_TYPE_AXIS = "0" *) 
  (* C_PROG_FULL_TYPE_RACH = "0" *) 
  (* C_PROG_FULL_TYPE_RDCH = "0" *) 
  (* C_PROG_FULL_TYPE_WACH = "0" *) 
  (* C_PROG_FULL_TYPE_WDCH = "0" *) 
  (* C_PROG_FULL_TYPE_WRCH = "0" *) 
  (* C_RACH_TYPE = "0" *) 
  (* C_RDCH_TYPE = "0" *) 
  (* C_RD_DATA_COUNT_WIDTH = "13" *) 
  (* C_RD_DEPTH = "8192" *) 
  (* C_RD_FREQ = "1" *) 
  (* C_RD_PNTR_WIDTH = "13" *) 
  (* C_REG_SLICE_MODE_AXIS = "0" *) 
  (* C_REG_SLICE_MODE_RACH = "0" *) 
  (* C_REG_SLICE_MODE_RDCH = "0" *) 
  (* C_REG_SLICE_MODE_WACH = "0" *) 
  (* C_REG_SLICE_MODE_WDCH = "0" *) 
  (* C_REG_SLICE_MODE_WRCH = "0" *) 
  (* C_SELECT_XPM = "0" *) 
  (* C_SYNCHRONIZER_STAGE = "2" *) 
  (* C_UNDERFLOW_LOW = "0" *) 
  (* C_USE_COMMON_OVERFLOW = "0" *) 
  (* C_USE_COMMON_UNDERFLOW = "0" *) 
  (* C_USE_DEFAULT_SETTINGS = "0" *) 
  (* C_USE_DOUT_RST = "1" *) 
  (* C_USE_ECC = "0" *) 
  (* C_USE_ECC_AXIS = "0" *) 
  (* C_USE_ECC_RACH = "0" *) 
  (* C_USE_ECC_RDCH = "0" *) 
  (* C_USE_ECC_WACH = "0" *) 
  (* C_USE_ECC_WDCH = "0" *) 
  (* C_USE_ECC_WRCH = "0" *) 
  (* C_USE_EMBEDDED_REG = "0" *) 
  (* C_USE_FIFO16_FLAGS = "0" *) 
  (* C_USE_FWFT_DATA_COUNT = "0" *) 
  (* C_USE_PIPELINE_REG = "0" *) 
  (* C_VALID_LOW = "0" *) 
  (* C_WACH_TYPE = "0" *) 
  (* C_WDCH_TYPE = "0" *) 
  (* C_WRCH_TYPE = "0" *) 
  (* C_WR_ACK_LOW = "0" *) 
  (* C_WR_DATA_COUNT_WIDTH = "12" *) 
  (* C_WR_DEPTH = "4096" *) 
  (* C_WR_DEPTH_AXIS = "1024" *) 
  (* C_WR_DEPTH_RACH = "16" *) 
  (* C_WR_DEPTH_RDCH = "1024" *) 
  (* C_WR_DEPTH_WACH = "16" *) 
  (* C_WR_DEPTH_WDCH = "1024" *) 
  (* C_WR_DEPTH_WRCH = "16" *) 
  (* C_WR_FREQ = "1" *) 
  (* C_WR_PNTR_WIDTH = "12" *) 
  (* C_WR_PNTR_WIDTH_AXIS = "10" *) 
  (* C_WR_PNTR_WIDTH_RACH = "4" *) 
  (* C_WR_PNTR_WIDTH_RDCH = "10" *) 
  (* C_WR_PNTR_WIDTH_WACH = "4" *) 
  (* C_WR_PNTR_WIDTH_WDCH = "10" *) 
  (* C_WR_PNTR_WIDTH_WRCH = "4" *) 
  (* C_WR_RESPONSE_LATENCY = "1" *) 
  (* is_du_within_envelope = "true" *) 
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fifo_generator_v13_2_5 U0
       (.almost_empty(NLW_U0_almost_empty_UNCONNECTED),
        .almost_full(NLW_U0_almost_full_UNCONNECTED),
        .axi_ar_data_count(NLW_U0_axi_ar_data_count_UNCONNECTED[4:0]),
        .axi_ar_dbiterr(NLW_U0_axi_ar_dbiterr_UNCONNECTED),
        .axi_ar_injectdbiterr(1'b0),
        .axi_ar_injectsbiterr(1'b0),
        .axi_ar_overflow(NLW_U0_axi_ar_overflow_UNCONNECTED),
        .axi_ar_prog_empty(NLW_U0_axi_ar_prog_empty_UNCONNECTED),
        .axi_ar_prog_empty_thresh({1'b0,1'b0,1'b0,1'b0}),
        .axi_ar_prog_full(NLW_U0_axi_ar_prog_full_UNCONNECTED),
        .axi_ar_prog_full_thresh({1'b0,1'b0,1'b0,1'b0}),
        .axi_ar_rd_data_count(NLW_U0_axi_ar_rd_data_count_UNCONNECTED[4:0]),
        .axi_ar_sbiterr(NLW_U0_axi_ar_sbiterr_UNCONNECTED),
        .axi_ar_underflow(NLW_U0_axi_ar_underflow_UNCONNECTED),
        .axi_ar_wr_data_count(NLW_U0_axi_ar_wr_data_count_UNCONNECTED[4:0]),
        .axi_aw_data_count(NLW_U0_axi_aw_data_count_UNCONNECTED[4:0]),
        .axi_aw_dbiterr(NLW_U0_axi_aw_dbiterr_UNCONNECTED),
        .axi_aw_injectdbiterr(1'b0),
        .axi_aw_injectsbiterr(1'b0),
        .axi_aw_overflow(NLW_U0_axi_aw_overflow_UNCONNECTED),
        .axi_aw_prog_empty(NLW_U0_axi_aw_prog_empty_UNCONNECTED),
        .axi_aw_prog_empty_thresh({1'b0,1'b0,1'b0,1'b0}),
        .axi_aw_prog_full(NLW_U0_axi_aw_prog_full_UNCONNECTED),
        .axi_aw_prog_full_thresh({1'b0,1'b0,1'b0,1'b0}),
        .axi_aw_rd_data_count(NLW_U0_axi_aw_rd_data_count_UNCONNECTED[4:0]),
        .axi_aw_sbiterr(NLW_U0_axi_aw_sbiterr_UNCONNECTED),
        .axi_aw_underflow(NLW_U0_axi_aw_underflow_UNCONNECTED),
        .axi_aw_wr_data_count(NLW_U0_axi_aw_wr_data_count_UNCONNECTED[4:0]),
        .axi_b_data_count(NLW_U0_axi_b_data_count_UNCONNECTED[4:0]),
        .axi_b_dbiterr(NLW_U0_axi_b_dbiterr_UNCONNECTED),
        .axi_b_injectdbiterr(1'b0),
        .axi_b_injectsbiterr(1'b0),
        .axi_b_overflow(NLW_U0_axi_b_overflow_UNCONNECTED),
        .axi_b_prog_empty(NLW_U0_axi_b_prog_empty_UNCONNECTED),
        .axi_b_prog_empty_thresh({1'b0,1'b0,1'b0,1'b0}),
        .axi_b_prog_full(NLW_U0_axi_b_prog_full_UNCONNECTED),
        .axi_b_prog_full_thresh({1'b0,1'b0,1'b0,1'b0}),
        .axi_b_rd_data_count(NLW_U0_axi_b_rd_data_count_UNCONNECTED[4:0]),
        .axi_b_sbiterr(NLW_U0_axi_b_sbiterr_UNCONNECTED),
        .axi_b_underflow(NLW_U0_axi_b_underflow_UNCONNECTED),
        .axi_b_wr_data_count(NLW_U0_axi_b_wr_data_count_UNCONNECTED[4:0]),
        .axi_r_data_count(NLW_U0_axi_r_data_count_UNCONNECTED[10:0]),
        .axi_r_dbiterr(NLW_U0_axi_r_dbiterr_UNCONNECTED),
        .axi_r_injectdbiterr(1'b0),
        .axi_r_injectsbiterr(1'b0),
        .axi_r_overflow(NLW_U0_axi_r_overflow_UNCONNECTED),
        .axi_r_prog_empty(NLW_U0_axi_r_prog_empty_UNCONNECTED),
        .axi_r_prog_empty_thresh({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .axi_r_prog_full(NLW_U0_axi_r_prog_full_UNCONNECTED),
        .axi_r_prog_full_thresh({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .axi_r_rd_data_count(NLW_U0_axi_r_rd_data_count_UNCONNECTED[10:0]),
        .axi_r_sbiterr(NLW_U0_axi_r_sbiterr_UNCONNECTED),
        .axi_r_underflow(NLW_U0_axi_r_underflow_UNCONNECTED),
        .axi_r_wr_data_count(NLW_U0_axi_r_wr_data_count_UNCONNECTED[10:0]),
        .axi_w_data_count(NLW_U0_axi_w_data_count_UNCONNECTED[10:0]),
        .axi_w_dbiterr(NLW_U0_axi_w_dbiterr_UNCONNECTED),
        .axi_w_injectdbiterr(1'b0),
        .axi_w_injectsbiterr(1'b0),
        .axi_w_overflow(NLW_U0_axi_w_overflow_UNCONNECTED),
        .axi_w_prog_empty(NLW_U0_axi_w_prog_empty_UNCONNECTED),
        .axi_w_prog_empty_thresh({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .axi_w_prog_full(NLW_U0_axi_w_prog_full_UNCONNECTED),
        .axi_w_prog_full_thresh({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .axi_w_rd_data_count(NLW_U0_axi_w_rd_data_count_UNCONNECTED[10:0]),
        .axi_w_sbiterr(NLW_U0_axi_w_sbiterr_UNCONNECTED),
        .axi_w_underflow(NLW_U0_axi_w_underflow_UNCONNECTED),
        .axi_w_wr_data_count(NLW_U0_axi_w_wr_data_count_UNCONNECTED[10:0]),
        .axis_data_count(NLW_U0_axis_data_count_UNCONNECTED[10:0]),
        .axis_dbiterr(NLW_U0_axis_dbiterr_UNCONNECTED),
        .axis_injectdbiterr(1'b0),
        .axis_injectsbiterr(1'b0),
        .axis_overflow(NLW_U0_axis_overflow_UNCONNECTED),
        .axis_prog_empty(NLW_U0_axis_prog_empty_UNCONNECTED),
        .axis_prog_empty_thresh({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .axis_prog_full(NLW_U0_axis_prog_full_UNCONNECTED),
        .axis_prog_full_thresh({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .axis_rd_data_count(NLW_U0_axis_rd_data_count_UNCONNECTED[10:0]),
        .axis_sbiterr(NLW_U0_axis_sbiterr_UNCONNECTED),
        .axis_underflow(NLW_U0_axis_underflow_UNCONNECTED),
        .axis_wr_data_count(NLW_U0_axis_wr_data_count_UNCONNECTED[10:0]),
        .backup(1'b0),
        .backup_marker(1'b0),
        .clk(1'b0),
        .data_count(NLW_U0_data_count_UNCONNECTED[11:0]),
        .dbiterr(NLW_U0_dbiterr_UNCONNECTED),
        .din({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .dout(NLW_U0_dout_UNCONNECTED[31:0]),
        .empty(NLW_U0_empty_UNCONNECTED),
        .full(NLW_U0_full_UNCONNECTED),
        .injectdbiterr(1'b0),
        .injectsbiterr(1'b0),
        .int_clk(1'b0),
        .m_aclk(1'b0),
        .m_aclk_en(1'b0),
        .m_axi_araddr(NLW_U0_m_axi_araddr_UNCONNECTED[31:0]),
        .m_axi_arburst(NLW_U0_m_axi_arburst_UNCONNECTED[1:0]),
        .m_axi_arcache(NLW_U0_m_axi_arcache_UNCONNECTED[3:0]),
        .m_axi_arid(NLW_U0_m_axi_arid_UNCONNECTED[0]),
        .m_axi_arlen(NLW_U0_m_axi_arlen_UNCONNECTED[7:0]),
        .m_axi_arlock(NLW_U0_m_axi_arlock_UNCONNECTED[0]),
        .m_axi_arprot(NLW_U0_m_axi_arprot_UNCONNECTED[2:0]),
        .m_axi_arqos(NLW_U0_m_axi_arqos_UNCONNECTED[3:0]),
        .m_axi_arready(1'b0),
        .m_axi_arregion(NLW_U0_m_axi_arregion_UNCONNECTED[3:0]),
        .m_axi_arsize(NLW_U0_m_axi_arsize_UNCONNECTED[2:0]),
        .m_axi_aruser(NLW_U0_m_axi_aruser_UNCONNECTED[0]),
        .m_axi_arvalid(NLW_U0_m_axi_arvalid_UNCONNECTED),
        .m_axi_awaddr(NLW_U0_m_axi_awaddr_UNCONNECTED[31:0]),
        .m_axi_awburst(NLW_U0_m_axi_awburst_UNCONNECTED[1:0]),
        .m_axi_awcache(NLW_U0_m_axi_awcache_UNCONNECTED[3:0]),
        .m_axi_awid(NLW_U0_m_axi_awid_UNCONNECTED[0]),
        .m_axi_awlen(NLW_U0_m_axi_awlen_UNCONNECTED[7:0]),
        .m_axi_awlock(NLW_U0_m_axi_awlock_UNCONNECTED[0]),
        .m_axi_awprot(NLW_U0_m_axi_awprot_UNCONNECTED[2:0]),
        .m_axi_awqos(NLW_U0_m_axi_awqos_UNCONNECTED[3:0]),
        .m_axi_awready(1'b0),
        .m_axi_awregion(NLW_U0_m_axi_awregion_UNCONNECTED[3:0]),
        .m_axi_awsize(NLW_U0_m_axi_awsize_UNCONNECTED[2:0]),
        .m_axi_awuser(NLW_U0_m_axi_awuser_UNCONNECTED[0]),
        .m_axi_awvalid(NLW_U0_m_axi_awvalid_UNCONNECTED),
        .m_axi_bid(1'b0),
        .m_axi_bready(NLW_U0_m_axi_bready_UNCONNECTED),
        .m_axi_bresp({1'b0,1'b0}),
        .m_axi_buser(1'b0),
        .m_axi_bvalid(1'b0),
        .m_axi_rdata({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .m_axi_rid(1'b0),
        .m_axi_rlast(1'b0),
        .m_axi_rready(NLW_U0_m_axi_rready_UNCONNECTED),
        .m_axi_rresp({1'b0,1'b0}),
        .m_axi_ruser(1'b0),
        .m_axi_rvalid(1'b0),
        .m_axi_wdata(NLW_U0_m_axi_wdata_UNCONNECTED[63:0]),
        .m_axi_wid(NLW_U0_m_axi_wid_UNCONNECTED[0]),
        .m_axi_wlast(NLW_U0_m_axi_wlast_UNCONNECTED),
        .m_axi_wready(1'b0),
        .m_axi_wstrb(NLW_U0_m_axi_wstrb_UNCONNECTED[7:0]),
        .m_axi_wuser(NLW_U0_m_axi_wuser_UNCONNECTED[0]),
        .m_axi_wvalid(NLW_U0_m_axi_wvalid_UNCONNECTED),
        .m_axis_tdata(NLW_U0_m_axis_tdata_UNCONNECTED[7:0]),
        .m_axis_tdest(NLW_U0_m_axis_tdest_UNCONNECTED[0]),
        .m_axis_tid(NLW_U0_m_axis_tid_UNCONNECTED[0]),
        .m_axis_tkeep(NLW_U0_m_axis_tkeep_UNCONNECTED[0]),
        .m_axis_tlast(NLW_U0_m_axis_tlast_UNCONNECTED),
        .m_axis_tready(1'b0),
        .m_axis_tstrb(NLW_U0_m_axis_tstrb_UNCONNECTED[0]),
        .m_axis_tuser(NLW_U0_m_axis_tuser_UNCONNECTED[3:0]),
        .m_axis_tvalid(NLW_U0_m_axis_tvalid_UNCONNECTED),
        .overflow(NLW_U0_overflow_UNCONNECTED),
        .prog_empty(NLW_U0_prog_empty_UNCONNECTED),
        .prog_empty_thresh({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .prog_empty_thresh_assert({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .prog_empty_thresh_negate({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .prog_full(prog_full),
        .prog_full_thresh({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .prog_full_thresh_assert({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .prog_full_thresh_negate({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .rd_clk(rd_clk),
        .rd_data_count(NLW_U0_rd_data_count_UNCONNECTED[12:0]),
        .rd_en(1'b0),
        .rd_rst(1'b0),
        .rd_rst_busy(NLW_U0_rd_rst_busy_UNCONNECTED),
        .rst(rst),
        .s_aclk(1'b0),
        .s_aclk_en(1'b0),
        .s_aresetn(1'b0),
        .s_axi_araddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arburst({1'b0,1'b0}),
        .s_axi_arcache({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arid(1'b0),
        .s_axi_arlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arlock(1'b0),
        .s_axi_arprot({1'b0,1'b0,1'b0}),
        .s_axi_arqos({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arready(NLW_U0_s_axi_arready_UNCONNECTED),
        .s_axi_arregion({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arsize({1'b0,1'b0,1'b0}),
        .s_axi_aruser(1'b0),
        .s_axi_arvalid(1'b0),
        .s_axi_awaddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awburst({1'b0,1'b0}),
        .s_axi_awcache({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awid(1'b0),
        .s_axi_awlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awlock(1'b0),
        .s_axi_awprot({1'b0,1'b0,1'b0}),
        .s_axi_awqos({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awready(NLW_U0_s_axi_awready_UNCONNECTED),
        .s_axi_awregion({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awsize({1'b0,1'b0,1'b0}),
        .s_axi_awuser(1'b0),
        .s_axi_awvalid(1'b0),
        .s_axi_bid(NLW_U0_s_axi_bid_UNCONNECTED[0]),
        .s_axi_bready(1'b0),
        .s_axi_bresp(NLW_U0_s_axi_bresp_UNCONNECTED[1:0]),
        .s_axi_buser(NLW_U0_s_axi_buser_UNCONNECTED[0]),
        .s_axi_bvalid(NLW_U0_s_axi_bvalid_UNCONNECTED),
        .s_axi_rdata(NLW_U0_s_axi_rdata_UNCONNECTED[63:0]),
        .s_axi_rid(NLW_U0_s_axi_rid_UNCONNECTED[0]),
        .s_axi_rlast(NLW_U0_s_axi_rlast_UNCONNECTED),
        .s_axi_rready(1'b0),
        .s_axi_rresp(NLW_U0_s_axi_rresp_UNCONNECTED[1:0]),
        .s_axi_ruser(NLW_U0_s_axi_ruser_UNCONNECTED[0]),
        .s_axi_rvalid(NLW_U0_s_axi_rvalid_UNCONNECTED),
        .s_axi_wdata({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_wid(1'b0),
        .s_axi_wlast(1'b0),
        .s_axi_wready(NLW_U0_s_axi_wready_UNCONNECTED),
        .s_axi_wstrb({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_wuser(1'b0),
        .s_axi_wvalid(1'b0),
        .s_axis_tdata({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axis_tdest(1'b0),
        .s_axis_tid(1'b0),
        .s_axis_tkeep(1'b0),
        .s_axis_tlast(1'b0),
        .s_axis_tready(NLW_U0_s_axis_tready_UNCONNECTED),
        .s_axis_tstrb(1'b0),
        .s_axis_tuser({1'b0,1'b0,1'b0,1'b0}),
        .s_axis_tvalid(1'b0),
        .sbiterr(NLW_U0_sbiterr_UNCONNECTED),
        .sleep(1'b0),
        .srst(1'b0),
        .underflow(NLW_U0_underflow_UNCONNECTED),
        .valid(NLW_U0_valid_UNCONNECTED),
        .wr_ack(NLW_U0_wr_ack_UNCONNECTED),
        .wr_clk(wr_clk),
        .wr_data_count(NLW_U0_wr_data_count_UNCONNECTED[11:0]),
        .wr_en(wr_en),
        .wr_rst(1'b0),
        .wr_rst_busy(NLW_U0_wr_rst_busy_UNCONNECTED));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_vga_controller
   (M_AXI_ARADDR,
    M_AXI_ARVALID,
    M_AXI_RREADY,
    switch_buffer_ack_reg_reg_0,
    M_AXI_ARREADY,
    fifo_rst,
    clk,
    pixel_clk,
    rstn,
    M_AXI_RVALID,
    rfifo_count,
    switch_buffer);
  output [26:0]M_AXI_ARADDR;
  output M_AXI_ARVALID;
  output M_AXI_RREADY;
  output switch_buffer_ack_reg_reg_0;
  input M_AXI_ARREADY;
  input fifo_rst;
  input clk;
  input pixel_clk;
  input rstn;
  input M_AXI_RVALID;
  input [7:0]rfifo_count;
  input switch_buffer;

  wire ARVALID_reg;
  wire ARVALID_reg_i_1_n_0;
  wire \FSM_sequential_state[0]_i_1_n_0 ;
  wire \FSM_sequential_state[1]_i_1_n_0 ;
  wire \FSM_sequential_state[2]_i_1_n_0 ;
  wire \FSM_sequential_state[2]_i_2_n_0 ;
  wire \FSM_sequential_state[2]_i_3_n_0 ;
  wire \FSM_sequential_state[2]_i_4_n_0 ;
  wire \FSM_sequential_state[2]_i_5_n_0 ;
  wire \FSM_sequential_state[2]_i_6_n_0 ;
  wire \FSM_sequential_state[2]_i_7_n_0 ;
  wire \FSM_sequential_state[2]_i_8_n_0 ;
  wire [26:0]M_AXI_ARADDR;
  wire M_AXI_ARREADY;
  wire M_AXI_ARVALID;
  wire M_AXI_RREADY;
  wire M_AXI_RVALID;
  wire clk;
  wire [24:0]current_base_addr;
  wire \current_base_addr[24]_i_1_n_0 ;
  wire [24:0]current_max_addr;
  wire [24:0]data;
  wire fifo_rst;
  wire flush_arvalid;
  wire flush_arvalid_i_1_n_0;
  wire flush_done;
  wire flush_done_i_1_n_0;
  wire flush_rready;
  wire flush_rready_i_1_n_0;
  wire [24:0]old_base_addr;
  wire old_base_addr_0;
  wire [24:0]old_max_addr;
  wire pixel_clk;
  wire prog_full;
  wire rd_addr_reg1_carry__0_i_1_n_0;
  wire rd_addr_reg1_carry__0_i_2_n_0;
  wire rd_addr_reg1_carry__0_i_3_n_0;
  wire rd_addr_reg1_carry__0_i_4_n_0;
  wire rd_addr_reg1_carry__0_i_5_n_0;
  wire rd_addr_reg1_carry__0_i_6_n_0;
  wire rd_addr_reg1_carry__0_i_7_n_0;
  wire rd_addr_reg1_carry__0_i_8_n_0;
  wire rd_addr_reg1_carry__0_n_0;
  wire rd_addr_reg1_carry__0_n_1;
  wire rd_addr_reg1_carry__0_n_2;
  wire rd_addr_reg1_carry__0_n_3;
  wire rd_addr_reg1_carry__1_i_1_n_0;
  wire rd_addr_reg1_carry__1_i_2_n_0;
  wire rd_addr_reg1_carry__1_i_3_n_0;
  wire rd_addr_reg1_carry__1_i_4_n_0;
  wire rd_addr_reg1_carry__1_i_5_n_0;
  wire rd_addr_reg1_carry__1_i_6_n_0;
  wire rd_addr_reg1_carry__1_i_7_n_0;
  wire rd_addr_reg1_carry__1_n_0;
  wire rd_addr_reg1_carry__1_n_1;
  wire rd_addr_reg1_carry__1_n_2;
  wire rd_addr_reg1_carry__1_n_3;
  wire rd_addr_reg1_carry__2_i_1_n_0;
  wire rd_addr_reg1_carry__2_i_2_n_0;
  wire rd_addr_reg1_carry__2_i_3_n_0;
  wire rd_addr_reg1_carry__2_i_4_n_0;
  wire rd_addr_reg1_carry__2_i_5_n_0;
  wire rd_addr_reg1_carry__2_n_0;
  wire rd_addr_reg1_carry__2_n_1;
  wire rd_addr_reg1_carry__2_n_2;
  wire rd_addr_reg1_carry__2_n_3;
  wire rd_addr_reg1_carry_i_1_n_0;
  wire rd_addr_reg1_carry_i_2_n_0;
  wire rd_addr_reg1_carry_i_3_n_0;
  wire rd_addr_reg1_carry_i_4_n_0;
  wire rd_addr_reg1_carry_n_0;
  wire rd_addr_reg1_carry_n_1;
  wire rd_addr_reg1_carry_n_2;
  wire rd_addr_reg1_carry_n_3;
  wire \rd_addr_reg[0]_i_1_n_0 ;
  wire \rd_addr_reg[13]_i_2_n_0 ;
  wire \rd_addr_reg[13]_i_3_n_0 ;
  wire \rd_addr_reg[13]_i_4_n_0 ;
  wire \rd_addr_reg[13]_i_5_n_0 ;
  wire \rd_addr_reg[17]_i_2_n_0 ;
  wire \rd_addr_reg[17]_i_3_n_0 ;
  wire \rd_addr_reg[17]_i_4_n_0 ;
  wire \rd_addr_reg[17]_i_5_n_0 ;
  wire \rd_addr_reg[21]_i_2_n_0 ;
  wire \rd_addr_reg[21]_i_3_n_0 ;
  wire \rd_addr_reg[21]_i_4_n_0 ;
  wire \rd_addr_reg[21]_i_5_n_0 ;
  wire \rd_addr_reg[25]_i_2_n_0 ;
  wire \rd_addr_reg[25]_i_3_n_0 ;
  wire \rd_addr_reg[25]_i_4_n_0 ;
  wire \rd_addr_reg[25]_i_5_n_0 ;
  wire \rd_addr_reg[29]_i_2_n_0 ;
  wire \rd_addr_reg[29]_i_3_n_0 ;
  wire \rd_addr_reg[29]_i_4_n_0 ;
  wire \rd_addr_reg[29]_i_5_n_0 ;
  wire \rd_addr_reg[31]_i_1_n_0 ;
  wire \rd_addr_reg[31]_i_3_n_0 ;
  wire \rd_addr_reg[31]_i_4_n_0 ;
  wire \rd_addr_reg[9]_i_2_n_0 ;
  wire \rd_addr_reg[9]_i_3_n_0 ;
  wire \rd_addr_reg[9]_i_4_n_0 ;
  wire \rd_addr_reg[9]_i_5_n_0 ;
  wire \rd_addr_reg_reg[13]_i_1_n_0 ;
  wire \rd_addr_reg_reg[13]_i_1_n_1 ;
  wire \rd_addr_reg_reg[13]_i_1_n_2 ;
  wire \rd_addr_reg_reg[13]_i_1_n_3 ;
  wire \rd_addr_reg_reg[13]_i_1_n_4 ;
  wire \rd_addr_reg_reg[13]_i_1_n_5 ;
  wire \rd_addr_reg_reg[13]_i_1_n_6 ;
  wire \rd_addr_reg_reg[13]_i_1_n_7 ;
  wire \rd_addr_reg_reg[17]_i_1_n_0 ;
  wire \rd_addr_reg_reg[17]_i_1_n_1 ;
  wire \rd_addr_reg_reg[17]_i_1_n_2 ;
  wire \rd_addr_reg_reg[17]_i_1_n_3 ;
  wire \rd_addr_reg_reg[17]_i_1_n_4 ;
  wire \rd_addr_reg_reg[17]_i_1_n_5 ;
  wire \rd_addr_reg_reg[17]_i_1_n_6 ;
  wire \rd_addr_reg_reg[17]_i_1_n_7 ;
  wire \rd_addr_reg_reg[21]_i_1_n_0 ;
  wire \rd_addr_reg_reg[21]_i_1_n_1 ;
  wire \rd_addr_reg_reg[21]_i_1_n_2 ;
  wire \rd_addr_reg_reg[21]_i_1_n_3 ;
  wire \rd_addr_reg_reg[21]_i_1_n_4 ;
  wire \rd_addr_reg_reg[21]_i_1_n_5 ;
  wire \rd_addr_reg_reg[21]_i_1_n_6 ;
  wire \rd_addr_reg_reg[21]_i_1_n_7 ;
  wire \rd_addr_reg_reg[25]_i_1_n_0 ;
  wire \rd_addr_reg_reg[25]_i_1_n_1 ;
  wire \rd_addr_reg_reg[25]_i_1_n_2 ;
  wire \rd_addr_reg_reg[25]_i_1_n_3 ;
  wire \rd_addr_reg_reg[25]_i_1_n_4 ;
  wire \rd_addr_reg_reg[25]_i_1_n_5 ;
  wire \rd_addr_reg_reg[25]_i_1_n_6 ;
  wire \rd_addr_reg_reg[25]_i_1_n_7 ;
  wire \rd_addr_reg_reg[29]_i_1_n_0 ;
  wire \rd_addr_reg_reg[29]_i_1_n_1 ;
  wire \rd_addr_reg_reg[29]_i_1_n_2 ;
  wire \rd_addr_reg_reg[29]_i_1_n_3 ;
  wire \rd_addr_reg_reg[29]_i_1_n_4 ;
  wire \rd_addr_reg_reg[29]_i_1_n_5 ;
  wire \rd_addr_reg_reg[29]_i_1_n_6 ;
  wire \rd_addr_reg_reg[29]_i_1_n_7 ;
  wire \rd_addr_reg_reg[31]_i_2_n_3 ;
  wire \rd_addr_reg_reg[31]_i_2_n_6 ;
  wire \rd_addr_reg_reg[31]_i_2_n_7 ;
  wire \rd_addr_reg_reg[9]_i_1_n_0 ;
  wire \rd_addr_reg_reg[9]_i_1_n_1 ;
  wire \rd_addr_reg_reg[9]_i_1_n_2 ;
  wire \rd_addr_reg_reg[9]_i_1_n_3 ;
  wire \rd_addr_reg_reg[9]_i_1_n_4 ;
  wire \rd_addr_reg_reg[9]_i_1_n_5 ;
  wire \rd_addr_reg_reg[9]_i_1_n_6 ;
  wire \rd_addr_reg_reg[9]_i_1_n_7 ;
  wire [7:0]rfifo_count;
  wire rready;
  wire rready_i_1_n_0;
  wire rstn;
  wire [2:0]state;
  wire switch_buffer;
  wire switch_buffer_ack_reg_i_1_n_0;
  wire switch_buffer_ack_reg_reg_0;
  wire switch_buffer_reg1;
  wire switch_buffer_reg1_i_1_n_0;
  wire switch_buffer_reg2;
  wire switch_buffer_reg2_i_1_n_0;
  wire switch_buffer_reg_out;
  wire switch_buffer_reg_out_i_1_n_0;
  wire wr_en;
  wire wr_en_reg_i_1_n_0;
  wire NLW_fifo_almost_empty_UNCONNECTED;
  wire NLW_fifo_almost_full_UNCONNECTED;
  wire NLW_fifo_empty_UNCONNECTED;
  wire NLW_fifo_full_UNCONNECTED;
  wire NLW_fifo_overflow_UNCONNECTED;
  wire NLW_fifo_underflow_UNCONNECTED;
  wire [31:0]NLW_fifo_dout_UNCONNECTED;
  wire [3:0]NLW_rd_addr_reg1_carry_O_UNCONNECTED;
  wire [3:0]NLW_rd_addr_reg1_carry__0_O_UNCONNECTED;
  wire [3:0]NLW_rd_addr_reg1_carry__1_O_UNCONNECTED;
  wire [3:0]NLW_rd_addr_reg1_carry__2_O_UNCONNECTED;
  wire [3:1]\NLW_rd_addr_reg_reg[31]_i_2_CO_UNCONNECTED ;
  wire [3:2]\NLW_rd_addr_reg_reg[31]_i_2_O_UNCONNECTED ;

  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT2 #(
    .INIT(4'h8)) 
    ARVALID_reg_i_1
       (.I0(flush_done),
        .I1(rstn),
        .O(ARVALID_reg_i_1_n_0));
  FDRE ARVALID_reg_reg
       (.C(clk),
        .CE(1'b1),
        .D(ARVALID_reg_i_1_n_0),
        .Q(ARVALID_reg),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT4 #(
    .INIT(16'h2600)) 
    \FSM_sequential_state[0]_i_1 
       (.I0(state[0]),
        .I1(\FSM_sequential_state[2]_i_2_n_0 ),
        .I2(state[2]),
        .I3(rstn),
        .O(\FSM_sequential_state[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT5 #(
    .INIT(32'h262A0000)) 
    \FSM_sequential_state[1]_i_1 
       (.I0(state[1]),
        .I1(\FSM_sequential_state[2]_i_2_n_0 ),
        .I2(state[2]),
        .I3(state[0]),
        .I4(rstn),
        .O(\FSM_sequential_state[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT5 #(
    .INIT(32'h622A0000)) 
    \FSM_sequential_state[2]_i_1 
       (.I0(state[2]),
        .I1(\FSM_sequential_state[2]_i_2_n_0 ),
        .I2(state[1]),
        .I3(state[0]),
        .I4(rstn),
        .O(\FSM_sequential_state[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFEABAA)) 
    \FSM_sequential_state[2]_i_2 
       (.I0(\FSM_sequential_state[2]_i_3_n_0 ),
        .I1(\FSM_sequential_state[2]_i_4_n_0 ),
        .I2(\FSM_sequential_state[2]_i_5_n_0 ),
        .I3(\FSM_sequential_state[2]_i_6_n_0 ),
        .I4(\FSM_sequential_state[2]_i_7_n_0 ),
        .I5(\FSM_sequential_state[2]_i_8_n_0 ),
        .O(\FSM_sequential_state[2]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT3 #(
    .INIT(8'h04)) 
    \FSM_sequential_state[2]_i_3 
       (.I0(state[1]),
        .I1(M_AXI_ARREADY),
        .I2(state[2]),
        .O(\FSM_sequential_state[2]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \FSM_sequential_state[2]_i_4 
       (.I0(rfifo_count[1]),
        .I1(rfifo_count[0]),
        .I2(rfifo_count[3]),
        .I3(rfifo_count[2]),
        .O(\FSM_sequential_state[2]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \FSM_sequential_state[2]_i_5 
       (.I0(rfifo_count[5]),
        .I1(rfifo_count[4]),
        .I2(rfifo_count[7]),
        .I3(rfifo_count[6]),
        .O(\FSM_sequential_state[2]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT4 #(
    .INIT(16'h1000)) 
    \FSM_sequential_state[2]_i_6 
       (.I0(M_AXI_RVALID),
        .I1(state[2]),
        .I2(state[1]),
        .I3(state[0]),
        .O(\FSM_sequential_state[2]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'h07)) 
    \FSM_sequential_state[2]_i_7 
       (.I0(state[1]),
        .I1(state[0]),
        .I2(state[2]),
        .O(\FSM_sequential_state[2]_i_7_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \FSM_sequential_state[2]_i_8 
       (.I0(state[0]),
        .I1(state[1]),
        .O(\FSM_sequential_state[2]_i_8_n_0 ));
  (* FSM_ENCODED_STATES = "st1_rst:000,st2_sendreq:001,st3_obtain_datacount:010,st4_rvalid:011,st5_done:100," *) 
  FDRE \FSM_sequential_state_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\FSM_sequential_state[0]_i_1_n_0 ),
        .Q(state[0]),
        .R(1'b0));
  (* FSM_ENCODED_STATES = "st1_rst:000,st2_sendreq:001,st3_obtain_datacount:010,st4_rvalid:011,st5_done:100," *) 
  FDRE \FSM_sequential_state_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\FSM_sequential_state[1]_i_1_n_0 ),
        .Q(state[1]),
        .R(1'b0));
  (* FSM_ENCODED_STATES = "st1_rst:000,st2_sendreq:001,st3_obtain_datacount:010,st4_rvalid:011,st5_done:100," *) 
  FDRE \FSM_sequential_state_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(\FSM_sequential_state[2]_i_1_n_0 ),
        .Q(state[2]),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    M_AXI_ARVALID_INST_0
       (.I0(ARVALID_reg),
        .I1(flush_done),
        .I2(flush_arvalid),
        .O(M_AXI_ARVALID));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    M_AXI_RREADY_INST_0
       (.I0(rready),
        .I1(flush_done),
        .I2(flush_rready),
        .O(M_AXI_RREADY));
  LUT4 #(
    .INIT(16'hBA8A)) 
    \current_base_addr[0]_i_1 
       (.I0(current_base_addr[0]),
        .I1(switch_buffer_ack_reg_reg_0),
        .I2(switch_buffer_reg2),
        .I3(old_base_addr[0]),
        .O(data[0]));
  LUT4 #(
    .INIT(16'hBA8A)) 
    \current_base_addr[12]_i_1 
       (.I0(current_base_addr[12]),
        .I1(switch_buffer_ack_reg_reg_0),
        .I2(switch_buffer_reg2),
        .I3(old_base_addr[12]),
        .O(data[12]));
  LUT4 #(
    .INIT(16'hBA8A)) 
    \current_base_addr[15]_i_1 
       (.I0(current_base_addr[15]),
        .I1(switch_buffer_ack_reg_reg_0),
        .I2(switch_buffer_reg2),
        .I3(old_base_addr[15]),
        .O(data[15]));
  LUT4 #(
    .INIT(16'hBA8A)) 
    \current_base_addr[17]_i_1 
       (.I0(current_base_addr[17]),
        .I1(switch_buffer_ack_reg_reg_0),
        .I2(switch_buffer_reg2),
        .I3(old_base_addr[17]),
        .O(data[17]));
  LUT4 #(
    .INIT(16'hBA8A)) 
    \current_base_addr[18]_i_1 
       (.I0(current_base_addr[18]),
        .I1(switch_buffer_ack_reg_reg_0),
        .I2(switch_buffer_reg2),
        .I3(old_base_addr[18]),
        .O(data[18]));
  LUT4 #(
    .INIT(16'hBA8A)) 
    \current_base_addr[19]_i_1 
       (.I0(current_base_addr[19]),
        .I1(switch_buffer_ack_reg_reg_0),
        .I2(switch_buffer_reg2),
        .I3(old_base_addr[19]),
        .O(data[19]));
  LUT4 #(
    .INIT(16'hBA8A)) 
    \current_base_addr[20]_i_1 
       (.I0(current_base_addr[20]),
        .I1(switch_buffer_ack_reg_reg_0),
        .I2(switch_buffer_reg2),
        .I3(old_base_addr[20]),
        .O(data[20]));
  LUT4 #(
    .INIT(16'hBA8A)) 
    \current_base_addr[23]_i_1 
       (.I0(current_base_addr[23]),
        .I1(switch_buffer_ack_reg_reg_0),
        .I2(switch_buffer_reg2),
        .I3(old_base_addr[23]),
        .O(data[23]));
  LUT2 #(
    .INIT(4'h2)) 
    \current_base_addr[24]_i_1 
       (.I0(M_AXI_ARREADY),
        .I1(rd_addr_reg1_carry__2_n_0),
        .O(\current_base_addr[24]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hBA8A)) 
    \current_base_addr[24]_i_2 
       (.I0(current_base_addr[24]),
        .I1(switch_buffer_ack_reg_reg_0),
        .I2(switch_buffer_reg2),
        .I3(old_base_addr[24]),
        .O(data[24]));
  FDRE #(
    .INIT(1'b0)) 
    \current_base_addr_reg[0] 
       (.C(clk),
        .CE(\current_base_addr[24]_i_1_n_0 ),
        .D(data[0]),
        .Q(current_base_addr[0]),
        .R(\rd_addr_reg[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \current_base_addr_reg[12] 
       (.C(clk),
        .CE(\current_base_addr[24]_i_1_n_0 ),
        .D(data[12]),
        .Q(current_base_addr[12]),
        .R(\rd_addr_reg[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \current_base_addr_reg[15] 
       (.C(clk),
        .CE(\current_base_addr[24]_i_1_n_0 ),
        .D(data[15]),
        .Q(current_base_addr[15]),
        .R(\rd_addr_reg[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \current_base_addr_reg[17] 
       (.C(clk),
        .CE(\current_base_addr[24]_i_1_n_0 ),
        .D(data[17]),
        .Q(current_base_addr[17]),
        .R(\rd_addr_reg[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \current_base_addr_reg[18] 
       (.C(clk),
        .CE(\current_base_addr[24]_i_1_n_0 ),
        .D(data[18]),
        .Q(current_base_addr[18]),
        .R(\rd_addr_reg[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \current_base_addr_reg[19] 
       (.C(clk),
        .CE(\current_base_addr[24]_i_1_n_0 ),
        .D(data[19]),
        .Q(current_base_addr[19]),
        .R(\rd_addr_reg[31]_i_1_n_0 ));
  FDSE #(
    .INIT(1'b1)) 
    \current_base_addr_reg[20] 
       (.C(clk),
        .CE(\current_base_addr[24]_i_1_n_0 ),
        .D(data[20]),
        .Q(current_base_addr[20]),
        .S(\rd_addr_reg[31]_i_1_n_0 ));
  FDSE #(
    .INIT(1'b1)) 
    \current_base_addr_reg[23] 
       (.C(clk),
        .CE(\current_base_addr[24]_i_1_n_0 ),
        .D(data[23]),
        .Q(current_base_addr[23]),
        .S(\rd_addr_reg[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \current_base_addr_reg[24] 
       (.C(clk),
        .CE(\current_base_addr[24]_i_1_n_0 ),
        .D(data[24]),
        .Q(current_base_addr[24]),
        .R(\rd_addr_reg[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \current_max_addr_reg[0] 
       (.C(clk),
        .CE(old_base_addr_0),
        .D(old_max_addr[0]),
        .Q(current_max_addr[0]),
        .R(\rd_addr_reg[31]_i_1_n_0 ));
  FDSE #(
    .INIT(1'b1)) 
    \current_max_addr_reg[12] 
       (.C(clk),
        .CE(old_base_addr_0),
        .D(old_max_addr[12]),
        .Q(current_max_addr[12]),
        .S(\rd_addr_reg[31]_i_1_n_0 ));
  FDSE #(
    .INIT(1'b1)) 
    \current_max_addr_reg[13] 
       (.C(clk),
        .CE(old_base_addr_0),
        .D(old_max_addr[13]),
        .Q(current_max_addr[13]),
        .S(\rd_addr_reg[31]_i_1_n_0 ));
  FDSE #(
    .INIT(1'b1)) 
    \current_max_addr_reg[14] 
       (.C(clk),
        .CE(old_base_addr_0),
        .D(old_max_addr[14]),
        .Q(current_max_addr[14]),
        .S(\rd_addr_reg[31]_i_1_n_0 ));
  FDSE #(
    .INIT(1'b1)) 
    \current_max_addr_reg[16] 
       (.C(clk),
        .CE(old_base_addr_0),
        .D(old_max_addr[16]),
        .Q(current_max_addr[16]),
        .S(\rd_addr_reg[31]_i_1_n_0 ));
  FDSE #(
    .INIT(1'b1)) 
    \current_max_addr_reg[23] 
       (.C(clk),
        .CE(old_base_addr_0),
        .D(old_max_addr[23]),
        .Q(current_max_addr[23]),
        .S(\rd_addr_reg[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \current_max_addr_reg[24] 
       (.C(clk),
        .CE(old_base_addr_0),
        .D(old_max_addr[24]),
        .Q(current_max_addr[24]),
        .R(\rd_addr_reg[31]_i_1_n_0 ));
  (* CHECK_LICENSE_TYPE = "fifo_generator_0,fifo_generator_v13_2_5,{}" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* x_core_info = "fifo_generator_v13_2_5,Vivado 2020.2" *) 
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fifo_generator_0 fifo
       (.almost_empty(NLW_fifo_almost_empty_UNCONNECTED),
        .almost_full(NLW_fifo_almost_full_UNCONNECTED),
        .din({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .dout(NLW_fifo_dout_UNCONNECTED[31:0]),
        .empty(NLW_fifo_empty_UNCONNECTED),
        .full(NLW_fifo_full_UNCONNECTED),
        .overflow(NLW_fifo_overflow_UNCONNECTED),
        .prog_full(prog_full),
        .rd_clk(pixel_clk),
        .rd_en(1'b0),
        .rst(fifo_rst),
        .underflow(NLW_fifo_underflow_UNCONNECTED),
        .wr_clk(clk),
        .wr_en(wr_en));
  LUT5 #(
    .INIT(32'h10FF1000)) 
    flush_arvalid_i_1
       (.I0(state[2]),
        .I1(state[1]),
        .I2(state[0]),
        .I3(rstn),
        .I4(flush_arvalid),
        .O(flush_arvalid_i_1_n_0));
  FDRE flush_arvalid_reg
       (.C(clk),
        .CE(1'b1),
        .D(flush_arvalid_i_1_n_0),
        .Q(flush_arvalid),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT5 #(
    .INIT(32'h04FF0400)) 
    flush_done_i_1
       (.I0(state[1]),
        .I1(state[2]),
        .I2(state[0]),
        .I3(rstn),
        .I4(flush_done),
        .O(flush_done_i_1_n_0));
  FDRE #(
    .INIT(1'b1)) 
    flush_done_reg
       (.C(clk),
        .CE(1'b1),
        .D(flush_done_i_1_n_0),
        .Q(flush_done),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT5 #(
    .INIT(32'h08FF0800)) 
    flush_rready_i_1
       (.I0(state[1]),
        .I1(state[0]),
        .I2(state[2]),
        .I3(rstn),
        .I4(flush_rready),
        .O(flush_rready_i_1_n_0));
  FDRE flush_rready_reg
       (.C(clk),
        .CE(1'b1),
        .D(flush_rready_i_1_n_0),
        .Q(flush_rready),
        .R(1'b0));
  FDSE #(
    .INIT(1'b1)) 
    \old_base_addr_reg[0] 
       (.C(clk),
        .CE(old_base_addr_0),
        .D(current_base_addr[0]),
        .Q(old_base_addr[0]),
        .S(\rd_addr_reg[31]_i_1_n_0 ));
  FDSE #(
    .INIT(1'b1)) 
    \old_base_addr_reg[12] 
       (.C(clk),
        .CE(old_base_addr_0),
        .D(current_base_addr[12]),
        .Q(old_base_addr[12]),
        .S(\rd_addr_reg[31]_i_1_n_0 ));
  FDSE #(
    .INIT(1'b1)) 
    \old_base_addr_reg[15] 
       (.C(clk),
        .CE(old_base_addr_0),
        .D(current_base_addr[15]),
        .Q(old_base_addr[15]),
        .S(\rd_addr_reg[31]_i_1_n_0 ));
  FDSE #(
    .INIT(1'b1)) 
    \old_base_addr_reg[17] 
       (.C(clk),
        .CE(old_base_addr_0),
        .D(current_base_addr[17]),
        .Q(old_base_addr[17]),
        .S(\rd_addr_reg[31]_i_1_n_0 ));
  FDSE #(
    .INIT(1'b1)) 
    \old_base_addr_reg[18] 
       (.C(clk),
        .CE(old_base_addr_0),
        .D(current_base_addr[18]),
        .Q(old_base_addr[18]),
        .S(\rd_addr_reg[31]_i_1_n_0 ));
  FDSE #(
    .INIT(1'b1)) 
    \old_base_addr_reg[19] 
       (.C(clk),
        .CE(old_base_addr_0),
        .D(current_base_addr[19]),
        .Q(old_base_addr[19]),
        .S(\rd_addr_reg[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \old_base_addr_reg[20] 
       (.C(clk),
        .CE(old_base_addr_0),
        .D(current_base_addr[20]),
        .Q(old_base_addr[20]),
        .R(\rd_addr_reg[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \old_base_addr_reg[23] 
       (.C(clk),
        .CE(old_base_addr_0),
        .D(current_base_addr[23]),
        .Q(old_base_addr[23]),
        .R(\rd_addr_reg[31]_i_1_n_0 ));
  FDSE #(
    .INIT(1'b1)) 
    \old_base_addr_reg[24] 
       (.C(clk),
        .CE(old_base_addr_0),
        .D(current_base_addr[24]),
        .Q(old_base_addr[24]),
        .S(\rd_addr_reg[31]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h1000)) 
    \old_max_addr[24]_i_1 
       (.I0(rd_addr_reg1_carry__2_n_0),
        .I1(switch_buffer_ack_reg_reg_0),
        .I2(switch_buffer_reg2),
        .I3(M_AXI_ARREADY),
        .O(old_base_addr_0));
  FDSE #(
    .INIT(1'b1)) 
    \old_max_addr_reg[0] 
       (.C(clk),
        .CE(old_base_addr_0),
        .D(current_max_addr[0]),
        .Q(old_max_addr[0]),
        .S(\rd_addr_reg[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \old_max_addr_reg[12] 
       (.C(clk),
        .CE(old_base_addr_0),
        .D(current_max_addr[12]),
        .Q(old_max_addr[12]),
        .R(\rd_addr_reg[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \old_max_addr_reg[13] 
       (.C(clk),
        .CE(old_base_addr_0),
        .D(current_max_addr[13]),
        .Q(old_max_addr[13]),
        .R(\rd_addr_reg[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \old_max_addr_reg[14] 
       (.C(clk),
        .CE(old_base_addr_0),
        .D(current_max_addr[14]),
        .Q(old_max_addr[14]),
        .R(\rd_addr_reg[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \old_max_addr_reg[16] 
       (.C(clk),
        .CE(old_base_addr_0),
        .D(current_max_addr[16]),
        .Q(old_max_addr[16]),
        .R(\rd_addr_reg[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \old_max_addr_reg[23] 
       (.C(clk),
        .CE(old_base_addr_0),
        .D(current_max_addr[23]),
        .Q(old_max_addr[23]),
        .R(\rd_addr_reg[31]_i_1_n_0 ));
  FDSE #(
    .INIT(1'b1)) 
    \old_max_addr_reg[24] 
       (.C(clk),
        .CE(old_base_addr_0),
        .D(current_max_addr[24]),
        .Q(old_max_addr[24]),
        .S(\rd_addr_reg[31]_i_1_n_0 ));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 rd_addr_reg1_carry
       (.CI(1'b0),
        .CO({rd_addr_reg1_carry_n_0,rd_addr_reg1_carry_n_1,rd_addr_reg1_carry_n_2,rd_addr_reg1_carry_n_3}),
        .CYINIT(1'b0),
        .DI({rd_addr_reg1_carry_i_1_n_0,1'b0,1'b0,rd_addr_reg1_carry_i_2_n_0}),
        .O(NLW_rd_addr_reg1_carry_O_UNCONNECTED[3:0]),
        .S({rd_addr_reg1_carry_i_3_n_0,1'b1,1'b1,rd_addr_reg1_carry_i_4_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 rd_addr_reg1_carry__0
       (.CI(rd_addr_reg1_carry_n_0),
        .CO({rd_addr_reg1_carry__0_n_0,rd_addr_reg1_carry__0_n_1,rd_addr_reg1_carry__0_n_2,rd_addr_reg1_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({rd_addr_reg1_carry__0_i_1_n_0,rd_addr_reg1_carry__0_i_2_n_0,rd_addr_reg1_carry__0_i_3_n_0,rd_addr_reg1_carry__0_i_4_n_0}),
        .O(NLW_rd_addr_reg1_carry__0_O_UNCONNECTED[3:0]),
        .S({rd_addr_reg1_carry__0_i_5_n_0,rd_addr_reg1_carry__0_i_6_n_0,rd_addr_reg1_carry__0_i_7_n_0,rd_addr_reg1_carry__0_i_8_n_0}));
  LUT3 #(
    .INIT(8'h75)) 
    rd_addr_reg1_carry__0_i_1
       (.I0(M_AXI_ARADDR[10]),
        .I1(M_AXI_ARADDR[9]),
        .I2(current_max_addr[14]),
        .O(rd_addr_reg1_carry__0_i_1_n_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    rd_addr_reg1_carry__0_i_2
       (.I0(current_max_addr[13]),
        .I1(M_AXI_ARADDR[8]),
        .I2(current_max_addr[12]),
        .I3(M_AXI_ARADDR[7]),
        .O(rd_addr_reg1_carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'h7)) 
    rd_addr_reg1_carry__0_i_3
       (.I0(M_AXI_ARADDR[6]),
        .I1(M_AXI_ARADDR[5]),
        .O(rd_addr_reg1_carry__0_i_3_n_0));
  LUT2 #(
    .INIT(4'h7)) 
    rd_addr_reg1_carry__0_i_4
       (.I0(M_AXI_ARADDR[4]),
        .I1(M_AXI_ARADDR[3]),
        .O(rd_addr_reg1_carry__0_i_4_n_0));
  LUT3 #(
    .INIT(8'h82)) 
    rd_addr_reg1_carry__0_i_5
       (.I0(M_AXI_ARADDR[10]),
        .I1(current_max_addr[14]),
        .I2(M_AXI_ARADDR[9]),
        .O(rd_addr_reg1_carry__0_i_5_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    rd_addr_reg1_carry__0_i_6
       (.I0(current_max_addr[13]),
        .I1(M_AXI_ARADDR[8]),
        .I2(current_max_addr[12]),
        .I3(M_AXI_ARADDR[7]),
        .O(rd_addr_reg1_carry__0_i_6_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    rd_addr_reg1_carry__0_i_7
       (.I0(M_AXI_ARADDR[5]),
        .I1(M_AXI_ARADDR[6]),
        .O(rd_addr_reg1_carry__0_i_7_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    rd_addr_reg1_carry__0_i_8
       (.I0(M_AXI_ARADDR[3]),
        .I1(M_AXI_ARADDR[4]),
        .O(rd_addr_reg1_carry__0_i_8_n_0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 rd_addr_reg1_carry__1
       (.CI(rd_addr_reg1_carry__0_n_0),
        .CO({rd_addr_reg1_carry__1_n_0,rd_addr_reg1_carry__1_n_1,rd_addr_reg1_carry__1_n_2,rd_addr_reg1_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({rd_addr_reg1_carry__1_i_1_n_0,1'b0,rd_addr_reg1_carry__1_i_2_n_0,rd_addr_reg1_carry__1_i_3_n_0}),
        .O(NLW_rd_addr_reg1_carry__1_O_UNCONNECTED[3:0]),
        .S({rd_addr_reg1_carry__1_i_4_n_0,rd_addr_reg1_carry__1_i_5_n_0,rd_addr_reg1_carry__1_i_6_n_0,rd_addr_reg1_carry__1_i_7_n_0}));
  LUT2 #(
    .INIT(4'h2)) 
    rd_addr_reg1_carry__1_i_1
       (.I0(current_max_addr[23]),
        .I1(M_AXI_ARADDR[18]),
        .O(rd_addr_reg1_carry__1_i_1_n_0));
  LUT2 #(
    .INIT(4'h7)) 
    rd_addr_reg1_carry__1_i_2
       (.I0(M_AXI_ARADDR[14]),
        .I1(M_AXI_ARADDR[13]),
        .O(rd_addr_reg1_carry__1_i_2_n_0));
  LUT3 #(
    .INIT(8'h75)) 
    rd_addr_reg1_carry__1_i_3
       (.I0(M_AXI_ARADDR[12]),
        .I1(M_AXI_ARADDR[11]),
        .I2(current_max_addr[16]),
        .O(rd_addr_reg1_carry__1_i_3_n_0));
  LUT3 #(
    .INIT(8'h41)) 
    rd_addr_reg1_carry__1_i_4
       (.I0(M_AXI_ARADDR[17]),
        .I1(M_AXI_ARADDR[18]),
        .I2(current_max_addr[23]),
        .O(rd_addr_reg1_carry__1_i_4_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    rd_addr_reg1_carry__1_i_5
       (.I0(M_AXI_ARADDR[15]),
        .I1(M_AXI_ARADDR[16]),
        .O(rd_addr_reg1_carry__1_i_5_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    rd_addr_reg1_carry__1_i_6
       (.I0(M_AXI_ARADDR[13]),
        .I1(M_AXI_ARADDR[14]),
        .O(rd_addr_reg1_carry__1_i_6_n_0));
  LUT3 #(
    .INIT(8'h82)) 
    rd_addr_reg1_carry__1_i_7
       (.I0(M_AXI_ARADDR[12]),
        .I1(current_max_addr[16]),
        .I2(M_AXI_ARADDR[11]),
        .O(rd_addr_reg1_carry__1_i_7_n_0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 rd_addr_reg1_carry__2
       (.CI(rd_addr_reg1_carry__1_n_0),
        .CO({rd_addr_reg1_carry__2_n_0,rd_addr_reg1_carry__2_n_1,rd_addr_reg1_carry__2_n_2,rd_addr_reg1_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({M_AXI_ARADDR[26],1'b0,1'b0,rd_addr_reg1_carry__2_i_1_n_0}),
        .O(NLW_rd_addr_reg1_carry__2_O_UNCONNECTED[3:0]),
        .S({rd_addr_reg1_carry__2_i_2_n_0,rd_addr_reg1_carry__2_i_3_n_0,rd_addr_reg1_carry__2_i_4_n_0,rd_addr_reg1_carry__2_i_5_n_0}));
  LUT3 #(
    .INIT(8'h04)) 
    rd_addr_reg1_carry__2_i_1
       (.I0(M_AXI_ARADDR[19]),
        .I1(current_max_addr[24]),
        .I2(M_AXI_ARADDR[20]),
        .O(rd_addr_reg1_carry__2_i_1_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    rd_addr_reg1_carry__2_i_2
       (.I0(M_AXI_ARADDR[25]),
        .I1(M_AXI_ARADDR[26]),
        .O(rd_addr_reg1_carry__2_i_2_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    rd_addr_reg1_carry__2_i_3
       (.I0(M_AXI_ARADDR[23]),
        .I1(M_AXI_ARADDR[24]),
        .O(rd_addr_reg1_carry__2_i_3_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    rd_addr_reg1_carry__2_i_4
       (.I0(M_AXI_ARADDR[21]),
        .I1(M_AXI_ARADDR[22]),
        .O(rd_addr_reg1_carry__2_i_4_n_0));
  LUT3 #(
    .INIT(8'h41)) 
    rd_addr_reg1_carry__2_i_5
       (.I0(M_AXI_ARADDR[20]),
        .I1(current_max_addr[24]),
        .I2(M_AXI_ARADDR[19]),
        .O(rd_addr_reg1_carry__2_i_5_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    rd_addr_reg1_carry_i_1
       (.I0(M_AXI_ARADDR[2]),
        .O(rd_addr_reg1_carry_i_1_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    rd_addr_reg1_carry_i_2
       (.I0(current_max_addr[0]),
        .I1(M_AXI_ARADDR[0]),
        .O(rd_addr_reg1_carry_i_2_n_0));
  LUT2 #(
    .INIT(4'h4)) 
    rd_addr_reg1_carry_i_3
       (.I0(M_AXI_ARADDR[1]),
        .I1(M_AXI_ARADDR[2]),
        .O(rd_addr_reg1_carry_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    rd_addr_reg1_carry_i_4
       (.I0(M_AXI_ARADDR[0]),
        .I1(current_max_addr[0]),
        .O(rd_addr_reg1_carry_i_4_n_0));
  LUT6 #(
    .INIT(64'hFFFF0000F4B0F4B0)) 
    \rd_addr_reg[0]_i_1 
       (.I0(switch_buffer_ack_reg_reg_0),
        .I1(switch_buffer_reg2),
        .I2(current_base_addr[0]),
        .I3(old_base_addr[0]),
        .I4(M_AXI_ARADDR[0]),
        .I5(rd_addr_reg1_carry__2_n_0),
        .O(\rd_addr_reg[0]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \rd_addr_reg[13]_i_2 
       (.I0(rd_addr_reg1_carry__2_n_0),
        .I1(M_AXI_ARADDR[8]),
        .O(\rd_addr_reg[13]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFF0000F4B0F4B0)) 
    \rd_addr_reg[13]_i_3 
       (.I0(switch_buffer_ack_reg_reg_0),
        .I1(switch_buffer_reg2),
        .I2(current_base_addr[12]),
        .I3(old_base_addr[12]),
        .I4(M_AXI_ARADDR[7]),
        .I5(rd_addr_reg1_carry__2_n_0),
        .O(\rd_addr_reg[13]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \rd_addr_reg[13]_i_4 
       (.I0(rd_addr_reg1_carry__2_n_0),
        .I1(M_AXI_ARADDR[6]),
        .O(\rd_addr_reg[13]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \rd_addr_reg[13]_i_5 
       (.I0(rd_addr_reg1_carry__2_n_0),
        .I1(M_AXI_ARADDR[5]),
        .O(\rd_addr_reg[13]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hFFFF0000F4B0F4B0)) 
    \rd_addr_reg[17]_i_2 
       (.I0(switch_buffer_ack_reg_reg_0),
        .I1(switch_buffer_reg2),
        .I2(current_base_addr[17]),
        .I3(old_base_addr[17]),
        .I4(M_AXI_ARADDR[12]),
        .I5(rd_addr_reg1_carry__2_n_0),
        .O(\rd_addr_reg[17]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \rd_addr_reg[17]_i_3 
       (.I0(rd_addr_reg1_carry__2_n_0),
        .I1(M_AXI_ARADDR[11]),
        .O(\rd_addr_reg[17]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFFF0000F4B0F4B0)) 
    \rd_addr_reg[17]_i_4 
       (.I0(switch_buffer_ack_reg_reg_0),
        .I1(switch_buffer_reg2),
        .I2(current_base_addr[15]),
        .I3(old_base_addr[15]),
        .I4(M_AXI_ARADDR[10]),
        .I5(rd_addr_reg1_carry__2_n_0),
        .O(\rd_addr_reg[17]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \rd_addr_reg[17]_i_5 
       (.I0(rd_addr_reg1_carry__2_n_0),
        .I1(M_AXI_ARADDR[9]),
        .O(\rd_addr_reg[17]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \rd_addr_reg[21]_i_2 
       (.I0(rd_addr_reg1_carry__2_n_0),
        .I1(M_AXI_ARADDR[16]),
        .O(\rd_addr_reg[21]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFF0000F4B0F4B0)) 
    \rd_addr_reg[21]_i_3 
       (.I0(switch_buffer_ack_reg_reg_0),
        .I1(switch_buffer_reg2),
        .I2(current_base_addr[20]),
        .I3(old_base_addr[20]),
        .I4(M_AXI_ARADDR[15]),
        .I5(rd_addr_reg1_carry__2_n_0),
        .O(\rd_addr_reg[21]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFFF0000F4B0F4B0)) 
    \rd_addr_reg[21]_i_4 
       (.I0(switch_buffer_ack_reg_reg_0),
        .I1(switch_buffer_reg2),
        .I2(current_base_addr[19]),
        .I3(old_base_addr[19]),
        .I4(M_AXI_ARADDR[14]),
        .I5(rd_addr_reg1_carry__2_n_0),
        .O(\rd_addr_reg[21]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hFFFF0000F4B0F4B0)) 
    \rd_addr_reg[21]_i_5 
       (.I0(switch_buffer_ack_reg_reg_0),
        .I1(switch_buffer_reg2),
        .I2(current_base_addr[18]),
        .I3(old_base_addr[18]),
        .I4(M_AXI_ARADDR[13]),
        .I5(rd_addr_reg1_carry__2_n_0),
        .O(\rd_addr_reg[21]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \rd_addr_reg[25]_i_2 
       (.I0(rd_addr_reg1_carry__2_n_0),
        .I1(M_AXI_ARADDR[20]),
        .O(\rd_addr_reg[25]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFF0000F4B0F4B0)) 
    \rd_addr_reg[25]_i_3 
       (.I0(switch_buffer_ack_reg_reg_0),
        .I1(switch_buffer_reg2),
        .I2(current_base_addr[24]),
        .I3(old_base_addr[24]),
        .I4(M_AXI_ARADDR[19]),
        .I5(rd_addr_reg1_carry__2_n_0),
        .O(\rd_addr_reg[25]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFFF0000F4B0F4B0)) 
    \rd_addr_reg[25]_i_4 
       (.I0(switch_buffer_ack_reg_reg_0),
        .I1(switch_buffer_reg2),
        .I2(current_base_addr[23]),
        .I3(old_base_addr[23]),
        .I4(M_AXI_ARADDR[18]),
        .I5(rd_addr_reg1_carry__2_n_0),
        .O(\rd_addr_reg[25]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \rd_addr_reg[25]_i_5 
       (.I0(rd_addr_reg1_carry__2_n_0),
        .I1(M_AXI_ARADDR[17]),
        .O(\rd_addr_reg[25]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \rd_addr_reg[29]_i_2 
       (.I0(rd_addr_reg1_carry__2_n_0),
        .I1(M_AXI_ARADDR[24]),
        .O(\rd_addr_reg[29]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \rd_addr_reg[29]_i_3 
       (.I0(rd_addr_reg1_carry__2_n_0),
        .I1(M_AXI_ARADDR[23]),
        .O(\rd_addr_reg[29]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \rd_addr_reg[29]_i_4 
       (.I0(rd_addr_reg1_carry__2_n_0),
        .I1(M_AXI_ARADDR[22]),
        .O(\rd_addr_reg[29]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \rd_addr_reg[29]_i_5 
       (.I0(rd_addr_reg1_carry__2_n_0),
        .I1(M_AXI_ARADDR[21]),
        .O(\rd_addr_reg[29]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \rd_addr_reg[31]_i_1 
       (.I0(rstn),
        .I1(flush_done),
        .O(\rd_addr_reg[31]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \rd_addr_reg[31]_i_3 
       (.I0(rd_addr_reg1_carry__2_n_0),
        .I1(M_AXI_ARADDR[26]),
        .O(\rd_addr_reg[31]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \rd_addr_reg[31]_i_4 
       (.I0(rd_addr_reg1_carry__2_n_0),
        .I1(M_AXI_ARADDR[25]),
        .O(\rd_addr_reg[31]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \rd_addr_reg[9]_i_2 
       (.I0(rd_addr_reg1_carry__2_n_0),
        .I1(M_AXI_ARADDR[4]),
        .O(\rd_addr_reg[9]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \rd_addr_reg[9]_i_3 
       (.I0(rd_addr_reg1_carry__2_n_0),
        .I1(M_AXI_ARADDR[3]),
        .O(\rd_addr_reg[9]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h4)) 
    \rd_addr_reg[9]_i_4 
       (.I0(M_AXI_ARADDR[2]),
        .I1(rd_addr_reg1_carry__2_n_0),
        .O(\rd_addr_reg[9]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \rd_addr_reg[9]_i_5 
       (.I0(rd_addr_reg1_carry__2_n_0),
        .I1(M_AXI_ARADDR[1]),
        .O(\rd_addr_reg[9]_i_5_n_0 ));
  FDRE \rd_addr_reg_reg[0] 
       (.C(clk),
        .CE(M_AXI_ARREADY),
        .D(\rd_addr_reg[0]_i_1_n_0 ),
        .Q(M_AXI_ARADDR[0]),
        .R(\rd_addr_reg[31]_i_1_n_0 ));
  FDSE \rd_addr_reg_reg[10] 
       (.C(clk),
        .CE(M_AXI_ARREADY),
        .D(\rd_addr_reg_reg[13]_i_1_n_7 ),
        .Q(M_AXI_ARADDR[5]),
        .S(\rd_addr_reg[31]_i_1_n_0 ));
  FDSE \rd_addr_reg_reg[11] 
       (.C(clk),
        .CE(M_AXI_ARREADY),
        .D(\rd_addr_reg_reg[13]_i_1_n_6 ),
        .Q(M_AXI_ARADDR[6]),
        .S(\rd_addr_reg[31]_i_1_n_0 ));
  FDSE \rd_addr_reg_reg[12] 
       (.C(clk),
        .CE(M_AXI_ARREADY),
        .D(\rd_addr_reg_reg[13]_i_1_n_5 ),
        .Q(M_AXI_ARADDR[7]),
        .S(\rd_addr_reg[31]_i_1_n_0 ));
  FDSE \rd_addr_reg_reg[13] 
       (.C(clk),
        .CE(M_AXI_ARREADY),
        .D(\rd_addr_reg_reg[13]_i_1_n_4 ),
        .Q(M_AXI_ARADDR[8]),
        .S(\rd_addr_reg[31]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \rd_addr_reg_reg[13]_i_1 
       (.CI(\rd_addr_reg_reg[9]_i_1_n_0 ),
        .CO({\rd_addr_reg_reg[13]_i_1_n_0 ,\rd_addr_reg_reg[13]_i_1_n_1 ,\rd_addr_reg_reg[13]_i_1_n_2 ,\rd_addr_reg_reg[13]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\rd_addr_reg_reg[13]_i_1_n_4 ,\rd_addr_reg_reg[13]_i_1_n_5 ,\rd_addr_reg_reg[13]_i_1_n_6 ,\rd_addr_reg_reg[13]_i_1_n_7 }),
        .S({\rd_addr_reg[13]_i_2_n_0 ,\rd_addr_reg[13]_i_3_n_0 ,\rd_addr_reg[13]_i_4_n_0 ,\rd_addr_reg[13]_i_5_n_0 }));
  FDSE \rd_addr_reg_reg[14] 
       (.C(clk),
        .CE(M_AXI_ARREADY),
        .D(\rd_addr_reg_reg[17]_i_1_n_7 ),
        .Q(M_AXI_ARADDR[9]),
        .S(\rd_addr_reg[31]_i_1_n_0 ));
  FDSE \rd_addr_reg_reg[15] 
       (.C(clk),
        .CE(M_AXI_ARREADY),
        .D(\rd_addr_reg_reg[17]_i_1_n_6 ),
        .Q(M_AXI_ARADDR[10]),
        .S(\rd_addr_reg[31]_i_1_n_0 ));
  FDSE \rd_addr_reg_reg[16] 
       (.C(clk),
        .CE(M_AXI_ARREADY),
        .D(\rd_addr_reg_reg[17]_i_1_n_5 ),
        .Q(M_AXI_ARADDR[11]),
        .S(\rd_addr_reg[31]_i_1_n_0 ));
  FDSE \rd_addr_reg_reg[17] 
       (.C(clk),
        .CE(M_AXI_ARREADY),
        .D(\rd_addr_reg_reg[17]_i_1_n_4 ),
        .Q(M_AXI_ARADDR[12]),
        .S(\rd_addr_reg[31]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \rd_addr_reg_reg[17]_i_1 
       (.CI(\rd_addr_reg_reg[13]_i_1_n_0 ),
        .CO({\rd_addr_reg_reg[17]_i_1_n_0 ,\rd_addr_reg_reg[17]_i_1_n_1 ,\rd_addr_reg_reg[17]_i_1_n_2 ,\rd_addr_reg_reg[17]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\rd_addr_reg_reg[17]_i_1_n_4 ,\rd_addr_reg_reg[17]_i_1_n_5 ,\rd_addr_reg_reg[17]_i_1_n_6 ,\rd_addr_reg_reg[17]_i_1_n_7 }),
        .S({\rd_addr_reg[17]_i_2_n_0 ,\rd_addr_reg[17]_i_3_n_0 ,\rd_addr_reg[17]_i_4_n_0 ,\rd_addr_reg[17]_i_5_n_0 }));
  FDSE \rd_addr_reg_reg[18] 
       (.C(clk),
        .CE(M_AXI_ARREADY),
        .D(\rd_addr_reg_reg[21]_i_1_n_7 ),
        .Q(M_AXI_ARADDR[13]),
        .S(\rd_addr_reg[31]_i_1_n_0 ));
  FDSE \rd_addr_reg_reg[19] 
       (.C(clk),
        .CE(M_AXI_ARREADY),
        .D(\rd_addr_reg_reg[21]_i_1_n_6 ),
        .Q(M_AXI_ARADDR[14]),
        .S(\rd_addr_reg[31]_i_1_n_0 ));
  FDRE \rd_addr_reg_reg[20] 
       (.C(clk),
        .CE(M_AXI_ARREADY),
        .D(\rd_addr_reg_reg[21]_i_1_n_5 ),
        .Q(M_AXI_ARADDR[15]),
        .R(\rd_addr_reg[31]_i_1_n_0 ));
  FDRE \rd_addr_reg_reg[21] 
       (.C(clk),
        .CE(M_AXI_ARREADY),
        .D(\rd_addr_reg_reg[21]_i_1_n_4 ),
        .Q(M_AXI_ARADDR[16]),
        .R(\rd_addr_reg[31]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \rd_addr_reg_reg[21]_i_1 
       (.CI(\rd_addr_reg_reg[17]_i_1_n_0 ),
        .CO({\rd_addr_reg_reg[21]_i_1_n_0 ,\rd_addr_reg_reg[21]_i_1_n_1 ,\rd_addr_reg_reg[21]_i_1_n_2 ,\rd_addr_reg_reg[21]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\rd_addr_reg_reg[21]_i_1_n_4 ,\rd_addr_reg_reg[21]_i_1_n_5 ,\rd_addr_reg_reg[21]_i_1_n_6 ,\rd_addr_reg_reg[21]_i_1_n_7 }),
        .S({\rd_addr_reg[21]_i_2_n_0 ,\rd_addr_reg[21]_i_3_n_0 ,\rd_addr_reg[21]_i_4_n_0 ,\rd_addr_reg[21]_i_5_n_0 }));
  FDRE \rd_addr_reg_reg[22] 
       (.C(clk),
        .CE(M_AXI_ARREADY),
        .D(\rd_addr_reg_reg[25]_i_1_n_7 ),
        .Q(M_AXI_ARADDR[17]),
        .R(\rd_addr_reg[31]_i_1_n_0 ));
  FDSE \rd_addr_reg_reg[23] 
       (.C(clk),
        .CE(M_AXI_ARREADY),
        .D(\rd_addr_reg_reg[25]_i_1_n_6 ),
        .Q(M_AXI_ARADDR[18]),
        .S(\rd_addr_reg[31]_i_1_n_0 ));
  FDRE \rd_addr_reg_reg[24] 
       (.C(clk),
        .CE(M_AXI_ARREADY),
        .D(\rd_addr_reg_reg[25]_i_1_n_5 ),
        .Q(M_AXI_ARADDR[19]),
        .R(\rd_addr_reg[31]_i_1_n_0 ));
  FDRE \rd_addr_reg_reg[25] 
       (.C(clk),
        .CE(M_AXI_ARREADY),
        .D(\rd_addr_reg_reg[25]_i_1_n_4 ),
        .Q(M_AXI_ARADDR[20]),
        .R(\rd_addr_reg[31]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \rd_addr_reg_reg[25]_i_1 
       (.CI(\rd_addr_reg_reg[21]_i_1_n_0 ),
        .CO({\rd_addr_reg_reg[25]_i_1_n_0 ,\rd_addr_reg_reg[25]_i_1_n_1 ,\rd_addr_reg_reg[25]_i_1_n_2 ,\rd_addr_reg_reg[25]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\rd_addr_reg_reg[25]_i_1_n_4 ,\rd_addr_reg_reg[25]_i_1_n_5 ,\rd_addr_reg_reg[25]_i_1_n_6 ,\rd_addr_reg_reg[25]_i_1_n_7 }),
        .S({\rd_addr_reg[25]_i_2_n_0 ,\rd_addr_reg[25]_i_3_n_0 ,\rd_addr_reg[25]_i_4_n_0 ,\rd_addr_reg[25]_i_5_n_0 }));
  FDRE \rd_addr_reg_reg[26] 
       (.C(clk),
        .CE(M_AXI_ARREADY),
        .D(\rd_addr_reg_reg[29]_i_1_n_7 ),
        .Q(M_AXI_ARADDR[21]),
        .R(\rd_addr_reg[31]_i_1_n_0 ));
  FDRE \rd_addr_reg_reg[27] 
       (.C(clk),
        .CE(M_AXI_ARREADY),
        .D(\rd_addr_reg_reg[29]_i_1_n_6 ),
        .Q(M_AXI_ARADDR[22]),
        .R(\rd_addr_reg[31]_i_1_n_0 ));
  FDRE \rd_addr_reg_reg[28] 
       (.C(clk),
        .CE(M_AXI_ARREADY),
        .D(\rd_addr_reg_reg[29]_i_1_n_5 ),
        .Q(M_AXI_ARADDR[23]),
        .R(\rd_addr_reg[31]_i_1_n_0 ));
  FDRE \rd_addr_reg_reg[29] 
       (.C(clk),
        .CE(M_AXI_ARREADY),
        .D(\rd_addr_reg_reg[29]_i_1_n_4 ),
        .Q(M_AXI_ARADDR[24]),
        .R(\rd_addr_reg[31]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \rd_addr_reg_reg[29]_i_1 
       (.CI(\rd_addr_reg_reg[25]_i_1_n_0 ),
        .CO({\rd_addr_reg_reg[29]_i_1_n_0 ,\rd_addr_reg_reg[29]_i_1_n_1 ,\rd_addr_reg_reg[29]_i_1_n_2 ,\rd_addr_reg_reg[29]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\rd_addr_reg_reg[29]_i_1_n_4 ,\rd_addr_reg_reg[29]_i_1_n_5 ,\rd_addr_reg_reg[29]_i_1_n_6 ,\rd_addr_reg_reg[29]_i_1_n_7 }),
        .S({\rd_addr_reg[29]_i_2_n_0 ,\rd_addr_reg[29]_i_3_n_0 ,\rd_addr_reg[29]_i_4_n_0 ,\rd_addr_reg[29]_i_5_n_0 }));
  FDRE \rd_addr_reg_reg[30] 
       (.C(clk),
        .CE(M_AXI_ARREADY),
        .D(\rd_addr_reg_reg[31]_i_2_n_7 ),
        .Q(M_AXI_ARADDR[25]),
        .R(\rd_addr_reg[31]_i_1_n_0 ));
  FDRE \rd_addr_reg_reg[31] 
       (.C(clk),
        .CE(M_AXI_ARREADY),
        .D(\rd_addr_reg_reg[31]_i_2_n_6 ),
        .Q(M_AXI_ARADDR[26]),
        .R(\rd_addr_reg[31]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \rd_addr_reg_reg[31]_i_2 
       (.CI(\rd_addr_reg_reg[29]_i_1_n_0 ),
        .CO({\NLW_rd_addr_reg_reg[31]_i_2_CO_UNCONNECTED [3:1],\rd_addr_reg_reg[31]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_rd_addr_reg_reg[31]_i_2_O_UNCONNECTED [3:2],\rd_addr_reg_reg[31]_i_2_n_6 ,\rd_addr_reg_reg[31]_i_2_n_7 }),
        .S({1'b0,1'b0,\rd_addr_reg[31]_i_3_n_0 ,\rd_addr_reg[31]_i_4_n_0 }));
  FDRE \rd_addr_reg_reg[6] 
       (.C(clk),
        .CE(M_AXI_ARREADY),
        .D(\rd_addr_reg_reg[9]_i_1_n_7 ),
        .Q(M_AXI_ARADDR[1]),
        .R(\rd_addr_reg[31]_i_1_n_0 ));
  FDSE \rd_addr_reg_reg[7] 
       (.C(clk),
        .CE(M_AXI_ARREADY),
        .D(\rd_addr_reg_reg[9]_i_1_n_6 ),
        .Q(M_AXI_ARADDR[2]),
        .S(\rd_addr_reg[31]_i_1_n_0 ));
  FDSE \rd_addr_reg_reg[8] 
       (.C(clk),
        .CE(M_AXI_ARREADY),
        .D(\rd_addr_reg_reg[9]_i_1_n_5 ),
        .Q(M_AXI_ARADDR[3]),
        .S(\rd_addr_reg[31]_i_1_n_0 ));
  FDSE \rd_addr_reg_reg[9] 
       (.C(clk),
        .CE(M_AXI_ARREADY),
        .D(\rd_addr_reg_reg[9]_i_1_n_4 ),
        .Q(M_AXI_ARADDR[4]),
        .S(\rd_addr_reg[31]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \rd_addr_reg_reg[9]_i_1 
       (.CI(1'b0),
        .CO({\rd_addr_reg_reg[9]_i_1_n_0 ,\rd_addr_reg_reg[9]_i_1_n_1 ,\rd_addr_reg_reg[9]_i_1_n_2 ,\rd_addr_reg_reg[9]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,rd_addr_reg1_carry__2_n_0,1'b0}),
        .O({\rd_addr_reg_reg[9]_i_1_n_4 ,\rd_addr_reg_reg[9]_i_1_n_5 ,\rd_addr_reg_reg[9]_i_1_n_6 ,\rd_addr_reg_reg[9]_i_1_n_7 }),
        .S({\rd_addr_reg[9]_i_2_n_0 ,\rd_addr_reg[9]_i_3_n_0 ,\rd_addr_reg[9]_i_4_n_0 ,\rd_addr_reg[9]_i_5_n_0 }));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT3 #(
    .INIT(8'h08)) 
    rready_i_1
       (.I0(flush_done),
        .I1(rstn),
        .I2(prog_full),
        .O(rready_i_1_n_0));
  FDRE rready_reg
       (.C(clk),
        .CE(1'b1),
        .D(rready_i_1_n_0),
        .Q(rready),
        .R(1'b0));
  LUT6 #(
    .INIT(64'h8080808000800000)) 
    switch_buffer_ack_reg_i_1
       (.I0(switch_buffer_reg_out),
        .I1(rstn),
        .I2(flush_done),
        .I3(rd_addr_reg1_carry__2_n_0),
        .I4(M_AXI_ARREADY),
        .I5(switch_buffer_ack_reg_reg_0),
        .O(switch_buffer_ack_reg_i_1_n_0));
  FDRE switch_buffer_ack_reg_reg
       (.C(clk),
        .CE(1'b1),
        .D(switch_buffer_ack_reg_i_1_n_0),
        .Q(switch_buffer_ack_reg_reg_0),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h8)) 
    switch_buffer_reg1_i_1
       (.I0(switch_buffer),
        .I1(rstn),
        .O(switch_buffer_reg1_i_1_n_0));
  FDRE switch_buffer_reg1_reg
       (.C(clk),
        .CE(1'b1),
        .D(switch_buffer_reg1_i_1_n_0),
        .Q(switch_buffer_reg1),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT2 #(
    .INIT(4'h8)) 
    switch_buffer_reg2_i_1
       (.I0(switch_buffer_reg1),
        .I1(rstn),
        .O(switch_buffer_reg2_i_1_n_0));
  FDRE switch_buffer_reg2_reg
       (.C(clk),
        .CE(1'b1),
        .D(switch_buffer_reg2_i_1_n_0),
        .Q(switch_buffer_reg2),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT2 #(
    .INIT(4'h8)) 
    switch_buffer_reg_out_i_1
       (.I0(switch_buffer_reg2),
        .I1(rstn),
        .O(switch_buffer_reg_out_i_1_n_0));
  FDRE switch_buffer_reg_out_reg
       (.C(clk),
        .CE(1'b1),
        .D(switch_buffer_reg_out_i_1_n_0),
        .Q(switch_buffer_reg_out),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    wr_en_reg_i_1
       (.I0(rready),
        .I1(M_AXI_RVALID),
        .I2(flush_done),
        .I3(rstn),
        .O(wr_en_reg_i_1_n_0));
  FDRE wr_en_reg_reg
       (.C(clk),
        .CE(1'b1),
        .D(wr_en_reg_i_1_n_0),
        .Q(wr_en),
        .R(1'b0));
endmodule

(* DEF_VAL = "1'b0" *) (* DEST_SYNC_FF = "2" *) (* INIT_SYNC_FF = "0" *) 
(* INV_DEF_VAL = "1'b1" *) (* RST_ACTIVE_HIGH = "1" *) (* VERSION = "0" *) 
(* XPM_MODULE = "TRUE" *) (* is_du_within_envelope = "true" *) (* keep_hierarchy = "true" *) 
(* xpm_cdc = "ASYNC_RST" *) 
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_xpm_cdc_async_rst
   (src_arst,
    dest_clk,
    dest_arst);
  input src_arst;
  input dest_clk;
  output dest_arst;

  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "ASYNC_RST" *) wire [1:0]arststages_ff;
  wire dest_clk;
  wire src_arst;

  assign dest_arst = arststages_ff[1];
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ASYNC_RST" *) 
  FDPE #(
    .INIT(1'b0)) 
    \arststages_ff_reg[0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(1'b0),
        .PRE(src_arst),
        .Q(arststages_ff[0]));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ASYNC_RST" *) 
  FDPE #(
    .INIT(1'b0)) 
    \arststages_ff_reg[1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(arststages_ff[0]),
        .PRE(src_arst),
        .Q(arststages_ff[1]));
endmodule

(* DEF_VAL = "1'b0" *) (* DEST_SYNC_FF = "2" *) (* INIT_SYNC_FF = "0" *) 
(* INV_DEF_VAL = "1'b1" *) (* ORIG_REF_NAME = "xpm_cdc_async_rst" *) (* RST_ACTIVE_HIGH = "1" *) 
(* VERSION = "0" *) (* XPM_MODULE = "TRUE" *) (* is_du_within_envelope = "true" *) 
(* keep_hierarchy = "true" *) (* xpm_cdc = "ASYNC_RST" *) 
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_xpm_cdc_async_rst__1
   (src_arst,
    dest_clk,
    dest_arst);
  input src_arst;
  input dest_clk;
  output dest_arst;

  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "ASYNC_RST" *) wire [1:0]arststages_ff;
  wire dest_clk;
  wire src_arst;

  assign dest_arst = arststages_ff[1];
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ASYNC_RST" *) 
  FDPE #(
    .INIT(1'b0)) 
    \arststages_ff_reg[0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(1'b0),
        .PRE(src_arst),
        .Q(arststages_ff[0]));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "ASYNC_RST" *) 
  FDPE #(
    .INIT(1'b0)) 
    \arststages_ff_reg[1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(arststages_ff[0]),
        .PRE(src_arst),
        .Q(arststages_ff[1]));
endmodule

(* DEST_SYNC_FF = "2" *) (* INIT_SYNC_FF = "0" *) (* REG_OUTPUT = "1" *) 
(* SIM_ASSERT_CHK = "0" *) (* SIM_LOSSLESS_GRAY_CHK = "0" *) (* VERSION = "0" *) 
(* WIDTH = "12" *) (* XPM_MODULE = "TRUE" *) (* is_du_within_envelope = "true" *) 
(* keep_hierarchy = "true" *) (* xpm_cdc = "GRAY" *) 
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_xpm_cdc_gray
   (src_clk,
    src_in_bin,
    dest_clk,
    dest_out_bin);
  input src_clk;
  input [11:0]src_in_bin;
  input dest_clk;
  output [11:0]dest_out_bin;

  wire [11:0]async_path;
  wire [10:0]binval;
  wire dest_clk;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "GRAY" *) wire [11:0]\dest_graysync_ff[0] ;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "GRAY" *) wire [11:0]\dest_graysync_ff[1] ;
  wire [11:0]dest_out_bin;
  wire [10:0]gray_enc;
  wire src_clk;
  wire [11:0]src_in_bin;

  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[0]),
        .Q(\dest_graysync_ff[0] [0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][10] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[10]),
        .Q(\dest_graysync_ff[0] [10]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][11] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[11]),
        .Q(\dest_graysync_ff[0] [11]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[1]),
        .Q(\dest_graysync_ff[0] [1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][2] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[2]),
        .Q(\dest_graysync_ff[0] [2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][3] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[3]),
        .Q(\dest_graysync_ff[0] [3]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][4] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[4]),
        .Q(\dest_graysync_ff[0] [4]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][5] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[5]),
        .Q(\dest_graysync_ff[0] [5]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][6] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[6]),
        .Q(\dest_graysync_ff[0] [6]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][7] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[7]),
        .Q(\dest_graysync_ff[0] [7]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][8] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[8]),
        .Q(\dest_graysync_ff[0] [8]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][9] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[9]),
        .Q(\dest_graysync_ff[0] [9]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [0]),
        .Q(\dest_graysync_ff[1] [0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][10] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [10]),
        .Q(\dest_graysync_ff[1] [10]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][11] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [11]),
        .Q(\dest_graysync_ff[1] [11]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [1]),
        .Q(\dest_graysync_ff[1] [1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][2] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [2]),
        .Q(\dest_graysync_ff[1] [2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][3] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [3]),
        .Q(\dest_graysync_ff[1] [3]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][4] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [4]),
        .Q(\dest_graysync_ff[1] [4]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][5] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [5]),
        .Q(\dest_graysync_ff[1] [5]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][6] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [6]),
        .Q(\dest_graysync_ff[1] [6]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][7] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [7]),
        .Q(\dest_graysync_ff[1] [7]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][8] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [8]),
        .Q(\dest_graysync_ff[1] [8]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][9] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [9]),
        .Q(\dest_graysync_ff[1] [9]),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h6)) 
    \dest_out_bin_ff[0]_i_1 
       (.I0(\dest_graysync_ff[1] [0]),
        .I1(binval[1]),
        .O(binval[0]));
  LUT2 #(
    .INIT(4'h6)) 
    \dest_out_bin_ff[10]_i_1 
       (.I0(\dest_graysync_ff[1] [10]),
        .I1(\dest_graysync_ff[1] [11]),
        .O(binval[10]));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \dest_out_bin_ff[1]_i_1 
       (.I0(\dest_graysync_ff[1] [1]),
        .I1(\dest_graysync_ff[1] [3]),
        .I2(\dest_graysync_ff[1] [5]),
        .I3(binval[6]),
        .I4(\dest_graysync_ff[1] [4]),
        .I5(\dest_graysync_ff[1] [2]),
        .O(binval[1]));
  LUT5 #(
    .INIT(32'h96696996)) 
    \dest_out_bin_ff[2]_i_1 
       (.I0(\dest_graysync_ff[1] [2]),
        .I1(\dest_graysync_ff[1] [4]),
        .I2(binval[6]),
        .I3(\dest_graysync_ff[1] [5]),
        .I4(\dest_graysync_ff[1] [3]),
        .O(binval[2]));
  LUT4 #(
    .INIT(16'h6996)) 
    \dest_out_bin_ff[3]_i_1 
       (.I0(\dest_graysync_ff[1] [3]),
        .I1(\dest_graysync_ff[1] [5]),
        .I2(binval[6]),
        .I3(\dest_graysync_ff[1] [4]),
        .O(binval[3]));
  LUT3 #(
    .INIT(8'h96)) 
    \dest_out_bin_ff[4]_i_1 
       (.I0(\dest_graysync_ff[1] [4]),
        .I1(binval[6]),
        .I2(\dest_graysync_ff[1] [5]),
        .O(binval[4]));
  LUT2 #(
    .INIT(4'h6)) 
    \dest_out_bin_ff[5]_i_1 
       (.I0(\dest_graysync_ff[1] [5]),
        .I1(binval[6]),
        .O(binval[5]));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \dest_out_bin_ff[6]_i_1 
       (.I0(\dest_graysync_ff[1] [6]),
        .I1(\dest_graysync_ff[1] [8]),
        .I2(\dest_graysync_ff[1] [10]),
        .I3(\dest_graysync_ff[1] [11]),
        .I4(\dest_graysync_ff[1] [9]),
        .I5(\dest_graysync_ff[1] [7]),
        .O(binval[6]));
  LUT5 #(
    .INIT(32'h96696996)) 
    \dest_out_bin_ff[7]_i_1 
       (.I0(\dest_graysync_ff[1] [7]),
        .I1(\dest_graysync_ff[1] [9]),
        .I2(\dest_graysync_ff[1] [11]),
        .I3(\dest_graysync_ff[1] [10]),
        .I4(\dest_graysync_ff[1] [8]),
        .O(binval[7]));
  LUT4 #(
    .INIT(16'h6996)) 
    \dest_out_bin_ff[8]_i_1 
       (.I0(\dest_graysync_ff[1] [8]),
        .I1(\dest_graysync_ff[1] [10]),
        .I2(\dest_graysync_ff[1] [11]),
        .I3(\dest_graysync_ff[1] [9]),
        .O(binval[8]));
  LUT3 #(
    .INIT(8'h96)) 
    \dest_out_bin_ff[9]_i_1 
       (.I0(\dest_graysync_ff[1] [9]),
        .I1(\dest_graysync_ff[1] [11]),
        .I2(\dest_graysync_ff[1] [10]),
        .O(binval[9]));
  FDRE \dest_out_bin_ff_reg[0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[0]),
        .Q(dest_out_bin[0]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[10] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[10]),
        .Q(dest_out_bin[10]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[11] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[1] [11]),
        .Q(dest_out_bin[11]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[1]),
        .Q(dest_out_bin[1]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[2] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[2]),
        .Q(dest_out_bin[2]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[3] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[3]),
        .Q(dest_out_bin[3]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[4] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[4]),
        .Q(dest_out_bin[4]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[5] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[5]),
        .Q(dest_out_bin[5]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[6] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[6]),
        .Q(dest_out_bin[6]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[7] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[7]),
        .Q(dest_out_bin[7]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[8] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[8]),
        .Q(dest_out_bin[8]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[9] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[9]),
        .Q(dest_out_bin[9]),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[0]_i_1 
       (.I0(src_in_bin[1]),
        .I1(src_in_bin[0]),
        .O(gray_enc[0]));
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[10]_i_1 
       (.I0(src_in_bin[11]),
        .I1(src_in_bin[10]),
        .O(gray_enc[10]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[1]_i_1 
       (.I0(src_in_bin[2]),
        .I1(src_in_bin[1]),
        .O(gray_enc[1]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[2]_i_1 
       (.I0(src_in_bin[3]),
        .I1(src_in_bin[2]),
        .O(gray_enc[2]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[3]_i_1 
       (.I0(src_in_bin[4]),
        .I1(src_in_bin[3]),
        .O(gray_enc[3]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[4]_i_1 
       (.I0(src_in_bin[5]),
        .I1(src_in_bin[4]),
        .O(gray_enc[4]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[5]_i_1 
       (.I0(src_in_bin[6]),
        .I1(src_in_bin[5]),
        .O(gray_enc[5]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[6]_i_1 
       (.I0(src_in_bin[7]),
        .I1(src_in_bin[6]),
        .O(gray_enc[6]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[7]_i_1 
       (.I0(src_in_bin[8]),
        .I1(src_in_bin[7]),
        .O(gray_enc[7]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[8]_i_1 
       (.I0(src_in_bin[9]),
        .I1(src_in_bin[8]),
        .O(gray_enc[8]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[9]_i_1 
       (.I0(src_in_bin[10]),
        .I1(src_in_bin[9]),
        .O(gray_enc[9]));
  FDRE \src_gray_ff_reg[0] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[0]),
        .Q(async_path[0]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[10] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[10]),
        .Q(async_path[10]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[11] 
       (.C(src_clk),
        .CE(1'b1),
        .D(src_in_bin[11]),
        .Q(async_path[11]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[1] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[1]),
        .Q(async_path[1]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[2] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[2]),
        .Q(async_path[2]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[3] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[3]),
        .Q(async_path[3]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[4] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[4]),
        .Q(async_path[4]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[5] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[5]),
        .Q(async_path[5]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[6] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[6]),
        .Q(async_path[6]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[7] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[7]),
        .Q(async_path[7]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[8] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[8]),
        .Q(async_path[8]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[9] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[9]),
        .Q(async_path[9]),
        .R(1'b0));
endmodule

(* DEST_SYNC_FF = "2" *) (* INIT_SYNC_FF = "0" *) (* ORIG_REF_NAME = "xpm_cdc_gray" *) 
(* REG_OUTPUT = "1" *) (* SIM_ASSERT_CHK = "0" *) (* SIM_LOSSLESS_GRAY_CHK = "0" *) 
(* VERSION = "0" *) (* WIDTH = "13" *) (* XPM_MODULE = "TRUE" *) 
(* is_du_within_envelope = "true" *) (* keep_hierarchy = "true" *) (* xpm_cdc = "GRAY" *) 
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_xpm_cdc_gray__parameterized1
   (src_clk,
    src_in_bin,
    dest_clk,
    dest_out_bin);
  input src_clk;
  input [12:0]src_in_bin;
  input dest_clk;
  output [12:0]dest_out_bin;

  wire [12:0]async_path;
  wire [11:0]binval;
  wire dest_clk;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "GRAY" *) wire [12:0]\dest_graysync_ff[0] ;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "GRAY" *) wire [12:0]\dest_graysync_ff[1] ;
  wire [12:0]dest_out_bin;
  wire [11:0]gray_enc;
  wire src_clk;
  wire [12:0]src_in_bin;

  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[0]),
        .Q(\dest_graysync_ff[0] [0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][10] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[10]),
        .Q(\dest_graysync_ff[0] [10]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][11] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[11]),
        .Q(\dest_graysync_ff[0] [11]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][12] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[12]),
        .Q(\dest_graysync_ff[0] [12]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[1]),
        .Q(\dest_graysync_ff[0] [1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][2] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[2]),
        .Q(\dest_graysync_ff[0] [2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][3] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[3]),
        .Q(\dest_graysync_ff[0] [3]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][4] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[4]),
        .Q(\dest_graysync_ff[0] [4]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][5] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[5]),
        .Q(\dest_graysync_ff[0] [5]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][6] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[6]),
        .Q(\dest_graysync_ff[0] [6]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][7] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[7]),
        .Q(\dest_graysync_ff[0] [7]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][8] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[8]),
        .Q(\dest_graysync_ff[0] [8]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][9] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[9]),
        .Q(\dest_graysync_ff[0] [9]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [0]),
        .Q(\dest_graysync_ff[1] [0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][10] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [10]),
        .Q(\dest_graysync_ff[1] [10]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][11] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [11]),
        .Q(\dest_graysync_ff[1] [11]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][12] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [12]),
        .Q(\dest_graysync_ff[1] [12]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [1]),
        .Q(\dest_graysync_ff[1] [1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][2] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [2]),
        .Q(\dest_graysync_ff[1] [2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][3] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [3]),
        .Q(\dest_graysync_ff[1] [3]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][4] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [4]),
        .Q(\dest_graysync_ff[1] [4]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][5] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [5]),
        .Q(\dest_graysync_ff[1] [5]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][6] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [6]),
        .Q(\dest_graysync_ff[1] [6]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][7] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [7]),
        .Q(\dest_graysync_ff[1] [7]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][8] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [8]),
        .Q(\dest_graysync_ff[1] [8]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][9] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [9]),
        .Q(\dest_graysync_ff[1] [9]),
        .R(1'b0));
  LUT3 #(
    .INIT(8'h96)) 
    \dest_out_bin_ff[0]_i_1 
       (.I0(\dest_graysync_ff[1] [0]),
        .I1(binval[2]),
        .I2(\dest_graysync_ff[1] [1]),
        .O(binval[0]));
  LUT3 #(
    .INIT(8'h96)) 
    \dest_out_bin_ff[10]_i_1 
       (.I0(\dest_graysync_ff[1] [10]),
        .I1(\dest_graysync_ff[1] [12]),
        .I2(\dest_graysync_ff[1] [11]),
        .O(binval[10]));
  LUT2 #(
    .INIT(4'h6)) 
    \dest_out_bin_ff[11]_i_1 
       (.I0(\dest_graysync_ff[1] [11]),
        .I1(\dest_graysync_ff[1] [12]),
        .O(binval[11]));
  LUT2 #(
    .INIT(4'h6)) 
    \dest_out_bin_ff[1]_i_1 
       (.I0(\dest_graysync_ff[1] [1]),
        .I1(binval[2]),
        .O(binval[1]));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \dest_out_bin_ff[2]_i_1 
       (.I0(\dest_graysync_ff[1] [2]),
        .I1(\dest_graysync_ff[1] [4]),
        .I2(\dest_graysync_ff[1] [6]),
        .I3(binval[7]),
        .I4(\dest_graysync_ff[1] [5]),
        .I5(\dest_graysync_ff[1] [3]),
        .O(binval[2]));
  LUT5 #(
    .INIT(32'h96696996)) 
    \dest_out_bin_ff[3]_i_1 
       (.I0(\dest_graysync_ff[1] [3]),
        .I1(\dest_graysync_ff[1] [5]),
        .I2(binval[7]),
        .I3(\dest_graysync_ff[1] [6]),
        .I4(\dest_graysync_ff[1] [4]),
        .O(binval[3]));
  LUT4 #(
    .INIT(16'h6996)) 
    \dest_out_bin_ff[4]_i_1 
       (.I0(\dest_graysync_ff[1] [4]),
        .I1(\dest_graysync_ff[1] [6]),
        .I2(binval[7]),
        .I3(\dest_graysync_ff[1] [5]),
        .O(binval[4]));
  LUT3 #(
    .INIT(8'h96)) 
    \dest_out_bin_ff[5]_i_1 
       (.I0(\dest_graysync_ff[1] [5]),
        .I1(binval[7]),
        .I2(\dest_graysync_ff[1] [6]),
        .O(binval[5]));
  LUT2 #(
    .INIT(4'h6)) 
    \dest_out_bin_ff[6]_i_1 
       (.I0(\dest_graysync_ff[1] [6]),
        .I1(binval[7]),
        .O(binval[6]));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \dest_out_bin_ff[7]_i_1 
       (.I0(\dest_graysync_ff[1] [7]),
        .I1(\dest_graysync_ff[1] [9]),
        .I2(\dest_graysync_ff[1] [11]),
        .I3(\dest_graysync_ff[1] [12]),
        .I4(\dest_graysync_ff[1] [10]),
        .I5(\dest_graysync_ff[1] [8]),
        .O(binval[7]));
  LUT5 #(
    .INIT(32'h96696996)) 
    \dest_out_bin_ff[8]_i_1 
       (.I0(\dest_graysync_ff[1] [8]),
        .I1(\dest_graysync_ff[1] [10]),
        .I2(\dest_graysync_ff[1] [12]),
        .I3(\dest_graysync_ff[1] [11]),
        .I4(\dest_graysync_ff[1] [9]),
        .O(binval[8]));
  LUT4 #(
    .INIT(16'h6996)) 
    \dest_out_bin_ff[9]_i_1 
       (.I0(\dest_graysync_ff[1] [9]),
        .I1(\dest_graysync_ff[1] [11]),
        .I2(\dest_graysync_ff[1] [12]),
        .I3(\dest_graysync_ff[1] [10]),
        .O(binval[9]));
  FDRE \dest_out_bin_ff_reg[0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[0]),
        .Q(dest_out_bin[0]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[10] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[10]),
        .Q(dest_out_bin[10]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[11] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[11]),
        .Q(dest_out_bin[11]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[12] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[1] [12]),
        .Q(dest_out_bin[12]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[1]),
        .Q(dest_out_bin[1]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[2] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[2]),
        .Q(dest_out_bin[2]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[3] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[3]),
        .Q(dest_out_bin[3]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[4] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[4]),
        .Q(dest_out_bin[4]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[5] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[5]),
        .Q(dest_out_bin[5]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[6] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[6]),
        .Q(dest_out_bin[6]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[7] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[7]),
        .Q(dest_out_bin[7]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[8] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[8]),
        .Q(dest_out_bin[8]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[9] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[9]),
        .Q(dest_out_bin[9]),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[0]_i_1 
       (.I0(src_in_bin[1]),
        .I1(src_in_bin[0]),
        .O(gray_enc[0]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[10]_i_1 
       (.I0(src_in_bin[11]),
        .I1(src_in_bin[10]),
        .O(gray_enc[10]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[11]_i_1 
       (.I0(src_in_bin[12]),
        .I1(src_in_bin[11]),
        .O(gray_enc[11]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[1]_i_1 
       (.I0(src_in_bin[2]),
        .I1(src_in_bin[1]),
        .O(gray_enc[1]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[2]_i_1 
       (.I0(src_in_bin[3]),
        .I1(src_in_bin[2]),
        .O(gray_enc[2]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[3]_i_1 
       (.I0(src_in_bin[4]),
        .I1(src_in_bin[3]),
        .O(gray_enc[3]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[4]_i_1 
       (.I0(src_in_bin[5]),
        .I1(src_in_bin[4]),
        .O(gray_enc[4]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[5]_i_1 
       (.I0(src_in_bin[6]),
        .I1(src_in_bin[5]),
        .O(gray_enc[5]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[6]_i_1 
       (.I0(src_in_bin[7]),
        .I1(src_in_bin[6]),
        .O(gray_enc[6]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[7]_i_1 
       (.I0(src_in_bin[8]),
        .I1(src_in_bin[7]),
        .O(gray_enc[7]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[8]_i_1 
       (.I0(src_in_bin[9]),
        .I1(src_in_bin[8]),
        .O(gray_enc[8]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[9]_i_1 
       (.I0(src_in_bin[10]),
        .I1(src_in_bin[9]),
        .O(gray_enc[9]));
  FDRE \src_gray_ff_reg[0] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[0]),
        .Q(async_path[0]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[10] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[10]),
        .Q(async_path[10]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[11] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[11]),
        .Q(async_path[11]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[12] 
       (.C(src_clk),
        .CE(1'b1),
        .D(src_in_bin[12]),
        .Q(async_path[12]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[1] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[1]),
        .Q(async_path[1]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[2] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[2]),
        .Q(async_path[2]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[3] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[3]),
        .Q(async_path[3]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[4] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[4]),
        .Q(async_path[4]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[5] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[5]),
        .Q(async_path[5]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[6] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[6]),
        .Q(async_path[6]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[7] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[7]),
        .Q(async_path[7]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[8] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[8]),
        .Q(async_path[8]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[9] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[9]),
        .Q(async_path[9]),
        .R(1'b0));
endmodule

(* DEST_SYNC_FF = "4" *) (* INIT_SYNC_FF = "0" *) (* SIM_ASSERT_CHK = "0" *) 
(* SRC_INPUT_REG = "0" *) (* VERSION = "0" *) (* XPM_MODULE = "TRUE" *) 
(* is_du_within_envelope = "true" *) (* keep_hierarchy = "true" *) (* xpm_cdc = "SINGLE" *) 
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_xpm_cdc_single
   (src_clk,
    src_in,
    dest_clk,
    dest_out);
  input src_clk;
  input src_in;
  input dest_clk;
  output dest_out;

  wire dest_clk;
  wire src_in;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "SINGLE" *) wire [3:0]syncstages_ff;

  assign dest_out = syncstages_ff[3];
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SINGLE" *) 
  FDRE \syncstages_ff_reg[0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(src_in),
        .Q(syncstages_ff[0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SINGLE" *) 
  FDRE \syncstages_ff_reg[1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[0]),
        .Q(syncstages_ff[1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SINGLE" *) 
  FDRE \syncstages_ff_reg[2] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[1]),
        .Q(syncstages_ff[2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SINGLE" *) 
  FDRE \syncstages_ff_reg[3] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[2]),
        .Q(syncstages_ff[3]),
        .R(1'b0));
endmodule

(* DEST_SYNC_FF = "4" *) (* INIT_SYNC_FF = "0" *) (* ORIG_REF_NAME = "xpm_cdc_single" *) 
(* SIM_ASSERT_CHK = "0" *) (* SRC_INPUT_REG = "0" *) (* VERSION = "0" *) 
(* XPM_MODULE = "TRUE" *) (* is_du_within_envelope = "true" *) (* keep_hierarchy = "true" *) 
(* xpm_cdc = "SINGLE" *) 
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_xpm_cdc_single__2
   (src_clk,
    src_in,
    dest_clk,
    dest_out);
  input src_clk;
  input src_in;
  input dest_clk;
  output dest_out;

  wire dest_clk;
  wire src_in;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "SINGLE" *) wire [3:0]syncstages_ff;

  assign dest_out = syncstages_ff[3];
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SINGLE" *) 
  FDRE \syncstages_ff_reg[0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(src_in),
        .Q(syncstages_ff[0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SINGLE" *) 
  FDRE \syncstages_ff_reg[1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[0]),
        .Q(syncstages_ff[1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SINGLE" *) 
  FDRE \syncstages_ff_reg[2] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[1]),
        .Q(syncstages_ff[2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SINGLE" *) 
  FDRE \syncstages_ff_reg[3] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[2]),
        .Q(syncstages_ff[3]),
        .R(1'b0));
endmodule
`pragma protect begin_protected
`pragma protect version = 1
`pragma protect encrypt_agent = "XILINX"
`pragma protect encrypt_agent_info = "Xilinx Encryption Tool 2020.2"
`pragma protect key_keyowner="Cadence Design Systems.", key_keyname="cds_rsa_key", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=64)
`pragma protect key_block
SFoQ2tXDMrL2nCJbfpmHXuteJlKaWDWl3o9OY1miFvmYb8EDywmDpLUHQktJ/VoW+17fK5WHgFVI
FZV1B91GDQ==

`pragma protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
mxGWDRjEAsKmBqldxevT1RKZvqK7vn0KlTODVXNGlRcGf9zOAmj0Z7Ppu79POBDb8oNQyCY+2q1q
BddzhQfh5WLIVX9BNUMIF6M6IF0elM4GMSLHGeYEwqSaMPC+thuR8FGj1J7z6rH+43gDYhtIeyY+
ZuZUz/Pqg8Lu63Xwe+0=

`pragma protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
HLwPjQzkuqv5FEDBriEJS2DikBeIHB/bWuVWooHY5ChdoHatcmqCHpSvnGxVzLwObZWHFys2nR9y
P3zxywjtgtOWq/n3cYVa5li6eyiUmGXv2OE8nw1nLnAY1kzBvGd6VwQ45t6l4Hx5+oqpIfuU2KI2
7/Qpj2atiTN3Y+q5He/BMXLIxF9vWuU6XL/+HsxriGAumcZDuESdidlxOztbW1bFhYr1/qWwou2q
wynnRVKYHL41aWycgFdkDoDEFFxv8ft8+F5Ux+J5Hg5XdgRULJc6uUQE/lDG3zOqzPftlODB52zU
d0cm8gFOvSZ2nO8ZB8THnxoAGe33iIZJfMcefA==

`pragma protect key_keyowner="ATRENTA", key_keyname="ATR-SG-2015-RSA-3", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
jlR0iZ4fp9QXiFgaT07DMAK1YFLyBpsOGOOR9j2PWImFEh8oTBt4cvmGo+2z1Umbt9OMQwOhyepO
QIsKLFzUXYUba+SFFLBoCiaww24KICecbUfd3VV5sg2bEJjAdtYTT6mJqyc3vQRvBlONeBFdIGy2
AXqdK7QtXGLsLAIF/z4FG8cfG6nSD6e16gccBC6+kl5MoShdnmebKLyoo6UKFdMbDK88sHvTcD9S
LNCau6RK7FkTZg23FV0tf6cTP9Rray9YEcowm2AAh51Wldo2lGJ2W5iiDatRKH/W1bu7FGWZG+OT
+VZE+Ckiuf4T6cuu+G5IbrtMv6a4U93R0gtxXQ==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
p/kq+JjPPJbOTWT2SRiPJ99/iH6kkVGEiluRRXpuRN+j+cVPgJD1v4QVjw3zMWLlvTGB7OOqC+JG
Lc62Wiizd/BFfGj2JYkTZMatcOWok7A87HK+vRTjr4nZMApD2jKaneJdU1279KsIEeRfImCQ2uRl
QRNMH3PPdNGYCnOGgNk=

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
kyyI/O29YYc5VBwhz19i7AV7MC75r43hHVKAOTBiGBhRu8zZxCwGGcNFqc2HgHcWC6nq4jCIbIXf
S3FDzPdasegnERlWvoob9/SXM88zKsyeTbUf+DRu5lB8SPROBMaIhnj375C5XLowL17MXZdmB6fV
X5ukCg7cNhCjssKt/bIJibWkfna7hvj4ye+CLWmi3LdEiix8KTwRoBS3ZJrjM4/N6FfZkXerVxs+
txkhdsmG9ga1g/xErhTRilhqrV2WetlpX86qH/64sRGVxrWeEfNoHhMZsqEK0jWDx4WavKt8XY7W
NDzMXLZ2m5Dv5HMiJWgFG+ntPwgiYYtBuwu7Eg==

`pragma protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
tv6UL1ZWqo3dAIlhN5UTNGzJyqzdHpCqh217JPvIvHiWJgcFh2tw1n7HWnOPcK3VhCt31AGnCEFe
HpTiinXvHna65L2X2HhtNUrsgvZlUuh/oQR273wp5JPFDPD97NQ4ELkGI+w26HTYLgZ70K5rQo87
D4AkQNRuzTRS5G12yb4RU7ZYgmkYLuq1UyqjlxyN62Del4XoqZyivOGw5H+7wlfkNRu98iQwqq12
jthZbH/ue5wxZJUcb7NmEwL+3abpyDNmWs1qORHOFoE3t97/9XMmeSCpM2+KnSKJvsV5VbuoTCOT
964fsEh7ey4IVb4aum095gQjLCqTmDm8DWFmaw==

`pragma protect key_keyowner="Xilinx", key_keyname="xilinxt_2020_08", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Oxo3AgNmVWgrXtMKDIThYfXr0YJfyFr7Bsjn2ge/G72mb25MA8Dbkd9ZZPtwqU1poazNnTng5Cx5
s8C1zMNEoo38jNY8zEUBjCCuasJgeMo5xsiha+3ZIBiuHS0KLrjLaPFIQZdsYevb44fg6J5YQLn5
jd1M6YdNMd1VwSezDxtbk9sN8ExPrmtwum/6L1ia9j9UlIzPTEaJ60Xz7tloPsgsbkborO2JLiIk
kIAY2q1b8tuhHzJ5DoXlvIo49wSDj75ncLrkwbAd26huob7aOmX1bS34pJLF17JzqYH0MoPJbHxb
RPdD+qUawXFsMSs2fOLnZrNxeG8L+TyAT0N8tQ==

`pragma protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
CIR/vwxo0IBrPr5+bMp2YuBCQTNBRIIbqgEB18Oewkc8CuHzGCAgPyQUBUKaUG3bBy+KDOPVxBP5
cE/d3QYZAT11fyB1OMMTrjmEIZcr0Vk3nVTAnivoxxxkmdzPjkj0OcGcU9fMArPi3dfTgIsKdtCq
94+mV/70WeprgijzuZFWD7uH+gVioY/+rq/Wc1O6x1n949w8YGgSCTurUvhsobx2bonoC317J0Wm
IX17XRkSBIFgzqA8iC+GV5oCfxIGkihKmXxjIJbMamlOdCOycEkjkh3JYmm7TLNxmI65iffsabR0
t5+iI0l8eJxFhElzWeREqE43cnJYLaKZBUA+DA==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 109376)
`pragma protect data_block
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
`pragma protect end_protected
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
