@echo off
title Aula 02 - Acerto de número
color 0b
:: Contador
set /a cont=5
:: Inicio do Programa
:inicio 
set /p jogador=Digite o nome do Jogador :
set /a numero=(%random% %%50) + 1
cls
echo.
echo =====================================================
echo            Adivinhe o numero entre 1 a 50
echo =====================================================
echo                Bem-vindo %jogador%
echo =====================================================
echo            Voce tem %cont% tentativas
echo =====================================================
echo [I] Iniciar Jogo
echo [P] Pontuacaoo do Jogador
echo [E] Encerrar o Jogo
echo =====================================================
set /p palpite=Digite sua opcao :

if /i %palpite% == i (goto:jogo)
if /i %palpite% == p (goto:pontuacao)
if /i %palpite% == e (goto:sair) else (
    echo.
    echo =============================
    echo       Opcao invalida
    echo =============================
    echo.
    pause
    goto:inicio
)

:jogo 
echo.
set /p chute=Digite um numero :
if %chute% == %numero% (
    echo.
    echo =================================
    echo       Parabens voce ganhou
    echo       O numero era %numero%
    echo =================================
    echo.
    set %date% %time% %tentivas% %numero% %jogador% >> listavencedores.txt
    pause
    goto:inicio
) else (%chute% NEQ %numero%
set /a cont=%cont% - 1
echo.
echo =====================================
echo    Voce tem %cont% tentativas
echo =====================================
echo       (%chute%lss%numero%)
echo =====================================  

if %cont% == 0 (
    echo.
    echo =========================================
    echo         Tentativas acabaram
    echo             Voce Perdeu 
    echo =========================================
    echo.

)
pause
else (goto:jogo)

) 



:pontuacao
cls
echo.
echo ----------------------------------------------------------------------------
echo                    Lista de Jogadores - Vencedores
echo ----------------------------------------------------------------------------
echo Data          Hora       Tentativas        Numero      Nome do Jogador
echo ----------------------------------------------------------------------------
type listavencedores.txt
echo ----------------------------------------------------------------------------
echo.
pause
goto:inicio