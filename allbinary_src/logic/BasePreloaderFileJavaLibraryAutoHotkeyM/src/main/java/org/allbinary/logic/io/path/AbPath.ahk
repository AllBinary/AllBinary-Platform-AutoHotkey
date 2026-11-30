; Generated Code Do Not Modify
; package org.allbinary.logic.io.path

class AbPath extends JObject {
    f_commonSeps := JNull
    f_abPathData := JNull
    f_abPathUtil := JNull
    f_EMPTY_STRING := JNull
    f_schema := JNull
    f_path := JNull
    f_nameP := JNull
    f_hasSchemaP := false
    f_numberOfSeps := 0
    static f_NETWORK_SEP := ":/"

    initFields_AbPath() {
        this.f_commonSeps := CommonSeps.getInstance_0()
        this.f_abPathData := AbPathData.getInstance_0()
        this.f_abPathUtil := PathUtil.getInstance_0()
        this.f_EMPTY_STRING := StringUtil.getInstance_0().f_EMPTY_STRING
        this.f_schema := this.f_EMPTY_STRING
        this.f_path := this.f_EMPTY_STRING
        this.f_nameP := this.f_EMPTY_STRING
        this.f_hasSchemaP := false
        this.f_numberOfSeps := 0
    }
    static createAbPath_0() {
        try {
            l_EMPTY_STRING := StringUtil.getInstance_0().f_EMPTY_STRING
            return AbPath().jinit_AbPath_2(l_EMPTY_STRING, l_EMPTY_STRING)
        } catch Any as jcaughtN67005e {
            jcaughtN67005 := JR.caught(jcaughtN67005e)
            if (JR.instanceOf(jcaughtN67005, "Exception")) {
                l_ex := jcaughtN67005
            throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
            } else {
                throw jcaughtN67005
            }
        }
    }
    jinit_AbPath_2(l_aPath, l_name) {
        this.jinit_JObject_0()
        this.initFields_AbPath()
        l_stringValidationUtil := StringValidationUtil.getInstance_0()
        if ((!l_stringValidationUtil.isEmpty_1(l_aPath))) {
            this.f_schema := this.getSchema_1(l_aPath)
            this.f_nameP := l_name
            this.f_path := this.f_abPathUtil.adjustEnd_1(this.f_abPathUtil.adjust_1(this.getPathFromPath_1(l_aPath)))
        } else {
            this.init_0()
            if ((!l_stringValidationUtil.isEmpty_1(l_name))) {
                this.f_nameP := l_name
            }
        }
        return this
    }
    init_0() {
        this.f_schema := this.f_EMPTY_STRING
        this.setPath_1(this.f_abPathData.f_SEPARATOR)
        this.f_nameP := this.f_EMPTY_STRING
    }
    getSchema_1(l_aPath) {
        l_beginIndex := l_aPath.indexOf_1(this.f_commonSeps.f_COLON)
        if ((l_beginIndex >= 0)) {
            this.f_hasSchemaP := true
            return l_aPath.substring_2(0, l_beginIndex)
        }
        this.f_hasSchemaP := false
        return this.f_EMPTY_STRING
    }
    hasSchema_0() {
        return this.f_hasSchemaP
    }
    getPathFromPath_1(l_aPath) {
        l_filePathData := FilePathData.getInstance_0()
        l_tempPath := l_aPath
        if ((!this.hasSchema_0())) {
            l_tempPath := this.f_abPathUtil.adjustStart_1(l_tempPath)
        } else {
            l_beginIndex := l_tempPath.indexOf_1(this.f_commonSeps.f_COLON)
            if ((l_beginIndex >= 0)) {
                l_beginIndex++
                while (((l_tempPath.charAt_1(l_beginIndex) == this.f_abPathData.f_SEPARATORCHAR) || (l_tempPath.charAt_1(l_beginIndex) == l_filePathData.f_SEPARATORCHAR))) {
                    l_beginIndex++
                    this.f_numberOfSeps++
                    if ((this.f_numberOfSeps > 2)) {
                        throw JR.throwable(Exception().jinit_Exception_1("Should Not Have More Than Two Seps"))
                    }
                }
                l_tempPath := l_tempPath.substring_2(l_beginIndex, l_tempPath.length_0())
            }
        }
        return l_tempPath
    }
    setName_1(l_name) {
        this.f_nameP := l_name
    }
    getName_0() {
        return this.f_nameP
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        if (this.hasSchema_0()) {
            l_stringBuffer.append_1(this.f_schema)
            l_stringBuffer.append_1(AbPath.f_NETWORK_SEP)
        }
        l_stringBuffer.append_1(this.getPath_0())
        l_stringBuffer.append_1(this.f_nameP)
        return l_stringBuffer.toString_0()
    }
    toFileSystemString_0() {
        if (this.hasSchema_0()) {
            l_filePathData := FilePathData.getInstance_0()
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1(this.f_schema)
            l_stringBuffer.append_1(this.f_commonSeps.f_COLON)
            l_stringBuffer.append_1(l_filePathData.f_PATH_START)
            l_stringBuffer.append_1(FilePathUtil.adjust_1(this.getPath_0()))
            l_stringBuffer.append_1(this.f_nameP)
            return l_stringBuffer.toString_0()
        } else {
            return (FilePathUtil.adjust_1(this.getPath_0()) . this.f_nameP)
        }
    }
    getPath_0() {
        return this.f_path
    }
    setPath_1(l_path) {
        this.f_path := l_path
    }
}


