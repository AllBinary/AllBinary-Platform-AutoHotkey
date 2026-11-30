; Generated Code Do Not Modify
; package org.allbinary.game.layer

class AdvancedRTSLayerFormFactory extends RTSLayerFormFactory {
    f_logUtil := JNull
    f_scrollSelectionForm := JNull

    initFields_AdvancedRTSLayerFormFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_AdvancedRTSLayerFormFactory_2(l_label, l_itemArrayFactoryInterface) {
        this.jinit_RTSLayerFormFactory_0()
        this.initFields_AdvancedRTSLayerFormFactory()
        l_scrollSelectionForm := ScrollSelectionForm.getNullScrollSelectionForm_0()
        try {
            l_items := l_itemArrayFactoryInterface.getItems_0()
            l_scrollSelectionForm := RTSScrollSelectionFormFactory.getInstance_2(l_label, l_items)
        } catch Any as jcaughtN80250e {
            jcaughtN80250 := JR.caught(jcaughtN80250e)
            if (JR.instanceOf(jcaughtN80250, "Exception")) {
                l_e := jcaughtN80250
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_CONSTRUCTOR, l_e)
            } else {
                throw jcaughtN80250
            }
        }
        this.f_scrollSelectionForm := l_scrollSelectionForm
        return this
    }
    getInstance_1(l_rtsLayer) {
        return this.f_scrollSelectionForm
    }
}


