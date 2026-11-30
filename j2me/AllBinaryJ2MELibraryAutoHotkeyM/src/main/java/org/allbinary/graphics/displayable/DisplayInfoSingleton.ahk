; Generated Code Do Not Modify
; package org.allbinary.graphics.displayable

class DisplayInfoSingleton extends JObject {
    f_logUtil := JNull
    f_commonLabels := JNull
    f_commonSeps := JNull
    f_commonStrings := JNull
    f_ORIENTATION := JNull
    f_ADJUSTING_FOR_SCALING_IN_PORTRAIT := JNull
    f_ADJUSTING_FOR_SCALING_IN_LANDSCAPE := JNull
    f_last_0 := JNull
    f_lastHalf := JNull
    f_full_0 := JNull
    f_top := 0
    f_left := 0
    f_xOffset := 0
    f_yOffset := 0
    f_scaleLargestTo := 0.0
    f_WIDTH := 0
    f_HEIGHT := 0
    f_CUSTOM_WIDTH := 0
    f_CUSTOM_HEIGHT := 0
    f_scalableListener := JNull
    f_displayRatio := 0.0
    f_ratio := 0.0
    f_SET_LAST_SIZE_METHOD_NAME := JNull
    f_FULL_WIDTH := JNull
    f_FULL_HEIGHT := JNull
    f_LAST_WIDTH := JNull
    f_LAST_HEIGHT := JNull
    f_PORTRAIT := JNull
    f_LANDSCAPE := JNull
    f_displayChangeEvent := JNull
    f_FIRE_METHOD_NAME := JNull
    f_REASON := JNull
    f_UPDATE_FROM_ORIENTATION_CHANGE := JNull
    f_list := JNull
    f_DISPLAY_INFO := JNull
    f_FULL_4 := JNull
    f_LAST_4 := JNull
    f_LAST_HALF := JNull
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "DisplayInfoSingleton")
            return
        DisplayInfoSingleton.f_SINGLETON := DisplayInfoSingleton().jinit_DisplayInfoSingleton_0()
    }

    initFields_DisplayInfoSingleton() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonLabels := CommonLabels.getInstance_0()
        this.f_commonSeps := CommonSeps.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_ORIENTATION := "ORIENTATION"
        this.f_ADJUSTING_FOR_SCALING_IN_PORTRAIT := "Adjusting for Scaling in portrait display ratio: "
        this.f_ADJUSTING_FOR_SCALING_IN_LANDSCAPE := "Adjusting for Scaling in landscape display ratio: "
        this.f_last_0 := JR.newArray(4, 0)
        this.f_lastHalf := JR.newArray(4, 0)
        this.f_full_0 := JR.newArray(4, 0)
        this.f_WIDTH := 0
        this.f_HEIGHT := 1
        this.f_CUSTOM_WIDTH := 2
        this.f_CUSTOM_HEIGHT := 3
        this.f_scalableListener := BaseScalable().jinit_BaseScalable_0()
        this.f_ratio := JR.f32(1.0)
        this.f_SET_LAST_SIZE_METHOD_NAME := "setLastSize"
        this.f_FULL_WIDTH := " FullWidth: "
        this.f_FULL_HEIGHT := " FullHeight: "
        this.f_LAST_WIDTH := "LastWidth: "
        this.f_LAST_HEIGHT := " LastHeight: "
        this.f_PORTRAIT := "Portrait"
        this.f_LANDSCAPE := "Landscape"
        this.f_displayChangeEvent := DisplayChangeEvent().jinit_DisplayChangeEvent_1(this)
        this.f_FIRE_METHOD_NAME := "fire"
        this.f_REASON := "reason: "
        this.f_UPDATE_FROM_ORIENTATION_CHANGE := "Updating from Orientation Change "
        this.f_list := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_DISPLAY_INFO := "Display Info: "
        this.f_FULL_4 := "full"
        this.f_LAST_4 := "last"
        this.f_LAST_HALF := "lastHalf"
    }
    static getInstance_0() {
        return DisplayInfoSingleton.f_SINGLETON
    }
    jinit_DisplayInfoSingleton_0() {
        this.jinit_JObject_0()
        this.initFields_DisplayInfoSingleton()
        l_size := this.f_last_0.Length
        l_index := 0
        jforN78947 := true
        while ((jforN78947 ? (jforN78947 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            this.f_last_0[l_index + 1] := 0
            this.f_lastHalf[l_index + 1] := 0
            this.f_full_0[l_index + 1] := 0
        }
        if (AndroidUtil.isAndroid_0()) {
            this.f_scaleLargestTo := 640.0
        } else {
            this.f_scaleLargestTo := 1080.0
        }
        return this
    }
    getLastHalf_0() {
        return this.f_lastHalf
    }
    getLast_0() {
        return this.f_last_0
    }
    getFull_0() {
        return this.f_full_0
    }
    getScaleLargestTo_0() {
        return this.f_scaleLargestTo
    }
    setScaleLargestTo_1(l_scaleLargestTo) {
        this.f_scaleLargestTo := JR.f32(l_scaleLargestTo)
    }
    setLastSize_3(l_aLastWidth, l_aLastHeight, l_reason) {
        if (((this.f_full_0[this.f_WIDTH + 1] != l_aLastWidth) || (this.f_full_0[this.f_HEIGHT + 1] != l_aLastHeight))) {
            this.setLastSizeForce_3(l_aLastWidth, l_aLastHeight, l_reason)
        }
    }
    setLastSizeForce_3(l_aLastWidth, l_aLastHeight, l_reason) {
        l_stringMaker := StringMaker().jinit_StringMaker_0()
        this.f_logUtil.putF_3(l_stringMaker.append_1(CommonLabels.getInstance_0().f_START_LABEL).append_1(l_reason).toString_0(), this, this.f_SET_LAST_SIZE_METHOD_NAME)
        l_aFullWidth := l_aLastWidth
        l_aFullHeight := l_aLastHeight
        l_stringMaker.delete_2(0, l_stringMaker.length_0())
        this.f_logUtil.putF_3(l_stringMaker.append_1(this.f_FULL_WIDTH).appendint_1(l_aFullWidth).append_1(this.f_FULL_HEIGHT).appendint_1(l_aFullHeight).append_1(this.toString_0()).toString_0(), this, this.f_SET_LAST_SIZE_METHOD_NAME)
        l_operatingSystemInterface := OperatingSystemFactory.getInstance_0().getOperatingSystemInstance_0()
        if (l_operatingSystemInterface.isOverScan_0()) {
            l_aLastWidth := JR.idiv(JR.i32(l_aLastWidth * l_operatingSystemInterface.getOverScanXPercent_0()), 100)
            l_aLastHeight := JR.idiv(JR.i32(l_aLastHeight * l_operatingSystemInterface.getOverScanYPercent_0()), 100)
        }
        if (l_operatingSystemInterface.isScalable_0()) {
            if (this.isPortraitWH_2(l_aLastWidth, l_aLastHeight)) {
                if ((JR.f32(l_aLastHeight) > this.f_scaleLargestTo)) {
                    this.f_displayRatio := JR.f32(JR.fdiv(this.f_scaleLargestTo, JR.f32(l_aLastHeight)))
                    this.f_ratio := JR.f32(JR.fdiv(JR.f32(l_aLastHeight), this.f_scaleLargestTo))
                    l_stringMaker.delete_2(0, l_stringMaker.length_0())
                    this.f_logUtil.putF_3(l_stringMaker.append_1(this.f_ADJUSTING_FOR_SCALING_IN_PORTRAIT).appendfloat_1(this.f_displayRatio).toString_0(), this, this.f_SET_LAST_SIZE_METHOD_NAME)
                    l_aLastWidth := JR.d2i((JR.f32(JR.f32(l_aLastWidth) * this.f_displayRatio)))
                    l_aLastHeight := JR.d2i((JR.f32(JR.f32(l_aLastHeight) * this.f_displayRatio)))
                    this.f_scalableListener.scale_1(this.f_ratio)
                } else {
                    this.f_ratio := JR.f32(1.0)
                    this.f_scalableListener.scale_1(this.f_ratio)
                }
            } else {
                if ((JR.f32(l_aLastWidth) > this.f_scaleLargestTo)) {
                    this.f_displayRatio := JR.f32(JR.fdiv(this.f_scaleLargestTo, JR.f32(l_aLastWidth)))
                    this.f_ratio := JR.f32(JR.fdiv(JR.f32(l_aLastWidth), this.f_scaleLargestTo))
                    l_stringMaker.delete_2(0, l_stringMaker.length_0())
                    this.f_logUtil.putF_3(l_stringMaker.append_1(this.f_ADJUSTING_FOR_SCALING_IN_LANDSCAPE).appendfloat_1(this.f_displayRatio).toString_0(), this, this.f_SET_LAST_SIZE_METHOD_NAME)
                    l_aLastWidth := JR.d2i((JR.f32(JR.f32(l_aLastWidth) * this.f_displayRatio)))
                    l_aLastHeight := JR.d2i((JR.f32(JR.f32(l_aLastHeight) * this.f_displayRatio)))
                    this.f_scalableListener.scale_1(this.f_ratio)
                } else {
                    this.f_ratio := JR.f32(1.0)
                    this.f_scalableListener.scale_1(this.f_ratio)
                }
            }
        }
        l_stringMaker.delete_2(0, l_stringMaker.length_0())
        this.f_logUtil.putF_3(l_stringMaker.append_1(this.f_LAST_WIDTH).appendint_1(l_aLastWidth).append_1(this.f_LAST_HEIGHT).appendint_1(l_aLastHeight).toString_0(), this, this.f_SET_LAST_SIZE_METHOD_NAME)
        this.f_xOffset := JR.i32(l_aFullWidth - l_aLastWidth)
        this.f_yOffset := JR.i32(l_aFullHeight - l_aLastHeight)
        this.f_left := this.f_scalableListener.getLeft_1(this.f_xOffset)
        this.f_top := this.f_scalableListener.getTop_1(this.f_yOffset)
        this.f_full_0[this.f_WIDTH + 1] := l_aFullWidth
        this.f_full_0[this.f_HEIGHT + 1] := l_aFullHeight
        this.f_last_0[this.f_WIDTH + 1] := l_aLastWidth
        this.f_lastHalf[this.f_WIDTH + 1] := ((this.f_last_0[this.f_WIDTH + 1] >> ((1) & 31)))
        this.f_last_0[this.f_HEIGHT + 1] := l_aLastHeight
        this.f_lastHalf[this.f_HEIGHT + 1] := ((this.f_last_0[this.f_HEIGHT + 1] >> ((1) & 31)))
        SWTJOGLProcessor.getInstance_0().setCustom_3(l_aLastWidth, l_aLastHeight, this.f_ratio)
        this.add_1(this.f_SET_LAST_SIZE_METHOD_NAME)
    }
    isPortraitWH_2(l_lastWidth, l_lastHeight) {
        if ((l_lastHeight > l_lastWidth)) {
            return true
        } else {
            return false
        }
    }
    isPortrait_0() {
        return this.isPortraitWH_2(this.f_last_0[this.f_WIDTH + 1], this.f_last_0[this.f_HEIGHT + 1])
    }
    add_1(l_reason) {
        l_stringMaker := StringMaker().jinit_StringMaker_0()
        this.f_logUtil.putF_3(l_stringMaker.append_1(this.f_REASON).append_1(l_reason).toString_0(), this, this.f_FIRE_METHOD_NAME)
        l_stringMaker.delete_2(0, l_stringMaker.length_0())
        this.f_logUtil.putF_3(this.toStringAppend_1(l_stringMaker), this, this.f_FIRE_METHOD_NAME)
        this.f_list.add_1(l_reason)
    }
    process_0() {
        try {
            if ((this.f_list.size_0() > 0)) {
                this.processForced_0()
            }
            this.f_list.clear_0()
        } catch Any as jcaughtN83364e {
            jcaughtN83364 := JR.caught(jcaughtN83364e)
            if (JR.instanceOf(jcaughtN83364, "Exception")) {
                l_e := jcaughtN83364
            PreLogUtil.putOE_4(this.f_commonStrings.f_EXCEPTION, this, this.f_FIRE_METHOD_NAME, l_e)
            } else {
                throw jcaughtN83364
            }
        }
    }
    processForced_0() {
        try {
            l_swtJOGLProcessor := SWTJOGLProcessor.getInstance_0()
            l_swtJOGLProcessor.clear_0()
            DisplayChangeEventHandler.getInstance_0().fireEvent_1(this.f_displayChangeEvent)
            LastDisplayChangeEventHandler.getInstance_0().fireEvent_1(this.f_displayChangeEvent)
            l_swtJOGLProcessor.onSurfaceChanged_0()
        } catch Any as jcaughtN83573e {
            jcaughtN83573 := JR.caught(jcaughtN83573e)
            if (JR.instanceOf(jcaughtN83573, "Exception")) {
                l_e := jcaughtN83573
            PreLogUtil.putOE_4(this.f_commonStrings.f_EXCEPTION, this, this.f_FIRE_METHOD_NAME, l_e)
            } else {
                throw jcaughtN83573
            }
        }
    }
    update_2(l_displayable, l_reason) {
        l_aLastWidth := l_displayable.getWidth_0()
        l_aLastHeight := l_displayable.getHeight_0()
        l_aFullWidth := l_aLastWidth
        l_aFullHeight := l_aLastHeight
        l_stringMaker := StringMaker().jinit_StringMaker_0()
        this.f_logUtil.putF_3(l_stringMaker.append_1(CommonLabels.getInstance_0().f_START_LABEL).append_1(l_reason).append_1(this.f_LAST_WIDTH).appendint_1(l_aLastWidth).append_1(this.f_LAST_HEIGHT).appendint_1(l_aLastHeight).append_1(this.f_commonSeps.f_SPACE).append_1(this.toString_0()).toString_0(), this, this.f_commonStrings.f_UPDATE)
        if (((l_aLastWidth > 0) && (l_aLastHeight > 0))) {
            l_features := Features.getInstance_0()
            l_openGLFeatureFactory := OpenGLFeatureFactory.getInstance_0()
            if ((((!l_features.isDefault_1(l_openGLFeatureFactory.f_OPENGL)) || (this.f_last_0[this.f_WIDTH + 1] != l_aLastWidth)) || (this.f_last_0[this.f_HEIGHT + 1] != l_aLastHeight))) {
                l_stringMaker.delete_2(0, l_stringMaker.length_0())
                this.f_logUtil.putF_3(l_stringMaker.append_1(this.f_UPDATE_FROM_ORIENTATION_CHANGE).toString_0(), this, this.f_commonStrings.f_UPDATE)
                l_operatingSystemInterface := OperatingSystemFactory.getInstance_0().getOperatingSystemInstance_0()
                if (l_operatingSystemInterface.isOverScan_0()) {
                    l_aLastWidth := JR.idiv(JR.i32(l_aLastWidth * l_operatingSystemInterface.getOverScanXPercent_0()), 100)
                    l_aLastHeight := JR.idiv(JR.i32(l_aLastHeight * l_operatingSystemInterface.getOverScanYPercent_0()), 100)
                }
                if (l_operatingSystemInterface.isScalable_0()) {
                    if (this.isPortraitWH_2(l_aLastWidth, l_aLastHeight)) {
                        if ((JR.f32(l_aLastHeight) > this.f_scaleLargestTo)) {
                            this.f_displayRatio := JR.f32(JR.fdiv(this.f_scaleLargestTo, JR.f32(l_aLastHeight)))
                            this.f_ratio := JR.f32(JR.fdiv(JR.f32(l_aLastHeight), this.f_scaleLargestTo))
                            l_stringMaker.delete_2(0, l_stringMaker.length_0())
                            this.f_logUtil.putF_3(l_stringMaker.append_1(this.f_ADJUSTING_FOR_SCALING_IN_PORTRAIT).appendfloat_1(this.f_displayRatio).toString_0(), this, this.f_commonStrings.f_UPDATE)
                            l_aLastWidth := JR.d2i((JR.f32(JR.f32(l_aLastWidth) * this.f_displayRatio)))
                            l_aLastHeight := JR.d2i((JR.f32(JR.f32(l_aLastHeight) * this.f_displayRatio)))
                            this.f_scalableListener.scale_1(this.f_ratio)
                        } else {
                            this.f_ratio := JR.f32(1.0)
                            this.f_scalableListener.scale_1(this.f_ratio)
                        }
                    } else {
                        if ((JR.f32(l_aLastWidth) > this.f_scaleLargestTo)) {
                            this.f_displayRatio := JR.f32(JR.fdiv(this.f_scaleLargestTo, JR.f32(l_aLastWidth)))
                            this.f_ratio := JR.f32(JR.fdiv(JR.f32(l_aLastWidth), this.f_scaleLargestTo))
                            l_stringMaker.delete_2(0, l_stringMaker.length_0())
                            this.f_logUtil.putF_3(l_stringMaker.append_1(this.f_ADJUSTING_FOR_SCALING_IN_LANDSCAPE).appendfloat_1(this.f_displayRatio).toString_0(), this, this.f_commonStrings.f_UPDATE)
                            l_aLastWidth := JR.d2i((JR.f32(JR.f32(l_aLastWidth) * this.f_displayRatio)))
                            l_aLastHeight := JR.d2i((JR.f32(JR.f32(l_aLastHeight) * this.f_displayRatio)))
                            this.f_scalableListener.scale_1(this.f_ratio)
                        } else {
                            this.f_ratio := JR.f32(1.0)
                            this.f_scalableListener.scale_1(this.f_ratio)
                        }
                    }
                }
                l_stringMaker.delete_2(0, l_stringMaker.length_0())
                this.f_logUtil.putF_3(l_stringMaker.append_1(this.f_UPDATE_FROM_ORIENTATION_CHANGE).append_1(this.f_LAST_WIDTH).appendint_1(l_aLastWidth).append_1(this.f_LAST_HEIGHT).appendint_1(l_aLastHeight).toString_0(), this, this.f_commonStrings.f_UPDATE)
                this.f_xOffset := JR.i32(l_aFullWidth - l_aLastWidth)
                this.f_yOffset := JR.i32(l_aFullHeight - l_aLastHeight)
                this.f_left := this.f_scalableListener.getLeft_1(this.f_xOffset)
                this.f_top := this.f_scalableListener.getTop_1(this.f_yOffset)
                this.f_full_0[this.f_WIDTH + 1] := l_aFullWidth
                this.f_full_0[this.f_HEIGHT + 1] := l_aFullHeight
                this.f_last_0[this.f_WIDTH + 1] := l_aLastWidth
                this.f_lastHalf[this.f_WIDTH + 1] := ((this.f_last_0[this.f_WIDTH + 1] >> ((1) & 31)))
                this.f_last_0[this.f_HEIGHT + 1] := l_aLastHeight
                this.f_lastHalf[this.f_HEIGHT + 1] := ((this.f_last_0[this.f_HEIGHT + 1] >> ((1) & 31)))
                SWTJOGLProcessor.getInstance_0().setCustom_3(l_aLastWidth, l_aLastHeight, this.f_ratio)
                this.add_1(this.f_commonStrings.f_UPDATE)
            }
        }
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        return this.toStringAppend_1(l_stringBuffer)
    }
    toStringAppend_1(l_stringBuffer) {
        l_stringBuffer.append_1(this.f_DISPLAY_INFO)
        l_stringBuffer.append_1(this.f_FULL_4)
        l_stringBuffer.append_1(this.f_commonLabels.f_WIDTH_LABEL)
        l_stringBuffer.appendint_1(this.f_full_0[this.f_WIDTH + 1])
        l_stringBuffer.append_1(this.f_commonSeps.f_SPACE)
        l_stringBuffer.append_1(this.f_FULL_4)
        l_stringBuffer.append_1(this.f_commonLabels.f_HEIGHT_LABEL)
        l_stringBuffer.appendint_1(this.f_full_0[this.f_HEIGHT + 1])
        l_stringBuffer.append_1(this.f_commonSeps.f_SPACE)
        l_stringBuffer.append_1(this.f_LAST_4)
        l_stringBuffer.append_1(this.f_commonLabels.f_WIDTH_LABEL)
        l_stringBuffer.appendint_1(this.f_last_0[this.f_WIDTH + 1])
        l_stringBuffer.append_1(this.f_commonSeps.f_SPACE)
        l_stringBuffer.append_1(this.f_LAST_4)
        l_stringBuffer.append_1(this.f_commonLabels.f_HEIGHT_LABEL)
        l_stringBuffer.appendint_1(this.f_last_0[this.f_HEIGHT + 1])
        l_stringBuffer.append_1(this.f_commonSeps.f_SPACE)
        l_stringBuffer.append_1(this.f_LAST_HALF)
        l_stringBuffer.append_1(this.f_commonLabels.f_WIDTH_LABEL)
        l_stringBuffer.appendint_1(this.f_lastHalf[this.f_WIDTH + 1])
        l_stringBuffer.append_1(this.f_commonSeps.f_SPACE)
        l_stringBuffer.append_1(this.f_LAST_HALF)
        l_stringBuffer.append_1(this.f_commonLabels.f_HEIGHT_LABEL)
        l_stringBuffer.appendint_1(this.f_lastHalf[this.f_HEIGHT + 1])
        l_stringBuffer.append_1(this.f_commonSeps.f_SPACE)
        l_stringBuffer.append_1((this.isPortrait_0() ? this.f_PORTRAIT : this.f_LANDSCAPE))
        return l_stringBuffer.toString_0()
    }
    getTop_0() {
        return this.f_top
    }
    getLeft_0() {
        return this.f_left
    }
    getLastWidth_0() {
        return this.f_last_0[this.f_WIDTH + 1]
    }
    getLastHeight_0() {
        return this.f_last_0[this.f_HEIGHT + 1]
    }
    getLastHalfWidth_0() {
        return this.f_lastHalf[this.f_WIDTH + 1]
    }
    getLastHalfHeight_0() {
        return this.f_lastHalf[this.f_HEIGHT + 1]
    }
    getCustomLastWidth_0() {
        return this.f_last_0[this.f_CUSTOM_WIDTH + 1]
    }
    getCustomLastHeight_0() {
        return this.f_last_0[this.f_CUSTOM_HEIGHT + 1]
    }
    getRawLastWidth_0() {
        return this.f_last_0[this.f_WIDTH + 1]
    }
    getRawLastHeight_0() {
        return this.f_last_0[this.f_HEIGHT + 1]
    }
    setCustom_2(l_width, l_height) {
        this.f_last_0[this.f_CUSTOM_WIDTH + 1] := l_width
        this.f_lastHalf[this.f_CUSTOM_WIDTH + 1] := ((this.f_last_0[this.f_CUSTOM_WIDTH + 1] >> ((1) & 31)))
        this.f_last_0[this.f_CUSTOM_HEIGHT + 1] := l_height
        this.f_lastHalf[this.f_CUSTOM_HEIGHT + 1] := ((this.f_last_0[this.f_CUSTOM_HEIGHT + 1] >> ((1) & 31)))
    }
    setScalableListener_1(l_scalableListener) {
        this.f_scalableListener := l_scalableListener
    }
    getScalableListener_0() {
        return this.f_scalableListener
    }
    getRatio_0() {
        return this.f_ratio
    }
    getDisplayRatio_0() {
        return this.f_displayRatio
    }
    setOffset_2(l_left, l_top) {
        this.f_left := l_left
    }
    getxOffset_0() {
        return this.f_xOffset
    }
    getyOffset_0() {
        return this.f_yOffset
    }
}


