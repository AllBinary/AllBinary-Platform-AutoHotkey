; Generated Code Do Not Modify
; package org.allbinary.game.ag.ai.scroller

class TimedFireAI extends BasicAI {
    f_maxFireDelayTimeHelper := JNull
    f_delay := 0
    static f_TIME := JNull

    static __New() {
        if (this.Prototype.__Class != "TimedFireAI")
            return
        TimedFireAI.f_TIME := SmallIntegerSingletonFactory.getInstance_0().getAt_1(1)
    }

    initFields_TimedFireAI() {
        this.f_maxFireDelayTimeHelper := TimeDelayHelper().jinit_TimeDelayHelper_1(0)
    }
    jinit_TimedFireAI_3(l_delay, l_ownerLayerInterface, l_gameInput) {
        this.jinit_BasicAI_2(l_ownerLayerInterface, l_gameInput)
        this.initFields_TimedFireAI()
        this.f_delay := l_delay
        return this
    }
    processAI_1(l_allBinaryLayerManager) {
        l_timeFiredInterface := this.getOwnerLayerInterface_0()
        if ((this.f_maxFireDelayTimeHelper.isTime_1(GameTickTimeDelayHelperFactory.getInstance_0().f_startTime) && ((l_timeFiredInterface.getLastFireTime_0() + this.f_maxFireDelayTimeHelper.f_delay) < this.f_maxFireDelayTimeHelper.getStartTime_0()))) {
            super.processKeyAI_1(Canvas.f_KEY_NUM1)
            this.f_maxFireDelayTimeHelper.f_delay := this.f_delay
        }
    }
}


