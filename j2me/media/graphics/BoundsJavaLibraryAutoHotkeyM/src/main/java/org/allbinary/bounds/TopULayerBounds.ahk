; Generated Code Do Not Modify
; package org.allbinary.bounds

class TopULayerBounds extends LayerBounds {

    initFields_TopULayerBounds() {
    }
    jinit_TopULayerBounds_1(l_rectangle) {
        this.jinit_LayerBounds_1(l_rectangle)
        this.initFields_TopULayerBounds()
        return this
    }
    visit_1(l_boundsVisitorInterface) {
        if ((l_boundsVisitorInterface.getX_0() > this.f_rectangle.getMaxX_0())) {
            l_boundsVisitorInterface.maxX_0()
        }
        if ((l_boundsVisitorInterface.getX_0() < this.f_rectangle.getPoint_0().getX_0())) {
            l_boundsVisitorInterface.minX_0()
        }
        if ((l_boundsVisitorInterface.getY_0() < this.f_rectangle.getPoint_0().getY_0())) {
            l_boundsVisitorInterface.minY_0()
        }
    }
}


