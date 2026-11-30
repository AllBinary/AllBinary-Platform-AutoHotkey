; Generated Code Do Not Modify
; package org.allbinary.game.layer

class FakeLayerManager extends AllBinaryGameLayerManager {
    static jinterfaces := " GeographicMapCompositeInterface "
    f_geographicMapInterfaceArray := JNull
    f_cachedGeographicMapCellTypes := JNull

    initFields_FakeLayerManager() {
        this.f_geographicMapInterfaceArray := BasicGeographicMap.f_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY
        this.f_cachedGeographicMapCellTypes := GeographicMapCellType.f_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY
    }
    jinit_FakeLayerManager_1(l_gameInfo) {
        this.jinit_AllBinaryGameLayerManager_3(BasicColorFactory.getInstance_0().f_BLACK, BasicColorFactory.getInstance_0().f_WHITE, l_gameInfo)
        this.initFields_FakeLayerManager()
        return this
    }
    getGeographicMapInterface_0() {
        return this.f_geographicMapInterfaceArray
    }
    setGeographicMapInterface_1(l_geographicMapInterfaceArray) {
        this.f_geographicMapInterfaceArray := l_geographicMapInterfaceArray
        this.f_cachedGeographicMapCellTypes := JR.newArray(this.f_geographicMapInterfaceArray.Length, JNull)
    }
    geographicMapCellTypeArray_0() {
        return this.f_cachedGeographicMapCellTypes
    }
}


