; Generated Code Do Not Modify
; package org.allbinary.graphics.form.item

class ABCustomItem extends JObject {
    static f_NULL_CUSTOM_ITEM := JNull

    static __New() {
        if (this.Prototype.__Class != "ABCustomItem")
            return
        ABCustomItem.f_NULL_CUSTOM_ITEM := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_ABCustomItem() {
    }
    static getNullInstance_0() {
        if ((JR.eq(ABCustomItem.f_NULL_CUSTOM_ITEM, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            ABCustomItem.f_NULL_CUSTOM_ITEM := ABCustomItem().jinit_ABCustomItem_3(StringUtil.getInstance_0().f_EMPTY_STRING, BasicColorFactory.getInstance_0().f_BLACK, BasicColorFactory.getInstance_0().f_WHITE)
        }
        return ABCustomItem.f_NULL_CUSTOM_ITEM
    }
    jinit_ABCustomItem_3(l_label, l_backgroundBasicColor, l_foregroundBasicColor) {
        this.jinit_JObject_0()
        this.initFields_ABCustomItem()
        return this
    }
    setOwner_1(l_owner) {
    }
    paintXY_3(l_graphics, l_x, l_y) {
    }
    paintUnselected_3(l_graphics, l_x, l_y) {
    }
    isFocusable_0() {
        return false
    }
    getLabel_0() {
        return StringUtil.getInstance_0().f_EMPTY_STRING
    }
    setLabel_1(l_label) {
    }
    getHeight_0() {
        return 0
    }
    setHeight_1(l_height) {
    }
    getValue_0() {
        return JR.f32(0.0)
    }
    setValue_1(l_value) {
    }
    getMinimumWidth_0() {
        return 0
    }
    getMinimumHeight_0() {
        return 0
    }
    preMeasurement_1(l_graphics) {
    }
}


