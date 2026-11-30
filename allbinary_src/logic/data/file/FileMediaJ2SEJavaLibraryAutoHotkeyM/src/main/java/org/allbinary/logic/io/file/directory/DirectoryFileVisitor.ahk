; Generated Code Do Not Modify
; package org.allbinary.logic.io.file.directory

class DirectoryFileVisitor extends JObject {
    static jinterfaces := " VisitorInterface FileFilter "

    initFields_DirectoryFileVisitor() {
    }
    jinit_DirectoryFileVisitor_0() {
        this.jinit_JObject_0()
        this.initFields_DirectoryFileVisitor()
        return this
    }
    accept_1(l_arg0) {
        return (this.visit_1(l_arg0)).booleanValue_0()
    }
    visit_1(l_anyType) {
        l_file := l_anyType
        l_index := 1
        l_aFile := l_file.getParentFile_0()
        while ((((l_aFile := l_aFile.getParentFile_0())) != JNull)) {
            l_index++
        }
        if ((l_file.isDirectory_0() && (l_index < 5))) {
            return true
        }
        return false
    }
}


