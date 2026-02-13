library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Stein_Top is
    Port (
        clk, reset, start : in std_logic;
        A_in, B_in       : in unsigned(15 downto 0);
        result           : out unsigned(15 downto 0);
        done             : out std_logic
    );
end Stein_Top;

architecture rtl of Stein_Top is
    signal shift_A, shift_B, shift_both, inc_k, load_inputs, do_swap, do_sub, load_result : std_logic;
    signal A_even, B_even, A_lt_B, A_eq_B, B_zero : std_logic;
begin
    DP: entity work.Stein_Datapath port map (
        clk=>clk, reset=>reset, A_in=>A_in, B_in=>B_in, load_inputs=>load_inputs,
        shift_A=>shift_A, shift_B=>shift_B, shift_both=>shift_both, inc_k=>inc_k,
        do_swap=>do_swap, do_sub=>do_sub, load_result=>load_result, A_even=>A_even,
        B_even=>B_even, A_lt_B=>A_lt_B, A_eq_B=>A_eq_B, B_zero=>B_zero, result=>result
    );
    CTRL: entity work.Stein_Controller port map (
        clk=>clk, reset=>reset, start=>start, A_even=>A_even, B_even=>B_even,
        A_lt_B=>A_lt_B, A_eq_B=>A_eq_B, B_zero=>B_zero, load_inputs=>load_inputs,
        shift_A=>shift_A, shift_B=>shift_B, shift_both=>shift_both, inc_k=>inc_k,
        do_swap=>do_swap, do_sub=>do_sub, load_result=>load_result, done=>done
    );
end rtl;