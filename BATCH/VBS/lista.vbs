Dim audio, nome(5), n, resp
call carregar_voz
function carregar_voz()
set audio=createobject("SAPI.SPVOICE")
audio.volume=100
audio.rate=2
call carregar_nomes
end function

function carregar_nomes()
    nome(1) = "Macaco Dardo"
    nome(2) = "Macaco Mago"
    nome(3) = "Bucaneiro"
    nome(4) = "Supermacaco"
    nome(5) = "Fazenda de Bananas"
n=1
do while n <=5
'for n = 5 to 1 step -1
    audio.speak(nome(n))
    n=n+1
loop
'next
audio.speak("Fim da Leitura")
end function    