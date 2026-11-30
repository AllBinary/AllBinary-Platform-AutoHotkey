; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.map.platform

class BasicPlatormGeographicMapCellTypeFactory extends GeographicMapCellTypeFactory {
    f_enumerationUtil := JNull
    f_BLOCK_CELL_TYPE := JNull
    f_JUMP_THRU_CELL_TYPE := JNull
    f_LADDER_CELL_TYPE := JNull
    f_maxTileId := 0

    initFields_BasicPlatormGeographicMapCellTypeFactory() {
        this.f_enumerationUtil := EnumerationUtil.getInstance_0()
    }
    jinit_BasicPlatormGeographicMapCellTypeFactory_2(l_tileTypeToTileIdsMap, l_maxTileId) {
        this.jinit_GeographicMapCellTypeFactory_0()
        this.initFields_BasicPlatormGeographicMapCellTypeFactory()
        l_commonStrings := CommonStrings.getInstance_0()
        this.f_logUtil.putF_3(l_commonStrings.f_START, this, l_commonStrings.f_INIT)
        this.f_maxTileId := l_maxTileId
        GeographicMapCellType().jinit_GeographicMapCellType_2(0, 0)
        l_BLOCK_CELL_TYPE := BasicPlatormGeographicMapCellType.createType_1(1)
        l_JUMP_THRU_CELL_TYPE := l_BLOCK_CELL_TYPE
        l_LADDER_CELL_TYPE := l_BLOCK_CELL_TYPE
        l_PLATFORM := "Platform"
        l_JUMP_TRHU := "JumpThru"
        l_LADDER := "Ladder"
        l_enumeration := l_tileTypeToTileIdsMap.keys_0()
        l_idsWithTypeList := JNull
        l_key := JNull
        l_basicPlatormGeographicMapCellType := JNull
        while (this.f_enumerationUtil.hasMoreElements_1(l_enumeration)) {
            l_key := this.f_enumerationUtil.nextElement_1(l_enumeration)
            this.f_logUtil.putF_3(l_key, this, l_commonStrings.f_INIT)
            l_idsWithTypeList := l_tileTypeToTileIdsMap.get_1(l_key)
            l_basicPlatormGeographicMapCellType := BasicPlatormGeographicMapCellType().jinit_BasicPlatormGeographicMapCellType_1(l_idsWithTypeList)
            if (l_key.equals_1(l_PLATFORM)) {
                l_BLOCK_CELL_TYPE := l_basicPlatormGeographicMapCellType
            }
            if (l_key.equals_1(l_JUMP_TRHU)) {
                l_JUMP_THRU_CELL_TYPE := l_basicPlatormGeographicMapCellType
            }
            if (l_key.equals_1(l_LADDER)) {
                l_LADDER_CELL_TYPE := l_basicPlatormGeographicMapCellType
            }
        }
        this.f_BLOCK_CELL_TYPE := l_BLOCK_CELL_TYPE
        this.f_JUMP_THRU_CELL_TYPE := l_JUMP_THRU_CELL_TYPE
        this.f_LADDER_CELL_TYPE := l_LADDER_CELL_TYPE
        GeographicMapCellType().jinit_GeographicMapCellType_2(JR.i32(this.f_maxTileId - 1), 0)
        GeographicMapCellType().jinit_GeographicMapCellType_2(JR.i32(this.f_maxTileId - 2), 0)
        return this
    }
    getStartType_0() {
        return JR.i32(this.f_maxTileId - 1)
    }
    getEndType_0() {
        return JR.i32(this.f_maxTileId - 2)
    }
    getEmptyType_0() {
        return 0
    }
    isPath_1(l_cellType) {
        if ((l_cellType.getType_0() == 0)) {
            return true
        }
        return false
    }
}


