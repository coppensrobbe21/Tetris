// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.1 (win64) Build 6140274 Thu May 22 00:12:29 MDT 2025
// Date        : Sun Dec  7 21:15:21 2025
// Host        : RobbeC running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ block_rom_sim_netlist.v
// Design      : block_rom
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a35tcpg236-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "block_rom,blk_mem_gen_v8_4_11,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "blk_mem_gen_v8_4_11,Vivado 2025.1" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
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
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_blk_mem_gen_v8_4_11 U0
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 19648)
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
