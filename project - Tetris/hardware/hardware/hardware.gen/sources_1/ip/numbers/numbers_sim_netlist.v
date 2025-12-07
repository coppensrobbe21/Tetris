// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.1 (win64) Build 6140274 Thu May 22 00:12:29 MDT 2025
// Date        : Fri Nov 28 11:49:15 2025
// Host        : XANDERDESAE6EEE running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top numbers -prefix
//               numbers_ numbers_sim_netlist.v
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 34800)
`pragma protect data_block
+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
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
