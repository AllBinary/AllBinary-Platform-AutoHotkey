; Generated Code Do Not Modify
; package org.allbinary.game.layer.waypoint

class VisualWaypointLayer extends WaypointLayer {

    initFields_VisualWaypointLayer() {
    }
    jinit_VisualWaypointLayer_10(l_remoteInfo, l_parentLayer, l_groupInterface, l_rootName, l_name, l_animationInterfaceFactoryInterface, l_proceduralAnimationInterfaceFactoryInterface, l_rectangle, l_x, l_y) {
        this.jinit_WaypointLayer_10(l_remoteInfo, l_parentLayer, l_groupInterface, l_rootName, l_name, l_animationInterfaceFactoryInterface, l_proceduralAnimationInterfaceFactoryInterface, l_rectangle, l_x, l_y)
        this.initFields_VisualWaypointLayer()
        return this
    }
    createHudPaintable_0() {
        l_rtsLayerHudPaintable := WaypointInfoHudPaintableSingleton.getInstance_0()
        l_rtsLayerHudPaintable.setBasicColorP_1(this.f_allBinaryGameLayerManagerP.getForegroundBasicColor_0())
        l_rtsLayerHudPaintable.setRtsLayer_1(this)
        return l_rtsLayerHudPaintable
    }
    getHudPaintable_0() {
        l_rtsLayerHudPaintable := WaypointInfoHudPaintableSingleton.getInstance_0()
        return l_rtsLayerHudPaintable
    }
}


