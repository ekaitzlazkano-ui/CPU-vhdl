library IEEE; -- Importa la biblioteca IEEE para usar definiciones estándar en VHDL
use IEEE.std_logic_1164.all; -- Incluye el paquete std_logic_1164 para manejar señales de lógica estándar
use IEEE.numeric_std.all; -- Incluye el paquete numeric_std para realizar operaciones aritméticas con tipos estándar
use IEEE.std_logic_unsigned.all; -- Incluye el paquete std_logic_unsigned para permitir operaciones aritméticas con std_logic_vector

entity incrementoPC is -- Define la entidad incrementoPC
    Port ( 
        entrada : in STD_LOGIC_VECTOR (6 downto 0); -- Entrada de 7 bits
        salida : out STD_LOGIC_VECTOR (6 downto 0) -- Salida de 7 bits
    );
end incrementoPC;

architecture Behavioral of incrementoPC is -- Define el comportamiento de la entidad

begin
    salida <= entrada + "0000001"; -- Incrementa el valor de la entrada en 1 y lo asigna a la salida
end Behavioral; -- Finaliza la arquitectura
