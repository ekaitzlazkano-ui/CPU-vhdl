library IEEE; -- Importa la biblioteca IEEE para usar definiciones estándar en VHDL
use IEEE.STD_LOGIC_1164.ALL; -- Incluye el paquete std_logic_1164, necesario para señales de lógica estándar

entity multiplexador is -- Define la entidad del multiplexador
    Port ( 
        dato0 : in STD_LOGIC_VECTOR (6 downto 0); -- Entrada dato0 de 7 bits
        dato1 : in STD_LOGIC_VECTOR (6 downto 0); -- Entrada dato1 de 7 bits
        dato2 : in STD_LOGIC_VECTOR (6 downto 0); -- Entrada dato2 de 7 bits
        dato3 : in STD_LOGIC_VECTOR (6 downto 0); -- Entrada dato3 de 7 bits
        sel : in STD_LOGIC_VECTOR (1 downto 0); -- Señal de selección de 2 bits
        salida : out STD_LOGIC_VECTOR (6 downto 0); -- Salida de 7 bits seleccionada
        clk: in STD_LOGIC -- Señal de reloj para sincronización
    );
end multiplexador;

architecture Behavioral of multiplexador is -- Define el comportamiento del multiplexador

begin
process(sel) -- Proceso que actúa en función de la señal de selección sel
begin
    case sel is -- Evalúa el valor de la señal sel
        when "00" => salida <= dato0; -- Si sel es "00", la salida toma el valor de dato0
        when "01" => salida <= dato1; -- Si sel es "01", la salida toma el valor de dato1
        when "10" => salida <= dato2; -- Si sel es "10", la salida toma el valor de dato2
        when "11" => salida <= dato3; -- Si sel es "11", la salida toma el valor de dato3
        when others => salida <= "0000000"; -- En otros casos, la salida se pone a cero
    end case;
end process;

end Behavioral; -- Finaliza la arquitectura del multiplexador
