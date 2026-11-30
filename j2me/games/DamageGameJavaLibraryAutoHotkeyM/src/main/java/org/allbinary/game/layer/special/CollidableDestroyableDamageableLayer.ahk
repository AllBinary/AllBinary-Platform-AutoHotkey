; Generated Code Do Not Modify
; package org.allbinary.game.layer.special

class CollidableDestroyableDamageableLayer extends CollidableCompositeLayer {
    static jinterfaces := " DestroyableInterface DamageableInterface PickupCompositeInterface SpecialGameInputInterface "
    f_groupInterface := JNull
    f_readyForExplosion_2 := false
    f_initWidth := 0
    f_initHeight := 0
    f_initX := 0
    f_initY := 0
    f_initZ := 0
    f_partInterfaceArrayP := JNull
    f_pickupBehavior := JNull
    f_allBinaryGameLayerManagerP := JNull
    f_isDraggable := false
    f_isDragged := false
    f_isDropped := false
    static f_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER := JNull
    static f_READYFOREXPLOSION_17 := "ReadyForExplosion: "

    static __New() {
        if (this.Prototype.__Class != "CollidableDestroyableDamageableLayer")
            return
        CollidableDestroyableDamageableLayer.f_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_CollidableDestroyableDamageableLayer() {
        this.f_partInterfaceArrayP := PartInterfaceUtil.getZeroArray_0()
        this.f_allBinaryGameLayerManagerP := AllBinaryGameLayerManager.getNullInstance_0()
        this.f_isDraggable := false
        this.f_isDragged := false
        this.f_isDropped := false
    }
    static getNullInstance_0() {
        if ((JR.eq(CollidableDestroyableDamageableLayer.f_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            CollidableDestroyableDamageableLayer.f_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER := CollidableDestroyableDamageableLayer().jinit_CollidableDestroyableDamageableLayer_4(BasicGroupFactory.getInstance_0().f_NONE_ARRAY, StringUtil.getInstance_0().f_EMPTY_STRING, RectangleFactory.f_SINGLETON, ViewPositionBase.f_NULL_VIEW_POSITION)
        }
        return CollidableDestroyableDamageableLayer.f_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER
    }
    jinit_CollidableDestroyableDamageableLayer_4(l_groupInterface, l_name, l_layerInfo, l_viewPosition) {
        this.jinit_CollidableCompositeLayer_4(l_name, l_layerInfo, l_viewPosition, CollidableNeverCollideBehaviorFactory.getInstance_0())
        this.initFields_CollidableDestroyableDamageableLayer()
        this.f_initWidth := l_layerInfo.getWidth_0()
        this.f_initHeight := l_layerInfo.getHeight_0()
        this.f_groupInterface := l_groupInterface
        this.f_pickupBehavior := PickupBehavior.getNullInstance_0()
        return this
    }
    initPosition_0() {
        this.setPosition_3(this.f_initX, this.f_initY, this.f_initZ)
    }
    initPositionXYZ_3(l_x, l_y, l_z) {
        this.f_initX := l_x
        this.f_initY := l_y
        this.f_initZ := l_z
    }
    paint_1(l_graphics) {
        super.paint_1(l_graphics)
    }
    damage_2(l_damage, l_damageType) {
        throw JR.throwable(Exception().jinit_Exception_1(this.f_commonStrings.f_NOT_IMPLEMENTED))
    }
    getDamage_1(l_damageType) {
        throw JR.throwable(Exception().jinit_Exception_1(this.f_commonStrings.f_NOT_IMPLEMENTED))
    }
    isDestroyed_0() {
        throw JR.throwable(Exception().jinit_Exception_1(this.f_commonStrings.f_NOT_IMPLEMENTED))
    }
    getGroupInterface_0() {
        return this.f_groupInterface
    }
    setGroupInterface_1(l_teamInterface) {
        this.f_groupInterface := l_teamInterface
    }
    setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager) {
        this.f_allBinaryGameLayerManagerP := l_allBinaryGameLayerManager
        if ((this.f_allBinaryGameLayerManagerP == JNull)) {
            throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
        }
    }
    isReadyForExplosion_0() {
        return this.f_readyForExplosion_2
    }
    setReadyForExplosion_1(l_isReadyForExplosion) {
        this.f_readyForExplosion_2 := l_isReadyForExplosion
    }
    getInitWidth_0() {
        return this.f_initWidth
    }
    getInitHeight_0() {
        return this.f_initHeight
    }
    getInitX_0() {
        return this.f_initX
    }
    getInitY_0() {
        return this.f_initY
    }
    up_0() {
    }
    down_0() {
    }
    right_0() {
    }
    left_0() {
    }
    strafeLeft_0() {
    }
    strafeRight_0() {
    }
    fire_2(l_layerManager, l_gameKeyEvent) {
    }
    special1_2(l_layerManager, l_gameKeyEvent) {
    }
    special2_2(l_layerManager, l_gameKeyEvent) {
    }
    special3_2(l_layerManager, l_gameKeyEvent) {
    }
    special4_2(l_layerManager, l_gameKeyEvent) {
    }
    special5_2(l_layerManager, l_gameKeyEvent) {
    }
    upAnalog_1(l_yAnalogValue) {
    }
    downAnalog_1(l_yAnalogValue) {
    }
    rightAnalog_1(l_xAnalogValue) {
    }
    leftAnalog_1(l_xAnalogValue) {
    }
    rightTrigger_3(l_layerManager, l_gameKeyEvent, l_xAnalogValue) {
    }
    leftTrigger_3(l_layerManager, l_gameKeyEvent, l_xAnalogValue) {
    }
    onDestroyed_1(l_destroyedEvent) {
    }
    getPickupBehavior_0() {
        return this.f_pickupBehavior
    }
    setPickupBehavior_1(l_pickupBehavior) {
        this.f_pickupBehavior := l_pickupBehavior
    }
    addPart_1(l_pickedUpLayerInterfaceFactoryInterface) {
    }
    setPartInterfaceArray_1(l_partInterfaceArray) {
        this.f_partInterfaceArrayP := l_partInterfaceArray
    }
    getPartInterfaceArray_0() {
        return this.f_partInterfaceArrayP
    }
    toStringAppend_1(l_stringBuffer) {
        l_commonSeps := CommonSeps.getInstance_0()
        l_positionStrings := PositionStrings.getInstance_0()
        super.toStringAppend_1(l_stringBuffer)
        l_stringBuffer.append_1(l_commonSeps.f_NEW_LINE)
        l_groupInterfaceArray := this.getGroupInterface_0()
        l_size := l_groupInterfaceArray.Length
        l_index := 0
        jforN81306 := true
        while ((jforN81306 ? (jforN81306 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_stringBuffer.append_1(l_groupInterfaceArray[l_index + 1].toString_0())
            l_stringBuffer.append_1(l_commonSeps.f_COMMA)
        }
        l_pickupBehavior := this.getPickupBehavior_0()
        if ((l_pickupBehavior != JNull)) {
            l_stringBuffer.append_1(l_commonSeps.f_NEW_LINE)
            l_stringBuffer.append_1(l_pickupBehavior.toString_0())
        }
        l_stringBuffer.append_1(l_commonSeps.f_NEW_LINE)
        l_stringBuffer.append_1(CollidableDestroyableDamageableLayer.f_READYFOREXPLOSION_17)
        l_stringBuffer.appendboolean_1(this.f_readyForExplosion_2)
        l_stringBuffer.append_1(l_commonSeps.f_NEW_LINE)
        l_stringBuffer.append_1(this.f_commonStrings.f_INIT)
        l_stringBuffer.append_1(l_commonSeps.f_SPACE)
        l_stringBuffer.append_1(l_positionStrings.f_X_LABEL)
        l_stringBuffer.appendint_1(this.f_initX)
        l_stringBuffer.append_1(l_positionStrings.f_Y_LABEL)
        l_stringBuffer.appendint_1(this.f_initX)
        l_stringBuffer.append_1(l_positionStrings.f_Z_LABEL)
        l_stringBuffer.appendint_1(this.f_initZ)
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        this.toStringAppend_1(l_stringBuffer)
        return l_stringBuffer.toString_0()
    }
}


