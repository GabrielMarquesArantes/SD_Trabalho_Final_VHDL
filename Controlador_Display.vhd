library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity Controlador_Display is
    Port (
        Clock : in STD_LOGIC; -- Clock do sistema (100 MHz)
        Reset : in STD_LOGIC; -- Reset do sistema
        BCD : in STD_LOGIC_VECTOR(15 downto 0); -- Entrada BCD (4 dígitos)
        Display_Segmentos : out STD_LOGIC_VECTOR(6 downto 0); -- Saída para os segmentos do display
        Enable_Display : out STD_LOGIC_VECTOR(3 downto 0) -- Controle dos 4 displays
    );
end Controlador_Display;

architecture Behavioral of Controlador_Display is
    -- Sinal para o contador de multiplexação
    signal Contador : STD_LOGIC_VECTOR(1 downto 0) := "00"; -- Contador com 4 estados
    -- Sinal para o dígito atual em BCD
    signal Digito_Atual : STD_LOGIC_VECTOR(3 downto 0);
    -- Sinal para o divisor de frequência
    signal Clock_Divisao : STD_LOGIC := '0';
    signal Divisor : INTEGER := 0;
begin
    -- Processo para dividir o clock de 100 MHz para 100 kHz
    process(Clock, Reset)
    begin
        --if Reset = '1' then
        --    Divisor <= 0;
            --Clock_Divisao <= '0';
        --elsif rising_edge(Clock) then
        if rising_edge(Clock) then  
        
            if Divisor = 500 - 1 then -- Divide o clock por 500 (100 MHz / 500 = 100 kHz)
                Divisor <= 0;
                Clock_Divisao <= NOT Clock_Divisao; -- Gera um clock de 100 kHz
            else 
                Divisor <= Divisor + 1;
            end if;
        end if;
    end process;

    -- Processo de multiplexação com o clock reduzido
    process(Clock_Divisao, Reset)
    begin
        --if Reset = '1' then
            --Contador <= "00";
        --elsif rising_edge(Clock_Divisao) then
        if rising_edge(Clock_Divisao) then 
        
            Contador <= Contador + 1; -- Avança para o próximo dígito
        end if;
    end process;

    -- Seleção do dígito com base no contador
    process(Contador, BCD)
    begin
        case Contador is
            when "00" => -- Primeiro dígito (unidades)
                Digito_Atual <= BCD(3 downto 0);
                Enable_Display <= "1110"; -- Habilita o primeiro display
            when "01" => -- Segundo dígito (dezenas)
                Digito_Atual <= BCD(7 downto 4);
                Enable_Display <= "1101"; -- Habilita o segundo display
            when "10" => -- Terceiro dígito (centenas)
                Digito_Atual <= BCD(11 downto 8);
                Enable_Display <= "1011"; -- Habilita o terceiro display
            when "11" => -- Quarto dígito (milhares)
                Digito_Atual <= BCD(15 downto 12);
                Enable_Display <= "0111"; -- Habilita o quarto display
            when others =>
                Digito_Atual <= "0000";
                Enable_Display <= "1111"; -- Nenhum display habilitado
        end case;
    end process;

    -- Conversor BCD para segmentos do display
    process(Digito_Atual)
    begin
        case Digito_Atual is
            when "0000" => Display_Segmentos <= "1000000"; -- 0
            when "0001" => Display_Segmentos <= "1111001"; -- 1
            when "0010" => Display_Segmentos <= "0100100"; -- 2
            when "0011" => Display_Segmentos <= "0110000"; -- 3
            when "0100" => Display_Segmentos <= "0011001"; -- 4
            when "0101" => Display_Segmentos <= "0010010"; -- 5
            when "0110" => Display_Segmentos <= "0000010"; -- 6
            when "0111" => Display_Segmentos <= "1111000"; -- 7
            when "1000" => Display_Segmentos <= "0000000"; -- 8
            when "1001" => Display_Segmentos <= "0010000"; -- 9
            when others => Display_Segmentos <= "1111111"; -- Apaga o display
        end case;
    end process;
end Behavioral;
