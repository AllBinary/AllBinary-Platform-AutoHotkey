; Generated Code Do Not Modify
; package org.allbinary.game.graphics.hud

class BasicHud extends JObject {
    static jinterfaces := " UpdateMyFontInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_canvasStrings := JNull
    f_basicSetColorUtil := JNull
    f_displayInfo := JNull
    f_updateMyFontProcessor := JNull
    f_myFontProcessor := JNull
    f_location := 0
    f_direction := 0
    f_bufferZone := 0
    f_bufferZoneY := 0
    f_hudGraphicsPosition := JNull
    f_x := 0
    f_y := 0
    f_basicColor := JNull
    f_color := 0
    f_updateMaxWidth := 0
    f_updateMaxHeight := 0
    f_offsetY := 0

    initFields_BasicHud() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_canvasStrings := CanvasStrings.getInstance_0()
        this.f_basicSetColorUtil := BasicColorSetUtil.getInstance_0()
        this.f_displayInfo := DisplayInfoSingleton.getInstance_0()
        this.f_updateMyFontProcessor := UpdateMyFontProcessor().jinit_UpdateMyFontProcessor_1(this)
        this.f_myFontProcessor := this.f_updateMyFontProcessor
        this.f_hudGraphicsPosition := HudGraphicsPosition.f_NULL_HUD_GRAPHICS_POSITION
        this.f_basicColor := BasicColorFactory.getInstance_0().f_BLACK
    }
    jinit_BasicHud_4(l_location, l_direction, l_bufferZone, l_basicColor) {
        this.jinit_JObject_0()
        this.initFields_BasicHud()
        this.setLocation_1(l_location)
        this.setDirection_1(l_direction)
        this.setBufferZone_1(l_bufferZone)
        this.onDisplayChangeEvent_1(DisplayInfoSingleton.getInstance_0().f_displayChangeEvent)
        this.setBasicColorP_1(l_basicColor)
        this.f_color := l_basicColor.intValue_0()
        return this
    }
    updateMeasurement_1(l_graphics) {
        try {
            this.f_hudGraphicsPosition := this.getHudGraphicsPositionWH_4(this.f_displayInfo.getLastWidth_0(), this.f_displayInfo.getLastHeight_0(), this.f_updateMaxWidth, this.f_updateMaxHeight)
            this.f_x := this.f_hudGraphicsPosition.getPoint_0().getX_0()
            this.setY_1(this.f_hudGraphicsPosition.getPoint_0().getY_0())
        } catch Any as jcaughtN71444e {
            jcaughtN71444 := JR.caught(jcaughtN71444e)
            if (JR.instanceOf(jcaughtN71444, "Exception")) {
                l_e := jcaughtN71444
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, this.f_canvasStrings.f_ON_DISPLAY_CHANGE_EVENT, l_e)
            } else {
                throw jcaughtN71444
            }
        }
        this.f_myFontProcessor := MyFontProcessor.getInstance_0()
    }
    getLocation_0() {
        return this.f_location
    }
    getDirection_0() {
        return this.f_direction
    }
    getHudGraphicsPositionWH_4(l_width, l_height, l_maxWidth, l_maxHeight) {
        l_x := 0
        l_y := 0
        l_anchor := 0
        l_basicHudFactory := BasicHudFactory.getInstance_0()
        if ((l_basicHudFactory.f_BOTTOMLEFT == this.getLocation_0())) {
            l_x := JR.i32(this.f_bufferZone + 2)
            l_y := JR.i32(JR.i32(l_height - l_maxHeight) - this.f_bufferZone)
            l_anchor := (Graphics.f_BOTTOM & Graphics.f_LEFT)
        } else if ((l_basicHudFactory.f_BOTTOMRIGHT == this.getLocation_0())) {
            l_x := JR.i32(l_width - l_maxWidth)
            l_y := JR.i32(JR.i32(l_height - l_maxHeight) - this.f_bufferZone)
            l_anchor := (Graphics.f_BOTTOM & Graphics.f_RIGHT)
        } else if ((l_basicHudFactory.f_TOPLEFT == this.getLocation_0())) {
            l_x := JR.i32(this.f_bufferZone + 2)
            l_y := this.f_bufferZoneY
            l_anchor := Anchor.f_TOP_LEFT
        } else if ((l_basicHudFactory.f_TOPRIGHT == this.getLocation_0())) {
            l_x := JR.i32(l_width - l_maxWidth)
            l_y := this.f_bufferZoneY
            l_anchor := (Graphics.f_TOP & Graphics.f_RIGHT)
        } else if ((l_basicHudFactory.f_TOPCENTER == this.getLocation_0())) {
            l_x := (JR.idiv((JR.i32(l_width - l_maxWidth)), 2))
            l_y := this.f_bufferZoneY
            l_anchor := (Graphics.f_TOP & Graphics.f_HCENTER)
        } else if ((l_basicHudFactory.f_BOTTOMCENTER == this.getLocation_0())) {
            l_x := (JR.idiv((JR.i32(l_width - l_maxWidth)), 2))
            l_y := JR.i32(JR.i32(l_height - l_maxHeight) - this.f_bufferZone)
            l_anchor := (Graphics.f_BOTTOM & Graphics.f_HCENTER)
        } else if ((l_basicHudFactory.f_ABSOLUTE == this.getLocation_0())) {
            l_x := l_maxHeight
            l_y := l_maxWidth
            l_anchor := 0
        }
        return HudGraphicsPosition().jinit_HudGraphicsPosition_2(this.getPoint_2(l_x, l_y), l_anchor)
    }
    onEvent_1(l_eventObject) {
        ForcedLogUtil.log_2(EventStrings.getInstance_0().f_PERFORMANCE_MESSAGE, this)
    }
    onDisplayChangeEvent_1(l_displayChangeEvent) {
        this.f_myFontProcessor := this.f_updateMyFontProcessor
    }
    getPoint_2(l_x, l_y) {
        return PointFactory.getInstance_0().createXY_2(l_x, l_y)
    }
    getBufferZone_0() {
        return this.f_bufferZone
    }
    setBufferZone_1(l_bufferZone) {
        this.f_bufferZone := l_bufferZone
        if (J2MEUtil.isHTML_0()) {
            this.f_bufferZoneY := this.f_bufferZone
        } else {
            this.f_bufferZoneY := JR.i32(this.f_bufferZone + 5)
        }
    }
    setLocation_1(l_location) {
        this.f_location := l_location
    }
    setDirection_1(l_direction) {
        this.f_direction := l_direction
    }
    getHudGraphicsPosition_0() {
        return this.f_hudGraphicsPosition
    }
    getColor_0() {
        return this.f_color
    }
    getX_0() {
        return this.f_x
    }
    setX_1(l_x) {
        this.f_x := l_x
    }
    setBasicColorP_1(l_basicColor) {
        this.f_basicColor := l_basicColor
    }
    getBasicColorP_0() {
        return this.f_basicColor
    }
    setY_1(l_y) {
        this.f_y := l_y
    }
    getY_0() {
        return this.f_y
    }
    paintSSO_4(l_graphics, l_string, l_string2, l_offset) {
        this.f_myFontProcessor.process_1(l_graphics)
        this.f_basicSetColorUtil.setBasicColorP_2(l_graphics, this.getBasicColorP_0())
        l_graphics.drawString_4(l_string, this.f_x, this.getY_0(), this.f_hudGraphicsPosition.getAnchor_0())
        l_graphics.drawString_4(l_string2, JR.i32(this.f_x + l_offset), this.getY_0(), this.f_hudGraphicsPosition.getAnchor_0())
    }
    paintSSOO_5(l_graphics, l_string, l_string2, l_offset, l_offset2) {
        this.f_myFontProcessor.process_1(l_graphics)
        l_graphics.setColor_1(this.getColor_0())
        l_graphics.drawString_4(l_string, JR.i32(this.f_x + l_offset), this.getY_0(), this.f_hudGraphicsPosition.getAnchor_0())
        l_graphics.drawString_4(l_string2, JR.i32(this.f_x + l_offset2), this.getY_0(), this.f_hudGraphicsPosition.getAnchor_0())
    }
    paintDXY_9(l_graphics, l_charArray, l_offset, l_len, l_charArray2, l_offset2, l_len2, l_xOffset, l_xOffset2) {
        this.f_myFontProcessor.process_1(l_graphics)
        this.f_basicSetColorUtil.setBasicColorP_2(l_graphics, this.getBasicColorP_0())
        l_y := this.getY_0()
        l_graphics.drawChars_6(l_charArray, l_offset, l_len, JR.i32(this.f_x + l_xOffset), l_y, this.f_hudGraphicsPosition.getAnchor_0())
        l_graphics.drawChars_6(l_charArray2, l_offset2, l_len2, JR.i32(this.f_x + l_xOffset2), l_y, this.f_hudGraphicsPosition.getAnchor_0())
    }
    paintDX_8(l_graphics, l_charArray, l_offset, l_len, l_charArray2, l_offset2, l_len2, l_xOffset) {
        this.f_myFontProcessor.process_1(l_graphics)
        this.f_basicSetColorUtil.setBasicColorP_2(l_graphics, this.getBasicColorP_0())
        l_y := this.getY_0()
        l_graphics.drawChars_6(l_charArray, l_offset, l_len, this.f_x, l_y, this.f_hudGraphicsPosition.getAnchor_0())
        l_graphics.drawChars_6(l_charArray2, l_offset2, l_len2, JR.i32(this.f_x + l_xOffset), l_y, this.f_hudGraphicsPosition.getAnchor_0())
    }
    paintOffsetAndLength_4(l_graphics, l_charArray, l_offset, l_len) {
        this.f_myFontProcessor.process_1(l_graphics)
        this.f_basicSetColorUtil.setBasicColorP_2(l_graphics, this.getBasicColorP_0())
        l_y := this.getY_0()
        l_graphics.drawChars_6(l_charArray, l_offset, l_len, this.f_x, l_y, this.f_hudGraphicsPosition.getAnchor_0())
    }
    paintString_2(l_graphics, l_string) {
        this.f_myFontProcessor.process_1(l_graphics)
        this.f_basicSetColorUtil.setBasicColorP_2(l_graphics, this.getBasicColorP_0())
        l_y := JR.i32(this.getY_0() + this.f_offsetY)
        l_graphics.drawString_4(l_string, this.f_x, l_y, this.f_hudGraphicsPosition.getAnchor_0())
    }
}


