; Generated Code Do Not Modify
; package org.allbinary.logic.system.security.crypt

class DatabaseEncoder extends JObject {

    initFields_DatabaseEncoder() {
    }
    jinit_DatabaseEncoder_0() {
        this.jinit_JObject_0()
        this.initFields_DatabaseEncoder()
        return this
    }
    static encode_1(l_value) {
        try {
            l_array := l_value
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_index := 0
            jforN67947 := true
            while ((jforN67947 ? (jforN67947 := false, true) : (l_index++, true)) && ((l_index < l_array.Length))) {
                l_stringBuffer.append_1(l_array[l_index + 1].toString_0())
                if ((l_index < JR.i32(l_array.Length - 1))) {
                    l_stringBuffer.append_1(CommonSeps.getInstance_0().f_SPACE)
                }
            }
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN67857e {
            jcaughtN67857 := JR.caught(jcaughtN67857e)
            if (JR.instanceOf(jcaughtN67857, "Exception")) {
                l_e := jcaughtN67857
            l_commonStrings := CommonStrings.getInstance_0()
            PreLogUtil.putOE_4(l_commonStrings.f_EXCEPTION, "DatabaseEncoder", "decode", l_e)
            return StringUtil.getInstance_0().f_EMPTY_STRING
            } else {
                throw jcaughtN67857
            }
        }
    }
    static decode_1(l_value) {
        try {
            l_tokenizer := Tokenizer().jinit_Tokenizer_1(CommonSeps.getInstance_0().f_SPACE)
            l_vector := l_tokenizer.getTokensFromString_2(l_value, BasicArrayListD().jinit_BasicArrayListD_0())
            l_size := l_vector.size_0()
            l_decode := JR.newArray(l_size, 0)
            l_byteOfData := JNull
            l_index := 0
            jforN68731 := true
            while ((jforN68731 ? (jforN68731 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_byteOfData := l_vector.f_objectArray[l_index + 1]
                l_decode[l_index + 1] := Byte.parseByte_1(l_byteOfData)
            }
            return l_decode
        } catch Any as jcaughtN68442e {
            jcaughtN68442 := JR.caught(jcaughtN68442e)
            if (JR.instanceOf(jcaughtN68442, "Exception")) {
                l_e := jcaughtN68442
            l_commonStrings := CommonStrings.getInstance_0()
            PreLogUtil.putSE_4(l_commonStrings.f_EXCEPTION, "DatabaseEncoder", "decode", l_e)
            return NullUtil.getInstance_0().f_NULL_BYTE_ARRAY
            } else {
                throw jcaughtN68442
            }
        }
    }
}


