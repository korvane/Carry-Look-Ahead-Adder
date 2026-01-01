--nameni
--11/4/25
-- carry calculator
library ieee;
use ieee.std_logic_1164.all;

entity clc is
port(
a3,a2,a1,a0,b3,b2,b1,b0,cin: in std_logic;
c0,c1,c2,c3,c4: out std_logic
);
end;

architecture df of clc is
signal p,g: std_logic_vector(3 downto 0);

begin
p(3) <= a3 or b3;
p(2) <= a2 or b2;
p(1) <= a1 or b1;
p(0) <= a0 or b0;
g(3) <= a3 and b3;
g(2) <= a2 and b2;
g(1) <= a1 and b1;
g(0) <= a0 and b0;

c0 <= cin;
c1 <= g(0) or (p(0) and cin);
c2 <= g(1) or (p(1) and g(0)) or (p(1) and p(0) and cin);
c3 <= g(2) or (p(2) and g(1)) or (p(2) and p(1) and g(0)) or (p(2) and p(1) and p(0) and cin);
c4 <= g(3) or (p(3) and g(2)) or (p(3) and p(2) and g(1)) or (p(3) and p(2) and p(1) and g(0)) or (p(3) and p(2) and p(1) and p(0) and cin);
end;