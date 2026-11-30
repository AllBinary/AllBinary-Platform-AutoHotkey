; Generated Code Do Not Modify
; package org.allbinary.graphics.form

class ABCustomForm extends AllBinaryCustomScreen {
    f_logUtil := JNull
    f_commonStrings := JNull

    initFields_ABCustomForm() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_ABCustomForm_4(l_title, l_items, l_backgroundBasicColor, l_foregroundBasicColor) {
        this.jinit_AllBinaryCustomScreen_0()
        this.initFields_ABCustomForm()
        return this
    }
    getAllitems_0() {
        return JR.newArray(0, JNull)
    }
    size_0() {
        return 0
    }
    setSelectedIndex_1(l_index) {
    }
    getSelectedIndex_0() {
        return 0
    }
    deleteAll_0() {
    }
    delete_1(l_itemNum) {
    }
    append_1(l_item) {
        return JR.i32(-(1))
    }
    insert_2(l_itemNum, l_item) {
    }
    set_2(l_itemNum, l_item) {
    }
    get_1(l_itemNum) {
        return ABCustomItem.getNullInstance_0()
    }
    getWidth_0() {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    paint_1(l_graphics) {
    }
    getTitle_0() {
        return StringUtil.getInstance_0().f_EMPTY_STRING
    }
}


