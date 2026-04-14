@echo off
title Aula 02 - SI
color 0b
:: Criar uma função
set /a cont=0
:sortear
cls
echo.
set /a numero=(%random% %%100) + 1
set /a cont=%cont% + 1
echo.
echo ---------------------------------------------
echo        Numero Sorteado : %numero%
echo        Qtde de Sorteios: %cont%
echo ---------------------------------------------
echo.
set /p resp=Deseja sortear novo numero ? [S/N] :
if /i %resp% == s (goto:sortear) else (exit)
cls


