library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Stein_TB is
end Stein_TB;

architecture sim of Stein_TB is
    signal clk: std_logic := '0';
    signal reset, start, done: std_logic := '0';
    signal A_in, B_in, result: unsigned(15 downto 0);
begin
    UUT: entity work.Stein_Top port map(clk, reset, start, A_in, B_in, result, done);
    clk <= not clk after 5 ns;

    process begin
        reset <= '1'; wait for 20 ns;
        reset <= '0';
        A_in <= to_unsigned(270, 16);
        B_in <= to_unsigned(192, 16);
        start <= '1'; wait for 10 ns;
        start <= '0';
        wait until done = '1';
        assert result = 6 report "FAILED" severity error;
        if result = 6 then report "TEST PASSED: GCD is 6"; end if;
        wait;
    end process;
end sim;