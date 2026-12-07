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

-- DATE "01/01/2024 00:28:14"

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

ENTITY 	button_led IS
    PORT (
	button1 : IN std_logic;
	button2 : IN std_logic;
	button_all : IN std_logic_vector(3 TO 8);
	led1 : OUT std_logic;
	led2 : OUT std_logic;
	led_all : OUT std_logic_vector(3 TO 8)
	);
END button_led;

-- Design Ports Information
-- led1	=>  Location: PIN_G16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- led2	=>  Location: PIN_F9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- led_all[8]	=>  Location: PIN_K11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- led_all[7]	=>  Location: PIN_A3,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- led_all[6]	=>  Location: PIN_C3,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- led_all[5]	=>  Location: PIN_B7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- led_all[4]	=>  Location: PIN_J16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- led_all[3]	=>  Location: PIN_D15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- button1	=>  Location: PIN_E16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- button2	=>  Location: PIN_E15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- button_all[8]	=>  Location: PIN_L13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- button_all[7]	=>  Location: PIN_B14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- button_all[6]	=>  Location: PIN_B3,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- button_all[5]	=>  Location: PIN_C6,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- button_all[4]	=>  Location: PIN_J11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- button_all[3]	=>  Location: PIN_D16,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF button_led IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_button1 : std_logic;
SIGNAL ww_button2 : std_logic;
SIGNAL ww_button_all : std_logic_vector(3 TO 8);
SIGNAL ww_led1 : std_logic;
SIGNAL ww_led2 : std_logic;
SIGNAL ww_led_all : std_logic_vector(3 TO 8);
SIGNAL \led1~output_o\ : std_logic;
SIGNAL \led2~output_o\ : std_logic;
SIGNAL \led_all[8]~output_o\ : std_logic;
SIGNAL \led_all[7]~output_o\ : std_logic;
SIGNAL \led_all[6]~output_o\ : std_logic;
SIGNAL \led_all[5]~output_o\ : std_logic;
SIGNAL \led_all[4]~output_o\ : std_logic;
SIGNAL \led_all[3]~output_o\ : std_logic;
SIGNAL \button1~input_o\ : std_logic;
SIGNAL \button2~input_o\ : std_logic;
SIGNAL \button_all[8]~input_o\ : std_logic;
SIGNAL \button_all[7]~input_o\ : std_logic;
SIGNAL \button_all[6]~input_o\ : std_logic;
SIGNAL \button_all[5]~input_o\ : std_logic;
SIGNAL \button_all[4]~input_o\ : std_logic;
SIGNAL \button_all[3]~input_o\ : std_logic;

BEGIN

ww_button1 <= button1;
ww_button2 <= button2;
ww_button_all <= button_all;
led1 <= ww_led1;
led2 <= ww_led2;
led_all <= ww_led_all;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

-- Location: IOOBUF_X34_Y17_N23
\led1~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \button1~input_o\,
	devoe => ww_devoe,
	o => \led1~output_o\);

-- Location: IOOBUF_X23_Y24_N16
\led2~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \button2~input_o\,
	devoe => ww_devoe,
	o => \led2~output_o\);

-- Location: IOOBUF_X34_Y6_N16
\led_all[8]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \button_all[8]~input_o\,
	devoe => ww_devoe,
	o => \led_all[8]~output_o\);

-- Location: IOOBUF_X3_Y24_N16
\led_all[7]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \button_all[7]~input_o\,
	devoe => ww_devoe,
	o => \led_all[7]~output_o\);

-- Location: IOOBUF_X1_Y24_N2
\led_all[6]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \button_all[6]~input_o\,
	devoe => ww_devoe,
	o => \led_all[6]~output_o\);

-- Location: IOOBUF_X11_Y24_N9
\led_all[5]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \button_all[5]~input_o\,
	devoe => ww_devoe,
	o => \led_all[5]~output_o\);

-- Location: IOOBUF_X34_Y9_N2
\led_all[4]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \button_all[4]~input_o\,
	devoe => ww_devoe,
	o => \led_all[4]~output_o\);

-- Location: IOOBUF_X34_Y19_N2
\led_all[3]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \button_all[3]~input_o\,
	devoe => ww_devoe,
	o => \led_all[3]~output_o\);

-- Location: IOIBUF_X34_Y12_N8
\button1~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_button1,
	o => \button1~input_o\);

-- Location: IOIBUF_X34_Y12_N1
\button2~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_button2,
	o => \button2~input_o\);

-- Location: IOIBUF_X34_Y8_N22
\button_all[8]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_button_all(8),
	o => \button_all[8]~input_o\);

-- Location: IOIBUF_X28_Y24_N8
\button_all[7]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_button_all(7),
	o => \button_all[7]~input_o\);

-- Location: IOIBUF_X3_Y24_N22
\button_all[6]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_button_all(6),
	o => \button_all[6]~input_o\);

-- Location: IOIBUF_X9_Y24_N8
\button_all[5]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_button_all(5),
	o => \button_all[5]~input_o\);

-- Location: IOIBUF_X34_Y9_N22
\button_all[4]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_button_all(4),
	o => \button_all[4]~input_o\);

-- Location: IOIBUF_X34_Y19_N8
\button_all[3]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_button_all(3),
	o => \button_all[3]~input_o\);

ww_led1 <= \led1~output_o\;

ww_led2 <= \led2~output_o\;

ww_led_all(8) <= \led_all[8]~output_o\;

ww_led_all(7) <= \led_all[7]~output_o\;

ww_led_all(6) <= \led_all[6]~output_o\;

ww_led_all(5) <= \led_all[5]~output_o\;

ww_led_all(4) <= \led_all[4]~output_o\;

ww_led_all(3) <= \led_all[3]~output_o\;
END structure;


