; Generated Code Do Not Modify
; package org.allbinary.layer

class AllBinaryLayer extends Layer {
    static jinterfaces := " LayerInterface "
    f_viewPositionEvent := JNull
    f_halfWidth := 0
    f_halfHeight := 0
    f_name := JNull
    f_viewPosition := JNull
    static f_NULL_ALLBINARY_LAYER := JNull
    static f_TYPE := "Type: "

    static __New() {
        if (this.Prototype.__Class != "AllBinaryLayer")
            return
        AllBinaryLayer.f_NULL_ALLBINARY_LAYER := AllBinaryLayer().jinit_AllBinaryLayer_3(StringUtil.getInstance_0().f_EMPTY_STRING, RectangleFactory.f_SINGLETON, ViewPositionBase.f_NULL_VIEW_POSITION)
    }

    initFields_AllBinaryLayer() {
        this.f_viewPositionEvent := ViewPositionEvent().jinit_ViewPositionEvent_1(this)
        this.f_viewPosition := ViewPositionBase.f_NULL_VIEW_POSITION
    }
    jinit_AllBinaryLayer_3(l_name, l_rectangle, l_viewPosition) {
        this.jinit_Layer_2(l_rectangle.getWidth_0(), l_rectangle.getHeight_0())
        this.initFields_AllBinaryLayer()
        l_localName := JNull
        l_localName := StringMaker().jinit_StringMaker_0().append_1(l_name).append_1(CommonSeps.getInstance_0().f_COLON).append_1(JInteger.toHexString_1(TsUtil.getInstance_0().hashCode_1(this))).toString_0()
        this.f_name := l_localName
        l_point := l_rectangle.getPoint_0()
        this.setPosition_3(l_point.getX_0(), l_point.getY_0(), l_point.getZ_0())
        this.setHalfWidth_1(((this.getWidth_0() >> ((1) & 31))))
        this.setHalfHeight_1(((this.getHeight_0() >> ((1) & 31))))
        this.f_viewPosition := l_viewPosition
        this.f_viewPosition.setAllbinaryLayer_1(this)
        return this
    }
    setPosition_3(l_x, l_y, l_z) {
        super.setPosition_3(l_x, l_y, l_z)
    }
    moveDXYZ_3(l_dx, l_dy, l_dz) {
        super.moveDXYZ_3(l_dx, l_dy, l_dz)
    }
    getXP_0() {
        return super.getXP_0()
    }
    getYP_0() {
        return super.getYP_0()
    }
    getZP_0() {
        return super.getZP_0()
    }
    getWidth_0() {
        return super.getWidth_0()
    }
    getHeight_0() {
        return super.getHeight_0()
    }
    setVisible_1(l_visible) {
        super.setVisible_1(l_visible)
    }
    isVisible_0() {
        return super.isVisible_0()
    }
    paint_1(l_graphics) {
        super.paint_1(l_graphics)
    }
    onChangeEvent_1(l_layerManagerEvent) {
    }
    paintThreed_1(l_graphics) {
    }
    getX2_0() {
        return JR.i32(this.getXP_0() + this.getWidth_0())
    }
    getY2_0() {
        return JR.i32(this.getYP_0() + this.getHeight_0())
    }
    getZ2_0() {
        return JR.i32(((this.getZP_0() + this.getDepth_0())))
    }
    getName_0() {
        return this.f_name
    }
    setHalfWidth_1(l_halfWidth) {
        this.f_halfWidth := l_halfWidth
    }
    getHalfWidth_0() {
        return this.f_halfWidth
    }
    setHalfHeight_1(l_halfHeight) {
        this.f_halfHeight := l_halfHeight
    }
    getHalfHeight_0() {
        return this.f_halfHeight
    }
    getHalfDepth_0() {
        return JR.idiv(JR.i32(this.getDepth_0()), 2)
    }
    getViewPosition_0() {
        return this.f_viewPosition
    }
    setViewPosition_1(l_viewPosition) {
        this.f_viewPosition := l_viewPosition
    }
    getGroupInterface_0() {
        return BasicGroupFactory.getInstance_0().f_NONE_ARRAY
    }
    implmentsTickableInterface_0() {
        return false
    }
    implmentsGameInputInterface_0() {
        return false
    }
    implmentsArtificialIntelligenceCompositeInterface_0() {
        return false
    }
    implmentsCollidableInterface_0() {
        return false
    }
    implementsThreedInterface_0() {
        return OpenGLFeatureUtil.getInstance_0().isAnyThreed_0()
    }
    getType_0() {
        return JR.i32(-(1))
    }
    getMultiPlayerType_0() {
        return JR.i32(-(1))
    }
    toStringAppend_1(l_stringBuffer) {
        l_commonSeps := CommonSeps.getInstance_0()
        l_positionStrings := PositionStrings.getInstance_0()
        l_commonLabels := CommonLabels.getInstance_0()
        l_stringBuffer.append_1(this.getName_0())
        l_stringBuffer.append_1(l_commonSeps.f_COLON)
        l_stringBuffer.append_1(AllBinaryLayer.f_TYPE)
        l_stringBuffer.appendint_1(this.getType_0())
        l_stringBuffer.append_1(l_commonSeps.f_SPACE)
        l_stringBuffer.append_1(l_positionStrings.f_X_LABEL)
        l_stringBuffer.appendint_1(this.getXP_0())
        l_stringBuffer.append_1(l_commonSeps.f_SPACE)
        l_stringBuffer.append_1(l_positionStrings.f_Y_LABEL)
        l_stringBuffer.appendint_1(this.getYP_0())
        l_stringBuffer.append_1(l_commonSeps.f_SPACE)
        l_stringBuffer.append_1(l_positionStrings.f_Z_LABEL)
        l_stringBuffer.appendint_1(this.getZP_0())
        l_stringBuffer.append_1(l_commonSeps.f_SPACE)
        l_stringBuffer.append_1(l_commonLabels.f_WIDTH_LABEL)
        l_stringBuffer.appendint_1(this.getWidth_0())
        l_stringBuffer.append_1(l_commonSeps.f_SPACE)
        l_stringBuffer.append_1(l_commonLabels.f_HEIGHT_LABEL)
        l_stringBuffer.appendint_1(this.getHeight_0())
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        this.toStringAppend_1(l_stringBuffer)
        return l_stringBuffer.toString_0()
    }
}


