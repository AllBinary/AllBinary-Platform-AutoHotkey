; Generated Code Do Not Modify
; package org.allbinary.game.layer

class AllBinaryGameLayer extends AllBinaryLayer {
    static jinterfaces := " ViewPositionEventListenerInterface OpenGLSurfaceChangedInterface "
    f_commonStrings := JNull
    f_basicSetColorUtil := JNull
    f_RED := JNull
    f_paintable := JNull
    f_gameKeyEventList := JNull

    initFields_AllBinaryGameLayer() {
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_basicSetColorUtil := BasicColorSetUtil.getInstance_0()
        this.f_RED := BasicColorFactory.getInstance_0().f_RED
        this.f_paintable := AllBinaryGameLayer.createPaintable_0()
        this.f_gameKeyEventList := BasicArrayListD().jinit_BasicArrayListD_0()
    }
    static createPaintable_0() {
        if (SWTUtil.f_isSWT) {
            return SWTBlackPaintable().jinit_SWTBlackPaintable_0()
        }
        return NullPaintable.getInstance_0()
    }
    jinit_AllBinaryGameLayer_3(l_name, l_layerInfo, l_viewPosition) {
        this.jinit_AllBinaryLayer_3(l_name, l_layerInfo, l_viewPosition)
        this.initFields_AllBinaryGameLayer()
        return this
    }
    set_1(l_gl) {
        throw JR.throwable(Exception().jinit_Exception_1(this.f_commonStrings.f_NOT_IMPLEMENTED))
    }
    move_0() {
    }
    getGameKeyEventList_0() {
        return this.f_gameKeyEventList
    }
    processInput_1(l_allBinaryLayerManager) {
        throw JR.throwable(Exception().jinit_Exception_1(this.f_commonStrings.f_NOT_IMPLEMENTED))
    }
    processTick_1(l_allBinaryLayerManager) {
        throw JR.throwable(Exception().jinit_Exception_1(this.f_commonStrings.f_NOT_IMPLEMENTED))
    }
    onEvent_1(l_eventObject) {
        ForcedLogUtil.log_2(EventStrings.getInstance_0().f_PERFORMANCE_MESSAGE, this)
    }
    onViewPositionChangeEvent_0() {
        this.onChangeEvent_1(this.f_viewPositionEvent)
    }
    onChangeEvent_1(l_layerManagerEvent) {
        if (GameLayerUtil.isOnScreen_1(this)) {
            this.setVisible_1(true)
        } else {
            this.setVisible_1(false)
        }
    }
    paintFirst_1(l_graphics) {
        this.f_paintable.paint_1(l_graphics)
    }
    paintDebug_1(l_graphics) {
        l_viewPosition := this.getViewPosition_0()
        l_viewX := l_viewPosition.getX_0()
        l_viewY := l_viewPosition.getY_0()
        this.f_basicSetColorUtil.setBasicColorP_2(l_graphics, this.f_RED)
        l_graphics.drawRect_4(l_viewX, l_viewY, this.getWidth_0(), this.getHeight_0())
    }
    setWidth_1(l_width) {
        super.setLayerWidth_1(l_width)
        this.setHalfWidth_1((l_width >> ((1) & 31)))
    }
    setHeight_1(l_height) {
        super.setLayerHeight_1(l_height)
        this.setHalfHeight_1((l_height >> ((1) & 31)))
    }
}


