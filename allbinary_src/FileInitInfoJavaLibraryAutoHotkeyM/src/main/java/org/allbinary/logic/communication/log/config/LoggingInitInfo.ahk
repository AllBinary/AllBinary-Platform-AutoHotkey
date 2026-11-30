; Generated Code Do Not Modify
; package org.allbinary.logic.communication.log.config

class LoggingInitInfo extends JObject {
    static f_INITFILENAME := "logConfig.xml"
    static f_PACKAGE := JNull
    static f_logConfigInfoList := JNull
    static f_hasRead := false

    static __New() {
        if (this.Prototype.__Class != "LoggingInitInfo")
            return
        LoggingInitInfo.f_PACKAGE := PATH_GLOBALS.getInstance_0().f_INIT_PATH
    }

    initFields_LoggingInitInfo() {
    }
    jinit_LoggingInitInfo_0() {
        this.jinit_JObject_0()
        this.initFields_LoggingInitInfo()
        return this
    }
    static getDoc_0() {
        l_path := (URLGLOBALS.getWebappPath_0() . LoggingInitInfo.f_PACKAGE)
        l_FILEABPATH := AbPath().jinit_AbPath_2(l_path, LoggingInitInfo.f_INITFILENAME)
        l_file := AbFile.createAbFileFromAbPath_1(l_FILEABPATH)
        l_document := DomDocumentHelper.create_1(AbFileLocalInputStream().jinit_AbFileLocalInputStream_1(l_file))
        return l_document
    }
    static write_0() {
        try {
            LoggingInitInfo.f_hasRead := false
        } catch Any as jcaughtN71325e {
            jcaughtN71325 := JR.caught(jcaughtN71325e)
            if (JR.instanceOf(jcaughtN71325, "Exception")) {
                l_e := jcaughtN71325
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN71325
            }
        }
    }
    static read_0() {
        try {
            l_document := LoggingInitInfo.getDoc_0()
            l_logConfigsNodeList := l_document.getElementsByTagName_1(LogConfigsData.getInstance_0().f_NAME)
            l_logConfigsNode := l_logConfigsNodeList.item_1(0)
            l_logConfigNodeVector := DomSearchHelper.getAllNodes_2(LogConfigData.getInstance_0().f_NAME, l_logConfigsNode.getChildNodes_0())
            LoggingInitInfo.f_logConfigInfoList := BasicArrayListD().jinit_BasicArrayListD_0()
            l_size := l_logConfigNodeVector.size_0()
            l_i := 0
            jforN71825 := true
            while ((jforN71825 ? (jforN71825 := false, true) : (l_i++, true)) && ((l_i < l_size))) {
                l_node := l_logConfigNodeVector.get_1(l_i)
                l_logConfigInfo := LogConfig().jinit_LogConfig_1(l_node)
                LoggingInitInfo.f_logConfigInfoList.add_1(l_logConfigInfo)
            }
        } catch Any as jcaughtN71457e {
            jcaughtN71457 := JR.caught(jcaughtN71457e)
            if (JR.instanceOf(jcaughtN71457, "Exception")) {
                l_e := jcaughtN71457
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN71457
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
        } catch Any as jcaughtN72419e {
            jcaughtN72419 := JR.caught(jcaughtN72419e)
            if (JR.instanceOf(jcaughtN72419, "Exception")) {
                l_e := jcaughtN72419
            return false
            } else {
                throw jcaughtN72419
            }
        }
    }
    static set_1(l_logConfigInfoVector) {
        LoggingInitInfo.f_logConfigInfoList := l_logConfigInfoVector
    }
    static get_0() {
        LoggingInitInfo.updateIfNeeded_0()
        return LoggingInitInfo.f_logConfigInfoList
    }
    static getTypeNameList_0() {
        LoggingInitInfo.updateIfNeeded_0()
        l_allLogTypeVector := BasicArrayListD().jinit_BasicArrayListD_0()
        l_size := LoggingInitInfo.f_logConfigInfoList.size_0()
        l_index := 0
        jforN72790 := true
        while ((jforN72790 ? (jforN72790 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_logConfigInfo := LoggingInitInfo.f_logConfigInfoList.f_objectArray[l_index + 1]
            l_logTypeVector := l_logConfigInfo.getTypeVector_0()
            if (l_logConfigInfo.isEnabled_0()) {
                l_allLogTypeVector.addAllList_1(l_logTypeVector)
            }
        }
        return l_allLogTypeVector
    }
    static getTypeList_0() {
        LoggingInitInfo.updateIfNeeded_0()
        l_allLogTypeVector := BasicArrayListD().jinit_BasicArrayListD_0()
        l_size := LoggingInitInfo.f_logConfigInfoList.size_0()
        l_index := 0
        jforN73225 := true
        while ((jforN73225 ? (jforN73225 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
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
            l_document := LoggingInitInfo.getDoc_0()
            return XmlDocumentHelper.toString_1(l_document)
        } catch Any as jcaughtN73613e {
            jcaughtN73613 := JR.caught(jcaughtN73613e)
            if (JR.instanceOf(jcaughtN73613, "Exception")) {
                l_e := jcaughtN73613
            return "Error"
            } else {
                throw jcaughtN73613
            }
        }
    }
}


