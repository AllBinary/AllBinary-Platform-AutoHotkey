; Generated Code Do Not Modify
; package org.allbinary.game.layer.waypoint

class WaypointLayer extends AdvancedRTSGameLayer {

    initFields_WaypointLayer() {
    }
    jinit_WaypointLayer_10(l_remoteInfo, l_parentLayer, l_groupInterface, l_rootName, l_name, l_animationInterfaceFactoryInterface, l_proceduralAnimationInterfaceFactoryInterface, l_rectangle, l_x, l_y) {
        this.jinit_AdvancedRTSGameLayer_18(l_remoteInfo, l_parentLayer, AdvancedRTSProperties.createProperties_0(), l_groupInterface, l_rootName, l_name, Health().jinit_Health_1(1000), NullRTSFormInputFactory.getInstance_0(), l_animationInterfaceFactoryInterface, l_animationInterfaceFactoryInterface, l_animationInterfaceFactoryInterface, l_animationInterfaceFactoryInterface, l_animationInterfaceFactoryInterface, l_proceduralAnimationInterfaceFactoryInterface, l_rectangle, l_x, l_y, TileLayerPositionIntoViewPosition().jinit_TileLayerPositionIntoViewPosition_0())
        this.initFields_WaypointLayer()
        this.setCollidableInferface_1(CollidableWaypointBehavior().jinit_CollidableWaypointBehavior_1(true))
        this.getWaypointBehavior_0().setWaypoint_1(Waypoint().jinit_Waypoint_2(this, AttackSound.getInstance_0()))
        this.setAnimationInterface_1(this.f_indexedButShouldBeRotationAnimationInterface)
        return this
    }
    construct_1(l_rtsPlayerLayerInterface) {
        this.f_percentCompleteP := 100
        this.initVisibility_1(l_rtsPlayerLayerInterface)
    }
    paint_1(l_graphics) {
        if (this.isVisible_0()) {
            super.paint_1(l_graphics)
        }
    }
    processTick_1(l_allBinaryLayerManager) {
        try {
            this.f_indexedButShouldBeRotationAnimationInterface.nextFrame_0()
        } catch Any as jcaughtN79855e {
            jcaughtN79855 := JR.caught(jcaughtN79855e)
            if (JR.instanceOf(jcaughtN79855, "Exception")) {
                l_e := jcaughtN79855
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "processTick", l_e)
            } else {
                throw jcaughtN79855
            }
        }
    }
    damage_2(l_damage, l_damageType) {
    }
    getDamage_1(l_damageType) {
        return 0
    }
    setDestroyed_1(l_destroyed) {
        super.setDestroyed_1(l_destroyed)
        if (this.isDestroyed_0()) {
            WaypointCellPositionHistory.getInstance_0().removeLayer_1(this)
        }
    }
    getType_0() {
        return WaypointLayer.getStaticType_0()
    }
    static getStaticType_0() {
        return 4
    }
    isSelfUpgradeable_0() {
        return false
    }
}


