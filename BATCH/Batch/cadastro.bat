@echo off
title Aula 02 - SI
color 0b
:: Criar uma função
:inicio
cls
echo.
echo.
echo ---------------------------------------------------------
echo -------------   Gerenciamento de Cliente ----------------
echo ---------------------------------------------------------
echo [N] Novo Cliente                                        -
echo [L] Listagem de Clientes                                -  
echo [C] Consultar Clientes                                  -
echo [E] Encerrar programa                                   -
echo ---------------------------------------------------------
set /p op=Digite sua opcao :
:: Condicionais
if /i %op% == n (goto:gravar)
if /i %op% == l (goto:listar)
if /i %op% == c (goto:consultar)
if /i %op% == e (goto:sair) else (
    echo.
    echo -------------------------
    echo      Opcao invalida!!
    echo -------------------------
    echo.
    pause
    goto:inicio
)

:gravar 
cls
echo.
set /p cpf=Digite o CPF do cliente :
set /p nome=Digite o nome do cliente :
echo %date% %time% %cpf% %nome% >> lista.txt
echo.
echo -------------------------------------
echo    Cliente Gravado com Sucesso!! 
echo -------------------------------------
echo.
set /p resp=Deseja gravar novo cliente ? [S/N] :
if /i %resp% == s (goto:gravar) else (goto:inicio)


:listar
cls
echo.
echo ----------------------------------------------------------------------------
echo                    Listagem Geral de Clientes
echo ----------------------------------------------------------------------------
echo Data          Hora     CPF do Cliente Nome do Cliente
echo ----------------------------------------------------------------------------
type lista.txt
echo ----------------------------------------------------------------------------
echo.
pause
goto:inicio


:consultar
cls
echo.
set /p buscar=Digite o CPF ou Nome a ser consultado :
echo.
echo ----------------------------------------------------------------------------
echo                          Consultar Clientes
echo ----------------------------------------------------------------------------
echo Data          Hora     CPF do Cliente Nome do Cliente
echo ----------------------------------------------------------------------------
findstr /i "%buscar%" lista.txt
echo ----------------------------------------------------------------------------
echo.
set /p resp=Deseja consultar novo cliente? [S/N] :
if /i %resp% == s (goto:consultar) else (goto:inicio)


:sair 
echo.
set /p resp=Deseja realmente sair? [S/N] :
if /i %resp% == s (exit) else (goto:inicio)