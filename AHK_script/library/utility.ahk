;====================任意テキストをペーストする関数====================
InsertText(Content){
    All_Clip_Saved := ClipboardAll()
    A_Clipboard := Content
    Send("^{v}")
    Sleep(200)
    A_Clipboard := All_Clip_Saved
}

;====================改行削除関数====================
strip_linebreaks(text){
    text := RegExReplace(text, "\R", "") ;改行を置換で削除
    Return text
}

;====================クリティカルセクション文字貼り付け====================
InsertText_in_critical(Content){
    Critical "On"
    InsertText(Content)
    Critical "Off"
    Return
}

;====================直接入力での文字入力====================
send_as_direct_input_IME(key_text){
    IME_SET(0)
    Send(key_text)
    Return
}

;====================直接入力モードセット====================
set_direct_input_mode(){
    vImeMode := IME_GET()
    If (vImeMode != 0){
        IME_SET(0)
    }
}

;====================モニター輝度変更====================
;  モニター輝度を delta(+3 / -3)だけ変更する
;  ・デフォルトは python スクリプトを実行
;  ・python の起動失敗(未インストール等)やスクリプトの異常終了の場合はexeにフォールバックする
;  ・RunWait で完了を待つため呼び出しスレッドは 1〜3 秒程度ブロックされるが、同一ホットキーの多重実行も抑止も兼ねる
;  ・パスは A_ScriptDir 基準の相対パスとする
set_monitor_luminance(delta){
    py_path  := A_ScriptDir "\external\change_luminance\script\change_luminance.py"
    exe_path := A_ScriptDir "\external\change_luminance\executable\change_luminance.exe"
    exit_code := -1
    Try exit_code := RunWait('python "' py_path '" ' delta,, "Hide")
    Catch{
        Try Run('"' exe_path '" ' delta) ;python 自体が起動できない場合のフォールバック
        Return
    }
    if (exit_code != 0){
        Try Run('"' exe_path '" ' delta) ;python は起動したがスクリプトが異常終了した場合のフォールバック
    }
    Return
}

;====================モニター輝度増加====================
up_monitor_luminance() => set_monitor_luminance("+3")

;====================モニター輝度減少====================
down_monitor_luminance() => set_monitor_luminance("-3")
