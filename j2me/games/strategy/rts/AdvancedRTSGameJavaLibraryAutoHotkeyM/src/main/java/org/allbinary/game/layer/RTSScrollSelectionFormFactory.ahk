; Generated Code Do Not Modify
; package org.allbinary.game.layer

class RTSScrollSelectionFormFactory extends JObject {

    initFields_RTSScrollSelectionFormFactory() {
    }

    jinit_RTSScrollSelectionFormFactory_0() {
        this.jinit_JObject_0()
        this.initFields_RTSScrollSelectionFormFactory()
        return this
    }
    static getInstance_2(l_formLabel, l_items) {
        l_basicColorFactory := BasicColorFactory.getInstance_0()
        l_touchButtonLocationHelper := TouchButtonLocationHelper().jinit_TouchButtonLocationHelper_0()
        l_displayInfo := DisplayInfoSingleton.getInstance_0()
        l_menuX := JR.i32(CommonButtons.getInstance_0().f_STANDARD_BUTTON_SIZE + l_touchButtonLocationHelper.getColumnsRemainderHalf_0())
        l_width := JR.i32(l_displayInfo.getLastWidth_0() - (JR.i32(l_menuX * 2)))
        l_menuRectangle := Rectangle().jinit_Rectangle_3(PointFactory.getInstance_0().createXY_2(l_menuX, 16), l_width, CommonButtons.getInstance_0().f_STANDARD_BUTTON_SIZE)
        return MultipleScrollSelectionHorizontalForm.createForm_7(l_formLabel, l_items, l_menuRectangle, FormTypeFactory.getInstance_0().f_HORIZONTAL_FORM, 0, l_basicColorFactory.f_BLACK, l_basicColorFactory.f_WHITE)
    }
}


