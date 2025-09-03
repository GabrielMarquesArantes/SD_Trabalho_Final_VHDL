library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Registrador is
    Port (
        Clock : in STD_LOGIC; -- Clock para sincronização
        Reset : in STD_LOGIC; -- Reset para limpar o registrador
        Load : in STD_LOGIC; -- Sinal de controle para carregar o valor
        Dado : in STD_LOGIC_VECTOR(7 downto 0); -- Entrada: Resultado da ULA
        Q : out STD_LOGIC_VECTOR(7 downto 0) -- Saída: Valor armazenado no registrador
    );
end Registrador;

architecture Behavioral of Registrador is
    -- Sinal interno para armazenar o valor
    signal Valor : STD_LOGIC_VECTOR(7 downto 0) := (others => '0');
begin
    process(Clock, Reset)
    begin
        if Reset = '1' then
            -- Reset do registrador: zera o valor
            Valor <= (others => '0');
        elsif rising_edge(Clock) then
            if Load = '1' then
                -- Carrega o novo valor no registrador
                Valor <= Dado;
            end if;
        end if;
    end process;

    -- A saída Q reflete o valor armazenado
    Q <= Valor;
end Behavioral;
