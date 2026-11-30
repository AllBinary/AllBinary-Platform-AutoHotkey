; Generated Code Do Not Modify
; package org.allbinary.game.layer

class CollidableCompositeLayer extends AllBinaryGameLayer {
    static jinterfaces := " CollidableInterfaceCompositeInterface "
    f_collidableInferface := JNull
    static f_NULL_COLLIDABLE_COMPOSITE_LAYER := JNull

    static __New() {
        if (this.Prototype.__Class != "CollidableCompositeLayer")
            return
        CollidableCompositeLayer.f_NULL_COLLIDABLE_COMPOSITE_LAYER := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_CollidableCompositeLayer() {
        this.f_collidableInferface := CollidableNeverCollideBehaviorFactory.getInstance_0().createBehavior_0()
    }
    static getNullInstance_0() {
        if ((JR.eq(CollidableCompositeLayer.f_NULL_COLLIDABLE_COMPOSITE_LAYER, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            CollidableCompositeLayer.f_NULL_COLLIDABLE_COMPOSITE_LAYER := CollidableCompositeLayer().jinit_CollidableCompositeLayer_4(StringUtil.getInstance_0().f_EMPTY_STRING, RectangleFactory.f_SINGLETON, ViewPositionBase.f_NULL_VIEW_POSITION, CollidableNeverCollideBehaviorFactory.getInstance_0())
        }
        return CollidableCompositeLayer.f_NULL_COLLIDABLE_COMPOSITE_LAYER
    }
    jinit_CollidableCompositeLayer_4(l_name, l_layerInfo, l_viewPosition, l_collidableBaseBehaviorFactory) {
        this.jinit_AllBinaryGameLayer_3(l_name, l_layerInfo, l_viewPosition)
        this.initFields_CollidableCompositeLayer()
        if ((!JR.eq(l_collidableBaseBehaviorFactory, CollidableNeverCollideBehaviorFactory.getInstance_0()))) {
            this.setCollidableInferface_1(l_collidableBaseBehaviorFactory.createBehavior_0())
        }
        return this
    }
    getArtificialIntelligenceInterface_0() {
        ForcedLogUtil.log_2(this.f_commonStrings.f_NOT_IMPLEMENTED, this)
        return ArtificialIntelligence.getInstance_0()
    }
    getCollidableInferface_0() {
        return this.f_collidableInferface
    }
    setCollidableInferface_1(l_collidableInferface) {
        this.f_collidableInferface := l_collidableInferface
    }
    implmentsCollidableInterface_0() {
        return true
    }
    toStringAppend_1(l_stringBuffer) {
        l_commonSeps := CommonSeps.getInstance_0()
        super.toStringAppend_1(l_stringBuffer)
        l_stringBuffer.append_1(l_commonSeps.f_NEW_LINE)
        l_stringBuffer.append_1(this.getCollidableInferface_0().toString_0())
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        this.toStringAppend_1(l_stringBuffer)
        return l_stringBuffer.toString_0()
    }
}


