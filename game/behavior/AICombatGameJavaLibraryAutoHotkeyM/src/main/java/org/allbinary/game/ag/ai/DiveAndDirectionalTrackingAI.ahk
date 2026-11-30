; Generated Code Do Not Modify
; package org.allbinary.game.ag.ai

class DiveAndDirectionalTrackingAI extends BasicAI {
    static jinterfaces := " TrackingEventListenerInterface DestroyedEventListenerInterface "
    f_mathUtil := JNull
    f_directionFactory := JNull
    f_gameTickTimeDelayHelper := JNull
    f_timeDelayHelper := JNull
    f_list := JNull
    f_directionalInterface := JNull
    f_velocityInterface := JNull
    f_directionToKeyMap := JNull
    f_initialDropped := false
    f_diveP := false
    f_directionOfTarget := JNull
    f_MIN_DISTANCE := 0
    f_lastTrackingLayerInterface := JNull
    f_artificialIntelligenceInterface := JNull
    f_aiVistor := JNull
    f_lastDirection := JNull

    initFields_DiveAndDirectionalTrackingAI() {
        this.f_mathUtil := MathUtil.getInstance_0()
        this.f_directionFactory := DirectionFactory.getInstance_0()
        this.f_gameTickTimeDelayHelper := GameTickTimeDelayHelperFactory.getInstance_0()
        this.f_timeDelayHelper := TimeDelayHelper().jinit_TimeDelayHelper_1(500)
        this.f_list := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_directionToKeyMap := [Canvas.f_LEFT, Canvas.f_DOWN, Canvas.f_UP, Canvas.f_RIGHT]
        this.f_directionOfTarget := Direction.getInstance_1(0)
        this.f_MIN_DISTANCE := 40
        this.f_lastTrackingLayerInterface := AllBinaryLayer.f_NULL_ALLBINARY_LAYER
        this.f_lastDirection := DirectionFactory.getInstance_0().f_NO_DIRECTION
    }
    jinit_DiveAndDirectionalTrackingAI_4(l_ownerLayerInterface, l_artificialIntelligenceInterface, l_gameInput, l_visitor) {
        this.jinit_BasicAI_2(l_ownerLayerInterface, l_gameInput)
        this.initFields_DiveAndDirectionalTrackingAI()
        this.f_aiVistor := l_visitor
        this.f_artificialIntelligenceInterface := l_artificialIntelligenceInterface
        l_directionalCompositeInterface := this.getOwnerLayerInterface_0()
        this.f_directionalInterface := l_directionalCompositeInterface.getDirectionalInterface_0()
        l_velocityInterfaceCompositeInterface := this.getOwnerLayerInterface_0()
        this.f_velocityInterface := l_velocityInterfaceCompositeInterface.getVelocityProperties_0()
        DestroyedEventHandler.getInstance_0().addListenerInterface_1(this)
        this.init_0()
        return this
    }
    processAI_1(l_allBinaryLayerManager) {
        if (this.isBeyondTarget_0()) {
            this.init_0()
            this.f_velocityInterface.zero_0()
        }
        if ((!this.f_diveP)) {
            this.target_1(l_allBinaryLayerManager)
        } else {
            this.dive_0()
            this.attack_0()
        }
        this.f_list.clear_0()
    }
    init_0() {
        this.f_diveP := false
        this.f_directionOfTarget := DirectionFactory.getInstance_0().f_NOT_BORDERED_WITH
        TrackingEventHandler.getInstance_0().addListenerInterface_1(this)
    }
    target_1(l_allBinaryLayerManager) {
        if ((this.f_list.size_0() == 0)) {
            return
        }
        l_lastTrackingEvent := this.f_list.removeAt_1(0)
        this.f_lastTrackingLayerInterface := l_lastTrackingEvent.getLayerInterface_0()
        l_layerInterface := this.f_lastTrackingLayerInterface
        l_ownerLayerInterface := this.getOwnerLayerInterface_0()
        l_groupArray := l_layerInterface.getGroupInterface_0()
        l_ownerGroupArray := l_ownerLayerInterface.getGroupInterface_0()
        if ((JR.eq(l_groupArray, l_ownerGroupArray))) {
            return
        }
        l_x := this.f_lastTrackingLayerInterface.getXP_0()
        l_y := this.f_lastTrackingLayerInterface.getYP_0()
        l_yDistance := JR.i32(JR.i32(l_ownerLayerInterface.getYP_0() - l_y) - l_ownerLayerInterface.getHeight_0())
        l_xDistance := JR.i32(JR.i32(l_ownerLayerInterface.getXP_0() - l_x) - l_ownerLayerInterface.getWidth_0())
        l_directionFactory := DirectionFactory.getInstance_0()
        if ((this.f_mathUtil.abs_1(l_yDistance) > this.f_mathUtil.abs_1(l_xDistance))) {
            if ((l_yDistance > this.f_MIN_DISTANCE)) {
                this.f_directionOfTarget := l_directionFactory.f_UP
            } else if ((l_yDistance < JR.i32(-(this.f_MIN_DISTANCE)))) {
                this.f_directionOfTarget := l_directionFactory.f_DOWN
            }
        } else {
            if ((l_xDistance > this.f_MIN_DISTANCE)) {
                this.f_directionOfTarget := l_directionFactory.f_LEFT
            } else if ((l_xDistance < JR.i32(-(this.f_MIN_DISTANCE)))) {
                this.f_directionOfTarget := l_directionFactory.f_RIGHT
            }
        }
        if (((!this.f_initialDropped) && (!JR.eq(this.f_directionOfTarget, l_directionFactory.f_NOT_BORDERED_WITH)))) {
            this.drop_0()
        }
        if (this.f_initialDropped) {
            if (((JR.eq(this.f_directionOfTarget, l_directionFactory.f_UP)) || (JR.eq(this.f_directionOfTarget, l_directionFactory.f_DOWN)))) {
                this.verticalTargeting_1(l_x)
            } else if (((JR.eq(this.f_directionOfTarget, l_directionFactory.f_LEFT)) || (JR.eq(this.f_directionOfTarget, l_directionFactory.f_RIGHT)))) {
                this.horizontalTargeting_1(l_y)
            } else {
                this.f_artificialIntelligenceInterface.processAI_1(l_allBinaryLayerManager)
            }
        }
    }
    verticalTargeting_1(l_x) {
        l_ownerLayerInterface := this.getOwnerLayerInterface_0()
        if ((l_ownerLayerInterface.getXP_0() < l_x)) {
            this.moveRight_0()
        }
        if ((l_ownerLayerInterface.getXP_0() > l_x)) {
            this.moveLeft_0()
        }
        if (((l_ownerLayerInterface.getXP_0() > JR.i32(l_x - 3)) && (l_ownerLayerInterface.getXP_0() < JR.i32(l_x + 3)))) {
            this.setDive_0()
        }
    }
    horizontalTargeting_1(l_y) {
        l_ownerLayerInterface := this.getOwnerLayerInterface_0()
        if ((l_ownerLayerInterface.getYP_0() < l_y)) {
            this.moveDown_0()
        }
        if ((l_ownerLayerInterface.getYP_0() > l_y)) {
            this.moveUp_0()
        }
        if (((l_ownerLayerInterface.getYP_0() > JR.i32(l_y - 3)) && (l_ownerLayerInterface.getYP_0() < JR.i32(l_y + 3)))) {
            this.setDive_0()
        }
    }
    setDive_0() {
        this.f_diveP := true
        this.f_velocityInterface.zero_0()
        TrackingEventHandler.getInstance_0().removeListener_1(this)
    }
    moveRight_0() {
        this.setLastDirection_1(this.f_directionFactory.f_RIGHT)
        this.f_directionalInterface.setFrameByDirection_1(this.f_lastDirection)
        this.f_aiVistor.visit_1(this)
    }
    moveLeft_0() {
        this.setLastDirection_1(this.f_directionFactory.f_LEFT)
        this.f_directionalInterface.setFrameByDirection_1(this.f_lastDirection)
        this.f_aiVistor.visit_1(this)
    }
    moveDown_0() {
        this.setLastDirection_1(this.f_directionFactory.f_DOWN)
        this.f_directionalInterface.setFrameByDirection_1(this.f_lastDirection)
        this.f_aiVistor.visit_1(this)
    }
    moveUp_0() {
        this.setLastDirection_1(this.f_directionFactory.f_UP)
        this.f_directionalInterface.setFrameByDirection_1(this.f_lastDirection)
        this.f_aiVistor.visit_1(this)
    }
    dive_0() {
        this.f_directionalInterface.setFrameByDirection_1(this.f_directionOfTarget)
        this.f_aiVistor.visit_1(this)
    }
    attack_0() {
        super.processKeyAI_1(Canvas.f_KEY_NUM1)
    }
    drop_0() {
        if (this.f_timeDelayHelper.isTime_1(this.f_gameTickTimeDelayHelper.f_startTime)) {
            this.f_initialDropped := true
            this.f_aiVistor.visit_1(this)
        }
    }
    isBeyondTarget_0() {
        if ((JR.eq(this.f_directionOfTarget, this.f_directionFactory.f_DOWN))) {
            if ((this.getOwnerLayerInterface_0().getYP_0() > JR.i32(this.f_lastTrackingLayerInterface.getYP_0() + this.f_MIN_DISTANCE))) {
                return true
            } else {
                return false
            }
        } else if ((JR.eq(this.f_directionOfTarget, this.f_directionFactory.f_UP))) {
            if ((this.getOwnerLayerInterface_0().getYP_0() < JR.i32(this.f_lastTrackingLayerInterface.getYP_0() + this.f_MIN_DISTANCE))) {
                return true
            } else {
                return false
            }
        } else if ((JR.eq(this.f_directionOfTarget, this.f_directionFactory.f_RIGHT))) {
            if ((this.getOwnerLayerInterface_0().getXP_0() > JR.i32(this.f_lastTrackingLayerInterface.getXP_0() + this.f_MIN_DISTANCE))) {
                return true
            } else {
                return false
            }
        } else if ((JR.eq(this.f_directionOfTarget, this.f_directionFactory.f_LEFT))) {
            if ((this.getOwnerLayerInterface_0().getXP_0() < JR.i32(this.f_lastTrackingLayerInterface.getXP_0() + this.f_MIN_DISTANCE))) {
                return true
            } else {
                return false
            }
        } else {
            return false
        }
    }
    onEvent_1(l_eventObject) {
        ForcedLogUtil.log_2(EventStrings.getInstance_0().f_PERFORMANCE_MESSAGE, this)
    }
    onMovement_1(l_trackingEvent) {
        this.f_list.add_1(l_trackingEvent)
    }
    onDestroyed_1(l_destroyedEvent) {
        if ((JR.eq(this.getOwnerLayerInterface_0(), l_destroyedEvent.getLayerInterface_0()))) {
            TrackingEventHandler.getInstance_0().removeListener_1(this)
            DestroyedEventHandler.getInstance_0().removeListener_1(this)
        }
    }
    setLastDirection_1(l_lastDirection) {
        this.f_lastDirection := l_lastDirection
        l_value := this.getLastDirection_0().getValue_0()
        if ((l_value < 4)) {
            super.setLastKey_1(this.f_directionToKeyMap[l_value + 1])
        }
    }
    setLastKey_1(l_lastKey) {
        super.setLastKey_1(l_lastKey)
        if ((JR.eq(this.getLastKey_0(), Canvas.f_LEFT))) {
            this.f_lastDirection := DirectionFactory.getInstance_0().f_LEFT
        } else if ((JR.eq(this.getLastKey_0(), Canvas.f_DOWN))) {
            this.f_lastDirection := DirectionFactory.getInstance_0().f_DOWN
        } else if ((JR.eq(this.getLastKey_0(), Canvas.f_UP))) {
            this.f_lastDirection := DirectionFactory.getInstance_0().f_UP
        } else if ((JR.eq(this.getLastKey_0(), Canvas.f_RIGHT))) {
            this.f_lastDirection := DirectionFactory.getInstance_0().f_RIGHT
        }
    }
    getLastDirection_0() {
        return this.f_lastDirection
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(super.toString_0())
        l_stringBuffer.append_1(" LastDirection: ")
        l_stringBuffer.append_1(StringUtil.getInstance_0().toString_1(this.getLastDirection_0()))
        return l_stringBuffer.toString_0()
    }
}


