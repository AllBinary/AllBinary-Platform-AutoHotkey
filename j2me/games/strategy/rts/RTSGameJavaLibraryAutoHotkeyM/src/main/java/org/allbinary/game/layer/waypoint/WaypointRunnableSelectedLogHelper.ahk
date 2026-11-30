; Generated Code Do Not Modify
; package org.allbinary.game.layer.waypoint

class WaypointRunnableSelectedLogHelper extends WaypointRunnableLogHelper {
    f_logUtil := JNull
    f_commonStrings := JNull
    static f_instanceC := JNull

    static __New() {
        if (this.Prototype.__Class != "WaypointRunnableSelectedLogHelper")
            return
        WaypointRunnableSelectedLogHelper.f_instanceC := WaypointRunnableSelectedLogHelper().jinit_WaypointRunnableSelectedLogHelper_0()
    }

    initFields_WaypointRunnableSelectedLogHelper() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }

    jinit_WaypointRunnableSelectedLogHelper_0() {
        this.jinit_WaypointRunnableLogHelper_0()
        this.initFields_WaypointRunnableSelectedLogHelper()
        return this
    }
    static getInstance_0() {
        return WaypointRunnableSelectedLogHelper.f_instanceC
    }
    start_1(l_pathFindingLayerInterface) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(l_pathFindingLayerInterface.getName_0()).append_1(this.f_commonStrings.f_START_RUNNABLE).toString_0(), this, this.f_commonStrings.f_RUN)
    }
    end_1(l_pathFindingLayerInterface) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(l_pathFindingLayerInterface.getName_0()).append_1(this.f_commonStrings.f_END_RUNNABLE).toString_0(), this, this.f_commonStrings.f_RUN)
    }
}


