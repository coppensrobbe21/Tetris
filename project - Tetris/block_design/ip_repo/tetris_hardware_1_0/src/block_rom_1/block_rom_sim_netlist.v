// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.1 (win64) Build 6140274 Thu May 22 00:12:29 MDT 2025
// Date        : Sun Dec  7 14:22:56 2025
// Host        : XANDERDESAE6EEE running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim {y:/Soc/project -
//               Tetris/block_design/ip_repo/tetris_hardware_1_0/src/block_rom_1/block_rom_sim_netlist.v}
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
