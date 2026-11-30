; Generated Code Do Not Modify
; package org.allbinary.game.ag.ai

class BoundBounceAI extends BasicAI {
    f_currentRelativeAngle := 0
    f_layerBounds := JNull
    f_boundsVisitorInterface := JNull

    initFields_BoundBounceAI() {
        this.f_currentRelativeAngle := 0
    }
    jinit_BoundBounceAI_4(l_ownerLayerInterface, l_gameInput, l_layerBounds, l_boundsVisitorInterface) {
        this.jinit_BasicAI_2(l_ownerLayerInterface, l_gameInput)
        this.initFields_BoundBounceAI()
        this.f_layerBounds := l_layerBounds
        this.f_boundsVisitorInterface := l_boundsVisitorInterface
        return this
    }
    paint_1(l_graphics) {
        l_rectange := this.f_layerBounds.getRectangleP_0()
        l_graphics.drawRect_4(l_rectange.getPoint_0().getX_0(), l_rectange.getPoint_0().getY_0(), l_rectange.getWidth_0(), l_rectange.getHeight_0())
    }
    processAI_1(l_allBinaryLayerManager) {
        this.f_layerBounds.visit_1(this.f_boundsVisitorInterface)
    }
}


