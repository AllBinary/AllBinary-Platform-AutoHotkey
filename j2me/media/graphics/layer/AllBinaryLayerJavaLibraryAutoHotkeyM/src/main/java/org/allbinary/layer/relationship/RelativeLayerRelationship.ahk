; Generated Code Do Not Modify
; package org.allbinary.layer.relationship

class RelativeLayerRelationship extends RelativeRelationship {
    f_layer := JNull

    initFields_RelativeLayerRelationship() {
        this.f_layer := AllBinaryLayer.f_NULL_ALLBINARY_LAYER
    }
    jinit_RelativeLayerRelationship_3(l_layer, l_point, l_typesAllowedList) {
        this.jinit_RelativeRelationship_2(l_point, l_typesAllowedList)
        this.initFields_RelativeLayerRelationship()
        this.f_layer := l_layer
        return this
    }
    getX_0() {
        return (this.f_layer.getXP_0() + super.getX_0())
    }
    getY_0() {
        return (this.f_layer.getYP_0() + super.getY_0())
    }
    getZ_0() {
        return (this.f_layer.getZP_0() + super.getZ_0())
    }
}


