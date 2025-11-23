library ieee; -- Importa la biblioteca IEEE, que contiene paquetes estándar para VHDL.
use IEEE.STD_LOGIC_1164.all; -- Incluye el paquete para manejar señales lógicas estándar como std_logic.
use IEEE.STD_LOGIC_ARITH.all; -- Incluye el paquete para realizar operaciones aritméticas con std_logic_vector.
use IEEE.STD_LOGIC_UNSIGNED.all; -- Permite realizar operaciones aritméticas sin signo en std_logic_vector.

entity memoria is -- Define la entidad "memoria", que describe la interfaz de la memoria.
port (
    clk   : in std_logic;   -- Señal de reloj para sincronizar las operaciones de la memoria.
    en    : in std_logic;   -- Señal para habilitar la operación de la memoria.
    we    : in std_logic;   -- Señal para habilitar la escritura en la memoria a través del puerto A.
    addra : in std_logic_vector(6 downto 0);  -- Dirección para leer o escribir a través del puerto A.
    addrb : in std_logic_vector(6 downto 0);  -- Dirección para leer a través del puerto B.
    di    : in std_logic_vector(15 downto 0); -- Datos de entrada que se escribirán en la memoria.
    doa   : out std_logic_vector(15 downto 0);-- Datos de salida del puerto A (lectura).
    dob   : out std_logic_vector(15 downto 0) -- Datos de salida del puerto B (lectura).
    );   
end; -- Finaliza la declaración de la entidad.

architecture Behavioral of memoria is -- Define el comportamiento de la memoria.
    type ram_type is array (127 downto 0) of std_logic_vector (15 downto 0); -- Declara un tipo de datos para la memoria como un array de 128 posiciones de 16 bits.
    shared variable RAM : ram_type := ( -- Declara la memoria como una variable compartida e inicializa las posiciones.
        0 => x"858D", -- MOV Zero, Resultado
        1 => x"858E", -- MOV Zero, i
        2 => x"4710", -- CMP i, b
        3 => x"C008", -- BEQ end
        4 => x"078D", -- ADD a, Resultado
        5 => x"060E", -- ADD One, i
        6 => x"460C", -- CMP One, One
        7 => x"C002", -- BEQ While
        8 => x"460C", -- CMP One, One
        9 => x"C008", -- BEQ end
        11 => x"0000", -- Valor inicial en la dirección 11.
        12 => x"0001", -- Valor inicial en la dirección 12.
        13 => x"0000", -- Valor inicial en la dirección 13.
        14 => x"0000", -- Valor inicial en la dirección 14.
        15 => x"0003", -- Valor inicial en la dirección 15.
        16 => x"0005", -- Valor inicial en la dirección 16.
        others => x"0000" -- Todas las demás posiciones inicializan con 0.
    );
    signal read_addra : std_logic_vector(6 downto 0); -- Señal que guarda la dirección de lectura para el puerto A.
    signal read_addrb : std_logic_vector(6 downto 0); -- Señal que guarda la dirección de lectura para el puerto B.

begin
    process (clk) -- Proceso sincronizado con la señal de reloj.
    begin
        if (clk'event and clk = '1') then  -- Detecta un flanco de subida en la señal de reloj.
            if (en = '1') then  -- Comprueba si la memoria está habilitada.
                if (we = '1') then  -- Verifica si la escritura está habilitada.
                    RAM(conv_integer(addra)) := di;  -- Escribe los datos en la dirección especificada por addra.
                end if; -- Finaliza la verificación de escritura.
            end if; -- Finaliza la verificación de habilitación de memoria.
        end if; -- Finaliza la detección del flanco de subida.
    end process; -- Finaliza el proceso de escritura.

    read_addra <= addra; -- Asigna la dirección de lectura para el puerto A.
    read_addrb <= addrb; -- Asigna la dirección de lectura para el puerto B.
    
    doa <= RAM(conv_integer(read_addra));  -- Lee los datos desde la dirección especificada por addra y los asigna al puerto A.
    dob <= RAM(conv_integer(read_addrb));  -- Lee los datos desde la dirección especificada por addrb y los asigna al puerto B.

end Behavioral; -- Finaliza la arquitectura.
