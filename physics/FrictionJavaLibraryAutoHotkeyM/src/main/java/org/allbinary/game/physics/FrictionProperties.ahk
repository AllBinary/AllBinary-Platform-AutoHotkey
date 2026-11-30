; Generated Code Do Not Modify
; package org.allbinary.game.physics

class FrictionProperties extends JObject {

    initFields_FrictionProperties() {
    }
    jinit_FrictionProperties_0() {
        this.jinit_JObject_0()
        this.initFields_FrictionProperties()
        return this
    }
    friction_2(l_velocityProperties, l_nominator) {
        DragVelocityBehavior.f_instance.reduce_3(l_velocityProperties, l_nominator, FrictionData.getFrictionDenominator_0())
    }
}


