; Generated Code Do Not Modify
; package org.allbinary.game.input

class AndroidNumberKeyToJ2MECanvasNumberKey extends JObject {
    static f_androidtoJavaMicroEditionKeyMap := JNull

    static __New() {
        if (this.Prototype.__Class != "AndroidNumberKeyToJ2MECanvasNumberKey")
            return
        AndroidNumberKeyToJ2MECanvasNumberKey.f_androidtoJavaMicroEditionKeyMap := JR.newArray(17, 0)
    }

    initFields_AndroidNumberKeyToJ2MECanvasNumberKey() {
    }
    static init_0() {
        AndroidNumberKeyToJ2MECanvasNumberKey.f_androidtoJavaMicroEditionKeyMap[KeyEvent.f_KEYCODE_0 + 1] := Canvas.f_KEY_NUM0
        AndroidNumberKeyToJ2MECanvasNumberKey.f_androidtoJavaMicroEditionKeyMap[KeyEvent.f_KEYCODE_1 + 1] := Canvas.f_KEY_NUM1
        AndroidNumberKeyToJ2MECanvasNumberKey.f_androidtoJavaMicroEditionKeyMap[KeyEvent.f_KEYCODE_2 + 1] := Canvas.f_KEY_NUM2
        AndroidNumberKeyToJ2MECanvasNumberKey.f_androidtoJavaMicroEditionKeyMap[KeyEvent.f_KEYCODE_3 + 1] := Canvas.f_KEY_NUM3
        AndroidNumberKeyToJ2MECanvasNumberKey.f_androidtoJavaMicroEditionKeyMap[KeyEvent.f_KEYCODE_4 + 1] := Canvas.f_KEY_NUM4
        AndroidNumberKeyToJ2MECanvasNumberKey.f_androidtoJavaMicroEditionKeyMap[KeyEvent.f_KEYCODE_5 + 1] := Canvas.f_KEY_NUM5
        AndroidNumberKeyToJ2MECanvasNumberKey.f_androidtoJavaMicroEditionKeyMap[KeyEvent.f_KEYCODE_6 + 1] := Canvas.f_KEY_NUM6
        AndroidNumberKeyToJ2MECanvasNumberKey.f_androidtoJavaMicroEditionKeyMap[KeyEvent.f_KEYCODE_7 + 1] := Canvas.f_KEY_NUM7
        AndroidNumberKeyToJ2MECanvasNumberKey.f_androidtoJavaMicroEditionKeyMap[KeyEvent.f_KEYCODE_8 + 1] := Canvas.f_KEY_NUM8
        AndroidNumberKeyToJ2MECanvasNumberKey.f_androidtoJavaMicroEditionKeyMap[KeyEvent.f_KEYCODE_9 + 1] := Canvas.f_KEY_NUM9
    }
    jinit_AndroidNumberKeyToJ2MECanvasNumberKey_0() {
        this.jinit_JObject_0()
        this.initFields_AndroidNumberKeyToJ2MECanvasNumberKey()
        return this
    }
    static getKey_1(l_key) {
        if ((l_key < AndroidNumberKeyToJ2MECanvasNumberKey.f_androidtoJavaMicroEditionKeyMap.Length)) {
            l_value := AndroidNumberKeyToJ2MECanvasNumberKey.f_androidtoJavaMicroEditionKeyMap[l_key + 1]
            if ((l_value != 0)) {
                return l_value
            }
        }
        return l_key
    }
}


