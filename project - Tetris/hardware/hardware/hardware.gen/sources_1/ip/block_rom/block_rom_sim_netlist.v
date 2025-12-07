// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.1 (win64) Build 6140274 Thu May 22 00:12:29 MDT 2025
// Date        : Sun Dec  7 21:15:22 2025
// Host        : RobbeC running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim {c:/Users/coppe/Desktop/project -
//               Tetris/hardware/hardware/hardware.gen/sources_1/ip/block_rom/block_rom_sim_netlist.v}
// Design      : block_rom
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a35tcpg236-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "block_rom,blk_mem_gen_v8_4_11,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "blk_mem_gen_v8_4_11,Vivado 2025.1" *) 
(* NotValidForBitStream *)
module block_rom
   (clka,
    ena,
    addra,
    douta);
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA CLK" *) (* x_interface_mode = "slave BRAM_PORTA" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTA, MEM_ADDRESS_MODE BYTE_ADDRESS, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE OTHER, READ_LATENCY 1" *) input clka;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA EN" *) input ena;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA ADDR" *) input [3:0]addra;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DOUT" *) output [14:0]douta;

  wire [3:0]addra;
  wire clka;
  wire [14:0]douta;
  wire ena;
  wire NLW_U0_dbiterr_UNCONNECTED;
  wire NLW_U0_rsta_busy_UNCONNECTED;
  wire NLW_U0_rstb_busy_UNCONNECTED;
  wire NLW_U0_s_axi_arready_UNCONNECTED;
  wire NLW_U0_s_axi_awready_UNCONNECTED;
  wire NLW_U0_s_axi_bvalid_UNCONNECTED;
  wire NLW_U0_s_axi_dbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_rlast_UNCONNECTED;
  wire NLW_U0_s_axi_rvalid_UNCONNECTED;
  wire NLW_U0_s_axi_sbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_wready_UNCONNECTED;
  wire NLW_U0_sbiterr_UNCONNECTED;
  wire [14:0]NLW_U0_doutb_UNCONNECTED;
  wire [3:0]NLW_U0_rdaddrecc_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_bid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_bresp_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_rdaddrecc_UNCONNECTED;
  wire [14:0]NLW_U0_s_axi_rdata_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_rid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_rresp_UNCONNECTED;

  (* C_ADDRA_WIDTH = "4" *) 
  (* C_ADDRB_WIDTH = "4" *) 
  (* C_ALGORITHM = "1" *) 
  (* C_AXI_ID_WIDTH = "4" *) 
  (* C_AXI_SLAVE_TYPE = "0" *) 
  (* C_AXI_TYPE = "1" *) 
  (* C_BYTE_SIZE = "9" *) 
  (* C_COMMON_CLK = "0" *) 
  (* C_COUNT_18K_BRAM = "1" *) 
  (* C_COUNT_36K_BRAM = "0" *) 
  (* C_CTRL_ECC_ALGO = "NONE" *) 
  (* C_DEFAULT_DATA = "0" *) 
  (* C_DISABLE_WARN_BHV_COLL = "0" *) 
  (* C_DISABLE_WARN_BHV_RANGE = "0" *) 
  (* C_ELABORATION_DIR = "./" *) 
  (* C_ENABLE_32BIT_ADDRESS = "0" *) 
  (* C_EN_DEEPSLEEP_PIN = "0" *) 
  (* C_EN_ECC_PIPE = "0" *) 
  (* C_EN_RDADDRA_CHG = "0" *) 
  (* C_EN_RDADDRB_CHG = "0" *) 
  (* C_EN_SAFETY_CKT = "0" *) 
  (* C_EN_SHUTDOWN_PIN = "0" *) 
  (* C_EN_SLEEP_PIN = "0" *) 
  (* C_EST_POWER_SUMMARY = "Estimated Power for IP     :     2.668 mW" *) 
  (* C_FAMILY = "artix7" *) 
  (* C_HAS_AXI_ID = "0" *) 
  (* C_HAS_ENA = "1" *) 
  (* C_HAS_ENB = "0" *) 
  (* C_HAS_INJECTERR = "0" *) 
  (* C_HAS_MEM_OUTPUT_REGS_A = "1" *) 
  (* C_HAS_MEM_OUTPUT_REGS_B = "0" *) 
  (* C_HAS_MUX_OUTPUT_REGS_A = "0" *) 
  (* C_HAS_MUX_OUTPUT_REGS_B = "0" *) 
  (* C_HAS_REGCEA = "0" *) 
  (* C_HAS_REGCEB = "0" *) 
  (* C_HAS_RSTA = "0" *) 
  (* C_HAS_RSTB = "0" *) 
  (* C_HAS_SOFTECC_INPUT_REGS_A = "0" *) 
  (* C_HAS_SOFTECC_OUTPUT_REGS_B = "0" *) 
  (* C_INITA_VAL = "0" *) 
  (* C_INITB_VAL = "0" *) 
  (* C_INIT_FILE = "block_rom.mem" *) 
  (* C_INIT_FILE_NAME = "block_rom.mif" *) 
  (* C_INTERFACE_TYPE = "0" *) 
  (* C_LOAD_INIT_FILE = "1" *) 
  (* C_MEM_TYPE = "3" *) 
  (* C_MUX_PIPELINE_STAGES = "0" *) 
  (* C_PRIM_TYPE = "1" *) 
  (* C_READ_DEPTH_A = "15" *) 
  (* C_READ_DEPTH_B = "15" *) 
  (* C_READ_LATENCY_A = "1" *) 
  (* C_READ_LATENCY_B = "1" *) 
  (* C_READ_WIDTH_A = "15" *) 
  (* C_READ_WIDTH_B = "15" *) 
  (* C_RSTRAM_A = "0" *) 
  (* C_RSTRAM_B = "0" *) 
  (* C_RST_PRIORITY_A = "CE" *) 
  (* C_RST_PRIORITY_B = "CE" *) 
  (* C_SIM_COLLISION_CHECK = "ALL" *) 
  (* C_USE_BRAM_BLOCK = "0" *) 
  (* C_USE_BYTE_WEA = "0" *) 
  (* C_USE_BYTE_WEB = "0" *) 
  (* C_USE_DEFAULT_DATA = "0" *) 
  (* C_USE_ECC = "0" *) 
  (* C_USE_SOFTECC = "0" *) 
  (* C_USE_URAM = "0" *) 
  (* C_WEA_WIDTH = "1" *) 
  (* C_WEB_WIDTH = "1" *) 
  (* C_WRITE_DEPTH_A = "15" *) 
  (* C_WRITE_DEPTH_B = "15" *) 
  (* C_WRITE_MODE_A = "WRITE_FIRST" *) 
  (* C_WRITE_MODE_B = "WRITE_FIRST" *) 
  (* C_WRITE_WIDTH_A = "15" *) 
  (* C_WRITE_WIDTH_B = "15" *) 
  (* C_XDEVICEFAMILY = "artix7" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  block_rom_blk_mem_gen_v8_4_11 U0
       (.addra(addra),
        .addrb({1'b0,1'b0,1'b0,1'b0}),
        .clka(clka),
        .clkb(1'b0),
        .dbiterr(NLW_U0_dbiterr_UNCONNECTED),
        .deepsleep(1'b0),
        .dina({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .dinb({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .douta(douta),
        .doutb(NLW_U0_doutb_UNCONNECTED[14:0]),
        .eccpipece(1'b0),
        .ena(ena),
        .enb(1'b0),
        .injectdbiterr(1'b0),
        .injectsbiterr(1'b0),
        .rdaddrecc(NLW_U0_rdaddrecc_UNCONNECTED[3:0]),
        .regcea(1'b1),
        .regceb(1'b1),
        .rsta(1'b0),
        .rsta_busy(NLW_U0_rsta_busy_UNCONNECTED),
        .rstb(1'b0),
        .rstb_busy(NLW_U0_rstb_busy_UNCONNECTED),
        .s_aclk(1'b0),
        .s_aresetn(1'b0),
        .s_axi_araddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arburst({1'b0,1'b0}),
        .s_axi_arid({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arready(NLW_U0_s_axi_arready_UNCONNECTED),
        .s_axi_arsize({1'b0,1'b0,1'b0}),
        .s_axi_arvalid(1'b0),
        .s_axi_awaddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awburst({1'b0,1'b0}),
        .s_axi_awid({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awready(NLW_U0_s_axi_awready_UNCONNECTED),
        .s_axi_awsize({1'b0,1'b0,1'b0}),
        .s_axi_awvalid(1'b0),
        .s_axi_bid(NLW_U0_s_axi_bid_UNCONNECTED[3:0]),
        .s_axi_bready(1'b0),
        .s_axi_bresp(NLW_U0_s_axi_bresp_UNCONNECTED[1:0]),
        .s_axi_bvalid(NLW_U0_s_axi_bvalid_UNCONNECTED),
        .s_axi_dbiterr(NLW_U0_s_axi_dbiterr_UNCONNECTED),
        .s_axi_injectdbiterr(1'b0),
        .s_axi_injectsbiterr(1'b0),
        .s_axi_rdaddrecc(NLW_U0_s_axi_rdaddrecc_UNCONNECTED[3:0]),
        .s_axi_rdata(NLW_U0_s_axi_rdata_UNCONNECTED[14:0]),
        .s_axi_rid(NLW_U0_s_axi_rid_UNCONNECTED[3:0]),
        .s_axi_rlast(NLW_U0_s_axi_rlast_UNCONNECTED),
        .s_axi_rready(1'b0),
        .s_axi_rresp(NLW_U0_s_axi_rresp_UNCONNECTED[1:0]),
        .s_axi_rvalid(NLW_U0_s_axi_rvalid_UNCONNECTED),
        .s_axi_sbiterr(NLW_U0_s_axi_sbiterr_UNCONNECTED),
        .s_axi_wdata({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_wlast(1'b0),
        .s_axi_wready(NLW_U0_s_axi_wready_UNCONNECTED),
        .s_axi_wstrb(1'b0),
        .s_axi_wvalid(1'b0),
        .sbiterr(NLW_U0_sbiterr_UNCONNECTED),
        .shutdown(1'b0),
        .sleep(1'b0),
        .wea(1'b0),
        .web(1'b0));
endmodule
`pragma protect begin_protected
`pragma protect version = 1
`pragma protect encrypt_agent = "XILINX"
`pragma protect encrypt_agent_info = "Xilinx Encryption Tool 2025.1"
`pragma protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
gydSV72FvW4hnoyUt6yZFJHfJqjRQWPUfYIuDKP0fpjrPOkLRbJGBr4Z9msYTvoIHRlYtXJ2YMY0
d1TIQb+FK4gKsTRru9wr397OxuFBsTRf4e+ZjpYZEdsnqYWcgMSzhN4yhPvO06GyZO15y/LKBxa8
3OKwxVlOLYXhv+sxdXg=

`pragma protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
WHB6Zbfa5Qi47krP9T4L8UnPOlr881dWx7UcYaZfNGIQQM0gadcoXbhucIpRaUuyOKxv6yhKveRN
h0l+N9+KX6rbZ6+TRhP9JAMuPhlpI7T42QtRv5zx9+m3ct5S0NMszbFaK8zeTAYra5BGP7BHmtkr
MpKfLK5sFyaTE/A7ACtAace9MwFTHDZdl9uUs4aY6KJlm6GaypKduiqkNugukJp5vlFPX/ZapJqG
KMtMhI6grhcuYb1FJrwRZ4jW7hs9HxddSdGLzsZ0HsBcO/qaCPTst+ZA0YIQfd5ULlFmPqq39FfO
p1P+2hEH2n+LycbMj5cn4Dxfqv2R8eucM78R3w==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
SmAzQA1VEuJXtJi5vXa2Jg7YvRqAJs6PX9HTZ1YqrJw4VfonBW3726gJ81BjlizpMkcf/Uk5sFIK
aPedVhEs4xCIZylz7gXYDshtytOA/pXUID2qV9nXr8qfI+FydSADUF3ScYDZmlkclFqlZrGq6DQ7
da3lJAzt2h/iR+cczrA=

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
iAph5JWb/chMQpLPX1UoLjQDxN5l2I8McM/k2xN5wRht7HXoE6F5yV8luDjn3zkI6vnfUYo7BaI1
mogRRx+R3XcwxvhHr+lngh4+/YLVex1TFncl+kiUMAsu3M/FjFSiqGMVMdKTNLDqr35DuZJVyuiF
lTwXob/KkbQDJiJjBEoxbt+968rKRKRyJGcqIjm4mqRBdqMcgo3HOJFG74SFsWAQrxvXfBhdLSG3
OfoLfls9XDojBjp7G83k0h82g1eeWgBfydm/OcX9o48Pst93NvI4ua8WShZL8MCvRWYqWZrrjrWi
cfUjXAF5SDACjq1/OU6arz/Idz6/a7AP/jmexw==

`pragma protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
BY49GZBxBT/gjZDPyaSWlti/sctckoR7jK6NuWdhnF9tiyNfVU7BqjjwxSnyMi0Uucv1BKHXC18h
8hQbFWnNtrq71ilURotXux7sssHlVJ2i1CsJWU18DOcBWxm2ai89uwvxDJh3TJkBJixB5KPvsDhL
lWOjTvZWPoR+Ixy+Tzo+U5Vx7z7SOakRwTrn3u7+c3vmCEBphE+HKeJExhBAoOEd0SXK5iwXaByW
D7Wb7zq6NNUmnCyaJ2BG9kGxLVsf+md7SlocuaFsYyaRZhwPyTucxIlz1tLYwcytKzx0ovoax3no
nYgzlzP/F0/PDWk9BqXgr/tuclc4EZYX0cf4ng==

`pragma protect key_keyowner="Xilinx", key_keyname="xilinxt_2025.1-2029.x", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
qGnCvL35qO7cbUEKCL50yDv1UvezcqBz601zctKop1954QlcjemzZWZHg1zJ00nJaToNdH2S8AKX
n8hNJvbQ+x5HEGL5DoSU9m5qjXd8xxocnZ0yzuZX/dGCT8kDn3gWJR2Gz13pT+w2LQUno1fX+MsC
ehgwvjBBT6GeYjdxHi+aybQUP9AblSxX/z3vh857SGCPohEWvghOgORCHAe45YD+ZWnL62FLxMM2
c+Ozq/Au/Q4q1Yzlzcfv8Mnsvg7OqOeEamQHbuYOfdkJUuYqOwsskEWW348u7FXtsf8m7P3pZyyz
IWyTDAW4igGguMPLHfbtK/twZx8ScJQmOKzglg==

`pragma protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Hz+6K8+wh5/fukU4ZWNDXGsq6hreSVCSPP67nA6kUz9Vpjy4TtTnOrrl1BWY0ivEC7Ldyw8VI60A
VO/WPlt409LdAZdMZGsEZ1JuTZ0m9LPcgu9CPCyoMECctmd8LHE+otY6etTmYABB9syY61rk2hrv
RgbcyT/HCK9TzWxSm+XMqvx2nvagCLkMDPh/JZv51fj2zcKaBPnxsz8rnDipaeo0fEyVRC3Y1F/V
U3RmXojBjIumPHSJkQ537dENJEIA0Ra65u8EM/+ItUn1bcryLcIbKy1xGadrHmHdHRUoRcAodO2C
B48bNVeL0VnGg8P9ACIB04lMNzn5p6A1tPOb4Q==

`pragma protect key_keyowner="Atrenta", key_keyname="ATR-SG-RSA-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=384)
`pragma protect key_block
YDpb+UeT0rJ543Q8wCo2xSS3gpVAT+JoStgBlV5IMjJoUOWkiOPn691FGChmDi3BTq5NxC73KHHR
1galACCjeTGq6cv+0Zc2Ocm1oobdrnSPHp7TMDr5Zle8FX6WywJCiGdoWBODggZSlbOASIK/PVfY
cZM2z60M6RSvzsi3TnYHiKYHpju8THVoSgRd6r31GcbiSy9TjjARERXan0OVc79jGuAg90mmDEEq
91eqmn6NZ9yLI2fgBjFUZbtFCpmJ8WGxOL1h39niWnRK3ZXnk8jcpnZUlxLbYTPO0Z3vVr1zrvcn
RVQloU0OLqg7M95zSs7NtX5Vzvb6jGbMehWV+WMMyxWmxL2XOwsAwPSeX2dI2r77pioY7X6VzH7f
/JxMAnq9udra3WGPsUkD1G0CvPkCC3zdxjpVaflY37ztX9UONhKtzMQa8lJc1IL8GhXRY3R9Lg2c
HIeXSGkpNNuFDqKT6Khe/6Casq+SjFJq+IH9IUtz6RUZTkbFb0Xhgm2P

`pragma protect key_keyowner="Cadence Design Systems.", key_keyname="CDS_RSA_KEY_VER_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Q+63zFEYw/LeMgxa7g8g79GGvSyIKDKD8RvvC4DHDQuGObf6n9OGZX4e17v/E/+EDEwUhsWQHFDI
Lp/aH+6fNRmhu9BEWVjxq2WRrQSl4eQjfIaSOXu2dlYh3JjRJwiUp4LteVh8RFAf5t5sRQO4dRIK
x+h28yliSgibaWEAv5FaJQ1EFbNwmgedAaSYjgf2A3afBUcBh5Uy9VHbW/zRzdhhJdsVNBjZYcFy
CVLOcf1toCRp8J4U5FlnFMOzFegUbdXFQhq2VmIhPRxWjrfTk6iR4BcMEN9UMij/5IHRAeBdksyD
CqEKsyFxosbI5KVMRZ1Ln75Zipn0JdsGekHkxg==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
DPUa5DLPYRWvbPnX0U412yoWvvvHyuq43DrYmDJGTK0cR5U4U6th8icYgizC1/hUAEzt19kM/hVa
zZh7bXSWACYLpcfhPY8dRTVGDZVjpbkraw0ceBryLP7jc6Jt5JdNw88tZtZpprCB7nQ25lUL82Hf
WTwL1ZqgGIvtfHhxO0JF5L5ES5giedwQ6u5ffXG3UB6ELcpQD1NvpW5lAz4mfXyvVDCAPZN581TF
tlAy79iKbPKlJ2zFn1BS2cuRIHHe2JRxwPo+0n5VD5CXVgg+lCYxTnCxI8CdyFaTumbs4IfAKwVI
wSN/btbwDUhW9hAHWHIRo+BpdJ4qeGcTDPKtsA==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-PREC-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
mf5hcf6JE6yLm0jNCQnHMVmogjLlPz6re0FwG67yvOJ3FuEorru0emIeAKEwgOoxjUYNWvcM7QAH
/UEeB2EIdjLl6glPAUda0HjtaCU2rdncVdM8k6DSMBggc4yo18Qx5F+1TD/RoBgoo0jNkMdDy6wJ
JHjqlN+R01z3yYIMQ9f2z6ZaYncbBYEp4+YAb7g1D7CSMxP5cFRpQznRpYp0JwqJfT9CHzlKgdab
8B288NxeLM66iYodiTS+GSRGLGtDWXpz9yeiuiPe6kJxae2GJyHIMSfluO/0Slc3m24DQNdbojf8
jdc0G2UnrDe5mCUTfYiDmpOWTUJOdYo0FK0N2g==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 19584)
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
