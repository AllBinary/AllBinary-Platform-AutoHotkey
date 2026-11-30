; Generated Code Do Not Modify
; package org.allbinary.logic.communication.log

class LogData extends JObject {
    f_MAX := 0
    f_extension := JNull
    f_backupFileExt := JNull
    f_ALLBINARY := JNull
    f_NAME := JNull
    f_DESCRIPTION := JNull

    initFields_LogData() {
        this.f_MAX := 5000000
        this.f_extension := "log"
        this.f_backupFileExt := (((AbPathData.getInstance_0().f_EXTENSION_SEP . "bak") . AbPathData.getInstance_0().f_EXTENSION_SEP) . "txt")
        this.f_ALLBINARY := "allbinary"
        this.f_NAME := "LOG_NAME"
        this.f_DESCRIPTION := "LOG_DESCRIPTION"
    }

    jinit_LogData_0() {
        this.jinit_JObject_0()
        this.initFields_LogData()
        return this
    }
}


