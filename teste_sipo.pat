-- Arquivo de padroes de teste para ASIMUT (teste_sipo.pat)

IN  clk;
IN  reset;
IN  pause;
IN  right;
IN  a(7:0);
OUT q(7:0);
OUT cycle_restart;
IN  vdd;
IN  vss;

BEGIN

-- Tempo : clk reset pause right a        q        cycle_restart vdd vss
-- 1. Reset inicial sincrono
<  0 ns> : 0   1     0     1     00000000 ???????? ?             1   0;
< 10 ns> : 1   1     0     1     00000000 00000000 0             1   0;
< 20 ns> : 0   0     0     1     10000000 00000000 0             1   0;

-- 2. Deslocamento para DIREITA (RIGHT=1), entrada em A(7). Palavra: 10110010 (LSB primeiro: 0,1,0,0,1,1,0,1)
-- Ciclo 1 (bit 0)
< 30 ns> : 1   0     0     1     00000000 00000000 0             1   0;
< 40 ns> : 0   0     0     1     10000000 00000000 0             1   0;
-- Ciclo 2 (bit 1)
< 50 ns> : 1   0     0     1     10000000 00000000 0             1   0;
< 60 ns> : 0   0     0     1     00000000 00000000 0             1   0;
-- Ciclo 3 (bit 0)
< 70 ns> : 1   0     0     1     00000000 00000000 0             1   0;
< 80 ns> : 0   0     0     1     00000000 00000000 0             1   0;
-- Ciclo 4 (bit 0) -> Teste de PAUSE antes do ciclo 5
< 90 ns> : 1   0     0     1     00000000 00000000 0             1   0;
<100 ns> : 0   0     1     1     10000000 00000000 0             1   0;
-- Ciclo pausado (PAUSE=1): nao desloca e nao incrementa contador
<110 ns> : 1   0     1     1     10000000 00000000 0             1   0;
<120 ns> : 0   0     0     1     10000000 00000000 0             1   0;
-- Ciclo 5 (bit 1)
<130 ns> : 1   0     0     1     10000000 00000000 0             1   0;
<140 ns> : 0   0     0     1     10000000 00000000 0             1   0;
-- Ciclo 6 (bit 1)
<150 ns> : 1   0     0     1     10000000 00000000 0             1   0;
<160 ns> : 0   0     0     1     00000000 00000000 0             1   0;
-- Ciclo 7 (bit 0)
<170 ns> : 1   0     0     1     00000000 00000000 0             1   0;
<180 ns> : 0   0     0     1     10000000 00000000 0             1   0;
-- Ciclo 8 (bit 1) -> Latch atualiza para 10110010 e cycle_restart = 1!
<190 ns> : 1   0     0     1     10000000 10110010 1             1   0;
<200 ns> : 0   0     0     0     00000001 10110010 1             1   0;

-- 3. Deslocamento para ESQUERDA (RIGHT=0), entrada em A(0). Enviando todos '1's (11111111)
-- Ciclo 1 (cycle_restart volta para 0, saida q mantem 10110010)
<210 ns> : 1   0     0     0     00000001 10110010 0             1   0;
<220 ns> : 0   0     0     0     00000001 10110010 0             1   0;
-- Ciclo 2
<230 ns> : 1   0     0     0     00000001 10110010 0             1   0;
<240 ns> : 0   0     0     0     00000001 10110010 0             1   0;
-- Ciclo 3
<250 ns> : 1   0     0     0     00000001 10110010 0             1   0;
<260 ns> : 0   0     0     0     00000001 10110010 0             1   0;
-- Ciclo 4
<270 ns> : 1   0     0     0     00000001 10110010 0             1   0;
<280 ns> : 0   0     0     0     00000001 10110010 0             1   0;
-- Ciclo 5
<290 ns> : 1   0     0     0     00000001 10110010 0             1   0;
<300 ns> : 0   0     0     0     00000001 10110010 0             1   0;
-- Ciclo 6
<310 ns> : 1   0     0     0     00000001 10110010 0             1   0;
<320 ns> : 0   0     0     0     00000001 10110010 0             1   0;
-- Ciclo 7
<330 ns> : 1   0     0     0     00000001 10110010 0             1   0;
<340 ns> : 0   0     0     0     00000001 10110010 0             1   0;
-- Ciclo 8 -> Latch atualiza para 11111111 e cycle_restart = 1!
<350 ns> : 1   0     0     0     00000001 11111111 1             1   0;
<360 ns> : 0   0     0     0     00000000 11111111 1             1   0;

-- 4. Reset sincrono no meio da operacao
<370 ns> : 1   0     0     0     00000000 11111111 0             1   0;
<380 ns> : 0   1     0     0     00000000 11111111 0             1   0;
<390 ns> : 1   1     0     0     00000000 00000000 0             1   0;
<400 ns> : 0   0     0     0     00000000 00000000 0             1   0;

END;