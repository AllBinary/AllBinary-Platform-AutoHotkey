; Generated Code Do Not Modify
; package org.allbinary.game.layer

class WaypointPathRunnable extends WaypointPathRunnableBase {
    f_logUtil := JNull

    initFields_WaypointPathRunnable() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_WaypointPathRunnable_0() {
        this.jinit_WaypointPathRunnableBase_0()
        this.initFields_WaypointPathRunnable()
        return this
    }
    run_0() {
        try {
            this.f_pathFindingLayer.getWaypointRunnableLogHelper_0().start_1(this.f_pathFindingLayer)
            l_waypointBehavior := this.f_pathFindingLayer.getWaypointBehavior_0()
            l_geographicMapCellPosition := this.f_pathFindingLayer.getCurrentGeographicMapCellPosition_0()
            if ((l_geographicMapCellPosition == JNull)) {
                throw JR.throwable(Exception().jinit_Exception_1("Should never be running here"))
            }
            l_waypointBehavior.setWaypointPathsList_1(this.f_targetPathFindingLayer.getWaypointBehavior_0().getWaypoint_0().getPathsListRunnable_1(l_geographicMapCellPosition))
            this.f_pathFindingLayer.getWaypointRunnableLogHelper_0().end_1(this.f_pathFindingLayer)
            JThread.sleep_1((15 + ((this.f_priorityP * 2))))
        } catch Any as jcaughtN71616e {
            jcaughtN71616 := JR.caught(jcaughtN71616e)
            if (JR.instanceOf(jcaughtN71616, "Exception")) {
                l_e := jcaughtN71616
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_RUN, l_e)
            this.setRunning_1(false)
            } else {
                throw jcaughtN71616
            }
        }
    }
    isDone_0() {
        return true
    }
}


