; Generated Code Do Not Modify
; package org.allbinary.logic.io.path

class AbPathData extends JObject {
    f_EXTENSION_SEP := JNull
    f_SEPARATORCHAR := 0
    f_SEPARATOR := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "AbPathData")
            return
        AbPathData.f_instance := AbPathData().jinit_AbPathData_0()
    }

    initFields_AbPathData() {
        this.f_EXTENSION_SEP := CommonSeps.getInstance_0().f_PERIOD
        this.f_SEPARATORCHAR := 47
        this.f_SEPARATOR := CommonSeps.getInstance_0().f_FORWARD_SLASH
    }
    static getInstance_0() {
        return AbPathData.f_instance
    }
    jinit_AbPathData_0() {
        this.jinit_JObject_0()
        this.initFields_AbPathData()
        return this
    }
    getExtensionIndex_1(l_filePath) {
        l_indexOfFileExtensionDelmiter := l_filePath.lastIndexOf_1(this.f_EXTENSION_SEP)
        l_indexOfLatDelimiter := l_filePath.lastIndexOf_1(JR.charString(this.f_SEPARATORCHAR))
        if ((l_indexOfFileExtensionDelmiter < 0)) {
            return JR.i32(-(1))
        }
        if ((l_indexOfFileExtensionDelmiter < l_indexOfLatDelimiter)) {
            return JR.i32(-(1))
        }
        return l_indexOfFileExtensionDelmiter
    }
    getExtensionWithDot_1(l_filePath) {
        l_indexOfFileExtensionDelmiter := this.getExtensionIndex_1(l_filePath)
        l_extension := StringUtil.getInstance_0().f_EMPTY_STRING
        if ((l_indexOfFileExtensionDelmiter >= 0)) {
            l_extension := l_filePath.substring_1(l_indexOfFileExtensionDelmiter)
        }
        return l_extension
    }
    getExtension_1(l_filePath) {
        l_indexOfFileExtensionDelmiter := this.getExtensionIndex_1(l_filePath)
        l_extension := StringUtil.getInstance_0().f_EMPTY_STRING
        if ((l_indexOfFileExtensionDelmiter >= 0)) {
            l_extension := l_filePath.substring_1(JR.i32(l_indexOfFileExtensionDelmiter + 1))
        }
        return l_extension
    }
    getNameFromPath_1(l_path) {
        l_endIndex := l_path.lastIndexOf_1(JR.charString(this.f_SEPARATORCHAR))
        if ((l_endIndex < 0)) {
            l_endIndex := l_path.lastIndexOf_1(FilePathData.getInstance_0().f_SEPARATORCHAR)
        }
        if ((l_endIndex < 0)) {
            return l_path
        }
        if ((l_path.length_0() == JR.i32(l_endIndex + 1))) {
            l_categoryName := l_path.substring_2(0, l_endIndex)
            return this.getNameFromPath_1(l_categoryName)
        } else {
            l_categoryName := l_path.substring_1(JR.i32(l_endIndex + 1))
            return l_categoryName
        }
    }
    removeNameFromPath_1(l_path) {
        l_endIndex := l_path.lastIndexOf_1(JR.charString(this.f_SEPARATORCHAR))
        if ((l_endIndex < 0)) {
            l_endIndex := l_path.lastIndexOf_1(FilePathData.getInstance_0().f_SEPARATORCHAR)
        }
        if ((l_endIndex < 0)) {
            return StringUtil.getInstance_0().f_EMPTY_STRING
        }
        if ((l_path.length_0() == JR.i32(l_endIndex + 1))) {
            return this.removeNameFromPath_1(l_path.substring_2(0, JR.i32(l_endIndex - 1)))
        } else {
            l_pathWithoutName := l_path.substring_2(0, l_endIndex)
            return l_pathWithoutName
        }
    }
}


