; Generated Code Do Not Modify
; package org.allbinary.game.part.weapon

class BasicWeaponPart extends JObject {
    static jinterfaces := " PartInterface SalvoInterface "
    f_animationInterface := JNull
    f_ownerLayerInterface := JNull
    f_weaponProperties := JNull
    f_scoreableInterface := JNull
    f_relativeRelationship := JNull
    static f_NULL_BASIC_WEAPON_PART := JNull

    static __New() {
        if (this.Prototype.__Class != "BasicWeaponPart")
            return
        BasicWeaponPart.f_NULL_BASIC_WEAPON_PART := BasicWeaponPart.createBasicWeaponPart_1(NullAnimationFactory.getFactoryInstance_0().getInstance_1(0))
    }

    initFields_BasicWeaponPart() {
        this.f_animationInterface := NullAnimationFactory.getFactoryInstance_0().getInstance_1(0)
        this.f_ownerLayerInterface := AllBinaryLayer.f_NULL_ALLBINARY_LAYER
        this.f_weaponProperties := WeaponProperties.f_NULL_WEAPON_PROPERTIES
        this.f_scoreableInterface := NoScoreable.getInstance_0()
        this.f_relativeRelationship := RelativeRelationship.f_NULL_RELATIVE_RELATIONSHIP
    }
    static createBasicWeaponPart_1(l_animationInterface) {
        return BasicWeaponPart().jinit_BasicWeaponPart_5(l_animationInterface, AllBinaryLayer.f_NULL_ALLBINARY_LAYER, WeaponProperties.f_NULL_WEAPON_PROPERTIES, NoScoreable.getInstance_0(), RelativeRelationship.f_NULL_RELATIVE_RELATIONSHIP)
    }
    jinit_BasicWeaponPart_5(l_animationInterface, l_sourceLayerInterface, l_weaponProperties, l_scoreableInterface, l_relativeRelationship) {
        this.jinit_JObject_0()
        this.initFields_BasicWeaponPart()
        this.init_4(l_sourceLayerInterface, l_weaponProperties, l_scoreableInterface, l_relativeRelationship)
        this.setAnimationInterface_1(l_animationInterface)
        return this
    }
    init_4(l_sourceLayerInterface, l_weaponProperties, l_scoreableInterface, l_relativeRelationship) {
        this.setOwnerLayerInterface_1(l_sourceLayerInterface)
        this.setWeaponProperties_1(l_weaponProperties)
        this.f_scoreableInterface := l_scoreableInterface
        this.f_relativeRelationship := l_relativeRelationship
    }
    process_3(l_allbinaryLayerManager, l_angle, l_otherAngle) {
        this.processScore_5(l_allbinaryLayerManager, l_angle, l_otherAngle, this.getWeaponProperties_0(), this.f_scoreableInterface)
    }
    processScore_5(l_allbinaryLayerManager, l_angle, l_otherAngle, l_weaponProperties, l_scoreableInterface) {
        throw JR.throwable(Exception().jinit_Exception_1(CommonStrings.getInstance_0().f_NOT_IMPLEMENTED))
    }
    getOwnerLayerInterface_0() {
        return this.f_ownerLayerInterface
    }
    setOwnerLayerInterface_1(l_ownerLayerInterface) {
        this.f_ownerLayerInterface := l_ownerLayerInterface
    }
    getAnimationInterface_0() {
        return this.f_animationInterface
    }
    setAnimationInterface_1(l_animationInterface) {
        this.f_animationInterface := l_animationInterface
    }
    paint_1(l_graphics) {
        l_viewPosition := this.getOwnerLayerInterface_0().getViewPosition_0()
        l_viewX := l_viewPosition.getX_0()
        l_viewY := l_viewPosition.getY_0()
        this.f_animationInterface.paintXY_3(l_graphics, l_viewX, l_viewY)
    }
    paintThreed_1(l_graphics) {
    }
    getWeaponProperties_0() {
        return this.f_weaponProperties
    }
    setWeaponProperties_1(l_weaponProperties) {
        this.f_weaponProperties := l_weaponProperties
    }
}


