#Requires AutoHotkey v2.0

;==================== N,M 擬似修飾キー ====================
; CapsLock(F13) + ASDW の操作中に N / M を修飾キー代わりに使う
;   [m]      -> Shift の代わりに
;   [n]      -> Ctrl  の代わりに
;   [無変換] -> Ctrl  の代わりに(第2のCtrlキー)
; 送信は ASDW / q / e すべて「修飾記号 + 基本キー」の同一方式(asdw_send)
;   [CapsLock] + [m] + [w]         -> [Shift + ↑]
;   [CapsLock] + [n] + [w]         -> [Ctrl + ↑]
;   [CapsLock] + [n] + [m] + [w]   -> [Shift + Ctrl + ↑]
;   [CapsLock] + [m] + [q]         -> [Shift + Backspace]
;   [CapsLock] + [n] + [q]         -> [Ctrl + Backspace]
;   [CapsLock] + [m] + [e]         -> [Shift + Enter]
;   [CapsLock] + [n] + [e]         -> [Ctrl + Enter]
; ※ [CapsLock] + [n] / [CapsLock] + [m] 単体は CapslLock_shortcut.ahk で無効化済み

; 擬似修飾キー(m / n / 無変換)の押下状態を修飾記号列にして返す
asdw_modifier() {
    static like_shift_key := "m"
    static like_ctrl_key := "n"
    static like_ctrl_key_2nd := "SC07B" ;「SC07B」は「無変換」キー
    modifier := ""
    if GetKeyState(like_shift_key, "P")
        modifier .= "+" ; Shift装飾
    if GetKeyState(like_ctrl_key, "P") or GetKeyState(like_ctrl_key_2nd, "P")
        modifier .= "^" ;Ctrl装飾
    return modifier
}

; ASDW連携の共通送信(修飾記号 + 基本キー)
modifier_send_asdw(keyName) {
    Send("{Blind}" . asdw_modifier() . "{" . keyName . "}")
}

;==================== CapsLock連携 ====================

F13 & w:: {
    modifier_send_asdw("Up") ;[CapsLock] + [w] -> [↑]
    return
}

F13 & a:: {
    modifier_send_asdw("Left") ;[CapsLock] + [a] -> [←]
    return
}

F13 & s:: {
    modifier_send_asdw("Down") ;[CapsLock] + [s] -> [↓]
    return
}

F13 & d:: {
    modifier_send_asdw("Right") ;[CapsLock] + [d] -> [→]
    return
}

F13 & q:: {
    modifier_send_asdw("Backspace") ;[CapsLock] + [q] -> [Backspace]
    return
}

F13 & e:: {
    modifier_send_asdw("Enter") ;[CapsLock] + [e] -> [Enter]
    return
}

;==================== 単キー定義(F13押しっぱなし対策) ====================

w:: {
    if GetKeyState("F13", "P")
        modifier_send_asdw("Up")
    else
        Send("{Blind}{w}")
}

a:: {
    if GetKeyState("F13", "P")
        modifier_send_asdw("Left")
    else
        Send("{Blind}{a}")
}

s:: {
    if GetKeyState("F13", "P")
        modifier_send_asdw("Down")
    else
        Send("{Blind}{s}")
}

d:: {
    if GetKeyState("F13", "P")
        modifier_send_asdw("Right")
    else
        Send("{Blind}{d}")
}

q:: {
    if GetKeyState("F13", "P")
        modifier_send_asdw("Backspace")
    else
        Send("{Blind}{q}")
}

e:: {
    if GetKeyState("F13", "P")
        modifier_send_asdw("Enter")
    else
        Send("{Blind}{e}")
}
