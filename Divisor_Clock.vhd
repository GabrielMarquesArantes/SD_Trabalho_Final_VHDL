library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Divisor_Clock is
    Port (
        Clock_in : in STD_LOGIC; -- Clock de entrada (100 MHz)
        Reset : in STD_LOGIC;    -- Reset
        Clock_out : out STD_LOGIC -- Clock de saída (1 Hz)
    );
end Divisor_Clock;

architecture Behavioral of Divisor_Clock is
    -- Constante para dividir o clock
    constant DIVISOR : unsigned(31 downto 0) := to_unsigned(50_000_000, 32); -- 100 MHz -> 1 Hz (50 milhões)
    signal Counter : unsigned(31 downto 0) := (others => '0'); -- Contador para o clock
    signal Temp_Clock : STD_LOGIC := '0'; -- Sinal temporário para o clock dividido
begin
    process(Clock_in, Reset)
    begin
        if Reset = '1' then
            -- Reseta o contador e o clock temporário
            Counter <= (others => '0');
            Temp_Clock <= '0';
        elsif rising_edge(Clock_in) then
            -- Incrementa o contador
            if Counter >= DIVISOR - 1 then
                Counter <= (others => '0'); -- Reinicia o contador
                Temp_Clock <= not Temp_Clock; -- Alterna o clock de saída
            else
                Counter <= Counter + 1;
            end if;
        end if;
    end process;

    -- Assigna o clock temporário ao clock de saída
    Clock_out <= Temp_Clock;
end Behavioral;
