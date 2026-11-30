; Generated Code Do Not Modify
; package org.allbinary.graphics.form.item

class ABCustomGaugeItem extends ABCustomItem {
    static f_NULL_GAUGE_ITEM := JNull

    static __New() {
        if (this.Prototype.__Class != "ABCustomGaugeItem")
            return
        ABCustomGaugeItem.f_NULL_GAUGE_ITEM := ABCustomGaugeItem().jinit_ABCustomGaugeItem_5(StringUtil.getInstance_0().f_EMPTY_STRING, 1, 0, BasicColorFactory.getInstance_0().f_BLACK, BasicColorFactory.getInstance_0().f_WHITE)
    }

    initFields_ABCustomGaugeItem() {
    }
    jinit_ABCustomGaugeItem_5(l_label, l_maxValue, l_initialValue, l_backgroundBasicColor, l_foregroundBasicColor) {
        this.jinit_ABCustomItem_3(l_label, l_backgroundBasicColor, l_foregroundBasicColor)
        this.initFields_ABCustomGaugeItem()
        return this
    }
}


