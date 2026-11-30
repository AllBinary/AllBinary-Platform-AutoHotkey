; Generated Code Do Not Modify
; package org.allbinary.globals

class PATH_GLOBALS extends JObject {
    f_DATA_PATH := JNull
    f_INIT_PATH := JNull
    f_VIEWS_PATH := JNull
    f_LOG_PATH := JNull
    f_BACKUP_PATH := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "PATH_GLOBALS")
            return
        PATH_GLOBALS.f_instance := PATH_GLOBALS().jinit_PATH_GLOBALS_0()
    }

    initFields_PATH_GLOBALS() {
    }
    static getInstance_0() {
        return PATH_GLOBALS.f_instance
    }
    jinit_PATH_GLOBALS_0() {
        this.jinit_JObject_0()
        this.initFields_PATH_GLOBALS()
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_abPathData := AbPathData.getInstance_0()
        l_stringBuffer.append_1("data")
        l_stringBuffer.append_1(l_abPathData.f_SEPARATOR)
        this.f_DATA_PATH := l_stringBuffer.toString_0()
        l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
        l_stringBuffer.append_1(this.f_DATA_PATH)
        l_stringBuffer.append_1(CommonStrings.getInstance_0().f_INIT)
        l_stringBuffer.append_1(l_abPathData.f_SEPARATOR)
        this.f_INIT_PATH := l_stringBuffer.toString_0()
        l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
        l_stringBuffer.append_1(this.f_DATA_PATH)
        l_stringBuffer.append_1("log")
        l_stringBuffer.append_1(l_abPathData.f_SEPARATOR)
        this.f_LOG_PATH := l_stringBuffer.toString_0()
        l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
        l_stringBuffer.append_1(this.f_DATA_PATH)
        l_stringBuffer.append_1("backup")
        l_stringBuffer.append_1(l_abPathData.f_SEPARATOR)
        this.f_BACKUP_PATH := l_stringBuffer.toString_0()
        l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
        l_stringBuffer.append_1(this.f_INIT_PATH)
        l_stringBuffer.append_1("views")
        l_stringBuffer.append_1(l_abPathData.f_SEPARATOR)
        this.f_VIEWS_PATH := l_stringBuffer.toString_0()
        return this
    }
}


