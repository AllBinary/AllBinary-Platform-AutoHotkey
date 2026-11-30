; Generated Code Do Not Modify
; package org.allbinary.canvas

class BaseGameStatistics extends JObject {
    f_timeDelayHelper := JNull
    f_updateDelayHelper := JNull
    f_totalRefreshes := 0
    f_totalFrames := 0
    f_gameTickTimeDelayHelper := JNull
    f_DEFAULT_SCALE_FACTOR := 0
    f_NOT := JNull
    f_EMPTY_STRING := JNull
    f_STRING_ARRAY := JNull
    f_SPACE_CHAR := 0
    f_PLUS_CHAR := 0
    f_X_CHAR := 0
    f_CHAR_ARRAY := JNull
    f_primitiveLongSingleton := JNull

    initFields_BaseGameStatistics() {
        this.f_timeDelayHelper := TimeDelayHelper().jinit_TimeDelayHelper_1(JInteger.f_MAX_VALUE)
        this.f_updateDelayHelper := TimeDelayHelper().jinit_TimeDelayHelper_1(2000)
        this.f_gameTickTimeDelayHelper := GameTickTimeDelayHelperFactory.getInstance_0()
        this.f_DEFAULT_SCALE_FACTOR := ScaleFactorFactory.getInstance_0().f_DEFAULT_SCALE_FACTOR
        this.f_NOT := "Not enough Time to Calculate"
        this.f_EMPTY_STRING := StringUtil.getInstance_0().f_EMPTY_STRING
        this.f_STRING_ARRAY := [" Total Time: ", this.f_EMPTY_STRING, " Total Frames: ", this.f_EMPTY_STRING, " Frames/10 Sec: ", this.f_EMPTY_STRING, " Total Paints: ", this.f_EMPTY_STRING, " Paints/10 Sec: ", this.f_EMPTY_STRING]
        this.f_SPACE_CHAR := 32
        this.f_PLUS_CHAR := 43
        this.f_X_CHAR := 88
        this.f_CHAR_ARRAY := [[70, 114, 97, 109, 101, 115, 47, 49, 48, 32, 83, 101, 99, 58], [88, 88], [80, 97, 105, 110, 116, 115, 47, 49, 48, 32, 83, 101, 99, 58], [88, 88]]
        this.f_primitiveLongSingleton := PrimitiveLongSingleton.getInstance_0()
    }
    jinit_BaseGameStatistics_0() {
        this.jinit_JObject_0()
        this.initFields_BaseGameStatistics()
        return this
    }
    init_0() {
        this.f_timeDelayHelper.setStartTimeTNT_0()
        this.f_totalRefreshes := 0
        this.f_totalFrames := 0
    }
    add_1(l_string) {
    }
    process_0() {
    }
    nextFrame_0() {
        this.f_totalFrames++
    }
    nextRefresh_0() {
        this.f_totalRefreshes++
    }
    getRefreshRate_0() {
        l_elapsed := this.f_timeDelayHelper.getElapsed_1(this.f_gameTickTimeDelayHelper.f_startTime)
        if ((l_elapsed > 1)) {
            l_time := JR.i16((JR.ldiv(this.f_totalRefreshes, ((l_elapsed >> ((this.f_DEFAULT_SCALE_FACTOR) & 63))))))
            return l_time
        } else {
            return 0
        }
    }
    getTimeDelayHelper_0() {
        return this.f_timeDelayHelper
    }
    to2DCharArray_0() {
        l_totalTime := this.f_timeDelayHelper.getElapsed_1(this.f_gameTickTimeDelayHelper.f_startTime)
        l_totalTime := ((l_totalTime >> ((this.f_DEFAULT_SCALE_FACTOR) & 63)))
        if (((l_totalTime > 0) && this.f_updateDelayHelper.isTime_1(this.f_gameTickTimeDelayHelper.f_startTime))) {
            l_framesPerSec := JR.i32((JR.ldiv(this.f_totalFrames, l_totalTime)))
            if ((l_framesPerSec < 10)) {
                this.f_CHAR_ARRAY[2][1] := this.f_SPACE_CHAR
                this.f_CHAR_ARRAY[2][2] := this.f_primitiveLongSingleton.f_NUMBER_CHAR_ARRAY[l_framesPerSec + 1]
            } else if ((l_framesPerSec < 100)) {
                l_tens := JR.idiv(l_framesPerSec, 10)
                l_removeTens := JR.i32(l_tens * 10)
                this.f_CHAR_ARRAY[2][1] := this.f_primitiveLongSingleton.f_NUMBER_CHAR_ARRAY[l_tens + 1]
                this.f_CHAR_ARRAY[2][2] := this.f_primitiveLongSingleton.f_NUMBER_CHAR_ARRAY[JR.i32(l_framesPerSec - l_removeTens) + 1]
            } else {
                this.f_CHAR_ARRAY[2][1] := this.f_PLUS_CHAR
                this.f_CHAR_ARRAY[2][2] := this.f_PLUS_CHAR
            }
            l_refreshesPerSec := JR.i32((JR.ldiv(this.f_totalRefreshes, l_totalTime)))
            if ((l_refreshesPerSec < 10)) {
                this.f_CHAR_ARRAY[4][1] := this.f_X_CHAR
                this.f_CHAR_ARRAY[4][2] := this.f_primitiveLongSingleton.f_NUMBER_CHAR_ARRAY[l_refreshesPerSec + 1]
            } else if ((l_refreshesPerSec < 100)) {
                l_tens := JR.idiv(l_refreshesPerSec, 10)
                l_removeTens := JR.i32(l_tens * 10)
                this.f_CHAR_ARRAY[4][1] := this.f_primitiveLongSingleton.f_NUMBER_CHAR_ARRAY[JR.idiv(l_refreshesPerSec, 10) + 1]
                this.f_CHAR_ARRAY[4][2] := this.f_primitiveLongSingleton.f_NUMBER_CHAR_ARRAY[JR.i32(l_refreshesPerSec - l_removeTens) + 1]
            } else {
                this.f_CHAR_ARRAY[4][1] := this.f_PLUS_CHAR
                this.f_CHAR_ARRAY[4][2] := this.f_PLUS_CHAR
            }
        }
        return this.f_CHAR_ARRAY
    }
    toStringArray_0() {
        l_totalTime := this.f_timeDelayHelper.getElapsed_1(this.f_gameTickTimeDelayHelper.f_startTime)
        l_totalTime := (JR.ldiv(l_totalTime, 10000))
        if ((l_totalTime > 0)) {
            this.f_STRING_ARRAY[2] := Long.toString_1(l_totalTime)
            this.f_STRING_ARRAY[4] := Long.toString_1(this.f_totalFrames)
            this.f_STRING_ARRAY[6] := Long.toString_1(JR.ldiv(this.f_totalFrames, l_totalTime))
            this.f_STRING_ARRAY[8] := Long.toString_1(this.f_totalRefreshes)
            this.f_STRING_ARRAY[10] := Long.toString_1(JR.ldiv(this.f_totalRefreshes, l_totalTime))
        } else {
            l_string := this.f_EMPTY_STRING
            this.f_STRING_ARRAY[2] := l_string
            this.f_STRING_ARRAY[4] := l_string
            this.f_STRING_ARRAY[6] := l_string
            this.f_STRING_ARRAY[8] := l_string
            this.f_STRING_ARRAY[10] := l_string
        }
        return this.f_STRING_ARRAY
    }
    toStringAt_1(l_totalTime) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(this.f_STRING_ARRAY[1])
        l_stringBuffer.appendlong_1(l_totalTime)
        l_stringBuffer.append_1(this.f_STRING_ARRAY[3])
        l_stringBuffer.appendlong_1(this.f_totalFrames)
        l_stringBuffer.append_1(this.f_STRING_ARRAY[5])
        l_stringBuffer.appendlong_1(JR.ldiv(this.f_totalFrames, l_totalTime))
        if ((this.f_totalRefreshes > 0)) {
            l_stringBuffer.append_1(this.f_STRING_ARRAY[7])
            l_stringBuffer.appendlong_1(this.f_totalRefreshes)
            l_stringBuffer.append_1(this.f_STRING_ARRAY[9])
            l_stringBuffer.appendlong_1(JR.ldiv(this.f_totalRefreshes, l_totalTime))
            l_stringBuffer.append_1(CommonSeps.getInstance_0().f_NEW_LINE)
        }
        return l_stringBuffer.toString_0()
    }
    toString_0() {
        l_totalTime := this.f_timeDelayHelper.getElapsed_1(this.f_gameTickTimeDelayHelper.f_startTime)
        l_totalTime := (JR.ldiv(l_totalTime, 1000))
        if ((l_totalTime > 0)) {
            return this.toStringAt_1(l_totalTime)
        } else {
            return this.f_NOT
        }
    }
}


