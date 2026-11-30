; Generated Code Do Not Modify
; package org.allbinary.game.layer

class CollidableVehicleBehavior extends CollidableDestroyableDamageableBehavior {
    f_totalImpactVelocity := 0
    f_halfImpactVelocityX := 0
    f_halfImpactVelocityY := 0

    initFields_CollidableVehicleBehavior() {
        this.f_totalImpactVelocity := 0
    }
    jinit_CollidableVehicleBehavior_1(l_collidable) {
        this.jinit_CollidableDestroyableDamageableBehavior_1(l_collidable)
        this.initFields_CollidableVehicleBehavior()
        return this
    }
    collide_2(l_ownerLayer, l_collidableInterfaceCompositeInterface) {
        l_collisionTypeFactory := CollisionTypeFactory.getInstance_0()
        l_collisionType := l_collidableInterfaceCompositeInterface.getCollidableInferface_0().getCollisionTypeWith_1(l_ownerLayer)
        if ((JR.eq(l_collisionType, l_collisionTypeFactory.f_PICKUP))) {
            l_collidableDestroyableDamageableLayer := (l_ownerLayer)
            l_collidableDestroyableDamageableLayer.getPickupBehavior_0().doPickupLayer_1(l_collidableInterfaceCompositeInterface)
        } else if ((JR.eq(l_collisionType, l_collisionTypeFactory.f_COLLISION))) {
            super.collide_2(l_ownerLayer, l_collidableInterfaceCompositeInterface)
        } else {
            this.collideVehicle_2(l_ownerLayer, l_collidableInterfaceCompositeInterface)
        }
    }
    collideInterface_2(l_ownerLayer, l_collidableInterfaceCompositeInterface) {
        ForcedLogUtil.log_2("Don't Use Interface Version It Is Slower", this)
    }
    collideVehicle_2(l_ownerLayer, l_vehiclePropertiesCompositeInterface) {
        l_ownerVehicleLayerInterface := (l_ownerLayer)
        l_ownerVehicleProperties := l_ownerVehicleLayerInterface.getVehicleProperties_0()
        l_vehicleProperties := l_vehiclePropertiesCompositeInterface.getVehicleProperties_0()
        l_impactVelocityX := (l_ownerVehicleProperties.getVelocityProperties_0().getVelocityXBasicDecimalP_0().getUnscaled_0() - l_vehicleProperties.getVelocityProperties_0().getVelocityXBasicDecimalP_0().getUnscaled_0())
        l_impactVelocityY := (l_ownerVehicleProperties.getVelocityProperties_0().getVelocityYBasicDecimalP_0().getUnscaled_0() - l_vehicleProperties.getVelocityProperties_0().getVelocityYBasicDecimalP_0().getUnscaled_0())
        if ((l_impactVelocityX != 0)) {
            this.f_halfImpactVelocityX := ((l_impactVelocityX >> ((1) & 63)))
            l_ownerVehicleProperties.getVelocityProperties_0().getVelocityXBasicDecimalP_0().addlong_1(this.f_halfImpactVelocityX)
            l_vehicleProperties.getVelocityProperties_0().getVelocityXBasicDecimalP_0().addlong_1(this.f_halfImpactVelocityX)
        } else {
        }
        if ((l_impactVelocityY != 0)) {
            this.f_halfImpactVelocityY := ((l_impactVelocityY >> ((1) & 63)))
            l_ownerVehicleProperties.getVelocityProperties_0().getVelocityYBasicDecimalP_0().addlong_1(this.f_halfImpactVelocityY)
            l_vehicleProperties.getVelocityProperties_0().getVelocityXBasicDecimalP_0().addlong_1(this.f_halfImpactVelocityY)
        } else {
        }
        this.collideFriction_1(l_ownerVehicleLayerInterface)
        this.collideFriction_1(l_vehiclePropertiesCompositeInterface)
        this.f_totalImpactVelocity := (l_impactVelocityX + l_impactVelocityY)
    }
    collideFriction_1(l_vehiclePropertiesCompositeInterface) {
        l_vehicleFrictionProperties := l_vehiclePropertiesCompositeInterface.getVehicleProperties_0().getVehicleFrictionProperties_0()
        l_vehiclePropertiesCompositeInterface.getVehicleProperties_0().getVehicleFrictionProperties_0().friction_2(l_vehiclePropertiesCompositeInterface.getVehicleProperties_0().getVelocityProperties_0(), l_vehicleFrictionProperties.getCrashFrictionNominator_0())
    }
}


