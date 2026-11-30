; Generated Code Do Not Modify
; package org.allbinary.data

class CamelCaseUtil extends JObject {
    f_commonSeps := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "CamelCaseUtil")
            return
        CamelCaseUtil.f_instance := CamelCaseUtil().jinit_CamelCaseUtil_0()
    }

    initFields_CamelCaseUtil() {
        this.f_commonSeps := CommonSeps.getInstance_0()
    }

    jinit_CamelCaseUtil_0() {
        this.jinit_JObject_0()
        this.initFields_CamelCaseUtil()
        return this
    }
    static getInstance_0() {
        return CamelCaseUtil.f_instance
    }
    getAsCamelCase_2(l_string, l_stringBuilder) {
        l_stringValidationUtil := StringValidationUtil.getInstance_0()
        l_stringBuilder.delete_2(0, l_stringBuilder.length_0())
        l_list := BasicArrayListD().jinit_BasicArrayListD_0()
        l_tokenizer := Tokenizer().jinit_Tokenizer_1(this.f_commonSeps.f_UNDERSCORE)
        l_tokenizer.getTokensFromString_2(l_string, l_list)
        l_size := l_list.size_0()
        l_word := JNull
        l_i := 0
        jforN68091 := true
        while ((jforN68091 ? (jforN68091 := false, true) : (l_i++, true)) && ((l_i < l_size))) {
            l_word := l_list.get_1(l_i)
            l_word := (l_stringValidationUtil.isEmpty_1(l_word) ? l_word : StringMaker().jinit_StringMaker_0().appendchar_1(Character.toUpperCase_1(l_word.charAt_1(0))).append_1(l_word.substring_1(1).toLowerCase_0()).toString_0())
            l_stringBuilder.append_1(l_word)
        }
        return l_stringBuilder.toString_0()
    }
}


