; Generated Code Do Not Modify
; package org.allbinary.game.layer

class RTSLayerSelectedLogHelper extends RTSLayerLogHelper {
    f_logUtil := JNull
    f_commonSeps := JNull
    f_positionStrings := JNull
    f_TRACKTO_TURNTO := JNull
    static f_instanceC := JNull

    static __New() {
        if (this.Prototype.__Class != "RTSLayerSelectedLogHelper")
            return
        RTSLayerSelectedLogHelper.f_instanceC := RTSLayerSelectedLogHelper().jinit_RTSLayerSelectedLogHelper_0()
    }

    initFields_RTSLayerSelectedLogHelper() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonSeps := CommonSeps.getInstance_0()
        this.f_positionStrings := PositionStrings.getInstance_0()
        this.f_TRACKTO_TURNTO := "trackTo:turnTo"
    }

    jinit_RTSLayerSelectedLogHelper_0() {
        this.jinit_RTSLayerLogHelper_0()
        this.initFields_RTSLayerSelectedLogHelper()
        return this
    }
    static getInstance_0() {
        return RTSLayerSelectedLogHelper.f_instanceC
    }
    setClosestGeographicMapCellHistory_2(l_associatedAdvancedRTSGameLayer, l_pathsList) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(l_associatedAdvancedRTSGameLayer.getName_0())
        l_stringBuffer.append_1(this.f_commonSeps.f_SPACE)
        l_stringBuffer.append_1(CommonLabels.getInstance_0().f_START)
        l_stringBuffer.appendint_1(l_pathsList.size_0())
        l_stringBuffer.append_1(" -> ")
        l_stringBuffer.append_1(StringUtil.getInstance_0().toString_1(l_pathsList))
        this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "selected: setClosestGeographicMapCellHistory")
    }
    trackTo_5(l_associatedAdvancedRTSGameLayer, l_nextUnvisitedPathGeographicMapCellPosition, l_dx, l_dy, l_reason) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(l_associatedAdvancedRTSGameLayer.getName_0())
        l_stringBuffer.append_1(this.f_commonSeps.f_SPACE)
        l_stringBuffer.append_1(StringUtil.getInstance_0().toString_1(l_nextUnvisitedPathGeographicMapCellPosition))
        l_stringBuffer.append_1(this.f_positionStrings.f_DX_LABEL)
        l_stringBuffer.appendint_1(l_dx)
        l_stringBuffer.append_1(this.f_commonSeps.f_SPACE)
        l_stringBuffer.append_1(this.f_positionStrings.f_DY_LABEL)
        l_stringBuffer.appendint_1(l_dy)
        l_stringBuffer.append_1(this.f_commonSeps.f_SPACE)
        l_stringBuffer.append_1(l_reason)
        this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "selected: trackTo")
    }
    turnTo_8(l_associatedAdvancedRTSGameLayer, l_dx, l_dy, l_angleInfo, l_angle, l_movementAngle, l_evading, l_targetAngle) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(l_associatedAdvancedRTSGameLayer.getName_0())
        l_stringBuffer.append_1(" steering - ")
        l_stringBuffer.append_1(this.f_positionStrings.f_DX_LABEL)
        l_stringBuffer.appendint_1(l_dx)
        l_stringBuffer.append_1(this.f_commonSeps.f_SPACE)
        l_stringBuffer.append_1(this.f_positionStrings.f_DY_LABEL)
        l_stringBuffer.appendint_1(l_dy)
        l_stringBuffer.append_1(" angle: ")
        l_stringBuffer.appendint_1(l_angle)
        l_stringBuffer.append_1(" movementAngle: ")
        l_stringBuffer.append_1(l_movementAngle.f_name)
        l_stringBuffer.append_1(this.f_commonSeps.f_FORWARD_SLASH)
        l_stringBuffer.appendshort_1(l_movementAngle.getValue_0())
        if ((l_angleInfo != JNull)) {
            l_angleIncrement := l_angleInfo.getAngleIncrementInfo_0().getAngleIncrement_0()
            l_stringBuffer.append_1(" angleIncrement: ")
            l_stringBuffer.appendshort_1(l_angleIncrement)
        }
        l_stringBuffer.append_1(" Evading: ")
        l_stringBuffer.appendboolean_1(l_evading)
        this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, this.f_TRACKTO_TURNTO)
    }
    doneMoving_1(l_associatedAdvancedRTSGameLayer) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(l_associatedAdvancedRTSGameLayer.getName_0()).append_1(" steering - done moving 0,0").toString_0(), this, this.f_TRACKTO_TURNTO)
    }
    closeEnough_1(l_associatedAdvancedRTSGameLayer) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(l_associatedAdvancedRTSGameLayer.getName_0()).append_1(" steering - close enough").toString_0(), this, this.f_TRACKTO_TURNTO)
    }
    movingLeft_1(l_associatedAdvancedRTSGameLayer) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(l_associatedAdvancedRTSGameLayer.getName_0()).append_1(" steering - allow movingLeft").toString_0(), this, this.f_TRACKTO_TURNTO)
    }
    movingRight_1(l_associatedAdvancedRTSGameLayer) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(l_associatedAdvancedRTSGameLayer.getName_0()).append_1(" steering - allow movingRight").toString_0(), this, this.f_TRACKTO_TURNTO)
    }
    movingUp_1(l_associatedAdvancedRTSGameLayer) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(l_associatedAdvancedRTSGameLayer.getName_0()).append_1(" steering - allow movingUp").toString_0(), this, this.f_TRACKTO_TURNTO)
    }
    movingDown_1(l_associatedAdvancedRTSGameLayer) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(l_associatedAdvancedRTSGameLayer.getName_0()).append_1(" steering - allow movingDown").toString_0(), this, this.f_TRACKTO_TURNTO)
    }
    currentMoveEnded_1(l_associatedAdvancedRTSGameLayer) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(l_associatedAdvancedRTSGameLayer.getName_0()).append_1(" steering - correct angle, but movement not needed for current deltas so reseting movement angle").toString_0(), this, this.f_TRACKTO_TURNTO)
    }
    evade_1(l_associatedAdvancedRTSGameLayer) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(l_associatedAdvancedRTSGameLayer.getName_0()).append_1(" steering - evade").toString_0(), this, this.f_TRACKTO_TURNTO)
    }
    rotateLeft_1(l_associatedAdvancedRTSGameLayer) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(l_associatedAdvancedRTSGameLayer.getName_0()).append_1(" steering - rotating left").toString_0(), this, this.f_TRACKTO_TURNTO)
    }
    rotateRight_1(l_associatedAdvancedRTSGameLayer) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(l_associatedAdvancedRTSGameLayer.getName_0()).append_1(" steering - rotating right").toString_0(), this, this.f_TRACKTO_TURNTO)
    }
    handle_2(l_associatedAdvancedRTSGameLayer, l_movementAngle) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(l_associatedAdvancedRTSGameLayer.getName_0()).append_1(" steering - movementAngle: ").append_1(l_movementAngle.f_name).append_1(this.f_commonSeps.f_FORWARD_SLASH).appendshort_1(l_movementAngle.getValue_0()).toString_0(), this, this.f_TRACKTO_TURNTO)
    }
    noRotation_1(l_associatedAdvancedRTSGameLayer) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(l_associatedAdvancedRTSGameLayer.getName_0()).append_1(" steering - Do not rotate").toString_0(), this, this.f_TRACKTO_TURNTO)
    }
    notOnPath_4(l_associatedAdvancedRTSGameLayer, l_geographicMapCellHistory, l_currentGeographicMapCellPosition, l_pathList) {
        l_stringUtil := StringUtil.getInstance_0()
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(l_associatedAdvancedRTSGameLayer.getName_0()).append_1(CommonSeps.getInstance_0().f_SPACE).appendint_1(l_geographicMapCellHistory.getTotalVisited_0()).append_1(CommonSeps.getInstance_0().f_SPACE).append_1(l_stringUtil.toString_1(l_currentGeographicMapCellPosition)).append_1(" - trying to move but not on path: ").append_1(l_stringUtil.toString_1(l_pathList)).toString_0(), this, "turnTo")
    }
}


