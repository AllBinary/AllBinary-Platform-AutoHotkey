; Generated Code Do Not Modify
; package org.allbinary.view

class CenterStaticViewPositionFactory extends JObject {

    initFields_CenterStaticViewPositionFactory() {
    }
    jinit_CenterStaticViewPositionFactory_0() {
        this.jinit_JObject_0()
        this.initFields_CenterStaticViewPositionFactory()
        return this
    }
    getInstance_1(l_z) {
        l_displayInfoSingleton := DisplayInfoSingleton.getInstance_0()
        return StaticViewPosition().jinit_StaticViewPosition_3(((l_displayInfoSingleton.getLastWidth_0() >> ((1) & 31))), ((l_displayInfoSingleton.getLastHeight_0() >> ((1) & 31))), l_z)
    }
}


