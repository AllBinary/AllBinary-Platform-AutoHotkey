; Generated Code Do Not Modify
; package org.allbinary.logic.io.path

class PathUtil extends JObject {
    f_abPathData := JNull
    f_filePathData := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "PathUtil")
            return
        PathUtil.f_instance := PathUtil().jinit_PathUtil_0()
    }

    initFields_PathUtil() {
        this.f_abPathData := AbPathData.getInstance_0()
        this.f_filePathData := FilePathData.getInstance_0()
    }
    static getInstance_0() {
        return PathUtil.f_instance
    }
    jinit_PathUtil_0() {
        this.jinit_JObject_0()
        this.initFields_PathUtil()
        return this
    }
    getExtensionWithAbFilePath_1(l_abFilePath) {
        return this.f_abPathData.getExtension_1(l_abFilePath.toString_0())
    }
    getExtensionWithAbPath_1(l_abPath) {
        return this.f_abPathData.getExtension_1(l_abPath.toString_0())
    }
    getWithoutExtensionWithAbFilePath_1(l_abFilePath) {
        return this.getWithoutExtension_1(l_abFilePath.toString_0())
    }
    getWithoutExtensionWithAbPath_1(l_abPath) {
        return this.getWithoutExtension_1(l_abPath.toString_0())
    }
    getWithoutExtension_1(l_filePath) {
        l_indexOfFileExtensionDelmiter := this.f_abPathData.getExtensionIndex_1(l_filePath)
        l_pathWithoutExtension := l_filePath
        if ((l_indexOfFileExtensionDelmiter >= 0)) {
            l_pathWithoutExtension := l_filePath.substring_2(0, l_indexOfFileExtensionDelmiter)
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
        if (((l_path.charAt_1(0) == this.f_abPathData.f_SEPARATORCHAR) || (l_path.charAt_1(0) == 46))) {
            return true
        } else {
            return false
        }
    }
    isValidEnd_1(l_path) {
        l_stringValidationUtil := StringValidationUtil.getInstance_0()
        if (l_stringValidationUtil.isEmpty_1(l_path)) {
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
        l_stringValidationUtil := StringValidationUtil.getInstance_0()
        if (l_stringValidationUtil.isEmpty_1(l_path)) {
            return this.f_abPathData.f_SEPARATOR
        }
        if ((l_path.indexOf_1("\") >= 0)) {
            l_path := l_path.replace_2(92, this.f_abPathData.f_SEPARATORCHAR)
        }
        return l_path
    }
    removeNameFromPath_1(l_path) {
        l_endIndex := l_path.lastIndexOf_1(this.f_abPathData.f_SEPARATOR)
        if ((l_endIndex < 0)) {
            l_endIndex := l_path.lastIndexOf_1(JR.charString(this.f_filePathData.f_SEPARATORCHAR))
        }
        if ((l_endIndex < 0)) {
            return AbPath.createAbPath_0()
        }
        if ((l_path.length_0() == JR.i32(l_endIndex + 1))) {
            return this.removeNameFromPath_1(l_path.substring_2(0, JR.i32(l_endIndex - 1)))
        } else {
            l_pathWithoutName := l_path.substring_2(0, l_endIndex)
            return AbPath().jinit_AbPath_2(l_pathWithoutName, StringUtil.getInstance_0().f_EMPTY_STRING)
        }
    }
}


