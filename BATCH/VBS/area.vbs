dim lado, area, perimetro, resp 
call chamar_area
function chamar_area()
    lado=Cint(inputbox("Digite o valor de um dos lados do quadrado: "))
    area= lado ^ 2
    perimetro= lado * 4
    resp=msgbox("Lado do Quadrado: "& lado &"" + vbnewline &_ 
                "Área do Quadrado: " & area &"" + vbnewline &_ 
                "Perimetro do Quadrado: " & perimetro &"" + vbnewline &_ 
                "Deseja Calcular um novo Quadrado ?", vbinformation+vbyesno)
    if resp=vbyes then
        call chamar_area
    else wscript.quit
    end if
end function                    