LIBRARY IEEE; -- Importa la biblioteca IEEE, necesaria para tipos y operaciones estándar en VHDL
USE IEEE.std_logic_1164.ALL; -- Incluye el paquete std_logic_1164, para señales lógicas estándar
USE IEEE.numeric_std.ALL; -- Incluye el paquete numeric_std, para operaciones aritméticas y conversiones numéricas
USE IEEE.std_logic_unsigned.ALL; -- Incluye el paquete std_logic_unsigned, para operaciones aritméticas sin signo

ENTITY ALU IS -- Define la entidad ALU
    PORT (
        A : IN STD_LOGIC_VECTOR (15 DOWNTO 0); -- Entrada A de 16 bits
        B : IN STD_LOGIC_VECTOR (15 DOWNTO 0); -- Entrada B de 16 bits
        sel : IN STD_LOGIC_VECTOR (1 DOWNTO 0); -- Entrada de selección de operación
        Y : OUT STD_LOGIC_VECTOR (15 DOWNTO 0); -- Salida de 16 bits
        z : OUT STD_LOGIC; -- Salida de un bit, indica un estado especial
        clk: IN STD_LOGIC -- Señal de reloj para sincronización
    );
END ALU;

ARCHITECTURE Behavioral OF ALU IS -- Define el comportamiento de la ALU

signal resultadoSumaExt:  STD_LOGIC_VECTOR (16 DOWNTO 0); -- Señal auxiliar para una suma extendida de 17 bits
signal resultadoSuma: STD_LOGIC_VECTOR (15 DOWNTO 0); -- Señal auxiliar para almacenar la suma de A y B
signal resultadoXor:  STD_LOGIC_VECTOR (15 DOWNTO 0); -- Señal auxiliar para almacenar el XOR de A y B
signal resultadoTotal: STD_LOGIC_VECTOR (15 DOWNTO 0); -- Señal para almacenar el resultado final según sel
signal salida: STD_LOGIC_VECTOR (16 downto 0); -- Señal auxiliar para cálculos intermedios

BEGIN

resultadoSuma <= A + B; -- Calcula la suma de A y B
resultadoXor <= A xor B; -- Calcula el XOR entre A y B
Y <= resultadoTotal; -- Asigna el resultado final a la salida Y

process(sel) -- Proceso que determina el resultado según la selección sel
begin
    case sel is
        when "00" => resultadoTotal <= resultadoSuma; -- Si sel es "00", el resultado es la suma
        when "01" => resultadoTotal <= B; -- Si sel es "01", el resultado es igual a B
        when "10" => resultadoTotal <= resultadoXor; -- Si sel es "10", el resultado es el XOR
        when others => resultadoTotal <= "0000000000000000"; -- Otros valores de sel producen un resultado cero
    end case;
end process;

process(sel, A, B) -- Proceso que determina el valor de z según el resultado
begin
    case to_integer(unsigned(resultadoTotal)) is -- Convierte resultadoTotal a entero para evaluar
        when 0 => z <= '1'; -- Si el resultado es 0, z se activa ('1')
        when others => z <= '0'; -- En cualquier otro caso, z está desactivado ('0')
    end case;
end process;

END Behavioral; -- Finaliza la arquitectura
