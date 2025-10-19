; Trackpad Calculator Controller
; Yazar: Gürhan için özel hazırlanmıştır
; Açıklama: Windows Hesap Makinesi'ni açar, trackpad tıklamaları ile sayı tuşlarını simüle eder

#NoEnv
#Persistent
#SingleInstance Force
SetTitleMatchMode, 2

; Hesap Makinesi aç
Run, calc.exe
WinWaitActive, Hesap Makinesi

; Kullanıcıya bilgi ver
MsgBox, 64, Trackpad Calc, Trackpad hesap makinesi modu aktif.`nKapatmak için CTRL + ALT + Q tuşlarına basın.

; Bölgeleri tanımla (örnek koordinatlar - ekran çözünürlüğüne göre düzenlenebilir)
; Aşağıdaki bölgeler ekranın alt kısmında sanal tuş alanlarını temsil eder
regions := {
    "0": [500, 900, 600, 1000],
    "1": [400, 800, 500, 900],
    "2": [500, 800, 600, 900],
    "3": [600, 800, 700, 900],
    "4": [400, 700, 500, 800],
    "5": [500, 700, 600, 800],
    "6": [600, 700, 700, 800],
    "7": [400, 600, 500, 700],
    "8": [500, 600, 600, 700],
    "9": [600, 600, 700, 700],
    "+": [720, 600, 800, 700],
    "-": [720, 700, 800, 800],
    "*": [720, 800, 800, 900],
    "/": [720, 900, 800, 1000],
    "=": [830, 900, 900, 1000],
    ".": [600, 900, 700, 1000],
    "C": [400, 900, 500, 1000]
}

; Sürekli mouse tıklamalarını dinle
SetTimer, CheckClick, 50
return

CheckClick:
    if GetKeyState("LButton", "P") {
        MouseGetPos, xpos, ypos
        for key, area in regions {
            if (xpos > area[1] && xpos < area[3] && ypos > area[2] && ypos < area[4]) {
                SendInput, %key%
                Sleep, 200
                break
            }
        }
    }
return

; Uygulamayı sonlandır
^!q::
    MsgBox, 48, Trackpad Calc, Trackpad hesap makinesi modu kapatılıyor.
    ExitApp
