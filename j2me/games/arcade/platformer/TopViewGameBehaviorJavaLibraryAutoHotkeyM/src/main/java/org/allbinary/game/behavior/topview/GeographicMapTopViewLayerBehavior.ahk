; Generated Code Do Not Modify
; package org.allbinary.game.behavior.topview

class GeographicMapTopViewLayerBehavior extends TopViewGameLayerBehavior {

    initFields_GeographicMapTopViewLayerBehavior() {
    }
    jinit_GeographicMapTopViewLayerBehavior_1(l_maxGravityActionIndex) {
        this.jinit_TopViewGameLayerBehavior_1(l_maxGravityActionIndex)
        this.initFields_GeographicMapTopViewLayerBehavior()
        return this
    }
    getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_velocityProperties, l_layer, l_x, l_y) {
        return SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
    }
    getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_geographicMapCellPosition, l_velocityProperties, l_layer) {
        return SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
    }
    getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap_5(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_geographicMapCellPositionList, l_velocityProperties, l_layer) {
        return SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
    }
    gravity_4(l_velocityProperties, l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_geographicMapCellPosition) {
    }
    left_4(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_velocityProperties, l_layer) {
    }
    move_6(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_velocityProperties, l_layer, l_x, l_y) {
        return false
    }
    moveAndLand_7(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_geographicMapCellPosition, l_velocityProperties, l_layer, l_x, l_y) {
    }
    right_4(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_velocityProperties, l_layer) {
    }
    hasSolidBlock_2(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray) {
        l_size := l_geographicMapInterfaceArray.Length
        l_basicTopViewGeographicMapCellTypeFactory := JNull
        l_index := 0
        jforN72570 := true
        while ((jforN72570 ? (jforN72570 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_basicTopViewGeographicMapCellTypeFactory := l_geographicMapInterfaceArray[l_index + 1].getGeographicMapCellTypeFactory_0()
            if (l_basicTopViewGeographicMapCellTypeFactory.f_BLOCK_CELL_TYPE.isType_1(l_geographicMapCellTypeArray[l_index + 1])) {
                return true
            }
        }
        return false
    }
    isOffMap_2(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray) {
        l_size := l_geographicMapInterfaceArray.Length
        l_basicTopViewGeographicMapCellTypeFactory := JNull
        l_index := 0
        jforN72936 := true
        while ((jforN72936 ? (jforN72936 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_basicTopViewGeographicMapCellTypeFactory := l_geographicMapInterfaceArray[l_index + 1].getGeographicMapCellTypeFactory_0()
            if (l_basicTopViewGeographicMapCellTypeFactory.f_OFF_MAP_CELL_TYPE.isType_1(l_geographicMapCellTypeArray[l_index + 1])) {
                return true
            }
        }
        return false
    }
}


