library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Stein_Datapath is
    Port (
        clk          : in  std_logic;
        reset        : in  std_logic;
        A_in         : in  unsigned(15 downto 0);
        B_in         : in  unsigned(15 downto 0);
        load_inputs  : in  std_logic;
        shift_A      : in  std_logic;
        shift_B      : in  std_logic;
        shift_both   : in  std_logic;
        inc_k        : in  std_logic;
        do_swap      : in  std_logic;
        do_sub       : in  std_logic;
        load_result  : in  std_logic;
        A_even       : out std_logic;
        B_even       : out std_logic;
        A_lt_B       : out std_logic;
        A_eq_B       : out std_logic;
        B_zero       : out std_logic;
        result       : out unsigned(15 downto 0)
    );
end Stein_Datapath;

architecture Behavioral of Stein_Datapath is
    signal reg_A, reg_B : unsigned(15 downto 0);
    signal reg_k        : unsigned(4 downto 0);
begin
    A_even <= not reg_A(0);
    B_even <= not reg_B(0);
    A_lt_B <= '1' when reg_A < reg_B else '0';
    A_eq_B <= '1' when reg_A = reg_B else '0';
    B_zero <= '1' when reg_B = 0 else '0';

    process(clk)
    begin
        if rising_edge(clk) then
            if reset = '1' then
                reg_A <= (others => '0');
                reg_B <= (others => '0');
                reg_k <= (others => '0');
                result <= (others => '0');
            else
                if load_inputs = '1' then
                    reg_A <= A_in;
                    reg_B <= B_in;
                    reg_k <= (others => '0');
                elsif shift_both = '1' then
                    reg_A <= reg_A srl 1;
                    reg_B <= reg_B srl 1;
                elsif shift_A = '1' then
                    reg_A <= reg_A srl 1;
                elsif shift_B = '1' then
                    reg_B <= reg_B srl 1;
                elsif do_swap = '1' then
                    reg_A <= reg_B;
                    reg_B <= reg_A;
                elsif do_sub = '1' then
                    reg_A <= reg_A - reg_B;
                end if;

                if inc_k = '1' then
                    reg_k <= reg_k + 1;
                end if;

                if load_result = '1' then
                    result <= reg_A sll to_integer(reg_k);
                end if;
            end if;
        end if;
    end process;
end Behavioral;