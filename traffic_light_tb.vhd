library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity traffic_light_tb is
end traffic_light_tb;

architecture Behavioral of traffic_light_tb is

    constant C_CLK_PERIOD: time := 125ms;
    
    constant C_time_mult: integer := integer(1 sec / C_CLK_PERIOD);
    
    signal reset: std_logic := '0';
    signal clk: std_logic := '1';
    
    signal rc: std_logic;
    signal yc: std_logic;
    signal gc: std_logic;
    signal rp: std_logic;
    signal gp: std_logic;

begin
    DUT : entity work.traffic_light 
            port map (
                clk => clk,
                reset => reset,
                rc => rc,
                yc => yc,
                gc => gc,
                rp => rp,
                gp => gp
                );
    
    clk <= not clk after C_CLK_PERIOD/2;
    
    STIMULUS: process is
    begin
        reset <= '0';
        wait for C_CLK_PERIOD * C_time_mult * 22;
        reset <= '0';
        wait for C_CLK_PERIOD * C_time_mult  * 2;
        reset <= '0';
        wait;
    end process STIMULUS;
end Behavioral;