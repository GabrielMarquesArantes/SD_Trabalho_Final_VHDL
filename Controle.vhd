library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Controle is
    Port (
        Clock : in STD_LOGIC; -- Clock do sistema
        Reset : in STD_LOGIC; -- Reset do sistema
        Instrucao : in STD_LOGIC_VECTOR(15 downto 0); -- Instrução da memória
        PC_Enable : out STD_LOGIC; -- Habilita o contador de programa
        ULA_Op : out STD_LOGIC_VECTOR(2 downto 0); -- Operação para a ULAA
        B_Out : out STD_LOGIC_VECTOR(7 downto 0); -- Operando B
        Load_Reg : out STD_LOGIC; -- Carregar valor no registrador REG
        HALT : out STD_LOGIC -- Sinal para parar a execução
    );
end Controle;

architecture Behavioral of Controle is
    -- Sinal interno para o opcode
    signal Opcode : STD_LOGIC_VECTOR(7 downto 0);
    -- Sinal interno para o operando
    signal Operando : STD_LOGIC_VECTOR(7 downto 0);
begin
    -- Separação da instrução em opcode e operando
    Opcode <= Instrucao(15 downto 8);
    Operando <= Instrucao(7 downto 0);

    process(Clock, Reset)
    begin
        if Reset = '1' then
            -- Reset dos sinais
            PC_Enable <= '0';
            ULA_Op <= "000";
            B_Out <= (others => '0');
            Load_Reg <= '0';
            HALT <= '0';
        elsif rising_edge(Clock) then
            -- Decodificação do opcode
            case Opcode is
                when "00000001" => -- X + Y
                    ULA_Op <= "000"; -- Operação de soma
                    B_Out <= Operando; -- Operando Y
                    Load_Reg <= '1'; -- Carregar no registrador
                    PC_Enable <= '1'; -- Incrementar PC
                    HALT <= '0';
                when "00000010" => -- X AND Y
                    ULA_Op <= "001"; -- Operação AND
                    B_Out <= Operando; -- Operando Y
                    Load_Reg <= '1';
                    PC_Enable <= '1';
                    HALT <= '0';
                when "00000011" => -- X OR Y
                    ULA_Op <= "010"; -- Operação OR
                    B_Out <= Operando; -- Operando Y
                    Load_Reg <= '1';
                    PC_Enable <= '1';
                    HALT <= '0';
                when "00000100" => -- NOT X
                    ULA_Op <= "011"; -- Operação NOT
                    B_Out <= (others => '0'); -- Operando não usado
                    Load_Reg <= '1';
                    PC_Enable <= '1';
                    HALT <= '0';
                when "00000101" => -- Y
                    ULA_Op <= "100"; -- Apenas retorna Y
                    B_Out <= Operando; -- Operando Y
                    Load_Reg <= '1';
                    PC_Enable <= '1';
                    HALT <= '0';
                when "00000110" => -- HALT
                    ULA_Op <= "101"; -- Retorna X
                    B_Out <= (others => '0');
                    Load_Reg <= '0';
                    PC_Enable <= '0';
                    HALT <= '1'; -- Parar a execução
                when others =>
                    -- Operação inválida (default)
                    ULA_Op <= "111";
                    B_Out <= (others => '0');
                    Load_Reg <= '0';
                    PC_Enable <= '0';
                    HALT <= '0';
            end case;
        end if;
    end process;
end Behavioral;
