; Generated Code Do Not Modify
; package org.allbinary.game.behavior.topview

class GeographicMapTopViewGameLayerBehavior2 extends GeographicMapTopViewLayerBehavior {
    f_gravityUtil := JNull
    f_geographicMapBehavior := JNull
    f_autoStepBlocks := false
    f_offsetY := 0
    f_previousGeographicMapCellPosition := JNull

    initFields_GeographicMapTopViewGameLayerBehavior2() {
        this.f_gravityUtil := GravityUtil.getInstance_0()
        this.f_geographicMapBehavior := MultiGeographicMapBehavior().jinit_MultiGeographicMapBehavior_0()
        this.f_previousGeographicMapCellPosition := SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
    }
    jinit_GeographicMapTopViewGameLayerBehavior2_3(l_maxGravityActionIndex, l_autoStepBlocks, l_offsetY) {
        this.jinit_GeographicMapTopViewLayerBehavior_1(l_maxGravityActionIndex)
        this.initFields_GeographicMapTopViewGameLayerBehavior2()
        this.f_autoStepBlocks := l_autoStepBlocks
        this.f_offsetY := l_offsetY
        return this
    }
    gravity_4(l_velocityProperties, l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_geographicMapCellPosition) {
        if ((!JR.eq(l_geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            this.f_geographicMapBehavior.getCellTypeAt_3(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_geographicMapCellPosition)
            l_hasSolidBlock := this.hasSolidBlock_2(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray)
            if ((!l_hasSolidBlock)) {
                this.f_gravityUtil.process_2(l_velocityProperties, this.f_gravityUtil.f_GAME_GRAVITY_VELOCITY)
                l_velocityProperties.limitXYToForwardAndReverseMaxVelocity_0()
                this.gravity_0()
            } else {
            }
        }
    }
    getPositionTopLeft_4(l_geographicMapInterfaceArray, l_layer, l_x, l_y) {
        l_xCellPosition := JR.i32(l_layer.getXP_0() + JR.i32(-(l_x)))
        l_yCellPosition := JR.i32(l_layer.getYP_0() + JR.i32(-(l_y)))
        return l_geographicMapInterfaceArray[1].getCellPositionAtXYNoThrow_2(l_xCellPosition, l_yCellPosition)
    }
    getPositionTopRight_4(l_geographicMapInterfaceArray, l_layer, l_x, l_y) {
        l_xCellPosition := JR.i32(JR.i32(l_layer.getXP_0() + JR.i32(-(l_x))) + l_layer.getWidth_0())
        l_yCellPosition := JR.i32(l_layer.getYP_0() + JR.i32(-(l_y)))
        return l_geographicMapInterfaceArray[1].getCellPositionAtXYNoThrow_2(l_xCellPosition, l_yCellPosition)
    }
    getPositionBottomLeft_4(l_geographicMapInterfaceArray, l_layer, l_x, l_y) {
        l_xCellPosition := JR.i32(l_layer.getXP_0() + JR.i32(-(l_x)))
        l_yCellPosition := JR.i32(JR.i32(l_layer.getYP_0() + JR.i32(-(l_y))) + l_layer.getHeight_0())
        return l_geographicMapInterfaceArray[1].getCellPositionAtXYNoThrow_2(l_xCellPosition, l_yCellPosition)
    }
    getPositionBottomRight_4(l_geographicMapInterfaceArray, l_layer, l_x, l_y) {
        l_xCellPosition := JR.i32(JR.i32(l_layer.getXP_0() + JR.i32(-(l_x))) + l_layer.getWidth_0())
        l_yCellPosition := JR.i32(JR.i32(l_layer.getYP_0() + JR.i32(-(l_y))) + l_layer.getHeight_0())
        return l_geographicMapInterfaceArray[1].getCellPositionAtXYNoThrow_2(l_xCellPosition, l_yCellPosition)
    }
    getLeftPosition_2(l_geographicMapInterfaceArray, l_layer) {
        l_xCellPosition := l_layer.getXP_0()
        l_yCellPosition := JR.i32(l_layer.getYP_0() + l_layer.getHeight_0())
        return l_geographicMapInterfaceArray[1].getCellPositionAtXYNoThrow_2(l_xCellPosition, l_yCellPosition)
    }
    getRightPosition_2(l_geographicMapInterfaceArray, l_layer) {
        l_xCellPosition := JR.i32(l_layer.getXP_0() + l_layer.getWidth_0())
        l_yCellPosition := JR.i32(l_layer.getYP_0() + l_layer.getHeight_0())
        return l_geographicMapInterfaceArray[1].getCellPositionAtXYNoThrow_2(l_xCellPosition, l_yCellPosition)
    }
    getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_velocityProperties, l_layer, l_x, l_y) {
        l_geographicMapCellPosition := SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
        l_topLeftGeographicMapCellPosition := this.getPositionTopLeft_4(l_geographicMapInterfaceArray, l_layer, l_x, l_y)
        l_geographicMapCellPosition := this.getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_topLeftGeographicMapCellPosition, l_velocityProperties, l_layer)
        if ((JR.eq(l_geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            return SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
        }
        l_topRightGeographicMapCellPosition := this.getPositionTopRight_4(l_geographicMapInterfaceArray, l_layer, l_x, l_y)
        l_geographicMapCellPosition := this.getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_topRightGeographicMapCellPosition, l_velocityProperties, l_layer)
        if ((JR.eq(l_geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            return SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
        }
        l_bottomLeftGeographicMapCellPosition := this.getPositionBottomLeft_4(l_geographicMapInterfaceArray, l_layer, l_x, l_y)
        l_geographicMapCellPosition := this.getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_bottomLeftGeographicMapCellPosition, l_velocityProperties, l_layer)
        if ((JR.eq(l_geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            return SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
        }
        l_bottomRightGeographicMapCellPosition := this.getPositionBottomRight_4(l_geographicMapInterfaceArray, l_layer, l_x, l_y)
        l_geographicMapCellPosition := this.getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_bottomRightGeographicMapCellPosition, l_velocityProperties, l_layer)
        if ((JR.eq(l_geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
        } else {
        }
        return l_geographicMapCellPosition
    }
    getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_geographicMapCellPosition, l_velocityProperties, l_layer) {
        if ((!JR.eq(l_geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            l_possibleStepGeographicMapCellPosition := l_geographicMapCellPosition
            l_tiledLayer := l_geographicMapInterfaceArray[1].getAllBinaryTiledLayer_0()
            if (((((l_possibleStepGeographicMapCellPosition.getColumn_0() > 0) && (l_possibleStepGeographicMapCellPosition.getRow_0() > 0)) && (l_possibleStepGeographicMapCellPosition.getColumn_0() < l_tiledLayer.getColumns_0())) && (l_possibleStepGeographicMapCellPosition.getRow_0() < l_tiledLayer.getRows_0()))) {
                this.f_geographicMapBehavior.getCellTypeAt_3(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_possibleStepGeographicMapCellPosition)
                l_hasSolidBlock := this.hasSolidBlock_2(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray)
                l_hasOffMap := this.isOffMap_2(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray)
                if ((l_hasSolidBlock || l_hasOffMap)) {
                    this.f_previousGeographicMapCellPosition := SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
                    return SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
                } else {
                    this.f_previousGeographicMapCellPosition := l_possibleStepGeographicMapCellPosition
                    return l_possibleStepGeographicMapCellPosition
                }
            }
        } else {
        }
        this.f_previousGeographicMapCellPosition := SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
        return SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
    }
    moveAndLand_7(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_geographicMapCellPosition, l_velocityProperties, l_layer, l_x, l_y) {
        if ((!JR.eq(l_geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            l_topViewCharacterInterface := (l_layer)
            l_topViewCharacterInterface.terrainMove_4(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_x, l_y)
        } else {
        }
    }
    move_6(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_velocityProperties, l_layer, l_x, l_y) {
        l_geographicMapCellPosition := this.getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_velocityProperties, l_layer, l_x, l_y)
        this.moveAndLand_7(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_geographicMapCellPosition, l_velocityProperties, l_layer, l_x, l_y)
        if ((JR.eq(l_geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            return false
        } else {
            return true
        }
    }
    left_4(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_velocityProperties, l_layer) {
        l_geographicMapCellPosition := this.getLeftPosition_2(l_geographicMapInterfaceArray, l_layer)
        if ((!JR.eq(l_geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            l_possibleStepGeographicMapCellPosition := l_geographicMapInterfaceArray[1].getGeographicMapCellPositionFactory_0().getAt_2(l_geographicMapCellPosition.getColumn_0(), JR.i32(l_geographicMapCellPosition.getRow_0() - 1))
            this.f_geographicMapBehavior.getCellTypeAt_3(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_possibleStepGeographicMapCellPosition)
            l_hasSolidBlock := this.hasSolidBlock_2(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray)
            if (l_hasSolidBlock) {
                if (this.f_autoStepBlocks) {
                    l_topViewCharacterInterface := (l_layer)
                    l_topViewCharacterInterface.leftp_0()
                } else {
                    l_velocityProperties.getVelocityXBasicDecimalP_0().setint_1(0)
                }
            } else {
                l_topViewCharacterInterface := (l_layer)
                l_topViewCharacterInterface.leftp_0()
            }
        }
    }
    right_4(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_velocityProperties, l_layer) {
        l_geographicMapCellPosition := this.getRightPosition_2(l_geographicMapInterfaceArray, l_layer)
        if ((!JR.eq(l_geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            l_possibleStepGeographicMapCellPosition := l_geographicMapInterfaceArray[1].getGeographicMapCellPositionFactory_0().getAt_2(l_geographicMapCellPosition.getColumn_0(), JR.i32(l_geographicMapCellPosition.getRow_0() - 1))
            this.f_geographicMapBehavior.getCellTypeAt_3(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_possibleStepGeographicMapCellPosition)
            l_hasSolidBlock := this.hasSolidBlock_2(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray)
            if (l_hasSolidBlock) {
                if (this.f_autoStepBlocks) {
                    l_topViewCharacterInterface := (l_layer)
                    l_topViewCharacterInterface.rightp_0()
                } else {
                    l_velocityProperties.getVelocityXBasicDecimalP_0().setint_1(0)
                }
            } else {
                l_topViewCharacterInterface := (l_layer)
                l_topViewCharacterInterface.rightp_0()
            }
        }
    }
}


