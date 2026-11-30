; Generated Code Do Not Modify
; package org.allbinary.logic.communication.log

class LogUtil extends JObject {
    f_MESSAGE := JNull
    f_isFirstException := false
    f_timeDelayHelper := JNull
    f_abeClientInformation := JNull
    f_stringBuffer := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "LogUtil")
            return
        LogUtil.f_instance := LogUtil().jinit_LogUtil_0()
    }

    initFields_LogUtil() {
        this.f_MESSAGE := "message"
        this.f_isFirstException := true
        this.f_timeDelayHelper := TimeDelayHelper().jinit_TimeDelayHelper_1(200000)
        this.f_stringBuffer := StringMaker().jinit_StringMaker_0()
    }
    static getInstance_0() {
        return LogUtil.f_instance
    }
    jinit_LogUtil_0() {
        this.jinit_JObject_0()
        this.initFields_LogUtil()
        return this
    }
    putL_1(l_log) {
        if ((l_log == JNull)) {
            return
        }
        l_specialMessage := l_log.getSpecialMessage_0()
        l_anyType := l_log.getObject_0()
        l_functionName := l_log.getFunctionName_0()
        l_exception := l_log.getThrowable_0()
        this.put_4(l_specialMessage, l_anyType, l_functionName, l_exception)
    }
    putF_3(l_specialMessage, l_anyType, l_functionName) {
    }
    putFS_3(l_specialMessage, l_className, l_functionName) {
    }
    put_4(l_specialMessage, l_anyType, l_functionName, l_exception) {
        if ((l_exception != JNull)) {
            if ((JR.getClass(l_exception).getName_0().compareTo_1(XmlRpcException.getName_0()) == 0)) {
                return
            }
            if ((JR.getClass(l_exception).getName_0().compareTo_1(IOException.getName_0()) == 0)) {
                return
            }
            if ((this.f_isFirstException || this.f_timeDelayHelper.isTimeTNT_0())) {
                l_className := CommonStrings.getInstance_0().f_EMPTY
                this.f_isFirstException := false
                if (((l_anyType != JNull) && (JR.getClass(l_anyType).getName_0() != JNull))) {
                    l_className := JString.newString_1(JR.getClass(l_anyType).getName_0())
                }
                l_message := LogFormatUtil.getInstance_0().get_4(l_className, l_functionName, l_specialMessage, l_exception)
                try {
                    System.f_out.println_1("Eeeek")
                    if ((this.f_abeClientInformation == JNull)) {
                        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
                    }
                    l_hashtable := this.f_abeClientInformation.toHashtable_0()
                    this.f_stringBuffer.delete_2(0, this.f_stringBuffer.length_0())
                    this.f_stringBuffer.append_1(l_message)
                    this.f_stringBuffer.append_1(CommonSeps.getInstance_0().f_SPACE)
                    this.f_stringBuffer.append_1(SpecialMessageUtil.getInstance_0().get_0())
                    l_hashtable.put_2(this.f_MESSAGE, this.f_stringBuffer.toString_0())
                    XmlRpcRemoteLogClient().jinit_XmlRpcRemoteLogClient_1(this.f_abeClientInformation).get_1(l_hashtable)
                } catch Any as jcaughtN70956e {
                    jcaughtN70956 := JR.caught(jcaughtN70956e)
                    if (true) {
                        l_e := jcaughtN70956
                    System.f_out.println_1("Exception")
                    l_e.printStackTrace_0()
                    } else {
                        throw jcaughtN70956
                    }
                }
            }
        }
    }
}


