; Generated Code Do Not Modify
; package org.allbinary.logic.io.file.directory

class DirectoryOrIncludeFileExtensionBooleanFileVisitor extends IncludeFileExtensionsBooleanFileVisitor {
    f_includesString := JNull

    initFields_DirectoryOrIncludeFileExtensionBooleanFileVisitor() {
    }
    jinit_DirectoryOrIncludeFileExtensionBooleanFileVisitor_1(l_filterStringBasicArrayList) {
        this.jinit_IncludeFileExtensionsBooleanFileVisitor_1(l_filterStringBasicArrayList)
        this.initFields_DirectoryOrIncludeFileExtensionBooleanFileVisitor()
        this.f_includesString := JNull
        return this
    }
    jinit_DirectoryOrIncludeFileExtensionBooleanFileVisitor_2(l_filterStringBasicArrayList, l_includesString) {
        this.jinit_IncludeFileExtensionsBooleanFileVisitor_1(l_filterStringBasicArrayList)
        this.initFields_DirectoryOrIncludeFileExtensionBooleanFileVisitor()
        this.f_includesString := l_includesString
        return this
    }
    visit_1_AbFile(l_file) {
        if (l_file.isDirectory_0()) {
            return true
        }
        if (((this.f_includesString == JNull) || (l_file.getAbsolutePath_0().indexOf_1(this.f_includesString) >= 0))) {
            return super.visit_1_AbFile(l_file)
        } else {
            return false
        }
    }
    visit_1_Any(a1) {
        return JR.superCall(IncludeFileExtensionsBooleanFileVisitor, this, "visit_1_Any", "visit_1", a1)
    }
    visit_1(a1) {
        if (JR.isA(a1, "AbFile"))
            return this.visit_1_AbFile(a1)
        return this.visit_1_Any(a1)
    }
}


