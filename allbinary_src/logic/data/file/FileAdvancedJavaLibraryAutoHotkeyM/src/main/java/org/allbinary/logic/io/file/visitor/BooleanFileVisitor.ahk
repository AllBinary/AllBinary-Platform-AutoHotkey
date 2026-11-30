; Generated Code Do Not Modify
; package org.allbinary.logic.io.file.visitor

class BooleanFileVisitor extends JObject {
    static jinterfaces := " VisitorInterface "
    f_commonStrings := JNull
    f_filterStringBasicArrayList := JNull

    initFields_BooleanFileVisitor() {
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_BooleanFileVisitor_1(l_filterStringBasicArrayList) {
        this.jinit_JObject_0()
        this.initFields_BooleanFileVisitor()
        this.setFilterStringBasicArrayList_1(l_filterStringBasicArrayList)
        PreLogUtil.put_3(("Filter BasicArrayList: " . this.getFilterStringBasicArrayList_0().toString_0()), this, this.f_commonStrings.f_CONSTRUCTOR)
        return this
    }
    visit_1_Any(l_anyType) {
        return this.visit_1(l_anyType)
    }
    visit_1_AbFile(l_file) {
        l_list := this.getFilterStringBasicArrayList_0()
        l_size := l_list.size_0()
        l_nextFileFilterString := JNull
        l_index := 0
        jforN68414 := true
        while ((jforN68414 ? (jforN68414 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_nextFileFilterString := l_list.get_1(l_index)
            if (this.visit_2(l_file, l_nextFileFilterString).booleanValue_0()) {
                return true
            }
        }
        return false
    }
    getFilterStringBasicArrayList_0() {
        return this.f_filterStringBasicArrayList
    }
    setFilterStringBasicArrayList_1(l_filterStringBasicArrayList) {
        this.f_filterStringBasicArrayList := l_filterStringBasicArrayList
    }
    visit_2(l_file, l_fileNameString) {
        return false
    }
    visit_1(a1) {
        if (JR.isA(a1, "AbFile"))
            return this.visit_1_AbFile(a1)
        return this.visit_1_Any(a1)
    }
}


