; Generated Code Do Not Modify
; package org.allbinary.game.layer

class WaypointPathRunnableBase extends JObject {
    static jinterfaces := " RunnableInterface PriorityRunnable "
    f_layerDistanceUtil := JNull
    f_pathFindingLayer := JNull
    f_targetPathFindingLayer := JNull
    f_priorityP := 0
    f_runningP := false

    initFields_WaypointPathRunnableBase() {
        this.f_layerDistanceUtil := LayerDistanceUtil.getInstance_0()
        this.f_pathFindingLayer := NullPathFindingLayer.f_NULL_PATH_FINDING_LAYER
        this.f_targetPathFindingLayer := NullPathFindingLayer.f_NULL_PATH_FINDING_LAYER
        this.f_priorityP := JInteger.f_MAX_VALUE
    }

    jinit_WaypointPathRunnableBase_0() {
        this.jinit_JObject_0()
        this.initFields_WaypointPathRunnableBase()
        return this
    }
    isRunning_0() {
        return this.f_runningP
    }
    setRunning_1(l_isRunning) {
        this.f_runningP := l_isRunning
    }
    setThread_1(l_thread) {
    }
    setTargetLayer_1(l_waypointLayer) {
        this.f_targetPathFindingLayer := l_waypointLayer
        this.setPriority_0()
    }
    setPriority_0() {
        l_pathFindingLayer := this.f_pathFindingLayer
        l_targetLayer := this.f_targetPathFindingLayer
        if ((l_targetLayer != JNull)) {
            l_distance := this.f_layerDistanceUtil.getDistance_2(l_targetLayer, l_pathFindingLayer)
            l_distanceCategory := JR.idiv(l_distance, 70)
            this.f_priorityP := l_distanceCategory
        }
    }
    getTargetLayer_0() {
        return this.f_targetPathFindingLayer
    }
    setUnitLayer_1(l_unitLayer) {
        this.f_pathFindingLayer := l_unitLayer
    }
    getPriority_0() {
        return this.f_priorityP
    }
    isDone_0() {
        return true
    }
    run_0() {
    }
    reset_0() {
    }
}


