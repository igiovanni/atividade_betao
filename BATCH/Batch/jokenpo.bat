@echo off
title Aula 03 - Jokenpo do spock 
color 0b
:: randomização
:: inicio do programa
set /p jogador=Digite o nome do Jogador:
:inicio
set /a computador=(%random% %%5) + 1
if %computador%==1 set computador=Pedra
if %computador%==2 set computador=Papel
if %computador%==3 set computador=Tesoura
if %computador%==4 set computador=Lagarto
if %computador%==5 set computador=Spoque
set /a ganhou=%ganhou% - 1
set /a perdeu=%perdeu% - 1
set /a empate=%empate% - 1
echo.
echo =====================================================
echo                Bem-vindo %jogador% ao
echo                  JOKENPO DO SPOQUE
echo =====================================================
echo [1] Pedra
echo [2] Papel
echo [3] Tesoura
echo [4] Lagarto 
echo [5] Spoque
echo [R] Regras 
echo [E] Vida Longa e Prospera
echo ======================================================
set /p escolha=Digite uma opcao :

if %escolha% == 1 (goto:pedra)
if %escolha% == 2 (goto:papel)
if %escolha% == 3 (goto:tesoura)
if %escolha% == 4 (goto:lagarto)
if %escolha% == 5 (goto:spoque)
if /i %escolha% == R (goto:regras)
if /i %escolha% == E (goto:sair) else (
    echo.
    echo =====================================
    echo       Digite uma opcao valida
    echo =====================================
    echo.
    pause
    goto:inicio
)

:pedra 
set /a %pedra%=pedra
echo.
echo ====================================================
echo %jogador% escolheu: %pedra%
echo Computador escolheu: %computador%
pause
if %pedra% == %computador% (
    echo Deu Empate 
    %empate% + 1  
    pause
) else (
    if %computador%==3 echo voce venceu %venceu% + 1
    if %computado%==4 echo voce venceu %venceu% + 1
    if %computador%==2 echo voce perdeu %perdeu% - 1
    if %computado%==5 echo voce perdeu %perdeu% - 1 
)
echo.
echo ===================Placar===========================
echo Vitorias = %venceu%
echo Derrotar = %Perdeu%
echo Empates = %empate%
echo ====================================================

pause
goto:inicio


:papel
echo.
echo ====================================================
echo %jogador% escolheu: Papel
echo Computador escolheu: %computador%
echo ====================================================
pause
goto:inicio

:tesoura
echo.
echo ====================================================
echo %jogador% escolheu: Tesoura
echo Computador escolheu: %computador%
echo ====================================================
pause
goto:inicio

:lagarto
echo.
echo ====================================================
echo %jogador% escolheu: Lagarto
echo Computador escolheu: %computador%
echo ====================================================
pause
goto:inicio


:spoque
echo.
echo ====================================================
echo %jogador% escolheu: Spoque
echo Computador escolheu: %computador%
echo ====================================================
pause
goto:inicio






:regras
echo.
echo Pedra:
echo   Empata com Pedra; Ganha de Tesoura e Lagarto; Perde de Papel e Spock:
echo.
echo Papel:
echo   Empata com Papel; Ganha de Pedra e Spock; Perde de Tesoura e Lagarto
echo.
echo Tesoura:
echo   Empata com Tesoura; Ganha de Lagarto e Papel; Perde de Pedra e Spock
echo.
echo Lagarto:
echo   Empata com Lagarto; Ganha de Papel e Spock; Perde de Pedrea e Tesoura
echo.
echo Spock:
echo  Empata com Spock; Ganha de Pedra e Tesoura; Perde de Lagarto e Papel
pause
goto:inicio


:sair
echo.
set /p resp=Deseja realmente sair ? [S/N] :
if /i %resp% == s (exit) else (goto:inicio)









