library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity unidadControl is
  Port (  clk : in STD_LOGIC;
          OP: in STD_LOGIC_VECTOR (1 downto 0);
          registro_fz : in STD_LOGIC;
          sel_dir: out STD_LOGIC_VECTOR (1 downto 0);
          r_w: out STD_LOGIC;
          carga_ri: out STD_LOGIC;
          carga_rpc: out STD_LOGIC;
          codigo_alu: out STD_LOGIC_VECTOR (1 downto 0);
          carga_ra: out STD_LOGIC;           
          carga_rb: out STD_LOGIC;    
          carga_rfz: out STD_LOGIC;      
          rst : in STD_LOGIC;
          estado: out STD_LOGIC_VECTOR (2 downto 0) 
  );
end unidadControl;

architecture Behavioral of unidadControl is
signal estado_uc : STD_LOGIC_VECTOR (2 downto 0);
begin
process(clk)
begin
if rising_edge(clk) then
    if rst='1' then  
        estado_uc<="000";  --Cambiar XXX por el valor correcto
    else
        case estado_uc is
        when "000" =>   estado_uc<="001";   --Cambiar XXX por el valor correcto
        when "001" =>   if OP="11" then --Cambiar XX por el valor correcto
                            if registro_fz='0' then
                                estado_uc<="000";   --Cambiar XXX por el valor correcto
                            else
                                estado_uc<="111";   --Cambiar XXX por el valor correcto
                            end if;
                        else 
                            estado_uc<="010";   --Cambiar XXX por el valor correcto
                        end if;
        when "111" => estado_uc<="001";   --Cambiar XXX por el valor correcto

        when "010" =>  if OP(1)='1' then
                            estado_uc<="110";   --Cambiar XXX por el valor correcto
                            else
                                estado_uc<="011";  --Cambiar XXX por el valor correcto
                        end if;
        
        when "011" => if OP(0)='1' then
                            estado_uc<="101";  --Cambiar XXX por el valor correcto
                            else
                                estado_uc<="100";  --Cambiar XXX por el valor correcto
                        end if;
        when "100" =>   estado_uc<="000";  --Cambiar XXX por el valor correcto
        when "101" =>   estado_uc<="000";  --Cambiar XXX por el valor correcto
        when "110" =>   estado_uc<="000";  --Cambiar XXX por el valor correcto
        when others =>  estado_uc<="000";  --Cambiar XXX por el valor correcto
        end case;
    end if;
end if;
end process;

process(estado_uc)
begin
case estado_uc is
when "000" =>
                sel_dir<="00"; --Cambiar XX por el valor correcto
                r_w<='0'; --Cambiar X por el valor correcto
                carga_ri<='1'; --Cambiar X por el valor correcto
                carga_rpc<='1'; --Cambiar X por el valor correcto
                codigo_alu<="00"; --Cambiar XX por el valor correcto
                carga_ra<='0'; --Cambiar X por el valor correcto
                carga_rb<='0'; --Cambiar X por el valor correcto
                carga_rfz<='0'; --Cambiar X por el valor correcto
when "001" =>
                sel_dir<="00"; --Cambiar XX por el valor correcto
                r_w<='0'; --Cambiar X por el valor correcto
                carga_ri<='0'; --Cambiar X por el valor correcto
                carga_rpc<='0'; --Cambiar X por el valor correcto
                codigo_alu<="00"; --Cambiar XX por el valor correcto
                carga_ra<='0'; --Cambiar X por el valor correcto
                carga_rb<='0'; --Cambiar X por el valor correcto
                carga_rfz<='0'; --Cambiar X por el valor correcto
when "010" =>
                sel_dir<="10"; --Cambiar XX por el valor correcto
                r_w<='0'; --Cambiar X por el valor correcto
                carga_ri<='0'; --Cambiar X por el valor correcto
                carga_rpc<='0'; --Cambiar X por el valor correcto
                codigo_alu<="00"; --Cambiar XX por el valor correcto
                carga_ra<='0'; --Cambiar X por el valor correcto
                carga_rb<='1'; --Cambiar X por el valor correcto
                carga_rfz<='0'; --Cambiar X por el valor correcto
when "011" =>
                sel_dir<="11"; --Cambiar XX por el valor correcto
                r_w<='0'; --Cambiar X por el valor correcto
                carga_ri<='0'; --Cambiar X por el valor correcto
                carga_rpc<='0'; --Cambiar X por el valor correcto
                codigo_alu<="00"; --Cambiar XX por el valor correcto
                carga_ra<='1'; --Cambiar X por el valor correcto
                carga_rb<='0'; --Cambiar X por el valor correcto
                carga_rfz<='0'; --Cambiar X por el valor correcto
when "100" =>
                sel_dir<="11"; --Cambiar XX por el valor correcto
                r_w<='1'; --Cambiar X por el valor correcto
                carga_ri<='0'; --Cambiar X por el valor correcto
                carga_rpc<='0'; --Cambiar X por el valor correcto
                codigo_alu<="00"; --Cambiar XX por el valor correcto
                carga_ra<='0'; --Cambiar X por el valor correcto
                carga_rb<='0'; --Cambiar X por el valor correcto
                carga_rfz<='1'; --Cambiar X por el valor correcto
when "101" =>
                sel_dir<="00"; --Cambiar XX por el valor correcto
                r_w<='0'; --Cambiar X por el valor correcto
                carga_ri<='0'; --Cambiar X por el valor correcto
                carga_rpc<='0'; --Cambiar X por el valor correcto
                codigo_alu<="10"; --Cambiar XX por el valor correcto
                carga_ra<='0'; --Cambiar X por el valor correcto
                carga_rb<='0'; --Cambiar X por el valor correcto
                carga_rfz<='1'; --Cambiar X por el valor correcto
when "110" =>
                sel_dir<="11"; --Cambiar XX por el valor correcto
                r_w<='1'; --Cambiar X por el valor correcto
                carga_ri<='0'; --Cambiar X por el valor correcto
                carga_rpc<='0'; --Cambiar X por el valor correcto
                codigo_alu<="01"; --Cambiar XX por el valor correcto
                carga_ra<='0'; --Cambiar X por el valor correcto
                carga_rb<='0'; --Cambiar X por el valor correcto
                carga_rfz<='0'; --Cambiar X por el valor correcto
when "111" =>
                sel_dir<="11"; --Cambiar XX por el valor correcto
                r_w<='0'; --Cambiar X por el valor correcto
                carga_ri<='1'; --Cambiar X por el valor correcto
                carga_rpc<='1'; --Cambiar X por el valor correcto
                codigo_alu<="00"; --Cambiar XX por el valor correcto
                carga_ra<='0'; --Cambiar X por el valor correcto
                carga_rb<='0'; --Cambiar X por el valor correcto
                carga_rfz<='0'; --Cambiar X por el valor correcto

when others =>
                sel_dir<="00"; --Cambiar XX por el valor correcto
                r_w<='0'; --Cambiar X por el valor correcto
                carga_ri<='0'; --Cambiar X por el valor correcto
                carga_rpc<='0'; --Cambiar X por el valor correcto
                codigo_alu<="00"; --Cambiar XX por el valor correcto
                carga_ra<='0'; --Cambiar X por el valor correcto
                carga_rb<='0'; --Cambiar X por el valor correcto
                carga_rfz<='0'; --Cambiar X por el valor correcto
end case;
end process;

estado<=estado_uc;

end Behavioral;