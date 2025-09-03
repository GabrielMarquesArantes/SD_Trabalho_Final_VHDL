library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity Bin_to_BCD is
    Port (
        Bin : in STD_LOGIC_VECTOR(7 downto 0); -- Entrada binária (8 bits)
        BCD : out STD_LOGIC_VECTOR(15 downto 0) -- Saída BCD (16 bits: 4 dígitos de 4 bits)
    );
end Bin_to_BCD;

architecture Behavioral of Bin_to_BCD is
begin
    process(Bin)
        -- Variáveis locais para cálculo
        variable Shift_Reg : STD_LOGIC_VECTOR(23 downto 0); -- 8 bits binários + 16 bits BCD
        variable i : integer;
    begin
        -- Inicializa o registrador de deslocamento
        Shift_Reg := (others => '0'); -- Zera tudo
        Shift_Reg(7 downto 0) := Bin; -- Coloca o valor binário nos 8 bits menos significativos

        -- Algoritmo Double Dabble
        for i in 0 to 7 loop -- Para cada bit do binário
            -- Ajusta os dígitos BCD se necessário
            if Shift_Reg(11 downto 8) > "0100" then
                Shift_Reg(11 downto 8) := Shift_Reg(11 downto 8) + "0011";
            end if;
            if Shift_Reg(15 downto 12) > "0100" then
                Shift_Reg(15 downto 12) := Shift_Reg(15 downto 12) + "0011";
            end if;
            if Shift_Reg(19 downto 16) > "0100" then
                Shift_Reg(19 downto 16) := Shift_Reg(19 downto 16) + "0011";
            end if;
            if Shift_Reg(23 downto 20) > "0100" then
                Shift_Reg(23 downto 20) := Shift_Reg(23 downto 20) + "0011";
            end if;

            -- Desloca o registrador para a esquerda
            Shift_Reg := Shift_Reg(22 downto 0) & '0';
        end loop;

        -- Atribui a saída BCD
        BCD <= Shift_Reg(23 downto 8);
    end process;
end Behavioral;
