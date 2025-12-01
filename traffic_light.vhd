--Traffic light controller - laboratory exercise
--Lab partner: https://github.com/Desamax1

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity traffic_light is
    port (
        reset: in std_logic;
        clk: in std_logic;
        
        rc: out std_logic;
        yc: out std_logic;
        gc: out std_logic;
        
        rp: out std_logic;
        gp: out std_logic
        );
end traffic_light;
    
architecture Behavioral of traffic_light is

    constant C_SECOND: integer := 8; --ticks/second
    
    signal counter: integer := 0; 
    signal time_since_last_state_change: integer := 0;
    
    type State_t is (redRed1, redGreen, redRed2, redYellowRed, greenRed, yellowRed);
    signal state_reg: State_t := redRed1;
    signal next_state: State_t := redGreen;

begin

    STATE_UPDATE: process(clk , reset)
    begin
        if reset = '1' then
            state_reg <= redRed1;
            time_since_last_state_change <= 0;
            
        elsif rising_edge(clk) then
            if counter = C_SECOND-1 then
                counter <= 0;
                
                if next_state /= state_reg then
                    state_reg <= next_state;
                    time_since_last_state_change <= 0;
                else
                    time_since_last_state_change <= time_since_last_state_change + 1;
                end if;
            else
                counter <= counter + 1;
            end if;
        end if;
    end process STATE_UPDATE;

    
    NEXT_STATE_COMB : process(state_reg, time_since_last_state_change)
    begin
        next_state <= state_reg;
        case state_reg is
            when redRed1 =>
                if time_since_last_state_change = 1  then
                    next_state <= redGreen;
                end if;
    
            when redGreen =>
                if time_since_last_state_change = 6 then
                    next_state <= redRed2;
                end if;
    
            when redRed2 =>
                if time_since_last_state_change = 1 then
                    next_state <= redYellowRed;
                end if;
    
            when redYellowRed =>
                if time_since_last_state_change = 0 then
                    next_state <= greenRed;
                end if;
    
            when greenRed =>
                if time_since_last_state_change = 8 then
                    next_state <= yellowRed;
                end if;
    
            when yellowRed =>
                if time_since_last_state_change = 0 then
                    next_state <= redRed1;
                end if;
        end case;
    end process;
    
    HANDLE_OUTPUTS: process (state_reg) is
    begin
        case state_reg is
            when redRed1 => 
                rc <= '1';
                yc <= '0';
                gc <= '0';
                
                rp <= '1';
                gp <= '0';
            
            when redGreen => 
                rc <= '1';
                yc <= '0';
                gc <= '0';
                
                rp <= '0';
                gp <= '1';
            
            when redRed2 =>
                rc <= '1';
                yc <= '0';
                gc <= '0';
                
                rp <= '1';
                gp <= '0';
                
            when redYellowRed =>
                rc <= '1';
                yc <= '1';
                gc <= '0';
                
                rp <= '1';
                gp <= '0';
                
            when greenRed  =>
                rc <= '0';
                yc <= '0';
                gc <= '1';
                
                rp <= '1';
                gp <= '0';
                
            when yellowRed =>
                rc <= '0';
                yc <= '1';
                gc <= '0';
                
                rp <= '1';
                gp <= '0';
        end case;           
    end process HANDLE_OUTPUTS;
end Behavioral;