; Generated Code Do Not Modify
; package org.allbinary.game.ag.ai.scroller

class BasePatrolAI extends BasicAI {
    f_maxDistance := JNull
    f_currentDistance := 0
    f_xTotalDistance := 0
    f_lastKeyDirection := 0
    f_keyDirection := 0
    static f_MAX_DISTANCE := JNull
    static f_DIRECTION_ARRAY := JNull
    static f_FIRING_DISTANCE := JNull
    static f_SPEED := JNull

    static __New() {
        if (this.Prototype.__Class != "BasePatrolAI")
            return
        BasePatrolAI.f_MAX_DISTANCE := SmallIntegerSingletonFactory.getInstance_0().getAt_1(2)
        BasePatrolAI.f_DIRECTION_ARRAY := SmallIntegerSingletonFactory.getInstance_0().getAt_1(3)
        BasePatrolAI.f_FIRING_DISTANCE := SmallIntegerSingletonFactory.getInstance_0().getAt_1(4)
        BasePatrolAI.f_SPEED := SmallIntegerSingletonFactory.getInstance_0().getAt_1(5)
    }

    initFields_BasePatrolAI() {
        this.f_lastKeyDirection := Canvas.f_RIGHT
        this.f_keyDirection := Canvas.f_RIGHT
    }
    jinit_BasePatrolAI_3(l_hashtable, l_ownerLayerInterface, l_gameInput) {
        this.jinit_BasicAI_2(l_ownerLayerInterface, l_gameInput)
        this.initFields_BasePatrolAI()
        this.f_maxDistance := l_hashtable.get_1(BasePatrolAI.f_MAX_DISTANCE)
        this.f_currentDistance := this.f_maxDistance.intValue_0()
        return this
    }
    update_0() {
        this.updateTotalDistance_0()
        this.changeDirectionIfReachedPacingAreaMax_0()
    }
    updateTotalDistance_0() {
        l_velocityInterfaceCompositeInterface := this.getOwnerLayerInterface_0()
        l_velocityProperties := l_velocityInterfaceCompositeInterface.getVelocityProperties_0()
        this.f_xTotalDistance := JR.i32(this.f_xTotalDistance + l_velocityProperties.getVelocityXBasicDecimalP_0().getScaled_0())
    }
    changeDirectionIfReachedPacingAreaMax_0() {
        l_mathUtil := MathUtil.getInstance_0()
        l_totalDistance := l_mathUtil.abs_1(this.f_xTotalDistance)
        if ((l_totalDistance > this.f_currentDistance)) {
            this.nextDirection_0()
        }
    }
    nextDirection_0() {
        if ((JR.eq(this.f_lastKeyDirection, Canvas.f_LEFT))) {
            this.f_keyDirection := Canvas.f_RIGHT
            this.f_lastKeyDirection := this.f_keyDirection
            this.f_xTotalDistance := 0
        } else if ((JR.eq(this.f_lastKeyDirection, Canvas.f_RIGHT))) {
            this.f_keyDirection := Canvas.f_LEFT
            this.f_lastKeyDirection := this.f_keyDirection
            this.f_xTotalDistance := 0
        }
    }
    disable_0() {
    }
}


