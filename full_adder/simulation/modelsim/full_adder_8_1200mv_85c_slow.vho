-- Copyright (C) 1991-2013 Altera Corporation
-- Your use of Altera Corporation's design tools, logic functions 
-- and other software and tools, and its AMPP partner logic 
-- functions, and any output files from any of the foregoing 
-- (including device programming or simulation files), and any 
-- associated documentation or information are expressly subject 
-- to the terms and conditions of the Altera Program License 
-- Subscription Agreement, Altera MegaCore Function License 
-- Agreement, or other applicable license agreement, including, 
-- without limitation, that your use is for the sole purpose of 
-- programming logic devices manufactured by Altera and sold by 
-- Altera or its authorized distributors.  Please refer to the 
-- applicable agreement for further details.

-- VENDOR "Altera"
-- PROGRAM "Quartus II 64-Bit"
-- VERSION "Version 13.1.0 Build 162 10/23/2013 SJ Web Edition"

-- DATE "01/01/2024 15:55:27"

-- 
-- Device: Altera EP4CE6F17C8 Package FBGA256
-- 

-- 
-- This VHDL file should be used for ModelSim-Altera (VHDL) only
-- 

LIBRARY CYCLONEIVE;
LIBRARY IEEE;
USE CYCLONEIVE.CYCLONEIVE_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	full_adder IS
    PORT (
	A_input : IN std_logic;
	B_input : IN std_logic;
	C_input : IN std_logic;
	Sum_output : OUT std_logic;
	Carry_output : OUT std_logic
	);
END full_adder;

-- Design Ports Information
-- Sum_output	=>  Location: PIN_B1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Carry_output	=>  Location: PIN_J1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- C_input	=>  Location: PIN_F3,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- A_input	=>  Location: PIN_F2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- B_input	=>  Location: PIN_K6,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF full_adder IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_A_input : std_logic;
SIGNAL ww_B_input : std_logic;
SIGNAL ww_C_input : std_logic;
SIGNAL ww_Sum_output : std_logic;
SIGNAL ww_Carry_output : std_logic;
SIGNAL \Sum_output~output_o\ : std_logic;
SIGNAL \Carry_output~output_o\ : std_logic;
SIGNAL \B_input~input_o\ : std_logic;
SIGNAL \A_input~input_o\ : std_logic;
SIGNAL \C_input~input_o\ : std_logic;
SIGNAL \half2|Carry_output1~combout\ : std_logic;
SIGNAL \Carry_output~0_combout\ : std_logic;

BEGIN

ww_A_input <= A_input;
ww_B_input <= B_input;
ww_C_input <= C_input;
Sum_output <= ww_Sum_output;
Carry_output <= ww_Carry_output;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

-- Location: IOOBUF_X0_Y22_N2
\Sum_output~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \half2|Carry_output1~combout\,
	devoe => ww_devoe,
	o => \Sum_output~output_o\);

-- Location: IOOBUF_X0_Y10_N16
\Carry_output~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Carry_output~0_combout\,
	devoe => ww_devoe,
	o => \Carry_output~output_o\);

-- Location: IOIBUF_X0_Y9_N1
\B_input~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_B_input,
	o => \B_input~input_o\);

-- Location: IOIBUF_X0_Y19_N15
\A_input~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_A_input,
	o => \A_input~input_o\);

-- Location: IOIBUF_X0_Y21_N8
\C_input~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_C_input,
	o => \C_input~input_o\);

-- Location: LCCOMB_X1_Y21_N0
\half2|Carry_output1\ : cycloneive_lcell_comb
-- Equation(s):
-- \half2|Carry_output1~combout\ = (\C_input~input_o\ & (\B_input~input_o\ $ (\A_input~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \B_input~input_o\,
	datac => \A_input~input_o\,
	datad => \C_input~input_o\,
	combout => \half2|Carry_output1~combout\);

-- Location: LCCOMB_X1_Y21_N26
\Carry_output~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Carry_output~0_combout\ = (\B_input~input_o\ & ((\A_input~input_o\) # (!\C_input~input_o\))) # (!\B_input~input_o\ & (\A_input~input_o\ $ (\C_input~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001111111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \B_input~input_o\,
	datac => \A_input~input_o\,
	datad => \C_input~input_o\,
	combout => \Carry_output~0_combout\);

ww_Sum_output <= \Sum_output~output_o\;

ww_Carry_output <= \Carry_output~output_o\;
END structure;


