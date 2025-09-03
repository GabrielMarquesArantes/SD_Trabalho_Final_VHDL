library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;


entity ULA is
    Port (
        X : in STD_LOGIC_VECTOR(7 downto 0); -- Operando X
        Y : in STD_LOGIC_VECTOR(7 downto 0); -- Operando Y
        Op : in STD_LOGIC_VECTOR(2 downto 0); -- Sinal de controle para a operação
        Resultado : out STD_LOGIC_VECTOR(7 downto 0) -- Resultado da operação
    );
end ULA;

architecture Behavioral of ULA is
begin
    process(X, Y, Op)
    begin
        case Op is
            when "000" => -- Soma
                Resultado <= X + Y;
            when "001" => -- AND
                Resultado <= X and Y;
            when "010" => -- OR
                Resultado <= X or Y;
            when "011" => -- NOT
                Resultado <= not X;
            when "100" => -- Transferência de Y
                Resultado <= Y;
            when "101" => -- HALT (Zera o resultado)
                Resultado <= X;
            when others => -- Operação inválida
                Resultado <= (others => '0');
        end case;
    end process;
end Behavioral;
