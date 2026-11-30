; Generated Code Do Not Modify
; package org.allbinary.game.layer.geological.resources

class GeologicalGeographicMapCellPositionFactoryInitVisitor extends JObject {
    static jinterfaces := " GeographicMapCellPositionFactoryInitVisitorInterface "

    initFields_GeologicalGeographicMapCellPositionFactoryInitVisitor() {
    }

    jinit_GeologicalGeographicMapCellPositionFactoryInitVisitor_0() {
        this.jinit_JObject_0()
        this.initFields_GeologicalGeographicMapCellPositionFactoryInitVisitor()
        return this
    }
    visit_2(l_tiledLayer, l_cellPosition) {
        l_geologicalGeographicMapCellPosition := (l_cellPosition)
        l_geologicalGeographicMapCellPosition.getGeologicalResource_0().init_0()
    }
}


