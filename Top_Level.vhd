library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity Top_Level is
    Port (
        Clock : in STD_LOGIC; -- Clock de 100 MHz
        Reset : in STD_LOGIC; -- Reset global
        Display : out STD_LOGIC_VECTOR(6 downto 0); -- Saída para os segmentos do display
        Enable_Display : out STD_LOGIC_VECTOR(3 downto 0) -- Controle dos 4 displays
    );
end Top_Level;

architecture Structural of Top_Level is
    -- Componentes
    component Divisor_Clock
        Port (
            Clock_in : in STD_LOGIC;
            Reset : in STD_LOGIC;
            Clock_out : out STD_LOGIC
        );
    end component;

    component Memoria
        Port (
            Clock : in STD_LOGIC;
            Reset : in STD_LOGIC;
            Endereco : in STD_LOGIC_VECTOR(3 downto 0);
            Dado : out STD_LOGIC_VECTOR(15 downto 0)
        );
    end component;

    component Controle
        Port (
            Clock : in STD_LOGIC;
            Reset : in STD_LOGIC;
            Instrucao : in STD_LOGIC_VECTOR(15 downto 0);
            PC_Enable : out STD_LOGIC;
            ULA_Op : out STD_LOGIC_VECTOR(2 downto 0);
            B_Out : out STD_LOGIC_VECTOR(7 downto 0);
            Load_Reg : out STD_LOGIC;
            HALT : out STD_LOGIC
        );
    end component;

    component ULA
        Port (
            X : in STD_LOGIC_VECTOR(7 downto 0);
            Y : in STD_LOGIC_VECTOR(7 downto 0);
            Op : in STD_LOGIC_VECTOR(2 downto 0);
            Resultado : out STD_LOGIC_VECTOR(7 downto 0)
        );
    end component;

    component Registrador
        Port (
            Clock : in STD_LOGIC;
            Reset : in STD_LOGIC;
            Load : in STD_LOGIC;
            Dado : in STD_LOGIC_VECTOR(7 downto 0);
            Q : out STD_LOGIC_VECTOR(7 downto 0)
        );
    end component;

    component Bin_to_BCD
        Port (
            Bin : in STD_LOGIC_VECTOR(7 downto 0);
            BCD : out STD_LOGIC_VECTOR(15 downto 0)
        );
    end component;

    component Controlador_Display
        Port (
            Clock : in STD_LOGIC;
            Reset : in STD_LOGIC;
            BCD : in STD_LOGIC_VECTOR(15 downto 0);
            Display_Segmentos : out STD_LOGIC_VECTOR(6 downto 0);
            Enable_Display : out STD_LOGIC_VECTOR(3 downto 0)
        );
    end component;

    -- Sinais internos
    signal Clock_1Hz : STD_LOGIC;
    signal Instrucao : STD_LOGIC_VECTOR(15 downto 0);
    signal PC : STD_LOGIC_VECTOR(3 downto 0) := (others => '0'); -- Contador de Programa
    signal ULA_Op : STD_LOGIC_VECTOR(2 downto 0);
    signal A, B, Resultado, Load_Resultado : STD_LOGIC_VECTOR(7 downto 0);
    signal Load_Reg, HALT, PC_Enable : STD_LOGIC;
    signal BCD : STD_LOGIC_VECTOR(15 downto 0);

begin
    -- Instanciação do divisor de clock
    Divisor_Clock_Inst : Divisor_Clock
        Port map (
            Clock_in => Clock,
            Reset => Reset,
            Clock_out => Clock_1Hz
        );

    -- Instanciação da memória
    Memoria_Inst : Memoria
        Port map (
            Clock => Clock_1Hz,
            Reset => Reset,
            Endereco => PC,
            Dado => Instrucao
        );

    -- Instanciação da unidade de controle
    Controle_Inst : Controle
        Port map (
            Clock => Clock_1Hz,
            Reset => Reset,
            Instrucao => Instrucao,
            PC_Enable => PC_Enable,
            ULA_Op => ULA_Op,
            B_Out => B,
            Load_Reg => Load_Reg,
            HALT => HALT -- Mapeando o HALT
        );

    -- Instanciação da ULA
    ULA_Inst : ULA
        Port map (
            X => Load_Resultado,
            Y => B,
            Op => ULA_Op,
            Resultado => Resultado
        );

    -- Instanciação do registrador
    Registrador_Inst : Registrador
        Port map (
            Clock => Clock_1Hz,
            Reset => Reset,
            Load => Load_Reg,
            Dado => Resultado,
            Q => Load_Resultado
        );

    -- Instanciação do conversor binário para BCD
    Bin_to_BCD_Inst : Bin_to_BCD
        Port map (
            Bin => Load_Resultado,
            BCD => BCD
        );

    -- Instanciação do controlador de display
    Controlador_Display_Inst : Controlador_Display
        Port map (
            Clock => Clock,
            Reset => Reset,
            BCD => BCD,
            Display_Segmentos => Display,
            Enable_Display => Enable_Display
        );

	

-- Atualização do Contador de Programa
    process(Clock_1Hz, Reset)
    begin
        if Reset = '1' then
            PC <= (others => '0');
        elsif rising_edge(Clock_1Hz) then
            if PC_Enable = '1' and HALT = '0' then
               PC <= PC + 1;
            end if;
        end if;
    end process; 
    
end Structural;
