; Generated Code Do Not Modify
; package org.allbinary.game.layer

class MultipassWaypointPathRunnable extends WaypointPathRunnableBase {
    f_logUtil := JNull
    f_basicArrayListUtil := JNull
    f_multipassState := JNull
    f_done := false
    f_list := JNull
    f_pathFindingInfo := JNull
    f_FIRST_RUNNABLE := JNull
    f_SECOND_RUNNABLE := JNull
    f_END_RUNNABLE := JNull
    f_ALREADY_ENDED_RUNNABLE := JNull
    f_currentPassRunnable := JNull

    initFields_MultipassWaypointPathRunnable() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_basicArrayListUtil := BasicArrayListUtil.getInstance_0()
        this.f_multipassState := MultipassState().jinit_MultipassState_0()
        this.f_done := false
        this.f_list := this.f_basicArrayListUtil.getImmutableInstance_0()
        this.f_pathFindingInfo := NullUtil.getInstance_0().f_NULL_OBJECT
        this.f_FIRST_RUNNABLE := MultipassWaypointPathRunnable_FirstRunnable().jinit_MultipassWaypointPathRunnable_FirstRunnable_1(this)
        this.f_SECOND_RUNNABLE := MultipassWaypointPathRunnable_SecondRunnable().jinit_MultipassWaypointPathRunnable_SecondRunnable_1(this)
        this.f_END_RUNNABLE := MultipassWaypointPathRunnable_EndRunnable().jinit_MultipassWaypointPathRunnable_EndRunnable_1(this)
        this.f_ALREADY_ENDED_RUNNABLE := MultipassWaypointPathRunnable_MultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1().jinit_MultipassWaypointPathRunnable_MultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1_0()
        this.f_currentPassRunnable := this.f_FIRST_RUNNABLE
    }
    jinit_MultipassWaypointPathRunnable_0() {
        this.jinit_WaypointPathRunnableBase_0()
        this.initFields_MultipassWaypointPathRunnable()
        return this
    }
    setRunning_1(l_isRunning) {
        this.f_runningP := l_isRunning
        if (this.f_runningP) {
            this.reset_0()
            this.f_done := false
        }
    }
    run_0() {
        l_logUtil := LogUtil.getInstance_0()
        try {
            this.f_currentPassRunnable.run_0()
        } catch Any as jcaughtN72279e {
            jcaughtN72279 := JR.caught(jcaughtN72279e)
            if (JR.instanceOf(jcaughtN72279, "Exception")) {
                l_e := jcaughtN72279
            l_commonStrings := CommonStrings.getInstance_0()
            l_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_RUN, l_e)
            this.setRunning_1(false)
            } else {
                throw jcaughtN72279
            }
        }
    }
    reset2_0() {
        this.f_multipassState.f_step := 0
        this.f_multipassState.f_iteration := 0
        this.f_multipassState.f_iteration2 := 0
        this.f_pathFindingInfo := NullUtil.getInstance_0().f_NULL_OBJECT
    }
    finish_0() {
        this.reset2_0()
        this.f_currentPassRunnable := this.f_ALREADY_ENDED_RUNNABLE
        this.f_done := true
    }
    isDone_0() {
        return this.f_done
    }
    reset_0() {
        this.reset2_0()
        this.f_currentPassRunnable := this.f_FIRST_RUNNABLE
        this.f_done := false
    }
    processFirstRunnable_0() {
        try {
            this.f_pathFindingLayer.getWaypointRunnableLogHelper_0().start_1(this.f_pathFindingLayer)
            this.reset2_0()
            l_geographicMapCellPosition := this.f_pathFindingLayer.getCurrentGeographicMapCellPosition_0()
            if ((l_geographicMapCellPosition == JNull)) {
                throw JR.throwable(Exception().jinit_Exception_1("Should never be running here"))
            }
            this.f_pathFindingInfo := this.f_targetPathFindingLayer.getWaypointBehavior_0().getWaypoint_0().getPathFindingInfo_1(l_geographicMapCellPosition)
            l_localPathFindingInfo := this.f_pathFindingInfo
            this.f_list := this.f_targetPathFindingLayer.getWaypointBehavior_0().getWaypoint_0().getPathsList_3(l_geographicMapCellPosition, l_localPathFindingInfo, this.f_multipassState)
            if ((!JR.eq(this.f_list, this.f_basicArrayListUtil.getImmutableInstance_0()))) {
                this.f_END_RUNNABLE.run_0()
            } else {
                this.f_currentPassRunnable := this.f_SECOND_RUNNABLE
            }
        } catch Any as jcaughtN72945e {
            jcaughtN72945 := JR.caught(jcaughtN72945e)
            if (JR.instanceOf(jcaughtN72945, "Exception")) {
                l_e := jcaughtN72945
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_RUN, l_e)
            this.setRunning_1(false)
            this.finish_0()
            } else {
                throw jcaughtN72945
            }
        }
    }
    processSecondRunnable_0() {
        try {
            l_geographicMapCellPosition := this.f_pathFindingLayer.getCurrentGeographicMapCellPosition_0()
            l_localPathFindingInfo := this.f_pathFindingInfo
            this.f_list := this.f_targetPathFindingLayer.getWaypointBehavior_0().getWaypoint_0().getPathsList_3(l_geographicMapCellPosition, l_localPathFindingInfo, this.f_multipassState)
            if ((!JR.eq(this.f_list, this.f_basicArrayListUtil.getImmutableInstance_0()))) {
                this.f_END_RUNNABLE.run_0()
            }
        } catch Any as jcaughtN73655e {
            jcaughtN73655 := JR.caught(jcaughtN73655e)
            if (JR.instanceOf(jcaughtN73655, "Exception")) {
                l_e := jcaughtN73655
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_RUN, l_e)
            this.setRunning_1(false)
            this.finish_0()
            } else {
                throw jcaughtN73655
            }
        }
    }
    processEndRunnable_0() {
        try {
            l_waypointBehavior := this.f_pathFindingLayer.getWaypointBehavior_0()
            l_waypointBehavior.setWaypointPathsList_1(this.f_list)
            this.f_pathFindingLayer.getWaypointRunnableLogHelper_0().end_1(this.f_pathFindingLayer)
        } catch Any as jcaughtN74151e {
            jcaughtN74151 := JR.caught(jcaughtN74151e)
            if (JR.instanceOf(jcaughtN74151, "Exception")) {
                l_e := jcaughtN74151
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_RUN, l_e)
            this.setRunning_1(false)
            } else {
                throw jcaughtN74151
            }
        }
        this.finish_0()
    }
}

class MultipassWaypointPathRunnable_FirstRunnable extends ARunnable {
    f_multipassWaypointPathRunnable := JNull

    initFields_MultipassWaypointPathRunnable_FirstRunnable() {
    }
        jinit_MultipassWaypointPathRunnable_FirstRunnable_1(l_multipassWaypointPathRunnable) {
            this.jinit_ARunnable_0()
            this.initFields_MultipassWaypointPathRunnable_FirstRunnable()
            this.f_multipassWaypointPathRunnable := l_multipassWaypointPathRunnable
            return this
        }
        run_0() {
            this.f_multipassWaypointPathRunnable.processFirstRunnable_0()
        }
}

class MultipassWaypointPathRunnable_SecondRunnable extends ARunnable {
    f_multipassWaypointPathRunnable := JNull

    initFields_MultipassWaypointPathRunnable_SecondRunnable() {
    }
        jinit_MultipassWaypointPathRunnable_SecondRunnable_1(l_multipassWaypointPathRunnable) {
            this.jinit_ARunnable_0()
            this.initFields_MultipassWaypointPathRunnable_SecondRunnable()
            this.f_multipassWaypointPathRunnable := l_multipassWaypointPathRunnable
            return this
        }
        run_0() {
            this.f_multipassWaypointPathRunnable.processSecondRunnable_0()
        }
}

class MultipassWaypointPathRunnable_EndRunnable extends ARunnable {
    f_multipassWaypointPathRunnable := JNull

    initFields_MultipassWaypointPathRunnable_EndRunnable() {
    }
        jinit_MultipassWaypointPathRunnable_EndRunnable_1(l_multipassWaypointPathRunnable) {
            this.jinit_ARunnable_0()
            this.initFields_MultipassWaypointPathRunnable_EndRunnable()
            this.f_multipassWaypointPathRunnable := l_multipassWaypointPathRunnable
            return this
        }
        run_0() {
            this.f_multipassWaypointPathRunnable.processEndRunnable_0()
        }
}

class MultipassWaypointPathRunnable_MultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1 extends ARunnable {

    initFields_MultipassWaypointPathRunnable_MultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1() {
    }
        jinit_MultipassWaypointPathRunnable_MultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1_0() {
            this.jinit_ARunnable_0()
            this.initFields_MultipassWaypointPathRunnable_MultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1()
            return this
        }
        run_0() {
            throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
        }
}


