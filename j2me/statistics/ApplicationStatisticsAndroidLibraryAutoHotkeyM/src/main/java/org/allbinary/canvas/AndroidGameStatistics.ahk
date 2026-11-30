; Generated Code Do Not Modify
; package org.allbinary.canvas

class AndroidGameStatistics extends BaseGameStatistics {
    f_view := JNull
    f_totalOnDraws := 0
    f_ANDROID_STRING_ARRAY := JNull
    f_TOTAL_ONDRAWS := JNull
    f_ONDRAWS_RATE := JNull

    initFields_AndroidGameStatistics() {
        this.f_view := BaseViewWrapper.f_NULL_VIEW_WRAPPER
        this.f_ANDROID_STRING_ARRAY := JR.newArray(14, JNull)
        this.f_TOTAL_ONDRAWS := " Total onDraws: "
        this.f_ONDRAWS_RATE := " onDraws(/10) Sec: "
    }
    jinit_AndroidGameStatistics_0() {
        this.jinit_BaseGameStatistics_0()
        this.initFields_AndroidGameStatistics()
        l_stringUtil := StringUtil.getInstance_0()
        l_index := 0
        jforN66955 := true
        while ((jforN66955 ? (jforN66955 := false, true) : (l_index++, true)) && ((l_index < this.f_ANDROID_STRING_ARRAY.Length))) {
            this.f_ANDROID_STRING_ARRAY[l_index + 1] := l_stringUtil.f_EMPTY_STRING
        }
        return this
    }
    initView_1(l_view) {
        super.init_0()
        this.f_view := ViewWrapper().jinit_ViewWrapper_1(l_view)
        this.f_totalOnDraws := 0
    }
    process_0() {
        this.f_view.postInvalidate_0()
    }
    nextOnDraw_0() {
        this.f_totalOnDraws++
    }
    toStringArray_0() {
        l_stringArray := super.toStringArray_0()
        l_index := 0
        jforN67475 := true
        while ((jforN67475 ? (jforN67475 := false, true) : (l_index++, true)) && ((l_index < l_stringArray.Length))) {
            this.f_ANDROID_STRING_ARRAY[l_index + 1] := l_stringArray[l_index + 1]
        }
        l_totalTime := this.getTimeDelayHelper_0().getElapsed_1(this.f_gameTickTimeDelayHelper.f_startTime)
        l_totalTime := (JR.ldiv(l_totalTime, 10000))
        this.f_ANDROID_STRING_ARRAY[11] := this.f_TOTAL_ONDRAWS
        this.f_ANDROID_STRING_ARRAY[12] := Long.toString_1(this.f_totalOnDraws)
        this.f_ANDROID_STRING_ARRAY[13] := this.f_ONDRAWS_RATE
        this.f_ANDROID_STRING_ARRAY[14] := Long.toString_1(JR.ldiv(this.f_totalOnDraws, l_totalTime))
        return this.f_ANDROID_STRING_ARRAY
    }
    toString_0() {
        l_totalTime := this.getTimeDelayHelper_0().getElapsed_1(this.f_gameTickTimeDelayHelper.f_startTime)
        l_totalTime := (JR.ldiv(l_totalTime, 1000))
        if ((l_totalTime > 0)) {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1(super.toStringAt_1(l_totalTime))
            if ((this.f_totalOnDraws > 0)) {
                l_stringBuffer.append_1(this.f_TOTAL_ONDRAWS)
                l_stringBuffer.append_1(Long.toString_1(this.f_totalOnDraws))
                l_stringBuffer.append_1(this.f_ONDRAWS_RATE)
                l_drawsOverTime := Long.toString_1(JR.ldiv(this.f_totalOnDraws, l_totalTime))
                l_stringBuffer.append_1(l_drawsOverTime)
            }
            return l_stringBuffer.toString_0()
        } else {
            return this.f_NOT
        }
    }
}


