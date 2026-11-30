; Generated Code Do Not Modify
; package org.allbinary.logic.io.file.filter

class VisitorFileFilter extends JObject {
    static jinterfaces := " FileFilter "
    f_booleanVisitorInterface := JNull

    initFields_VisitorFileFilter() {
    }
    jinit_VisitorFileFilter_1(l_booleanVisitorInterface) {
        this.jinit_JObject_0()
        this.initFields_VisitorFileFilter()
        this.f_booleanVisitorInterface := l_booleanVisitorInterface
        return this
    }
    accept_1_File(l_file) {
        l_abFile := FileWrapperUtil.wrapFile_1(l_file)
        l_isFileAcceptable := (this.f_booleanVisitorInterface.visit_1(l_abFile)).booleanValue_0()
        return (l_isFileAcceptable || l_file.isDirectory_0())
    }
    accept_1_AbFile(l_file) {
        l_isFileAcceptable := (this.f_booleanVisitorInterface.visit_1(l_file)).booleanValue_0()
        return (l_isFileAcceptable || l_file.isDirectory_0())
    }
    accept_1(a1) {
        if (JR.isA(a1, "JFile"))
            return this.accept_1_File(a1)
        if (JR.isA(a1, "AbFile"))
            return this.accept_1_AbFile(a1)
        return this.accept_1_File(a1)
    }
}


