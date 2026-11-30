; Generated Code Do Not Modify
; package org.allbinary.logic.string.regex.replace

class Replace extends JObject {
    f_logUtil := JNull
    f_j2seUtil := JNull
    f_REPLACERS_ := JNull
    f_ALL := JNull
    f_FOUND_KEY := JNull
    f_hashMap := JNull

    initFields_Replace() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_j2seUtil := J2SEUtil.getInstance_0()
        this.f_REPLACERS_ := "Replacers: "
        this.f_ALL := "all"
        this.f_FOUND_KEY := "found key total: "
    }
    jinit_Replace_2_String_String(l_key, l_value) {
        this.jinit_JObject_0()
        this.initFields_Replace()
        this.f_hashMap := StdUtil.getInstance_0().createHashMap_0()
        this.f_hashMap.put_2([l_key], [l_value])
        return this
    }
    jinit_Replace_2_StringA_StringA(l_keys, l_values) {
        this.jinit_JObject_0()
        this.initFields_Replace()
        this.f_hashMap := StdUtil.getInstance_0().createHashMap_0()
        this.f_hashMap.put_2(l_keys, l_values)
        return this
    }
    jinit_Replace_1(l_hashMap) {
        this.jinit_JObject_0()
        this.initFields_Replace()
        this.f_hashMap := l_hashMap
        return this
    }
    all_1(l_replace) {
        return this.upTo_2(l_replace, JInteger.f_MIN_VALUE)
    }
    upTo_2(l_replace, l_total) {
        l_newStringBuffer := StringMaker().jinit_StringMaker_0()
        l_totalNumberOfReplaces := 0
        l_keys := JNull
        l_values := JNull
        l_keyArray := this.f_j2seUtil.getHashMapAsArray_1(this.f_hashMap)
        l_size := l_keyArray.Length
        l_index2 := 0
        jforN70844 := true
        while ((jforN70844 ? (jforN70844 := false, true) : (l_index2++, true)) && ((l_index2 < l_size))) {
            l_keys := l_keyArray[l_index2 + 1]
            l_values := this.f_hashMap.get_1(l_keys)
            l_foundTotal := 0
            l_index := 0
            l_nextKey := JNull
            l_end := 0
            l_nextSecondKey := JNull
            l_begin2 := 0
            while ((l_index < l_replace.length_0())) {
                l_begin := l_replace.indexOf_2(l_keys[1], l_index)
                if ((l_begin != JR.i32(-(1)))) {
                    l_foundTotal++
                    if ((Mod(l_foundTotal, 100) == 0)) {
                        System.f_out.println_1((this.f_FOUND_KEY . JR.str(l_foundTotal)))
                    }
                    l_nextKey := l_keys[1]
                    l_end := JR.i32(l_begin + l_nextKey.length_0())
                    l_newStringBuffer.delete_2(0, l_newStringBuffer.length_0())
                    l_newStringBuffer.append_1(l_replace.substring_2(0, l_begin))
                    l_newStringBuffer.append_1(l_values[1])
                    l_index := l_newStringBuffer.length_0()
                    l_newStringBuffer.append_1(l_replace.substring_2(l_end, l_replace.length_0()))
                    l_replace := l_newStringBuffer.toString_0()
                    if ((l_keys.Length > 1)) {
                        l_nextSecondKey := l_keys[2]
                        l_begin2 := l_replace.indexOf_2(l_nextSecondKey, l_index)
                        if ((l_begin2 != JR.i32(-(1)))) {
                            l_end2 := JR.i32(l_begin2 + l_nextSecondKey.length_0())
                            l_newStringBuffer.delete_2(0, l_newStringBuffer.length_0())
                            l_newStringBuffer.append_1(l_replace.substring_2(0, l_begin2))
                            l_newStringBuffer.append_1(l_values[2])
                            l_index := l_newStringBuffer.length_0()
                            l_newStringBuffer.append_1(l_replace.substring_2(l_end2, l_replace.length_0()))
                            l_replace := l_newStringBuffer.toString_0()
                        }
                    }
                    l_totalNumberOfReplaces++
                    if (((l_total != JInteger.f_MIN_VALUE) && (l_totalNumberOfReplaces >= l_total))) {
                        break
                    }
                } else {
                    break
                }
            }
        }
        if ((l_totalNumberOfReplaces > 0)) {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_REPLACE)) {
                this.f_logUtil.putF_3(("Total Number Of Replaces: " . JR.str(l_totalNumberOfReplaces)), this, this.f_ALL)
            }
        }
        return l_replace
    }
    line_1(l_replace) {
        l_newStringBuffer := StringMaker().jinit_StringMaker_0()
        l_totalNumberOfReplaces := 0
        l_key := JNull
        l_value := JNull
        l_keyArray := this.f_j2seUtil.getHashMapAsArray_1(this.f_hashMap)
        l_size := l_keyArray.Length
        l_index2 := 0
        jforN72853 := true
        while ((jforN72853 ? (jforN72853 := false, true) : (l_index2++, true)) && ((l_index2 < l_size))) {
            l_key := l_keyArray[l_index2 + 1]
            l_value := this.f_hashMap.get_1(l_key)
            l_index := 0
            while ((l_index < l_replace.length_0())) {
                l_newStringBuffer.delete_2(0, l_newStringBuffer.length_0())
                l_begin := l_replace.indexOf_2(l_key, l_index)
                if ((l_begin != JR.i32(-(1)))) {
                    System.f_out.println_1(this.f_FOUND_KEY)
                    l_end := JR.i32(l_replace.indexOf_2(10, JR.i32(l_begin + l_key.length_0())) + 1)
                    if ((l_end >= 0)) {
                        l_newStringBuffer.append_1(l_replace.substring_2(0, l_begin))
                        l_index := l_newStringBuffer.length_0()
                        l_newStringBuffer.append_1(l_replace.substring_2(l_end, l_replace.length_0()))
                        l_replace := l_newStringBuffer.toString_0()
                        l_totalNumberOfReplaces++
                    }
                } else {
                    break
                }
            }
        }
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_REPLACE)) {
            this.f_logUtil.putF_3(("Total Number Of Replaces: " . JR.str(l_totalNumberOfReplaces)), this, this.f_ALL)
        }
        return l_replace
    }
    static main_1(l_args) {
        try {
            l_stringUtil := StringUtil.getInstance_0()
            l_appUrlGlobals := AppUrlGlobals().jinit_AppUrlGlobals_0()
            l_appUrlGlobals.setWebappPath_1("G:/mnt/bc/mydev/work/allbinary_src/ToolsJavaLibrary/tools")
            URLGLOBALS.init_1(l_appUrlGlobals)
            l_testString := "`"super gun`" big tank `"goodgunriflegun"
            l_replace := Replace().jinit_Replace_2("gun", "abcdefghijklmnopqrstuxwxyzabcdefghijklmnopqrstuxwxyz")
            System.f_out.println_1(("Old String: " . l_testString))
            l_testString := l_replace.all_1(l_testString)
            System.f_out.println_1(("New String: " . l_testString))
            l_replaceCat := Replace().jinit_Replace_2("abcdefghijklmnopqrstuxwxyzabcdefghijklmnopqrstuxwxyz", l_stringUtil.f_EMPTY_STRING)
            l_testString := l_replaceCat.all_1(l_testString)
            System.f_out.println_1(("New String: " . l_testString))
        } catch Any as jcaughtN73811e {
            jcaughtN73811 := JR.caught(jcaughtN73811e)
            if (JR.instanceOf(jcaughtN73811, "Exception")) {
                l_e := jcaughtN73811
            } else {
                throw jcaughtN73811
            }
        }
    }
    jinit_Replace_2(a1, a2) {
        if (JR.isStr(a1) && JR.isStr(a2))
            return this.jinit_Replace_2_String_String(a1, a2)
        if (JR.isArr(a1) && JR.isArr(a2))
            return this.jinit_Replace_2_StringA_StringA(a1, a2)
        return this.jinit_Replace_2_String_String(a1, a2)
    }
}


