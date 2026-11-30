; Generated Code Do Not Modify
; package org.allbinary.graphics.color

class ColorTemperatureUtil extends JObject {
    f_basicColorFactory := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ColorTemperatureUtil")
            return
        ColorTemperatureUtil.f_instance := ColorTemperatureUtil().jinit_ColorTemperatureUtil_0()
    }

    initFields_ColorTemperatureUtil() {
        this.f_basicColorFactory := BasicColorFactory.getInstance_0()
    }

    jinit_ColorTemperatureUtil_0() {
        this.jinit_JObject_0()
        this.initFields_ColorTemperatureUtil()
        return this
    }
    static getInstance_0() {
        return ColorTemperatureUtil.f_instance
    }
    getBasicColor_1(l_thirdTemp) {
        l_basicColor := this.f_basicColorFactory.f_RED
        if ((l_thirdTemp > 3700)) {
            l_basicColor := this.f_basicColorFactory.f_PURPLE
        } else if ((l_thirdTemp > 3200)) {
            l_basicColor := this.f_basicColorFactory.f_BLUE
        } else if ((l_thirdTemp > 2700)) {
            l_basicColor := this.f_basicColorFactory.f_PUCE
        } else if ((l_thirdTemp > 2200)) {
            l_basicColor := this.f_basicColorFactory.f_WHITE
        } else if ((l_thirdTemp > 1700)) {
            l_basicColor := this.f_basicColorFactory.f_GREEN
        } else if ((l_thirdTemp > 1200)) {
            l_basicColor := this.f_basicColorFactory.f_YELLOW
        } else if ((l_thirdTemp > 700)) {
            l_basicColor := this.f_basicColorFactory.f_ORANGE
        }
        return l_basicColor
    }
}


