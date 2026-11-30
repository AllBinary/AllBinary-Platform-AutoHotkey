; Generated Code Do Not Modify
; package org.allbinary.media

class DisplaysUtil extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "DisplaysUtil")
            return
        DisplaysUtil.f_instance := DisplaysUtil().jinit_DisplaysUtil_0()
    }

    initFields_DisplaysUtil() {
    }

    jinit_DisplaysUtil_0() {
        this.jinit_JObject_0()
        this.initFields_DisplaysUtil()
        return this
    }
    static getInstance_0() {
        return DisplaysUtil.f_instance
    }
    getPrimaryScreenSize_0() {
        l_dimension := Toolkit.getDefaultToolkit_0().getScreenSize_0()
        return Rectangle().jinit_Rectangle_3(PointFactory.getInstance_0().f_ZERO_ZERO, l_dimension.f_width, l_dimension.f_height)
    }
    getScreenSizesAsRectangleArray_0() {
        l_graphicsEnvironment := GraphicsEnvironment.getLocalGraphicsEnvironment_0()
        l_graphicsDeviceArray := l_graphicsEnvironment.getScreenDevices_0()
        l_graphicsDevice := JNull
        l_displayMode := JNull
        l_rectangle := JNull
        l_size := l_graphicsDeviceArray.Length
        l_rectangleArray := JR.newArray(l_size, JNull)
        l_index := 0
        jforN67122 := true
        while ((jforN67122 ? (jforN67122 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_graphicsDevice := l_graphicsDeviceArray[l_index + 1]
            l_displayMode := l_graphicsDevice.getDisplayMode_0()
            l_rectangle := Rectangle().jinit_Rectangle_3(PointFactory.getInstance_0().f_ZERO_ZERO, l_displayMode.getWidth_0(), l_displayMode.getHeight_0())
            l_rectangleArray[l_index + 1] := l_rectangle
        }
        return l_rectangleArray
    }
}


