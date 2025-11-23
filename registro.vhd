library IEEE; -- Importa la biblioteca IEEE, necesaria para usar definiciones estándar en VHDL
use IEEE.STD_LOGIC_1164.ALL; -- Incluye el paquete std_logic_1164 para señales de lógica estándar

entity registro is -- Define la entidad del registro
    Port ( 
        entrada : in STD_LOGIC_VECTOR (15 downto 0); -- Entrada de 16 bits
        salida : out STD_LOGIC_VECTOR (15 downto 0); -- Salida de 16 bits
        carga : in STD_LOGIC; -- Señal de control para cargar datos en el registro
        clk : in STD_LOGIC; -- Señal de reloj para sincronización
        rst : in STD_LOGIC -- Señal de reinicio (reset) para inicializar el registro
    );
end registro;

architecture Behavioral of registro is -- Define el comportamiento del registro

begin
process(entrada) -- Proceso que describe el comportamiento del registro
begin
    if rst = '1' then -- Si rst está activo (valor '1'), se reinicia el registro
        salida <= x"0000"; -- Se carga el valor hexadecimal 0000 en la salida
    elsif (carga = '1' and rising_edge(clk)) then -- Si carga está activa y ocurre un flanco de subida del reloj
        salida <= entrada; -- Se carga el valor de la entrada en la salida
    end if; -- Fin de la estructura condicional
end process;

end Behavioral; -- Finaliza la arquitectura del registro

