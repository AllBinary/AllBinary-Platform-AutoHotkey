; Generated Code Do Not Modify
; package org.allbinary.logic.string

class SpecialCharacterUtil extends JObject {

    initFields_SpecialCharacterUtil() {
    }

    jinit_SpecialCharacterUtil_0() {
        this.jinit_JObject_0()
        this.initFields_SpecialCharacterUtil()
        return this
    }
    static getHashMap_0() {
        l_commonSeps := CommonSeps.getInstance_0()
        l_commonPhoneStrings := CommonPhoneStrings.getInstance_0()
        l_stringUtil := StringUtil.getInstance_0()
        l_hashMap := StdUtil.getInstance_0().createHashMap_0()
        l_hashMap.put_2("!", l_stringUtil.f_EMPTY_STRING)
        l_hashMap.put_2("@", l_stringUtil.f_EMPTY_STRING)
        l_hashMap.put_2(l_commonPhoneStrings.f_POUND, l_stringUtil.f_EMPTY_STRING)
        l_hashMap.put_2("$", l_stringUtil.f_EMPTY_STRING)
        l_hashMap.put_2("%", l_stringUtil.f_EMPTY_STRING)
        l_hashMap.put_2("^", l_stringUtil.f_EMPTY_STRING)
        l_hashMap.put_2(l_commonSeps.f_AMPERSAND, l_stringUtil.f_EMPTY_STRING)
        l_hashMap.put_2(l_commonPhoneStrings.f_STAR, l_stringUtil.f_EMPTY_STRING)
        l_hashMap.put_2(l_commonSeps.f_PARENTHESIS_OPEN, l_stringUtil.f_EMPTY_STRING)
        l_hashMap.put_2(l_commonSeps.f_PARENTHESIS_CLOSE, l_stringUtil.f_EMPTY_STRING)
        l_hashMap.put_2(l_commonSeps.f_DASH, l_stringUtil.f_EMPTY_STRING)
        l_hashMap.put_2(l_commonSeps.f_UNDERSCORE, l_stringUtil.f_EMPTY_STRING)
        l_hashMap.put_2(MathData.getInstance_0().f_PLUS, l_stringUtil.f_EMPTY_STRING)
        l_hashMap.put_2(l_commonSeps.f_EQUALS, l_stringUtil.f_EMPTY_STRING)
        l_hashMap.put_2("\", l_stringUtil.f_EMPTY_STRING)
        l_hashMap.put_2("|", l_stringUtil.f_EMPTY_STRING)
        l_hashMap.put_2(AbPathData.getInstance_0().f_EXTENSION_SEP, l_stringUtil.f_EMPTY_STRING)
        l_hashMap.put_2(",", l_stringUtil.f_EMPTY_STRING)
        l_hashMap.put_2("<", l_stringUtil.f_EMPTY_STRING)
        l_hashMap.put_2(">", l_stringUtil.f_EMPTY_STRING)
        l_hashMap.put_2("?", l_stringUtil.f_EMPTY_STRING)
        l_hashMap.put_2(AbPathData.getInstance_0().f_SEPARATOR, l_stringUtil.f_EMPTY_STRING)
        l_hashMap.put_2("~", l_stringUtil.f_EMPTY_STRING)
        l_hashMap.put_2("``", l_stringUtil.f_EMPTY_STRING)
        return l_hashMap
    }
}


