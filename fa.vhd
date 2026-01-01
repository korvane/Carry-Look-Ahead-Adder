--nameni
--11/4/25
--full adder

library ieee;
use ieee.std_logic_1164.all;

entity fa is
port(
A, B, Cin: in std_logic;
Cout, S: out std_logic
);
end;

architecture df of fa is
signal ABC: std_logic_vector(2 downto 0);
begin
ABC <= A & B & Cin;
with ABC select Cout <=
'1' when "011" | "101" | "110",
'0' when others;

S <= A xor B xor Cin; 
end;