; Generated Code Do Not Modify
; package org.allbinary.game.ag.ai.scroller

class PacePatrolAI extends BasePatrolAI {
    static jinterfaces := " TrackingEventListenerInterface "
    f_trackingList := JNull
    f_firingDistance := 0
    f_isFollowLimitedByTerrain := false

    initFields_PacePatrolAI() {
        this.f_isFollowLimitedByTerrain := false
    }
    jinit_PacePatrolAI_3(l_hashtable, l_ownerLayerInterface, l_gameInput) {
        this.jinit_BasePatrolAI_3(l_hashtable, l_ownerLayerInterface, l_gameInput)
        this.initFields_PacePatrolAI()
        TrackingEventHandler.getInstance_0().addListenerInterface_1(this)
        this.f_trackingList := BasicArrayListD().jinit_BasicArrayListD_0()
        return this
    }
    processAI_1(l_allBinaryLayerManager) {
        this.update_0()
        l_direction := this.setFiringDirectionForTargetIfInRange_0()
        l_directionFactory := DirectionFactory.getInstance_0()
        if ((JR.eq(l_direction, l_directionFactory.f_LEFT))) {
            if (((!JR.eq(this.f_lastKeyDirection, this.f_keyDirection)) || (!this.f_isFollowLimitedByTerrain))) {
                super.processKeyAI_1(Canvas.f_LEFT)
            }
            this.f_keyDirection := Canvas.f_LEFT
            this.f_lastKeyDirection := this.f_keyDirection
            this.f_xTotalDistance := 0
            super.processKeyAI_1(Canvas.f_KEY_NUM1)
        } else if ((JR.eq(l_direction, l_directionFactory.f_RIGHT))) {
            if (((!JR.eq(this.f_lastKeyDirection, this.f_keyDirection)) || (!this.f_isFollowLimitedByTerrain))) {
                super.processKeyAI_1(Canvas.f_RIGHT)
            }
            this.f_keyDirection := Canvas.f_RIGHT
            this.f_lastKeyDirection := this.f_keyDirection
            this.f_xTotalDistance := 0
            super.processKeyAI_1(Canvas.f_KEY_NUM1)
        } else {
            super.processKeyAI_1(this.f_keyDirection)
        }
    }
    setFiringDirectionForTargetIfInRange_0() {
        l_directionFactory := DirectionFactory.getInstance_0()
        l_ownerLayerInterface := this.getOwnerLayerInterface_0()
        l_direction := l_directionFactory.f_NOT_BORDERED_WITH
        l_lastTrackingEvent := JNull
        l_lastTrackingLayerInterface := JNull
        l_directionCompositeInterface := JNull
        l_size := this.f_trackingList.size_0()
        l_index := 0
        jforN79282 := true
        while ((jforN79282 ? (jforN79282 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_lastTrackingEvent := this.f_trackingList.get_1(0)
            l_lastTrackingLayerInterface := l_lastTrackingEvent.getLayerInterface_0()
            l_x := l_lastTrackingLayerInterface.getXP_0()
            l_y := l_lastTrackingLayerInterface.getYP_0()
            l_yDistance := JR.i32(JR.i32(l_ownerLayerInterface.getYP_0() - l_y) - l_ownerLayerInterface.getHeight_0())
            l_xDistance := JR.i32(JR.i32(l_ownerLayerInterface.getXP_0() - l_x) - l_ownerLayerInterface.getWidth_0())
            l_absXDistance := Math.abs_1(l_xDistance)
            l_absYDistance := Math.abs_1(l_yDistance)
            if ((l_absYDistance <= 100)) {
                if ((l_absXDistance < JR.idiv(this.getFiringDistance_0(), 2))) {
                    l_directionCompositeInterface := this.getOwnerLayerInterface_0()
                    if (((l_xDistance < 0) && (JR.eq(l_directionCompositeInterface.getDirection_0(), l_directionFactory.f_RIGHT)))) {
                        l_direction := l_directionFactory.f_RIGHT
                    } else if (((l_xDistance > 0) && (JR.eq(l_directionCompositeInterface.getDirection_0(), l_directionFactory.f_LEFT)))) {
                        l_direction := l_directionFactory.f_LEFT
                    }
                }
            }
        }
        return l_direction
    }
    disable_0() {
    }
    onEvent_1(l_eventObject) {
        ForcedLogUtil.log_2(EventStrings.getInstance_0().f_PERFORMANCE_MESSAGE, this)
    }
    onMovement_1(l_trackingEvent) {
        this.f_trackingList.clear_0()
        this.f_trackingList.add_1(l_trackingEvent)
    }
    getFiringDistance_0() {
        return this.f_firingDistance
    }
    setFiringDistance_1(l_firingDistance) {
        this.f_firingDistance := l_firingDistance
    }
}


