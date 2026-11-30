; Generated Code Do Not Modify
; package views.generic.inventory

class InventorySearchLoopInfo extends JObject {
    f_lastPage := 0
    f_currentPage := 0
    f_numberOfResultsOnCurrentPage := 0
    f_numberOfResults := 0
    f_CURRENT := JNull
    f_NUM := JNull
    f_LAST := JNull

    initFields_InventorySearchLoopInfo() {
        this.f_lastPage := JR.i32(-(1))
        this.f_currentPage := JR.i32(-(1))
        this.f_numberOfResultsOnCurrentPage := 0
        this.f_numberOfResults := 0
        this.f_CURRENT := "current: "
        this.f_NUM := " num: "
        this.f_LAST := " last: "
    }

    jinit_InventorySearchLoopInfo_0() {
        this.jinit_JObject_0()
        this.initFields_InventorySearchLoopInfo()
        return this
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(this.f_CURRENT)
        l_stringBuffer.appendint_1(this.f_currentPage)
        l_stringBuffer.append_1(this.f_NUM)
        l_stringBuffer.appendint_1(this.f_numberOfResults)
        l_stringBuffer.append_1(this.f_LAST)
        l_stringBuffer.appendint_1(this.f_lastPage)
        return l_stringBuffer.toString_0()
    }
}


