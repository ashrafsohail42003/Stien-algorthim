library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Stein_Controller is
    Port (
        clk, reset, start : in std_logic;
        A_even, B_even    : in std_logic;
        A_lt_B, A_eq_B    : in std_logic;
        B_zero            : in std_logic;
        load_inputs       : out std_logic;
        shift_A, shift_B  : out std_logic;
        shift_both, inc_k : out std_logic;
        do_swap, do_sub   : out std_logic;
        load_result, done : out std_logic
    );
end Stein_Controller;

architecture Behavioral of Stein_Controller is
    type state_type is (S_IDLE, S_LOAD, S_PRE_CHECK, S_BOTH_EVEN, S_A_EVEN, S_B_EVEN, S_COMPARE, S_SWAP, S_SUB, S_FINISH);
    signal state : state_type;
begin
    process(clk) begin
        if rising_edge(clk) then
            if reset = '1' then state <= S_IDLE;
            else
                case state is
                    when S_IDLE     => if start = '1' then state <= S_LOAD; end if;
                    when S_LOAD     => state <= S_PRE_CHECK;
                    when S_PRE_CHECK=> if B_zero = '1' then state <= S_FINISH; else state <= S_BOTH_EVEN; end if;
                    when S_BOTH_EVEN=> if A_even = '1' and B_even = '1' then state <= S_BOTH_EVEN; else state <= S_A_EVEN; end if;
                    when S_A_EVEN   => if A_even = '1' then state <= S_A_EVEN; else state <= S_B_EVEN; end if;
                    when S_B_EVEN   => if B_even = '1' then state <= S_B_EVEN; else state <= S_COMPARE; end if;
                    when S_COMPARE  => if A_eq_B = '1' then state <= S_FINISH; elsif A_lt_B = '1' then state <= S_SWAP; else state <= S_SUB; end if;
                    when S_SWAP     => state <= S_SUB;
                    when S_SUB      => state <= S_A_EVEN;
                    when S_FINISH   => if start = '0' then state <= S_IDLE; end if;
                end case;
            end if;
        end if;
    end process;

    load_inputs <= '1' when state = S_LOAD else '0';
    shift_both  <= '1' when state = S_BOTH_EVEN and A_even = '1' and B_even = '1' else '0';
    inc_k       <= '1' when state = S_BOTH_EVEN and A_even = '1' and B_even = '1' else '0';
    shift_A     <= '1' when (state = S_A_EVEN and A_even = '1') else '0';
    shift_B     <= '1' when (state = S_B_EVEN and B_even = '1') else '0';
    do_swap     <= '1' when state = S_SWAP else '0';
    do_sub      <= '1' when state = S_SUB else '0';
    load_result <= '1' when state = S_FINISH else '0';
    done        <= '1' when state = S_FINISH else '0';
end Behavioral;