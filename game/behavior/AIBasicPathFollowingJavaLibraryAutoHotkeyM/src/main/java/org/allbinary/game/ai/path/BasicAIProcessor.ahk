; Generated Code Do Not Modify
; package org.allbinary.game.ai.path

class BasicAIProcessor extends JObject {
    f_name := JNull
    f_geographicMapCellHistory := JNull
    f_geographicMapCellPositionBasicArrayList := JNull
    f_geographicMapCellPathHistoryInfo := JNull
    f_basicAI := JNull
    f_geographicMapDirectionUtil := JNull

    initFields_BasicAIProcessor() {
        this.f_geographicMapDirectionUtil := GeographicMapDirectionUtil.getInstance_0()
    }
    jinit_BasicAIProcessor_6(l_name, l_geographicMapCellHistory, l_geographicMapCellPathHistoryInfo, l_chosenPathList, l_angleInfo, l_seed) {
        this.jinit_JObject_0()
        this.initFields_BasicAIProcessor()
        this.f_name := l_name
        this.f_geographicMapCellHistory := l_geographicMapCellHistory
        this.f_geographicMapCellPositionBasicArrayList := l_chosenPathList
        this.f_geographicMapCellPathHistoryInfo := l_geographicMapCellPathHistoryInfo
        this.setName_1(l_name)
        this.setNewPath_2(l_geographicMapCellHistory, l_chosenPathList)
        this.f_basicAI := BasicDirectionAIHelper().jinit_BasicDirectionAIHelper_2(this.getName_0(), l_angleInfo)
        return this
    }
    setNewPath_2(l_geographicMapCellHistory, l_chosenPathList) {
        this.setGeographicMapCellHistory_1(l_geographicMapCellHistory)
        this.f_geographicMapCellPositionBasicArrayList := l_chosenPathList
        this.init_0()
    }
    init_0() {
        this.f_geographicMapCellPathHistoryInfo := GeographicMapCellPathHistoryInfo().jinit_GeographicMapCellPathHistoryInfo_0()
        this.f_geographicMapCellPathHistoryInfo.setPreviousOnPathGeographicMapCellPosition_1(this.f_geographicMapCellPositionBasicArrayList.get_1(JR.i32(this.f_geographicMapCellPositionBasicArrayList.size_0() - 1)))
        this.f_geographicMapCellPathHistoryInfo.setNextOnPathGeographicMapCellPosition_1(this.f_geographicMapCellPositionBasicArrayList.get_1(JR.i32(this.f_geographicMapCellPositionBasicArrayList.size_0() - 1)))
        this.update_0()
    }
    goTowardNextChosenOnPathPosition_1(l_currentGeographicMapCellPosition) {
        l_keyDirection := JR.i32(-(1))
        l_goToGeographicMapCellPosition := this.f_geographicMapCellPathHistoryInfo.getNextChosenOnPathGeographicMapCellPosition_0()
        l_geographicMapDirectionData := this.f_geographicMapDirectionUtil.getDirectionFromCellPositionToAdjacentCellPosition_2(l_currentGeographicMapCellPosition, l_goToGeographicMapCellPosition)
        if ((JR.eq(l_geographicMapDirectionData, DirectionFactory.getInstance_0().f_NOT_BORDERED_WITH))) {
            l_geographicMapDirectionData := this.f_geographicMapDirectionUtil.getDirectionFromCellPositionToCellPosition_2(l_currentGeographicMapCellPosition, l_goToGeographicMapCellPosition)
        }
        l_keyDirection := this.f_basicAI.getAIKeyPressedFromDirection_1(l_geographicMapDirectionData)
        return l_keyDirection
    }
    update_0() {
        this.f_geographicMapCellPathHistoryInfo.setNextUnvisitedOnPathGeographicMapCellPosition_1(this.getGeographicMapCellHistory_0().getFirstUnvisited_0())
        this.f_geographicMapCellPathHistoryInfo.setNextChosenOnPathGeographicMapCellPosition_1(this.f_geographicMapCellPathHistoryInfo.getNextUnvisitedOnPathGeographicMapCellPosition_0())
    }
    processAI_2(l_myManager, l_currentGeographicMapCellPosition) {
        l_keyDirection := JR.i32(-(1))
        if (this.f_geographicMapCellPositionBasicArrayList.contains_1(l_currentGeographicMapCellPosition)) {
            this.update_0()
            l_keyDirection := this.goTowardNextChosenOnPathPosition_1(l_currentGeographicMapCellPosition)
            this.f_geographicMapCellPathHistoryInfo.setPreviousOnPathGeographicMapCellPosition_1(l_currentGeographicMapCellPosition)
        } else {
            l_keyDirection := this.goTowardNextChosenOnPathPosition_1(l_currentGeographicMapCellPosition)
        }
        return l_keyDirection
    }
    getName_0() {
        return this.f_name
    }
    setName_1(l_name) {
        this.f_name := l_name
    }
    getGeographicMapCellPathHistoryInfo_0() {
        return this.f_geographicMapCellPathHistoryInfo
    }
    setGeographicMapCellPathHistoryInfo_1(l_geographicMapCellPathHistoryInfo) {
        this.f_geographicMapCellPathHistoryInfo := l_geographicMapCellPathHistoryInfo
    }
    getGeographicMapCellHistory_0() {
        return this.f_geographicMapCellHistory
    }
    setGeographicMapCellHistory_1(l_geographicMapCellHistory) {
        this.f_geographicMapCellHistory := l_geographicMapCellHistory
    }
}


