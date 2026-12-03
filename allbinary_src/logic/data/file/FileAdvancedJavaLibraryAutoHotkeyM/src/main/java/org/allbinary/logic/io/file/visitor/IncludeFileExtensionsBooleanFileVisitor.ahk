; Generated Code Do Not Modify
; package org.allbinary.logic.io.file.visitor

class IncludeFileExtensionsBooleanFileVisitor extends BooleanFileVisitor {

    initFields_IncludeFileExtensionsBooleanFileVisitor() {
    }
    jinit_IncludeFileExtensionsBooleanFileVisitor_1(l_filterStringBasicArrayList) {
        this.jinit_BooleanFileVisitor_1(l_filterStringBasicArrayList)
        this.initFields_IncludeFileExtensionsBooleanFileVisitor()
        return this
    }
    visit_1_AbFile(l_file) {
        if ((this.getFilterStringBasicArrayList_0().size_0() == 0)) {
            return false
        }
        return super.visit_1_AbFile(l_file)
    }
    visit_2(l_file, l_fileNameString) {
        l_fileNameAndExtension := l_file.getPath_0()
        if ((l_fileNameAndExtension.length_0() > l_fileNameString.length_0())) {
            l_startIndex := JR.i32(l_fileNameAndExtension.length_0() - l_fileNameString.length_0())
            l_fileName := l_fileNameAndExtension.substring_1(l_startIndex)
            if ((l_fileName.compareTo_1(l_fileNameString) == 0)) {
                return true
            }
        }
        return false
    }
    visit_1_Any(a1) {
        return JR.superCall(BooleanFileVisitor, this, "visit_1_Any", "visit_1", a1)
    }
    visit_1(a1) {
        if (JR.isA(a1, "AbFile"))
            return this.visit_1_AbFile(a1)
        return this.visit_1_Any(a1)
    }
}


