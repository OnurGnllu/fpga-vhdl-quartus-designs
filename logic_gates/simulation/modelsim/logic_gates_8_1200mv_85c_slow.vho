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

-- DATE "01/01/2024 13:43:22"

-- 
-- Device: Altera EP4CE22F17C8 Package FBGA256
-- 

-- 
-- This VHDL file should be used for ModelSim-Altera (VHDL) only
-- 

LIBRARY CYCLONEIVE;
LIBRARY IEEE;
USE CYCLONEIVE.CYCLONEIVE_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	logic_gates IS
    PORT (
	A_input : IN std_logic;
	B_input : IN std_logic;
	C_output : OUT std_logic;
	button_and : IN std_logic;
	button_or : IN std_logic;
	button_nor : IN std_logic
	);
END logic_gates;

-- Design Ports Information
-- C_output	=>  Location: PIN_L3,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- button_or	=>  Location: PIN_N2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- button_nor	=>  Location: PIN_N1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- button_and	=>  Location: PIN_J1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- A_input	=>  Location: PIN_P2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- B_input	=>  Location: PIN_B3,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF logic_gates IS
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
SIGNAL ww_C_output : std_logic;
SIGNAL ww_button_and : std_logic;
SIGNAL ww_button_or : std_logic;
SIGNAL ww_button_nor : std_logic;
SIGNAL \C_output~output_o\ : std_logic;
SIGNAL \button_nor~input_o\ : std_logic;
SIGNAL \button_or~input_o\ : std_logic;
SIGNAL \button_and~input_o\ : std_logic;
SIGNAL \A_input~input_o\ : std_logic;
SIGNAL \B_input~input_o\ : std_logic;
SIGNAL \C_output~0_combout\ : std_logic;
SIGNAL \C_output~1_combout\ : std_logic;

BEGIN

ww_A_input <= A_input;
ww_B_input <= B_input;
C_output <= ww_C_output;
ww_button_and <= button_and;
ww_button_or <= button_or;
ww_button_nor <= button_nor;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

-- Location: IOOBUF_X0_Y10_N23
\C_output~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \C_output~1_combout\,
	devoe => ww_devoe,
	o => \C_output~output_o\);

-- Location: IOIBUF_X0_Y7_N1
\button_nor~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_button_nor,
	o => \button_nor~input_o\);

-- Location: IOIBUF_X0_Y8_N22
\button_or~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_button_or,
	o => \button_or~input_o\);

-- Location: IOIBUF_X0_Y15_N8
\button_and~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_button_and,
	o => \button_and~input_o\);

-- Location: IOIBUF_X0_Y4_N15
\A_input~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_A_input,
	o => \A_input~input_o\);

-- Location: IOIBUF_X3_Y34_N1
\B_input~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_B_input,
	o => \B_input~input_o\);

-- Location: LCCOMB_X1_Y8_N0
\C_output~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \C_output~0_combout\ = (\A_input~input_o\ & ((\B_input~input_o\) # (!\button_and~input_o\))) # (!\A_input~input_o\ & (!\button_and~input_o\ & \B_input~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111100001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \A_input~input_o\,
	datac => \button_and~input_o\,
	datad => \B_input~input_o\,
	combout => \C_output~0_combout\);

-- Location: LCCOMB_X1_Y8_N10
\C_output~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \C_output~1_combout\ = (\button_or~input_o\ & (((\C_output~0_combout\)))) # (!\button_or~input_o\ & ((\button_and~input_o\ & ((\C_output~0_combout\))) # (!\button_and~input_o\ & (\button_nor~input_o\ & !\C_output~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \button_nor~input_o\,
	datab => \button_or~input_o\,
	datac => \button_and~input_o\,
	datad => \C_output~0_combout\,
	combout => \C_output~1_combout\);

ww_C_output <= \C_output~output_o\;
END structure;


