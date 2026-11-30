; Generated Code Do Not Modify
; package org.allbinary.game.layer

class AllBinaryGameLayerManager extends AllBinaryLayerManager {
    f_backgroundBasicColor := JNull
    f_foregroundBasicColor := JNull
    f_gameInfo := JNull
    f_playerGameInputCompositeInterface := JNull
    static f_NULL_ALLBINARY_LAYER_MANAGER := JNull
    static f_ID := JNull

    static __New() {
        if (this.Prototype.__Class != "AllBinaryGameLayerManager")
            return
        AllBinaryGameLayerManager.f_NULL_ALLBINARY_LAYER_MANAGER := NullUtil.getInstance_0().f_NULL_OBJECT
        AllBinaryGameLayerManager.f_ID := SmallIntegerSingletonFactory.getInstance_0().getAt_1(22)
    }

    initFields_AllBinaryGameLayerManager() {
        this.f_playerGameInputCompositeInterface := NullPlayerGameInputComposite.f_NULL_PLAYER_GAME_INPUT_COMPOSITE
    }
    static getNullInstance_0() {
        if ((JR.eq(AllBinaryGameLayerManager.f_NULL_ALLBINARY_LAYER_MANAGER, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            AllBinaryGameLayerManager.f_NULL_ALLBINARY_LAYER_MANAGER := AllBinaryGameLayerManager().jinit_AllBinaryGameLayerManager_3(BasicColorFactory.getInstance_0().f_BLACK, BasicColorFactory.getInstance_0().f_WHITE, GameInfo.f_NONE)
        }
        return AllBinaryGameLayerManager.f_NULL_ALLBINARY_LAYER_MANAGER
    }
    jinit_AllBinaryGameLayerManager_3(l_backgroundBasicColor, l_foregroundBasicColor, l_gameInfo) {
        this.jinit_AllBinaryLayerManager_0()
        this.initFields_AllBinaryGameLayerManager()
        this.f_backgroundBasicColor := l_backgroundBasicColor
        this.f_foregroundBasicColor := l_foregroundBasicColor
        l_itemColorFactory := ItemColorFactory.getInstance_0()
        l_itemColorFactory.f_INVERT_PAINT := this.f_backgroundBasicColor.intValue_0()
        l_itemColorFactory.f_PAINT := this.f_foregroundBasicColor.intValue_0()
        this.f_gameInfo := l_gameInfo
        return this
    }
    getLayerManager_0() {
        return this
    }
    init_0() {
    }
    getBackgroundBasicColor_0() {
        return this.f_backgroundBasicColor
    }
    setBackgroundBasicColor_1(l_backgroundBasicColor) {
        this.f_backgroundBasicColor := l_backgroundBasicColor
        ItemColorFactory.getInstance_0().f_INVERT_PAINT := this.f_backgroundBasicColor.intValue_0()
    }
    getForegroundBasicColor_0() {
        return this.f_foregroundBasicColor
    }
    setForegroundBasicColor_1(l_foregroundBasicColor) {
        this.f_foregroundBasicColor := l_foregroundBasicColor
        ItemColorFactory.getInstance_0().f_PAINT := this.f_foregroundBasicColor.intValue_0()
    }
    getGameInfo_0() {
        return this.f_gameInfo
    }
    setGameInfo_1(l_gameInfo) {
        this.f_gameInfo := l_gameInfo
    }
    setLayerProcessorList_1(l_list) {
        l_layerProcessorInterfaceArray := JR.newArray(l_list.size_0(), JNull)
        l_size := l_layerProcessorInterfaceArray.Length
        l_index := 0
        jforN71337 := true
        while ((jforN71337 ? (jforN71337 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_layerProcessorInterfaceArray[l_index + 1] := l_list.f_objectArray[l_index + 1]
        }
        this.setLayerProcessorArray_1(l_layerProcessorInterfaceArray)
    }
    setPlayerGameInputCompositeInterface_1(l_playerGameInputCompositeInterface) {
        this.f_playerGameInputCompositeInterface := l_playerGameInputCompositeInterface
    }
    getPlayerGameInputCompositeInterface_0() {
        return this.f_playerGameInputCompositeInterface
    }
}


