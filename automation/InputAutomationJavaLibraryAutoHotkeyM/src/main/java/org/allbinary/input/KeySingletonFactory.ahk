; Generated Code Do Not Modify
; package org.allbinary.input

class KeySingletonFactory extends JObject {
    f_logUtil := JNull
    static f_keyStringHashtable := JNull
    static f_keyArray := JNull

    static __New() {
        if (this.Prototype.__Class != "KeySingletonFactory")
            return
        KeySingletonFactory.f_keyStringHashtable := StdUtil.getInstance_0().createHashtable_0()
        KeySingletonFactory.f_keyArray := [KeyEvent.f_VK_0, KeyEvent.f_VK_1, KeyEvent.f_VK_2, KeyEvent.f_VK_3, KeyEvent.f_VK_4, KeyEvent.f_VK_5, KeyEvent.f_VK_6, KeyEvent.f_VK_7, KeyEvent.f_VK_8, KeyEvent.f_VK_9, KeyEvent.f_VK_A, KeyEvent.f_VK_B, KeyEvent.f_VK_C, KeyEvent.f_VK_D, KeyEvent.f_VK_E, KeyEvent.f_VK_F, KeyEvent.f_VK_G, KeyEvent.f_VK_H, KeyEvent.f_VK_I, KeyEvent.f_VK_J, KeyEvent.f_VK_K, KeyEvent.f_VK_L, KeyEvent.f_VK_M, KeyEvent.f_VK_N, KeyEvent.f_VK_O, KeyEvent.f_VK_Q, KeyEvent.f_VK_R, KeyEvent.f_VK_S, KeyEvent.f_VK_T, KeyEvent.f_VK_U, KeyEvent.f_VK_V, KeyEvent.f_VK_W, KeyEvent.f_VK_X, KeyEvent.f_VK_Y, KeyEvent.f_VK_Z, KeyEvent.f_VK_NUMPAD0, KeyEvent.f_VK_NUMPAD1, KeyEvent.f_VK_NUMPAD2, KeyEvent.f_VK_NUMPAD3, KeyEvent.f_VK_NUMPAD4, KeyEvent.f_VK_NUMPAD5, KeyEvent.f_VK_NUMPAD6, KeyEvent.f_VK_NUMPAD7, KeyEvent.f_VK_NUMPAD8, KeyEvent.f_VK_NUMPAD9, KeyEvent.f_VK_NUM_LOCK, KeyEvent.f_VK_F1, KeyEvent.f_VK_F2, KeyEvent.f_VK_F3, KeyEvent.f_VK_F4, KeyEvent.f_VK_F5, KeyEvent.f_VK_F6, KeyEvent.f_VK_F7, KeyEvent.f_VK_F8, KeyEvent.f_VK_F9, KeyEvent.f_VK_F10, KeyEvent.f_VK_F11, KeyEvent.f_VK_F12, KeyEvent.f_VK_F13, KeyEvent.f_VK_F14, KeyEvent.f_VK_F15, KeyEvent.f_VK_F16, KeyEvent.f_VK_F17, KeyEvent.f_VK_F18, KeyEvent.f_VK_F19, KeyEvent.f_VK_F20, KeyEvent.f_VK_F21, KeyEvent.f_VK_F22, KeyEvent.f_VK_F23, KeyEvent.f_VK_F24, KeyEvent.f_VK_ACCEPT, KeyEvent.f_VK_ADD, KeyEvent.f_VK_AGAIN, KeyEvent.f_VK_ALL_CANDIDATES, KeyEvent.f_VK_ALPHANUMERIC, KeyEvent.f_VK_ALT, KeyEvent.f_VK_ALT_GRAPH, KeyEvent.f_VK_AMPERSAND, KeyEvent.f_VK_ASTERISK, KeyEvent.f_VK_AT, KeyEvent.f_VK_BACK_QUOTE, KeyEvent.f_VK_BACK_SLASH, KeyEvent.f_VK_BACK_SPACE, KeyEvent.f_VK_BEGIN, KeyEvent.f_VK_BRACELEFT, KeyEvent.f_VK_BRACERIGHT, KeyEvent.f_VK_CANCEL, KeyEvent.f_VK_CAPS_LOCK, KeyEvent.f_VK_CIRCUMFLEX, KeyEvent.f_VK_CLEAR, KeyEvent.f_VK_CLOSE_BRACKET, KeyEvent.f_VK_CODE_INPUT, KeyEvent.f_VK_COLON, KeyEvent.f_VK_COMMA, KeyEvent.f_VK_COMPOSE, KeyEvent.f_VK_CONTEXT_MENU, KeyEvent.f_VK_CONTROL, KeyEvent.f_VK_CONVERT, KeyEvent.f_VK_COPY, KeyEvent.f_VK_CUT, KeyEvent.f_VK_DEAD_ABOVEDOT, KeyEvent.f_VK_DEAD_ABOVERING, KeyEvent.f_VK_DEAD_ACUTE, KeyEvent.f_VK_DEAD_BREVE, KeyEvent.f_VK_DEAD_CARON, KeyEvent.f_VK_DEAD_CEDILLA, KeyEvent.f_VK_DEAD_CIRCUMFLEX, KeyEvent.f_VK_DEAD_DIAERESIS, KeyEvent.f_VK_DEAD_DOUBLEACUTE, KeyEvent.f_VK_DEAD_GRAVE, KeyEvent.f_VK_DEAD_IOTA, KeyEvent.f_VK_DEAD_MACRON, KeyEvent.f_VK_DEAD_OGONEK, KeyEvent.f_VK_DEAD_SEMIVOICED_SOUND, KeyEvent.f_VK_DEAD_TILDE, KeyEvent.f_VK_DEAD_VOICED_SOUND, KeyEvent.f_VK_DECIMAL, KeyEvent.f_VK_DELETE, KeyEvent.f_VK_DIVIDE, KeyEvent.f_VK_DOLLAR, KeyEvent.f_VK_DOWN, KeyEvent.f_VK_END, KeyEvent.f_VK_ENTER, KeyEvent.f_VK_EQUALS, KeyEvent.f_VK_ESCAPE, KeyEvent.f_VK_EURO_SIGN, KeyEvent.f_VK_EXCLAMATION_MARK, KeyEvent.f_VK_FINAL, KeyEvent.f_VK_FIND, KeyEvent.f_VK_FULL_WIDTH, KeyEvent.f_VK_GREATER, KeyEvent.f_VK_HALF_WIDTH, KeyEvent.f_VK_HELP, KeyEvent.f_VK_HIRAGANA, KeyEvent.f_VK_HOME, KeyEvent.f_VK_INPUT_METHOD_ON_OFF, KeyEvent.f_VK_INSERT, KeyEvent.f_VK_INVERTED_EXCLAMATION_MARK, KeyEvent.f_VK_JAPANESE_HIRAGANA, KeyEvent.f_VK_JAPANESE_KATAKANA, KeyEvent.f_VK_JAPANESE_ROMAN, KeyEvent.f_VK_KANA, KeyEvent.f_VK_KANA_LOCK, KeyEvent.f_VK_KANJI, KeyEvent.f_VK_KATAKANA, KeyEvent.f_VK_KP_DOWN, KeyEvent.f_VK_KP_LEFT, KeyEvent.f_VK_KP_RIGHT, KeyEvent.f_VK_KP_UP, KeyEvent.f_VK_LEFT, KeyEvent.f_VK_LEFT_PARENTHESIS, KeyEvent.f_VK_LESS, KeyEvent.f_VK_META, KeyEvent.f_VK_MINUS, KeyEvent.f_VK_MODECHANGE, KeyEvent.f_VK_MULTIPLY, KeyEvent.f_VK_NONCONVERT, KeyEvent.f_VK_NUMBER_SIGN, KeyEvent.f_VK_OPEN_BRACKET, KeyEvent.f_VK_PAGE_DOWN, KeyEvent.f_VK_PAGE_UP, KeyEvent.f_VK_PASTE, KeyEvent.f_VK_PAUSE, KeyEvent.f_VK_PERIOD, KeyEvent.f_VK_PLUS, KeyEvent.f_VK_PREVIOUS_CANDIDATE, KeyEvent.f_VK_PRINTSCREEN, KeyEvent.f_VK_PROPS, KeyEvent.f_VK_QUOTE, KeyEvent.f_VK_QUOTEDBL, KeyEvent.f_VK_RIGHT, KeyEvent.f_VK_RIGHT_PARENTHESIS, KeyEvent.f_VK_SCROLL_LOCK, KeyEvent.f_VK_SEMICOLON, KeyEvent.f_VK_SEPARATER, KeyEvent.f_VK_SEPARATOR, KeyEvent.f_VK_SHIFT, KeyEvent.f_VK_SLASH, KeyEvent.f_VK_SPACE, KeyEvent.f_VK_STOP, KeyEvent.f_VK_SUBTRACT, KeyEvent.f_VK_TAB, KeyEvent.f_VK_UNDEFINED, KeyEvent.f_VK_UNDERSCORE, KeyEvent.f_VK_UNDO, KeyEvent.f_VK_UP, KeyEvent.f_VK_WINDOWS]
        l_logUtil := LogUtil.getInstance_0()
        l_commonStrings := CommonStrings.getInstance_0()
        l_STATIC_BLOCK := "Static Block"
        try {
            l_index := 0
            jforN75857 := true
            while ((jforN75857 ? (jforN75857 := false, true) : (l_index++, true)) && ((l_index < KeySingletonFactory.f_keyArray.Length))) {
                l_keyAsString := KeyEvent.getKeyText_1(KeySingletonFactory.f_keyArray[l_index + 1])
                KeySingletonFactory.f_keyStringHashtable.put_2(l_keyAsString, KeySingletonFactory.f_keyArray[l_index + 1])
            }
        } catch Any as jcaughtN75849e {
            jcaughtN75849 := JR.caught(jcaughtN75849e)
            if (JR.instanceOf(jcaughtN75849, "Exception")) {
                l_e := jcaughtN75849
            l_logUtil.put_4(l_commonStrings.f_EXCEPTION, "KeySingleFactory", l_STATIC_BLOCK, l_e)
            } else {
                throw jcaughtN75849
            }
        }
    }

    initFields_KeySingletonFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    
    jinit_KeySingletonFactory_0() {
        this.jinit_JObject_0()
        this.initFields_KeySingletonFactory()
        return this
    }
    static getHashtable_0() {
        return KeySingletonFactory.f_keyStringHashtable
    }
    static getInstance_1(l_index) {
        return JInteger.valueOf_1(l_index)
    }
    static getArray_0() {
        return KeySingletonFactory.f_keyArray
    }
}


