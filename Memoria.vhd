library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Memoria is
    Port (
        Clock : in STD_LOGIC; -- Clock para leitura/escrita
        Reset : in STD_LOGIC; -- Reset para reiniciar leitura
        Endereco : in STD_LOGIC_VECTOR(3 downto 0); -- Endereço (4 bits para 16 posições)
        Dado : out STD_LOGIC_VECTOR(15 downto 0) -- Saída: Instrução (16 bits)
    );
end Memoria;

architecture Behavioral of Memoria is
    -- Tipo de dados da memória
    type memory_type is array (0 to 15) of STD_LOGIC_VECTOR(15 downto 0);
    -- Inicialização da memória com os valores fornecidos pela imagem
    signal MEM : memory_type := (
        "0000000100000111", -- ADD X, Y resp: 7
        "0000010100000010", -- LOAD Y   resp: 2
        "0000000100000101", -- ADD X, Y resp: 7
        "0000000100001000", -- ADD X, Y resp: 15
        "0000001000000101", -- AND X, Y resp: 5
        "0000010000000000", -- NOT X    resp: 250
        "0000001000001111", -- AND X, Y resp: 10
        "0000001100000100", -- OR X, Y  resp: 14
        "0000010110101010", -- LOAD Y   resp: 170
        "0000000101000100", -- ADD X, Y resp: 238
        "0000000100000001", -- ADD X, Y resp: 239
        "0000000100000001", -- ADD X, Y resp: 240
        "0000010111111111", -- LOAD Y   resp: 255
        "0000000100000001", -- ADD X, Y resp: 0
        "0000010100001010", -- LOAD Y   resp: 10
        "0000011000000000"  -- HALT     resp: 10
    );

    -- Sinal para controlar o endereço atual
    signal Current_Address : STD_LOGIC_VECTOR(3 downto 0) := "0000";
begin
    -- Processo para controlar a leitura da memória
    process(Clock, Reset)
    begin
        if Reset = '1' then
            -- Reinicia o endereço para o primeiro
            Current_Address <= "0000";
        elsif rising_edge(Clock) then
            -- Atualiza o endereço atual para o especificado
            Current_Address <= Endereco;
        end if;
    end process;

    -- Saída de dado baseada no endereço atual
    Dado <= MEM(to_integer(unsigned(Current_Address)));
end Behavioral;
