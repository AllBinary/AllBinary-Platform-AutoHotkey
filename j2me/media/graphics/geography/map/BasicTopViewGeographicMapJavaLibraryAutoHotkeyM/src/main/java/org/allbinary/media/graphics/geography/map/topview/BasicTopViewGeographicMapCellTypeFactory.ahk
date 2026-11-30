; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.map.topview

class BasicTopViewGeographicMapCellTypeFactory extends GeographicMapCellTypeFactory {
    f_BLOCK_CELL_TYPE := JNull
    f_OFF_MAP_CELL_TYPE := JNull
    f_FLOOR_CELL_TYPE := JNull
    f_DOOR_CELL_TYPE := JNull
    f_STAIRS_UP_CELL_TYPE := JNull
    f_STAIRS_DOWN_CELL_TYPE := JNull
    f_OTHER_CELL_TYPE := JNull
    f_maxTileId := 0

    initFields_BasicTopViewGeographicMapCellTypeFactory() {
    }
    jinit_BasicTopViewGeographicMapCellTypeFactory_2(l_tileTypeToTileIdsMap, l_maxTileId) {
        this.jinit_GeographicMapCellTypeFactory_0()
        this.initFields_BasicTopViewGeographicMapCellTypeFactory()
        l_commonStrings := CommonStrings.getInstance_0()
        this.f_logUtil.putF_3(l_commonStrings.f_START, this, l_commonStrings.f_CONSTRUCTOR)
        this.f_maxTileId := l_maxTileId
        l_basicTopViewGeographicMapStrings := BasicTopViewGeographicMapStrings.getInstance_0()
        l_geographicMapCellTypeFactory := GeographicMapCellTypeFactory.getInstance_0()
        l_geographicMapCellTypeArray := l_geographicMapCellTypeFactory.getGeographicMapCellTypeArray_0()
        l_type := 0
        if ((l_geographicMapCellTypeArray[l_type + 1] == JNull)) {
            RaceTrackGeographicMapCellType().jinit_RaceTrackGeographicMapCellType_4(CommonStrings.getInstance_0().f_UNKNOWN, l_type, 999, 0)
        } else {
        }
        l_BLOCK_CELL_TYPE := BasicTopViewGeographicMapCellType.createType_3(l_basicTopViewGeographicMapStrings.f_DEFAULT, 1, 1)
        l_OFF_MAP_CELL_TYPE := l_BLOCK_CELL_TYPE
        l_FLOOR_CELL_TYPE := l_BLOCK_CELL_TYPE
        l_DOOR_CELL_TYPE := l_BLOCK_CELL_TYPE
        l_STAIRS_UP_CELL_TYPE := l_BLOCK_CELL_TYPE
        l_STAIRS_DOWN_CELL_TYPE := l_BLOCK_CELL_TYPE
        l_OTHER_CELL_TYPE := l_BLOCK_CELL_TYPE
        l_keyArray := HashtableUtil.getInstance_0().getKeysAsArray_1(l_tileTypeToTileIdsMap)
        l_size := l_keyArray.Length
        l_idsWithTypeList := JNull
        l_key := JNull
        l_basicPlatormGeographicMapCellType := JNull
        l_index := 0
        jforN69314 := true
        while ((jforN69314 ? (jforN69314 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_key := l_keyArray[l_index + 1]
            l_idsWithTypeList := l_tileTypeToTileIdsMap.get_1(l_key)
            if (l_key.equals_1(l_basicTopViewGeographicMapStrings.f_WALL)) {
                l_basicPlatormGeographicMapCellType := BasicTopViewGeographicMapCellType().jinit_BasicTopViewGeographicMapCellType_3(l_basicTopViewGeographicMapStrings.f_WALL, l_idsWithTypeList, 1000)
                l_BLOCK_CELL_TYPE := l_basicPlatormGeographicMapCellType
            } else if (l_key.equals_1(l_basicTopViewGeographicMapStrings.f_OFF_MAP)) {
                l_basicPlatormGeographicMapCellType := BasicTopViewGeographicMapCellType().jinit_BasicTopViewGeographicMapCellType_3(l_basicTopViewGeographicMapStrings.f_OFF_MAP, l_idsWithTypeList, 1001)
                l_OFF_MAP_CELL_TYPE := l_basicPlatormGeographicMapCellType
            } else if (l_key.equals_1(l_basicTopViewGeographicMapStrings.f_FLOOR)) {
                l_basicPlatormGeographicMapCellType := BasicTopViewGeographicMapCellType().jinit_BasicTopViewGeographicMapCellType_3(l_basicTopViewGeographicMapStrings.f_FLOOR, l_idsWithTypeList, 1)
                l_FLOOR_CELL_TYPE := l_basicPlatormGeographicMapCellType
            } else if (l_key.equals_1(l_basicTopViewGeographicMapStrings.f_DOOR)) {
                l_basicPlatormGeographicMapCellType := BasicTopViewGeographicMapCellType().jinit_BasicTopViewGeographicMapCellType_3(l_basicTopViewGeographicMapStrings.f_DOOR, l_idsWithTypeList, 1)
                l_DOOR_CELL_TYPE := l_basicPlatormGeographicMapCellType
            } else if (l_key.equals_1(l_basicTopViewGeographicMapStrings.f_STAIRS_UP)) {
                l_basicPlatormGeographicMapCellType := BasicTopViewGeographicMapCellType().jinit_BasicTopViewGeographicMapCellType_3(l_basicTopViewGeographicMapStrings.f_STAIRS_UP, l_idsWithTypeList, 1)
                l_STAIRS_UP_CELL_TYPE := l_basicPlatormGeographicMapCellType
            } else if (l_key.equals_1(l_basicTopViewGeographicMapStrings.f_STAIRS_DOWN)) {
                l_basicPlatormGeographicMapCellType := BasicTopViewGeographicMapCellType().jinit_BasicTopViewGeographicMapCellType_3(l_basicTopViewGeographicMapStrings.f_STAIRS_DOWN, l_idsWithTypeList, 1)
                l_STAIRS_DOWN_CELL_TYPE := l_basicPlatormGeographicMapCellType
            } else if (l_key.equals_1(l_basicTopViewGeographicMapStrings.f_OTHER)) {
                l_basicPlatormGeographicMapCellType := BasicTopViewGeographicMapCellType().jinit_BasicTopViewGeographicMapCellType_3(l_basicTopViewGeographicMapStrings.f_OTHER, l_idsWithTypeList, 1)
                l_OTHER_CELL_TYPE := l_basicPlatormGeographicMapCellType
            }
        }
        this.f_BLOCK_CELL_TYPE := l_BLOCK_CELL_TYPE
        this.f_OFF_MAP_CELL_TYPE := l_OFF_MAP_CELL_TYPE
        this.f_FLOOR_CELL_TYPE := l_FLOOR_CELL_TYPE
        this.f_DOOR_CELL_TYPE := l_DOOR_CELL_TYPE
        this.f_STAIRS_UP_CELL_TYPE := l_STAIRS_UP_CELL_TYPE
        this.f_STAIRS_DOWN_CELL_TYPE := l_STAIRS_DOWN_CELL_TYPE
        this.f_OTHER_CELL_TYPE := l_OTHER_CELL_TYPE
        l_type := JR.i32(this.f_maxTileId - 1)
        if ((l_geographicMapCellTypeArray[l_type + 1] == JNull)) {
            RaceTrackGeographicMapCellType().jinit_RaceTrackGeographicMapCellType_4(l_commonStrings.f_START, l_type, 1, 0)
        } else {
        }
        l_type := JR.i32(this.f_maxTileId - 2)
        if ((l_geographicMapCellTypeArray[l_type + 1] == JNull)) {
            RaceTrackGeographicMapCellType().jinit_RaceTrackGeographicMapCellType_4(l_commonStrings.f_START, l_type, 1, 0)
        } else {
        }
        return this
    }
    getStartType_0() {
        return JR.i32(this.f_maxTileId - 1)
    }
    getEndType_0() {
        return JR.i32(this.f_maxTileId - 2)
    }
    getEmptyType_0() {
        return this.f_FLOOR_CELL_TYPE.getTypes_0()[1]
    }
    isPath_1(l_cellType) {
        if (this.f_FLOOR_CELL_TYPE.isType_1(l_cellType)) {
            return true
        }
        return false
    }
    toString_0() {
        return StringMaker().jinit_StringMaker_0().append_1("key: WALL/BLOCK_CELL_TYPE: ").append_1(this.f_BLOCK_CELL_TYPE.toString_0()).append_1("key: FLOOR_CELL_TYPE: ").append_1(this.f_FLOOR_CELL_TYPE.toString_0()).append_1("key: OTHER_CELL_TYPE: ").append_1(this.f_OTHER_CELL_TYPE.toString_0()).append_1("key: OFF_MAP_CELL_TYPE: ").append_1(this.f_OFF_MAP_CELL_TYPE.toString_0()).append_1("key: DOOR_CELL_TYPE: ").append_1(this.f_DOOR_CELL_TYPE.toString_0()).append_1("key: STAIRS_DOWN_CELL_TYPE: ").append_1(this.f_STAIRS_DOWN_CELL_TYPE.toString_0()).append_1("key: STAIRS_UP_CELL_TYPE: ").append_1(this.f_STAIRS_UP_CELL_TYPE.toString_0()).toString_0()
    }
}


