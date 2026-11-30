; Generated Code Do Not Modify
; package org.allbinary.game.layer.pickup

class PickedUpLayerTypeFactory extends JObject {
    f_NONE := JNull
    f_BEAM := JNull
    f_MINE := JNull
    f_PROJECTILE := JNull
    f_ENHANCEMENT := JNull
    f_MORPH := JNull
    f_PART := JNull
    f_HEAL := JNull
    f_LIFE := JNull
    f_POINTS := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "PickedUpLayerTypeFactory")
            return
        PickedUpLayerTypeFactory.f_instance := PickedUpLayerTypeFactory().jinit_PickedUpLayerTypeFactory_0()
    }

    initFields_PickedUpLayerTypeFactory() {
        this.f_NONE := PickedUpLayerType().jinit_PickedUpLayerType_1(StringUtil.getInstance_0().f_NULL_STRING)
        this.f_BEAM := PickedUpLayerType().jinit_PickedUpLayerType_1("BEAM")
        this.f_MINE := PickedUpLayerType().jinit_PickedUpLayerType_1("MINE")
        this.f_PROJECTILE := PickedUpLayerType().jinit_PickedUpLayerType_1("PROJECTILE")
        this.f_ENHANCEMENT := PickedUpLayerType().jinit_PickedUpLayerType_1("Enhancement")
        this.f_MORPH := PickedUpLayerType().jinit_PickedUpLayerType_1("Morph")
        this.f_PART := PickedUpLayerType().jinit_PickedUpLayerType_1("Part")
        this.f_HEAL := PickedUpLayerType().jinit_PickedUpLayerType_1("Heal")
        this.f_LIFE := PickedUpLayerType().jinit_PickedUpLayerType_1("Life")
        this.f_POINTS := PickedUpLayerType().jinit_PickedUpLayerType_1("Points")
    }

    jinit_PickedUpLayerTypeFactory_0() {
        this.jinit_JObject_0()
        this.initFields_PickedUpLayerTypeFactory()
        return this
    }
    static getInstance_0() {
        return PickedUpLayerTypeFactory.f_instance
    }
}


