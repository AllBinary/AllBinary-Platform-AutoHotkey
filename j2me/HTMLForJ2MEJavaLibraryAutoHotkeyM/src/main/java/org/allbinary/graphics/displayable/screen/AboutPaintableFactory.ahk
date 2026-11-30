; Generated Code Do Not Modify
; package org.allbinary.graphics.displayable.screen

class AboutPaintableFactory extends JObject {
    f_paintableArray := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "AboutPaintableFactory")
            return
        AboutPaintableFactory.f_instance := AboutPaintableFactory().jinit_AboutPaintableFactory_0()
    }

    initFields_AboutPaintableFactory() {
        this.f_paintableArray := [NullPaintable.getInstance_0()]
    }
    static getInstance_0() {
        return AboutPaintableFactory.f_instance
    }
    jinit_AboutPaintableFactory_0() {
        this.jinit_JObject_0()
        this.initFields_AboutPaintableFactory()
        l_INFO := ["Built with the", "AllBinary Platform", StringUtil.getInstance_0().f_EMPTY_STRING, "Comments or Questions:", "support@allbinary.com"]
        l_DEVELOPERS := ["Developed By:", "Travis Berthelot"]
        this.f_paintableArray := AboutPaintable.getInstance_2(l_INFO, l_DEVELOPERS).getPaintableArrayInstance_0()
        return this
    }
}


