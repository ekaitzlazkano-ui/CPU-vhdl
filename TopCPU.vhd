
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use ieee.std_logic_unsigned.all;
use work.paquete.all;

entity TopCPU is
    port (
        G_CLOCK_50: in std_logic;
        V_SW  : in std_logic_vector (9 downto 0);
        V_BT  : in std_logic_vector (3 downto 0);
        G_LED : out std_logic_vector(9 downto 0);
        G_HEX0 : out std_logic_vector(6 downto 0);
        G_HEX1 : out std_logic_vector(6 downto 0);
        G_HEX2 : out std_logic_vector(6 downto 0);
        G_HEX3 : out std_logic_vector(6 downto 0)
    );
end;

architecture rtl of TopCPU is

signal BUS_DIR_B: STD_LOGIC_VECTOR (6 downto 0); --No tocar, señal para sacar un dato de la memoria por un bus secundario, el bus de direcciones
signal BUS_DATOS_OUT_B: STD_LOGIC_VECTOR (15 downto 0);  --No tocar, señal para sacar un dato de la memoria por un bus secundario, el bus de datos
signal estado : STD_LOGIC_VECTOR (2 downto 0); -- Estado de la unidad de control
signal enmen: STD_LOGIC;

signal CLK: STD_LOGIC;
signal READ_WRITE: STD_LOGIC;
signal BUS_DIR_A: STD_LOGIC_VECTOR (6 downto 0);
signal BUS_DATOS_OUT_A: STD_LOGIC_VECTOR (15 downto 0);
signal BUS_DATOS_IN: STD_LOGIC_VECTOR (15 downto 0);
signal REG_A: STD_LOGIC_VECTOR (15 downto 0);
signal rst: STD_LOGIC;
signal REG_B: STD_LOGIC_VECTOR (15 downto 0);
signal REG_B_CAR: STD_LOGIC;
signal REG_A_CAR: STD_LOGIC;
signal REG_PC: STD_LOGIC_VECTOR (15 downto 0);
signal REG_PC_CAR: STD_LOGIC;
signal REG_INS_CAR: STD_LOGIC;
signal REG_INS: STD_LOGIC_VECTOR (15 downto 0);
signal FZ: STD_LOGIC;
signal REG_FZ: STD_LOGIC;
signal REG_FZ_CAR: STD_LOGIC;
signal SEL_ALU: STD_LOGIC_VECTOR(1 downto 0);
signal DIR_FUENTE: STD_LOGIC_VECTOR (6 downto 0);
signal DIR_DESTINO: STD_LOGIC_VECTOR (6 downto 0);
signal SEL_DIR: STD_LOGIC_VECTOR (1 downto 0);
signal COD_OP: STD_LOGIC_VECTOR (1 downto 0);
signal SALIDA_INCREMENTO: STD_LOGIC_VECTOR (6 downto 0);
signal FZ_VECTOR: STD_LOGIC_VECTOR (15 downto 0);
signal REG_FZ_VECTOR: STD_LOGIC_VECTOR (15 downto 0);

begin
clk<=V_BT(0);

FZ_VECTOR(0) <= FZ;
REG_FZ <= REG_FZ_VECTOR(0);
enmen<='1'; -- No tocar, habilita la memoria
rst<=V_SW(9); -- No tocar, reset de la maquina

G_LED(9 downto 0)<=BUS_DATOS_OUT_B(9 downto 0); -- No tocar, salida de los datos de la memoria a los leds por el bus secundario para visualizar el contenido de la memoria
BUS_DIR_B<=V_SW(6 downto 0); -- No tocar, carga la dirección de memoria por el bus secundario, se vera en los ledes la el contenido de la dirección de memoria que se selecciones con los interruptores

  process(estado)
    begin
        case estado is
            when "000" => G_HEX0 <= "1000000"; -- 0
            when "001" => G_HEX0 <= "1111001"; -- 1
            when "010" => G_HEX0 <= "0100100"; -- 2
            when "011" => G_HEX0 <= "0110000"; -- 3
            when "100" => G_HEX0 <= "0011001"; -- 4
            when "101" => G_HEX0 <= "0010010"; -- 5
            when "110" => G_HEX0 <= "0000010"; -- 6
            when "111" => G_HEX0 <= "1111000"; -- 7
            when others => G_HEX0 <= "1111111"; -- Deshabilitar segmentos
        end case;
    end process;

    process(REG_PC)
    begin
        case REG_PC(3 downto 0) is
            when "0000" => G_HEX1 <= "1000000"; -- 0
            when "0001" => G_HEX1 <= "1111001"; -- 1
            when "0010" => G_HEX1 <= "0100100"; -- 2
            when "0011" => G_HEX1 <= "0110000"; -- 3
            when "0100" => G_HEX1 <= "0011001"; -- 4
            when "0101" => G_HEX1 <= "0010010"; -- 5
            when "0110" => G_HEX1 <= "0000010"; -- 6
            when "0111" => G_HEX1 <= "1111000"; -- 7
            when "1000" => G_HEX1 <= "0000000"; -- 8
            when "1001" => G_HEX1 <= "0010000"; -- 9
            when "1010" => G_HEX1 <= "0001000"; -- A
            when "1011" => G_HEX1 <= "0000011"; -- B
            when "1100" => G_HEX1 <= "1000110"; -- C
            when "1101" => G_HEX1 <= "0100001"; -- D
            when "1110" => G_HEX1 <= "0000110"; -- E
            when "1111" => G_HEX1 <= "0001110"; -- F
            when others => G_HEX1 <= "1111111"; -- Deshabilitar segmentos
        end case;
    end process;
    
    
COD_OP<=REG_INS(15 downto 14);
DIR_FUENTE<=REG_INS(13 downto 7);
DIR_DESTINO<=REG_INS(6 downto 0);
      X1 : memoria port map (CLK,enmen,READ_WRITE,BUS_DIR_A,BUS_DIR_B,BUS_DATOS_IN,BUS_DATOS_OUT_A,BUS_DATOS_OUT_B);  --No tocar, las señales ya colocadas, enmen, bus_dir_b, bus_datos_out_b, en el resto pones las adecuadas
      RA : registro Port map (BUS_DATOS_OUT_A,REG_A,REG_A_CAR,CLK,rst); -- pones las señales adecuadas
      RB : registro Port map (BUS_DATOS_OUT_A,REG_B,REG_B_CAR,CLK,rst); -- pones las señales adecuadas
      RPC : registro Port map ("000000000"&SALIDA_INCREMENTO,REG_PC,REG_PC_CAR,CLK,rst); -- pones las señales adecuadas
      RPIns : registro Port map (BUS_DATOS_OUT_A,REG_INS,REG_INS_CAR,CLK,rst); -- pones las señales adecuadas, cuidado el registro es de 16 bits pero solo se usan 7 bits
      RPFz : registro Port map (FZ_VECTOR,REG_FZ_VECTOR,REG_FZ_CAR,CLK,rst); -- pones las señales adecuadas, cudiado el registro es de 16 bits pero solo se usan 1 bit
      ALU1: ALU Port Map (REG_A,REG_B,SEL_ALU,BUS_DATOS_IN,FZ,rst); --   pones las señales adecuadas
      IncPc: incrementoPC Port Map (BUS_DIR_A,SALIDA_INCREMENTO); -- pones las señales adecuadas
      MULTIPLE1:  multiplexador Port Map (REG_PC(6 downto 0),"0000000",DIR_FUENTE,DIR_DESTINO, SEL_DIR,BUS_DIR_A,CLK); -- pones las señales adecuadas
      UC1: unidadControl Port Map (clk,COD_OP,REG_FZ,SEL_DIR,READ_WRITE,REG_INS_CAR,REG_PC_CAR,SEL_ALU,REG_A_CAR,REG_B_CAR,REG_FZ_CAR,rst,estado); -- pones las señales adecuadas, no tocar el estado

process(REG_A)
begin
    case REG_A(3 downto 0) is
              when "0000" => G_HEX3 <= "1000000"; -- 0
              when "0001" => G_HEX3 <= "1111001"; -- 1
              when "0010" => G_HEX3 <= "0100100"; -- 2
              when "0011" => G_HEX3 <= "0110000"; -- 3
              when "0100" => G_HEX3 <= "0011001"; -- 4
              when "0101" => G_HEX3 <= "0010010"; -- 5
              when "0110" => G_HEX3 <= "0000010"; -- 6
              when "0111" => G_HEX3 <= "1111000"; -- 7
              when "1000" => G_HEX3 <= "0000000"; -- 8
              when "1001" => G_HEX3 <= "0010000"; -- 9
              when "1010" => G_HEX3 <= "0001000"; -- A
              when "1011" => G_HEX3 <= "0000011"; -- B
              when "1100" => G_HEX3 <= "1000110"; -- C
              when "1101" => G_HEX3 <= "0100001"; -- D
              when "1110" => G_HEX3 <= "0000110"; -- E
              when "1111" => G_HEX3 <= "0001110"; -- F
              when others => G_HEX3 <= "1111111"; -- Apagar el display
    end case;
end process;
      
      process(REG_B)
      begin
          case REG_B(3 downto 0) is
              when "0000" => G_HEX2 <= "1000000"; -- 0
              when "0001" => G_HEX2 <= "1111001"; -- 1
              when "0010" => G_HEX2 <= "0100100"; -- 2
              when "0011" => G_HEX2 <= "0110000"; -- 3
              when "0100" => G_HEX2 <= "0011001"; -- 4
              when "0101" => G_HEX2 <= "0010010"; -- 5
              when "0110" => G_HEX2 <= "0000010"; -- 6
              when "0111" => G_HEX2 <= "1111000"; -- 7
              when "1000" => G_HEX2 <= "0000000"; -- 8
              when "1001" => G_HEX2 <= "0010000"; -- 9
              when "1010" => G_HEX2 <= "0001000"; -- A
              when "1011" => G_HEX2 <= "0000011"; -- B
              when "1100" => G_HEX2 <= "1000110"; -- C
              when "1101" => G_HEX2 <= "0100001"; -- D
              when "1110" => G_HEX2 <= "0000110"; -- E
              when "1111" => G_HEX2 <= "0001110"; -- F
              when others => G_HEX2 <= "1111111"; -- Apagar el display
          end case;
      end process;

end rtl;
