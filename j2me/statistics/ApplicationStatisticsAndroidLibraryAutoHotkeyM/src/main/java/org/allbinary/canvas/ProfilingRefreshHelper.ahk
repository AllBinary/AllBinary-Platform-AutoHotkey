; Generated Code Do Not Modify
; package org.allbinary.canvas

class ProfilingRefreshHelper extends AndroidGameStatistics {
    f_firstTime := false
    f_bestFrameProcessingTime := 0
    f_worstFrameProcessingTime := 0
    f_frameProcessingTimeElapsed := 0
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ProfilingRefreshHelper")
            return
        ProfilingRefreshHelper.f_instance := ProfilingRefreshHelper().jinit_ProfilingRefreshHelper_0()
    }

    initFields_ProfilingRefreshHelper() {
        this.f_firstTime := true
    }
    static getInstance_0() {
        return ProfilingRefreshHelper.f_instance
    }
    jinit_ProfilingRefreshHelper_0() {
        this.jinit_AndroidGameStatistics_0()
        this.initFields_ProfilingRefreshHelper()
        return this
    }
    initView_1(l_view) {
        super.initView_1(l_view)
        this.f_frameProcessingTimeElapsed := this.getTimeDelayHelper_0().getStartTime_0()
        this.f_bestFrameProcessingTime := JInteger.f_MAX_VALUE
        this.f_worstFrameProcessingTime := 0
    }
    nextFrame_0() {
        this.f_frameProcessingTimeElapsed := (System.currentTimeMillis_0() - this.f_frameProcessingTimeElapsed)
        if ((this.f_firstTime != true)) {
            if ((this.f_frameProcessingTimeElapsed > this.f_worstFrameProcessingTime)) {
                this.f_worstFrameProcessingTime := JR.i32(this.f_frameProcessingTimeElapsed)
            }
            if ((this.f_frameProcessingTimeElapsed < this.f_bestFrameProcessingTime)) {
                this.f_bestFrameProcessingTime := JR.i32(this.f_frameProcessingTimeElapsed)
            }
        } else {
            this.f_firstTime := false
        }
        super.nextFrame_0()
    }
    toString_0() {
        return StringMaker().jinit_StringMaker_0().append_1(super.toString_0()).append_1(" Worst: ").appendint_1(this.f_worstFrameProcessingTime).append_1(" Best: ").appendint_1(this.f_bestFrameProcessingTime).toString_0()
    }
}


