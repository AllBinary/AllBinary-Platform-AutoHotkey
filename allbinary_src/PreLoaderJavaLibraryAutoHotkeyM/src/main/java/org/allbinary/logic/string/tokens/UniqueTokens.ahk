; Generated Code Do Not Modify
; package org.allbinary.logic.string.tokens

class UniqueTokens extends JObject {
    f_specialCharacters := JNull

    initFields_UniqueTokens() {
        this.f_specialCharacters := BasicArrayListD().jinit_BasicArrayListD_0()
    }
    jinit_UniqueTokens_0() {
        this.jinit_JObject_0()
        this.initFields_UniqueTokens()
        this.f_specialCharacters.add_1("!")
        this.f_specialCharacters.add_1("@")
        this.f_specialCharacters.add_1(CommonPhoneStrings.getInstance_0().f_POUND)
        this.f_specialCharacters.add_1("$")
        this.f_specialCharacters.add_1("%")
        this.f_specialCharacters.add_1("^")
        this.f_specialCharacters.add_1(CommonSeps.getInstance_0().f_AMPERSAND)
        this.f_specialCharacters.add_1(CommonPhoneStrings.getInstance_0().f_STAR)
        this.f_specialCharacters.add_1("(")
        this.f_specialCharacters.add_1(")")
        this.f_specialCharacters.add_1("-")
        this.f_specialCharacters.add_1("_")
        this.f_specialCharacters.add_1("+")
        this.f_specialCharacters.add_1("=")
        this.f_specialCharacters.add_1("\")
        this.f_specialCharacters.add_1("|")
        this.f_specialCharacters.add_1(AbPathData.getInstance_0().f_EXTENSION_SEP)
        this.f_specialCharacters.add_1(",")
        this.f_specialCharacters.add_1("<")
        this.f_specialCharacters.add_1(">")
        this.f_specialCharacters.add_1("?")
        this.f_specialCharacters.add_1("/")
        this.f_specialCharacters.add_1("~")
        this.f_specialCharacters.add_1("``")
        return this
    }
    getWhithoutDashesAndSkipNumberOnlyTokens_1(l_stringVector) {
        try {
            l_hashSet := HashSet().jinit_HashSet_0()
            l_index := 0
            l_commonSeps := CommonSeps.getInstance_0()
            while ((l_index < l_stringVector.size_0())) {
                l_keywords := l_stringVector.get_1(l_index)
                l_tokenizer := Tokenizer().jinit_Tokenizer_1(l_commonSeps.f_COMMA)
                l_keywordVector := l_tokenizer.getTokensFromString_2(l_keywords, BasicArrayListD().jinit_BasicArrayListD_0())
                l_forIndex := 0
                jforN68820 := true
                while ((jforN68820 ? (jforN68820 := false, true) : (l_forIndex++, true)) && ((l_forIndex < l_keywordVector.size_0()))) {
                    l_cleanString := l_keywordVector.get_1(l_forIndex)
                    l_cleanString := l_cleanString.trim_0()
                    if ((l_cleanString.indexOf_1(JR.charString(45)) != JR.i32(-(1)))) {
                        l_cleanString := Replace().jinit_Replace_2("-", l_commonSeps.f_SPACE).all_1(l_cleanString)
                    }
                    l_hashSet.add_1(l_cleanString)
                    if ((l_cleanString.indexOf_1(JR.charString(32)) != JR.i32(-(1)))) {
                        l_spaceTokenizer := Tokenizer().jinit_Tokenizer_1(l_commonSeps.f_SPACE)
                        l_subKeywordVector := l_spaceTokenizer.getTokensFromString_2(l_cleanString, BasicArrayListD().jinit_BasicArrayListD_0())
                        l_spaceIndex := 0
                        jforN69239 := true
                        while ((jforN69239 ? (jforN69239 := false, true) : (l_spaceIndex++, true)) && ((l_spaceIndex < l_subKeywordVector.size_0()))) {
                            l_subCleanString := l_subKeywordVector.get_1(l_spaceIndex)
                            if (((!this.isSpecialCharacter_1(l_subCleanString)) && (!this.numberOnly_1(l_subCleanString)))) {
                                l_hashSet.add_1(l_subCleanString)
                            }
                        }
                    }
                }
                l_index++
            }
            return l_hashSet
        } catch Any as jcaughtN68505e {
            jcaughtN68505 := JR.caught(jcaughtN68505e)
            if (JR.instanceOf(jcaughtN68505, "Exception")) {
                l_e := jcaughtN68505
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN68505
            }
        }
    }
    numberOnly_1(l_subCleaningString) {
        try {
            JInteger.parseInt_1(l_subCleaningString)
            return true
        } catch Any as jcaughtN69728e {
            jcaughtN69728 := JR.caught(jcaughtN69728e)
            if (JR.instanceOf(jcaughtN69728, "NumberFormatException")) {
                l_e := jcaughtN69728
            return false
            } else {
                throw jcaughtN69728
            }
        }
    }
    isSpecialCharacter_1(l_subCleaningString) {
        l_index := 0
        jforN69871 := true
        while ((jforN69871 ? (jforN69871 := false, true) : (l_index++, true)) && ((l_index < this.f_specialCharacters.size_0()))) {
            if ((l_subCleaningString.compareTo_1(this.f_specialCharacters.get_1(l_index)) == 0)) {
                return true
            }
        }
        return false
    }
}


