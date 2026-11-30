; Generated Code Do Not Modify
; package org.allbinary.game.layer

class RTSLayer2SelectedLogHelper extends RTSLayer2LogHelper {
    f_logUtil := JNull
    f_TRACK_TO_FIRE_OR_MOVE := JNull
    f_BUILDING_CHASE := JNull
    static f_instanceC := JNull

    static __New() {
        if (this.Prototype.__Class != "RTSLayer2SelectedLogHelper")
            return
        RTSLayer2SelectedLogHelper.f_instanceC := RTSLayer2SelectedLogHelper().jinit_RTSLayer2SelectedLogHelper_0()
    }

    initFields_RTSLayer2SelectedLogHelper() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_TRACK_TO_FIRE_OR_MOVE := "trackTo:fireOrMove"
        this.f_BUILDING_CHASE := "buildingChase"
    }

    jinit_RTSLayer2SelectedLogHelper_0() {
        this.jinit_RTSLayer2LogHelper_0()
        this.initFields_RTSLayer2SelectedLogHelper()
        return this
    }
    static getInstance_0() {
        return RTSLayer2SelectedLogHelper.f_instanceC
    }
    steeringUp_1(l_pathFindingLayerInterface) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(l_pathFindingLayerInterface.getName_0()).append_1(" steering - Up").toString_0(), this, this.f_TRACK_TO_FIRE_OR_MOVE)
    }
    steeringFireOrStop_1(l_pathFindingLayerInterface) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(l_pathFindingLayerInterface.getName_0()).append_1(" steering - Fire/All Stop").toString_0(), this, this.f_TRACK_TO_FIRE_OR_MOVE)
    }
    buildingAbove_1(l_pathFindingLayerInterface) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(l_pathFindingLayerInterface.getName_0()).append_1(" Building Above").toString_0(), this, this.f_BUILDING_CHASE)
    }
    buildingChaseLeft_2(l_pathFindingLayerInterface, l_angle) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(l_pathFindingLayerInterface.getName_0()).append_1(" steering - Going Left: ").appendint_1(l_angle).toString_0(), this, this.f_BUILDING_CHASE)
    }
    buildingChaseRight_2(l_pathFindingLayerInterface, l_angle) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(l_pathFindingLayerInterface.getName_0()).append_1(" steering - Going Right: ").appendint_1(l_angle).toString_0(), this, this.f_BUILDING_CHASE)
    }
    buildingDown_1(l_pathFindingLayerInterface) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(l_pathFindingLayerInterface.getName_0()).append_1(" Building Below").toString_0(), this, this.f_BUILDING_CHASE)
    }
    buildingChaseDown_2(l_pathFindingLayerInterface, l_angle) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(l_pathFindingLayerInterface.getName_0()).append_1(" steering - Going Down: ").appendint_1(l_angle).toString_0(), this, this.f_BUILDING_CHASE)
    }
    buildingChaseUp_2(l_pathFindingLayerInterface, l_angle) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(l_pathFindingLayerInterface.getName_0()).append_1(" steering - Going Up: ").appendint_1(l_angle).toString_0(), this, this.f_BUILDING_CHASE)
    }
    buildingLeft_1(l_pathFindingLayerInterface) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(l_pathFindingLayerInterface.getName_0()).append_1(" Building Left").toString_0(), this, this.f_BUILDING_CHASE)
    }
    buildingRight_1(l_pathFindingLayerInterface) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(l_pathFindingLayerInterface.getName_0()).append_1(" Building Right").toString_0(), this, this.f_BUILDING_CHASE)
    }
}


