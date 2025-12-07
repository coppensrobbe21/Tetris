// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.1 (win64) Build 6140274 Thu May 22 00:12:29 MDT 2025
// Date        : Sun Dec  7 13:15:54 2025
// Host        : XANDERDESAE6EEE running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim {y:/Soc/project -
//               Tetris/block_design/ip_repo/tetris_hardware_1_0/src/numbers/numbers_sim_netlist.v}
// Design      : numbers
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a35tcpg236-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "numbers,blk_mem_gen_v8_4_11,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "blk_mem_gen_v8_4_11,Vivado 2025.1" *) 
(* NotValidForBitStream *)
module numbers
   (clka,
    addra,
    douta);
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA CLK" *) (* x_interface_mode = "slave BRAM_PORTA" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTA, MEM_ADDRESS_MODE BYTE_ADDRESS, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE OTHER, READ_LATENCY 1" *) input clka;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA ADDR" *) input [11:0]addra;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DOUT" *) output [11:0]douta;

  wire [11:0]addra;
  wire clka;
  wire [11:0]douta;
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
  wire [11:0]NLW_U0_doutb_UNCONNECTED;
  wire [11:0]NLW_U0_rdaddrecc_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_bid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_bresp_UNCONNECTED;
  wire [11:0]NLW_U0_s_axi_rdaddrecc_UNCONNECTED;
  wire [11:0]NLW_U0_s_axi_rdata_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_rid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_rresp_UNCONNECTED;

  (* C_ADDRA_WIDTH = "12" *) 
  (* C_ADDRB_WIDTH = "12" *) 
  (* C_ALGORITHM = "1" *) 
  (* C_AXI_ID_WIDTH = "4" *) 
  (* C_AXI_SLAVE_TYPE = "0" *) 
  (* C_AXI_TYPE = "1" *) 
  (* C_BYTE_SIZE = "9" *) 
  (* C_COMMON_CLK = "0" *) 
  (* C_COUNT_18K_BRAM = "1" *) 
  (* C_COUNT_36K_BRAM = "1" *) 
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
  (* C_EST_POWER_SUMMARY = "Estimated Power for IP     :     3.511199 mW" *) 
  (* C_FAMILY = "artix7" *) 
  (* C_HAS_AXI_ID = "0" *) 
  (* C_HAS_ENA = "0" *) 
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
  (* C_INIT_FILE = "numbers.mem" *) 
  (* C_INIT_FILE_NAME = "numbers.mif" *) 
  (* C_INTERFACE_TYPE = "0" *) 
  (* C_LOAD_INIT_FILE = "1" *) 
  (* C_MEM_TYPE = "3" *) 
  (* C_MUX_PIPELINE_STAGES = "0" *) 
  (* C_PRIM_TYPE = "1" *) 
  (* C_READ_DEPTH_A = "2560" *) 
  (* C_READ_DEPTH_B = "2560" *) 
  (* C_READ_LATENCY_A = "1" *) 
  (* C_READ_LATENCY_B = "1" *) 
  (* C_READ_WIDTH_A = "12" *) 
  (* C_READ_WIDTH_B = "12" *) 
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
  (* C_WRITE_DEPTH_A = "2560" *) 
  (* C_WRITE_DEPTH_B = "2560" *) 
  (* C_WRITE_MODE_A = "WRITE_FIRST" *) 
  (* C_WRITE_MODE_B = "WRITE_FIRST" *) 
  (* C_WRITE_WIDTH_A = "12" *) 
  (* C_WRITE_WIDTH_B = "12" *) 
  (* C_XDEVICEFAMILY = "artix7" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  numbers_blk_mem_gen_v8_4_11 U0
       (.addra(addra),
        .addrb({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .clka(clka),
        .clkb(1'b0),
        .dbiterr(NLW_U0_dbiterr_UNCONNECTED),
        .deepsleep(1'b0),
        .dina({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .dinb({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .douta(douta),
        .doutb(NLW_U0_doutb_UNCONNECTED[11:0]),
        .eccpipece(1'b0),
        .ena(1'b0),
        .enb(1'b0),
        .injectdbiterr(1'b0),
        .injectsbiterr(1'b0),
        .rdaddrecc(NLW_U0_rdaddrecc_UNCONNECTED[11:0]),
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
        .s_axi_rdaddrecc(NLW_U0_s_axi_rdaddrecc_UNCONNECTED[11:0]),
        .s_axi_rdata(NLW_U0_s_axi_rdata_UNCONNECTED[11:0]),
        .s_axi_rid(NLW_U0_s_axi_rid_UNCONNECTED[3:0]),
        .s_axi_rlast(NLW_U0_s_axi_rlast_UNCONNECTED),
        .s_axi_rready(1'b0),
        .s_axi_rresp(NLW_U0_s_axi_rresp_UNCONNECTED[1:0]),
        .s_axi_rvalid(NLW_U0_s_axi_rvalid_UNCONNECTED),
        .s_axi_sbiterr(NLW_U0_s_axi_sbiterr_UNCONNECTED),
        .s_axi_wdata({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 35088)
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
