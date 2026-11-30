; Generated Code Do Not Modify
; package org.allbinary.game.media.graphics.geography.map.racetrack

class SimplePathFinderGraphVisitorFactory extends PathFinderGraphVisitorFactoryBase {
    f_edgeMinimum := 0
    f_minPathWeight := 0
    f_maxPathWeight := 0

    initFields_SimplePathFinderGraphVisitorFactory() {
    }
    jinit_SimplePathFinderGraphVisitorFactory_3(l_edgeMinimum, l_minPathWeight, l_maxPathWeight) {
        this.jinit_PathFinderGraphVisitorFactoryBase_0()
        this.initFields_SimplePathFinderGraphVisitorFactory()
        this.f_edgeMinimum := l_edgeMinimum
        this.f_minPathWeight := l_minPathWeight
        this.f_maxPathWeight := l_maxPathWeight
        return this
    }
    getInstance_1(l_geographicMapInterface) {
        return BasePathFinderGraphVisitor().jinit_BasePathFinderGraphVisitor_4(l_geographicMapInterface, this.f_edgeMinimum, this.f_minPathWeight, this.f_maxPathWeight)
    }
}


