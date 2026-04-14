@echo off
title Atividade Conceitual - Scripts em Bat
color 0a
cls
echo.
:inicio
set /p nome=Digite o nome do jogador: 
goto:menuInicial

:menuInicial
cls
set /a cont=5
set /a numero=(%random% %%50) + 1
echo =========================================
echo           Jogo de Adivinhacao
echo =========================================
echo.
echo          Seja bem-vindo, %nome%
echo.
echo =========================================
echo [J] Jogar
echo [P] Pontuacao dos Jogadores
echo [E] Encerrar o Jogo
echo =========================================
echo.
set /p resp=O que deseja fazer?: 
if /i %resp%== j (goto:jogo)
if /i %resp%== p (goto:pontuacao)
if /i %resp%== e (goto:sair) else (
    echo.
    echo =========================================
    echo            Opcao Invalida
    echo =========================================
    echo.
    pause
    goto:menuInicial
)


:jogo
cls
echo =========================================
echo           Jogo de Adivinhacao
echo =========================================
echo.
echo          Voce tem %cont% tentativas
echo.
echo =========================================
echo %numero%
set /p resp=Digite o seu palpite: 
if %cont% gtr 0 (
    if %resp% lss %numero% (
        set /a cont=%cont% - 1
        echo.
        echo O numero e maior que %resp%.
        echo.
        pause
        goto:jogo
    )
    if %resp% gtr %numero% (
        set /a cont=%cont% - 1
        echo.
        echo O numero e menor que %resp%.
        echo.
        pause
        goto:jogo
    ) else (
        echo.
        echo Parabens, voce acertou o numero secreto!
        echo.
        echo %date%   %time%   %cont%   %numero%   %nome% >> players.txt
        set /p resp=Voce deseja jogar novamente? [S/N]: 
        if /i %resp% == s (
            goto:menuInicial
        ) else (exit)
    )
) else (
    echo.
    echo Fim das tentativas.
    echo.
    pause
    goto:menuInicial
)
pause

:sair
echo.
set /p resp=Voce deseja mesmo sair? [S/N]: 
if %resp% == s (exit) else (goto:menuInicial)

pause