; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.map

class ColorFromEventUtil extends JObject {
    f_YELLOW := JNull
    f_COLOR_INT := 0
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ColorFromEventUtil")
            return
        ColorFromEventUtil.f_instance := ColorFromEventUtil().jinit_ColorFromEventUtil_0()
    }

    initFields_ColorFromEventUtil() {
        this.f_YELLOW := BasicColorFactory.getInstance_0().f_YELLOW
        this.f_COLOR_INT := this.f_YELLOW.intValue_0()
    }

    jinit_ColorFromEventUtil_0() {
        this.jinit_JObject_0()
        this.initFields_ColorFromEventUtil()
        return this
    }
    static getInstance_0() {
        return ColorFromEventUtil.f_instance
    }
    getForegroundColor_1(l_gameCanvasInterface) {
        l_color := this.f_YELLOW
        l_geographicMapCompositeInterface := l_gameCanvasInterface.getLayerManager_0()
        l_geographicMapInterface := l_geographicMapCompositeInterface.getGeographicMapInterface_0()[1]
        if ((l_geographicMapInterface != JNull)) {
            l_foregroundBasicColor := l_geographicMapInterface.getForegroundBasicColor_0()
            l_color := l_foregroundBasicColor
        }
        return l_color
    }
}


