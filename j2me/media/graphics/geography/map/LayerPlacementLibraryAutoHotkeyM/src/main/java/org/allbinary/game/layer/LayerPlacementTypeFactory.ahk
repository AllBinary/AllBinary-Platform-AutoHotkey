; Generated Code Do Not Modify
; package org.allbinary.game.layer

class LayerPlacementTypeFactory extends JObject {
    f_MAP := JNull
    f_LEFT := JNull
    f_DOWN := JNull
    f_UP := JNull
    f_RIGHT := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "LayerPlacementTypeFactory")
            return
        LayerPlacementTypeFactory.f_instance := LayerPlacementTypeFactory().jinit_LayerPlacementTypeFactory_0()
    }

    initFields_LayerPlacementTypeFactory() {
        this.f_MAP := LayerPlacementType().jinit_LayerPlacementType_1(JInteger.f_MAX_VALUE)
        this.f_LEFT := LayerPlacementType().jinit_LayerPlacementType_1(DirectionFactory.getInstance_0().f_LEFT.getValue_0())
        this.f_DOWN := LayerPlacementType().jinit_LayerPlacementType_1(DirectionFactory.getInstance_0().f_DOWN.getValue_0())
        this.f_UP := LayerPlacementType().jinit_LayerPlacementType_1(DirectionFactory.getInstance_0().f_UP.getValue_0())
        this.f_RIGHT := LayerPlacementType().jinit_LayerPlacementType_1(DirectionFactory.getInstance_0().f_RIGHT.getValue_0())
    }

    jinit_LayerPlacementTypeFactory_0() {
        this.jinit_JObject_0()
        this.initFields_LayerPlacementTypeFactory()
        return this
    }
    static getInstance_0() {
        return LayerPlacementTypeFactory.f_instance
    }
}


