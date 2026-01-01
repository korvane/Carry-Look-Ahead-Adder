--nameni
--11/4/25
--carry look ahead adder
library ieee;
use ieee.std_logic_1164.all;

entity cla is
port(
a, b : in std_logic_vector(3 downto 0);
cin : in std_logic;
c4 : out std_logic;
sum : out std_logic_vector(3 downto 0)
);
end;


architecture struct of cla is
signal c0,c1,c2,c3: std_logic;
begin
clc0: entity work.clc port map(a0 => a(0), b0 => b(0), a1 => a(1), b1 => b(1), a2 => a(2), b2 => b(2), a3 => a(3), b3 => b(3),
cin => cin, c0 => c0,c1 => c1,c2 => c2,c3 => c3,c4 => c4);

fa1: entity work.fa port map(A => a(0), B => b(0), Cin => c0, s => sum(0));
fa2: entity work.fa port map(A => a(1), B => b(1), Cin => c1, s => sum(1));
fa3: entity work.fa port map(A => a(2), B => b(2), Cin => c2, s => sum(2));
fa4: entity work.fa port map(A => a(3), B => b(3), Cin => c3, s => sum(3));

end;