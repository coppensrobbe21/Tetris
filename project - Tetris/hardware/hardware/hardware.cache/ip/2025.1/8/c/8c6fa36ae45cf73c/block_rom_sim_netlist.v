// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.1 (win64) Build 6140274 Thu May 22 00:12:29 MDT 2025
// Date        : Sat Dec  6 23:09:42 2025
// Host        : XANDERDESAE6EEE running 64-bit major release  (build 9200)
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
