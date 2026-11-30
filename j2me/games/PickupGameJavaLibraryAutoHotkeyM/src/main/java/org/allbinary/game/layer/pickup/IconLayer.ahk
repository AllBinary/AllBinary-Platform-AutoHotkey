; Generated Code Do Not Modify
; package org.allbinary.game.layer.pickup

class IconLayer extends AllBinaryLayer {
    f_animationInterface := JNull
    static f_NULL_ICON_LAYER := JNull

    static __New() {
        if (this.Prototype.__Class != "IconLayer")
            return
        IconLayer.f_NULL_ICON_LAYER := IconLayer().jinit_IconLayer_3(NullAnimationFactory.getFactoryInstance_0().getInstance_1(0), 0, 0)
    }

    initFields_IconLayer() {
    }
    jinit_IconLayer_3(l_animationInterface, l_width, l_height) {
        this.jinit_AllBinaryLayer_3(StringUtil.getInstance_0().f_EMPTY_STRING, Rectangle().jinit_Rectangle_3(PointFactory.getInstance_0().f_ZERO_ZERO, l_width, l_height), ViewPosition.getInstanceD_0())
        this.initFields_IconLayer()
        this.f_animationInterface := l_animationInterface
        return this
    }
    paint_1(l_graphics) {
        this.f_animationInterface.paintXY_3(l_graphics, this.f_x, this.f_y)
    }
    paintThreed_1(l_graphics) {
        this.f_animationInterface.paintThreedXYZ_4(l_graphics, this.f_x, this.f_y, this.f_z)
    }
    getAnimationInterface_0() {
        return this.f_animationInterface
    }
}


