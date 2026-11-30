; Generated Code Do Not Modify
; package org.allbinary.logic.io.file.path

class AbPathUtilOld extends JObject {
    f_logUtil := JNull
    f_abPathData := JNull
    f_filePathData := JNull
    static f_instance := JNull
    static f_MIN := 4

    static __New() {
        if (this.Prototype.__Class != "AbPathUtilOld")
            return
        AbPathUtilOld.f_instance := AbPathUtilOld().jinit_AbPathUtilOld_0()
    }

    initFields_AbPathUtilOld() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_abPathData := AbPathData.getInstance_0()
        this.f_filePathData := FilePathData.getInstance_0()
    }
    static getInstance_0() {
        return AbPathUtilOld.f_instance
    }
    jinit_AbPathUtilOld_0() {
        this.jinit_JObject_0()
        this.initFields_AbPathUtilOld()
        return this
    }
    getExtension_1_AbFilePath(l_abFilePath) {
        return this.getExtension_1(l_abFilePath.toString_0())
    }
    getExtension_1_AbPath(l_abPath) {
        return this.getExtension_1(l_abPath.toString_0())
    }
    getExtension_1_String(l_filePath) {
        if ((l_filePath.length_0() < AbPathUtilOld.f_MIN)) {
            throw JR.throwable(Exception().jinit_Exception_1("Could not be a file path since its less that 4 characters"))
        }
        l_beginIndex := JR.i32(l_filePath.length_0() - AbPathUtilOld.f_MIN)
        l_extension := l_filePath.substring_1(JR.i32(l_beginIndex + 1))
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(("FileExtension: " . l_extension), this, "getExtension()")
        }
        return l_extension
    }
    getWithoutExtension_1_AbFilePath(l_abFilePath) {
        return this.getWithoutExtension_1(l_abFilePath.toString_0())
    }
    getWithoutExtension_1_AbPath(l_abPath) {
        return this.getWithoutExtension_1(l_abPath.toString_0())
    }
    getWithoutExtension_1_String(l_filePath) {
        if ((l_filePath.length_0() < AbPathUtilOld.f_MIN)) {
            throw JR.throwable(Exception().jinit_Exception_1("Could not be a file path since its less that 4 characters"))
        }
        l_endIndex := JR.i32(l_filePath.length_0() - AbPathUtilOld.f_MIN)
        l_pathWithoutExtension := l_filePath.substring_2(0, l_endIndex)
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(("FileWithoutExtension: " . l_pathWithoutExtension), this, "getWithoutExtension()")
        }
        return l_pathWithoutExtension
    }
    isValid_1(l_path) {
        if (this.isValidStart_1(l_path)) {
            if (this.isValidEnd_1(l_path)) {
                return true
            }
        }
        return false
    }
    isValidStart_1(l_path) {
        if ((l_path.charAt_1(0) == this.f_abPathData.f_SEPARATORCHAR)) {
            return true
        } else {
            return false
        }
    }
    isValidEnd_1(l_path) {
        if (StringValidationUtil.getInstance_0().isEmpty_1(l_path)) {
            return false
        }
        if ((l_path.charAt_1(JR.i32(l_path.length_0() - 1)) == this.f_abPathData.f_SEPARATORCHAR)) {
            return true
        } else {
            return false
        }
    }
    adjustStart_1(l_path) {
        if ((!this.isValidStart_1(l_path))) {
            l_path := (this.f_abPathData.f_SEPARATOR . l_path)
        }
        return l_path
    }
    adjustEnd_1(l_path) {
        if ((!this.isValidEnd_1(l_path))) {
            l_path := (l_path . this.f_abPathData.f_SEPARATOR)
        }
        return l_path
    }
    adjust_1(l_path) {
        if (StringValidationUtil.getInstance_0().isEmpty_1(l_path)) {
            return this.f_abPathData.f_SEPARATOR
        }
        if ((l_path.indexOf_1("\") >= 0)) {
            l_path := l_path.replace_2(92, this.f_abPathData.f_SEPARATORCHAR)
        }
        return l_path
    }
    getNameFromPath_1(l_categoryPath) {
        l_endIndex := l_categoryPath.lastIndexOf_1(this.f_abPathData.f_SEPARATOR)
        if ((l_endIndex < 0)) {
            l_endIndex := l_categoryPath.lastIndexOf_1(JR.charString(this.f_filePathData.f_SEPARATORCHAR))
        }
        if ((l_endIndex < 0)) {
            return l_categoryPath
        }
        if ((l_categoryPath.length_0() == JR.i32(l_endIndex + 1))) {
            l_categoryName := l_categoryPath.substring_2(0, l_endIndex)
            return this.getNameFromPath_1(l_categoryName)
        } else {
            l_categoryName := l_categoryPath.substring_1(JR.i32(l_endIndex + 1))
            return l_categoryName
        }
    }
    removeNameFromPath_1(l_categoryPath) {
        l_endIndex := l_categoryPath.lastIndexOf_1(this.f_abPathData.f_SEPARATOR)
        if ((l_endIndex < 0)) {
            l_endIndex := l_categoryPath.lastIndexOf_1(JR.charString(this.f_filePathData.f_SEPARATORCHAR))
        }
        if ((l_endIndex < 0)) {
            return AbPath.createAbPath_0()
        }
        if ((l_categoryPath.length_0() == JR.i32(l_endIndex + 1))) {
            return this.removeNameFromPath_1(l_categoryPath.substring_2(0, JR.i32(l_endIndex - 1)))
        } else {
            l_categoryName := l_categoryPath.substring_2(0, l_endIndex)
            return AbPath().jinit_AbPath_2(l_categoryName, StringUtil.getInstance_0().f_EMPTY_STRING)
        }
    }
    getExtension_1(a1) {
        if (JR.isStr(a1))
            return this.getExtension_1_String(a1)
        if (JR.isA(a1, "AbFilePath"))
            return this.getExtension_1_AbFilePath(a1)
        if (JR.isA(a1, "AbPath"))
            return this.getExtension_1_AbPath(a1)
        return this.getExtension_1_String(a1)
    }
    getWithoutExtension_1(a1) {
        if (JR.isStr(a1))
            return this.getWithoutExtension_1_String(a1)
        if (JR.isA(a1, "AbFilePath"))
            return this.getWithoutExtension_1_AbFilePath(a1)
        if (JR.isA(a1, "AbPath"))
            return this.getWithoutExtension_1_AbPath(a1)
        return this.getWithoutExtension_1_String(a1)
    }
}


