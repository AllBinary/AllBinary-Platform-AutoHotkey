; Generated Code Do Not Modify
; package org.allbinary.logic.communication.log.config

class LoggingInitInfo extends JObject {
    static f_logConfigInfoList := JNull
    static f_hasRead := false

    initFields_LoggingInitInfo() {
    }
    jinit_LoggingInitInfo_0() {
        this.jinit_JObject_0()
        this.initFields_LoggingInitInfo()
        return this
    }
    static write_0() {
        try {
            LoggingInitInfo.f_hasRead := false
        } catch Any as jcaughtN66837e {
            jcaughtN66837 := JR.caught(jcaughtN66837e)
            if (JR.instanceOf(jcaughtN66837, "Exception")) {
                l_e := jcaughtN66837
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN66837
            }
        }
    }
    static read_0() {
        try {
        } catch Any as jcaughtN66973e {
            jcaughtN66973 := JR.caught(jcaughtN66973e)
            if (JR.instanceOf(jcaughtN66973, "Exception")) {
                l_e := jcaughtN66973
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN66973
            }
        }
    }
    static setHasRead_1(l_value) {
        LoggingInitInfo.f_hasRead := l_value
    }
    static updateIfNeeded_0() {
        if ((!LoggingInitInfo.f_hasRead)) {
            LoggingInitInfo.read_0()
            LoggingInitInfo.f_hasRead := true
            if ((LoggingInitInfo.f_logConfigInfoList == JNull)) {
                throw JR.throwable(Exception().jinit_Exception_1("Read Failed"))
            }
        }
    }
    isValid_0() {
        try {
            return true
        } catch Any as jcaughtN67335e {
            jcaughtN67335 := JR.caught(jcaughtN67335e)
            if (JR.instanceOf(jcaughtN67335, "Exception")) {
                l_e := jcaughtN67335
            return false
            } else {
                throw jcaughtN67335
            }
        }
    }
    static set_1(l_logConfigInfoList) {
        LoggingInitInfo.f_logConfigInfoList := l_logConfigInfoList
    }
    static get_0() {
        LoggingInitInfo.updateIfNeeded_0()
        return LoggingInitInfo.f_logConfigInfoList
    }
    static getTypeList_0() {
        LoggingInitInfo.updateIfNeeded_0()
        l_allLogTypeVector := BasicArrayListD().jinit_BasicArrayListD_0()
        l_size := LoggingInitInfo.f_logConfigInfoList.size_0()
        l_index := 0
        jforN67713 := true
        while ((jforN67713 ? (jforN67713 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_logConfigInfo := LoggingInitInfo.f_logConfigInfoList.f_objectArray[l_index + 1]
            l_logTypeVector := l_logConfigInfo.getTypeVector_0()
            if (l_logConfigInfo.isEnabled_0()) {
                l_allLogTypeVector.addAllList_1(l_logTypeVector)
            }
        }
        return l_allLogTypeVector
    }
    getNumberOfLogConfigs_0() {
        return LoggingInitInfo.f_logConfigInfoList.size_0()
    }
    toString_0() {
        try {
            return JNull
        } catch Any as jcaughtN68105e {
            jcaughtN68105 := JR.caught(jcaughtN68105e)
            if (JR.instanceOf(jcaughtN68105, "Exception")) {
                l_e := jcaughtN68105
            return "Error"
            } else {
                throw jcaughtN68105
            }
        }
    }
}


