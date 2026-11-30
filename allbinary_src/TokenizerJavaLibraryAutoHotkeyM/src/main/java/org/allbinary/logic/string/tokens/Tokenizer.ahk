; Generated Code Do Not Modify
; package org.allbinary.logic.string.tokens

class Tokenizer extends JObject {
    f_sep := JNull
    f_endSep := JNull

    initFields_Tokenizer() {
        this.f_endSep := StringUtil.getInstance_0().f_EMPTY_STRING
    }
    jinit_Tokenizer_1(l_sep) {
        this.jinit_JObject_0()
        this.initFields_Tokenizer()
        if ((TsUtil.getInstance_0().compareTo_2(l_sep, StringUtil.getInstance_0().f_EMPTY_STRING) == 0)) {
            throw JR.throwable(Exception().jinit_Exception_1("Sep provided is not valid"))
        }
        this.f_sep := l_sep
        return this
    }
    setSep_1(l_sep) {
        this.f_sep := l_sep
    }
    setEndSep_1(l_endSep) {
        this.f_endSep := l_endSep
    }
    getInsideSep_1(l_string) {
        l_tokenList := BasicArrayListD().jinit_BasicArrayListD_0()
        l_index := 0
        l_size := l_string.length_0()
        while ((l_index < l_size)) {
            l_index := l_string.indexOf_2(this.f_sep, l_index)
            if ((l_index != JR.i32(-(1)))) {
                l_end := l_string.indexOf_2(this.f_endSep, JR.i32(l_index + this.f_sep.length_0()))
                if ((l_end != JR.i32(-(1)))) {
                    l_tokenList.add_1(l_string.substring_2(JR.i32(l_index + this.f_sep.length_0()), JR.i32(l_end - (JR.i32(this.f_endSep.length_0() - 1)))))
                    l_index := JR.i32(l_end + this.f_endSep.length_0())
                } else {
                }
            } else {
                break
            }
        }
        return l_tokenList
    }
    getTokensFromString_2(l_string, l_tokenVector) {
        l_index := 0
        l_end := 0
        while ((l_index < l_string.length_0())) {
            l_end := l_string.indexOf_2(this.f_sep, l_index)
            if ((l_end != JR.i32(-(1)))) {
                l_tokenVector.add_1(l_string.substring_2(l_index, l_end))
                l_index := JR.i32(l_end + this.f_sep.length_0())
            } else {
                l_tokenVector.add_1(l_string.substring_2(l_index, l_string.length_0()))
                break
            }
        }
        return l_tokenVector
    }
    getTokens_1(l_stringVector) {
        l_tokenHashtable := StdUtil.getInstance_0().createHashtable_0()
        l_string := StringUtil.getInstance_0().f_EMPTY_STRING
        l_end := 0
        l_size := l_stringVector.size_0()
        l_index := 0
        jforN69656 := true
        while ((jforN69656 ? (jforN69656 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_string := l_stringVector.f_objectArray[l_index + 1]
            l_end := l_string.indexOf_1(this.f_sep)
            if ((l_end >= 0)) {
                l_tokenHashtable.put_2(l_string.substring_2(0, l_end), l_string.substring_2(JR.i32(l_end + 1), l_string.length_0()))
            }
        }
        return l_tokenHashtable
    }
}


