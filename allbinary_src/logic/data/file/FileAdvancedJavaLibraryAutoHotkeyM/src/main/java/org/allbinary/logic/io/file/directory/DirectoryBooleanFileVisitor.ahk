; Generated Code Do Not Modify
; package org.allbinary.logic.io.file.directory

class DirectoryBooleanFileVisitor extends JObject {
    static jinterfaces := " VisitorInterface "

    initFields_DirectoryBooleanFileVisitor() {
    }
    jinit_DirectoryBooleanFileVisitor_0() {
        this.jinit_JObject_0()
        this.initFields_DirectoryBooleanFileVisitor()
        return this
    }
    visit_1_Any(l_anyType) {
        return this.visit_1(l_anyType)
    }
    visit_1_AbFile(l_file) {
        if (l_file.isDirectory_0()) {
            return true
        }
        return false
    }
    visit_1(a1) {
        if (JR.isA(a1, "AbFile"))
            return this.visit_1_AbFile(a1)
        return this.visit_1_Any(a1)
    }
}


