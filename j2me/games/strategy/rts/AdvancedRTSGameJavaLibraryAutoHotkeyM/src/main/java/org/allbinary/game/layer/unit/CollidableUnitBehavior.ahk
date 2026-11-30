; Generated Code Do Not Modify
; package org.allbinary.game.layer.unit

class CollidableUnitBehavior extends CollidableRTSBehavior {
    f_layerPartialCellPositionsUtil := JNull
    f_simpleSteeringVisitor := JNull

    initFields_CollidableUnitBehavior() {
        this.f_layerPartialCellPositionsUtil := LayerPartialCellPositionsUtil.getInstance_0()
        this.f_simpleSteeringVisitor := CollidableUnitBehavior_SimpleSteeringVisitor().jinit_CollidableUnitBehavior_SimpleSteeringVisitor_0()
    }
    jinit_CollidableUnitBehavior_1(l_collidable) {
        this.jinit_CollidableRTSBehavior_1(l_collidable)
        this.initFields_CollidableUnitBehavior()
        return this
    }
    collideNone_2(l_ownerLayer, l_collidableInterfaceCompositeInterface) {
        this.chase_2(l_ownerLayer, l_collidableInterfaceCompositeInterface)
        l_rtsLayer := l_collidableInterfaceCompositeInterface
        if ((l_rtsLayer.getType_0() == UnitLayer.getStaticType_0())) {
            this.collideUnit_2(l_ownerLayer, l_rtsLayer)
        }
    }
    steer_2(l_ownerLayer, l_collidableInterfaceCompositeInterface) {
        l_ownerUnitLayer := l_ownerLayer
        l_unitLayer := l_collidableInterfaceCompositeInterface
        l_angleInfo2 := l_unitLayer.getRotationAnimationInterface_0().getAngleInfoP_0()
        l_angleInfo := l_ownerUnitLayer.getRotationAnimationInterface_0().getAngleInfoP_0()
        l_angle := JR.i32(l_angleInfo.getAngle_0() - l_angleInfo2.getAngle_0())
        if (((l_angle < 90) || (l_angle > 270))) {
            return true
        } else if (((l_angle >= 90) || (l_angle <= 270))) {
            l_ownerUnitLayer.getGameKeyEventList_0().add_1(GameKeyEventFactory.getInstance_0().getInstanceForKey_2(l_ownerUnitLayer, Canvas.f_RIGHT))
            return false
        }
        throw JR.throwable(Exception().jinit_Exception_1("Error"))
    }
    chase_2(l_ownerLayer, l_collidableInterfaceCompositeInterface) {
        l_rtsLayer := l_collidableInterfaceCompositeInterface
        if ((l_rtsLayer.getType_0() == UnitLayer.getStaticType_0())) {
            if ((!this.f_simpleSteeringVisitor.getList_0().contains_1(l_collidableInterfaceCompositeInterface))) {
                this.f_simpleSteeringVisitor.getList_0().add_1(l_collidableInterfaceCompositeInterface)
            }
            l_ownerUnitLayer := l_ownerLayer
            l_list := l_ownerUnitLayer.getUnitWaypointBehavior_0().getSteeringVisitorList_0()
            if ((!l_list.contains_1(this.f_simpleSteeringVisitor))) {
                l_list.add_1(this.f_simpleSteeringVisitor)
            }
        }
    }
    collideUnit_2(l_ownerLayer, l_unitLayer) {
        l_ownerUnitLayer := l_ownerLayer
        l_partialPositionList := UnitLayer.getPartialpositionlist_0()
        l_geographicMapCompositeInterface := l_ownerUnitLayer.f_allBinaryGameLayerManagerP
        l_geographicMapInterface := l_geographicMapCompositeInterface.getGeographicMapInterface_0()[1]
        l_basicGeographicMap := l_geographicMapInterface
        l_dropCellPositionHistory := DropCellPositionHistory.getInstance_0()
        l_tiledLayerUtil := TiledLayerUtil.getInstance_0()
        l_tiledLayer := l_basicGeographicMap.getAllBinaryTiledLayer_0()
        if (((l_ownerLayer.getXP_0() < l_unitLayer.getXP_0()) && (l_ownerLayer.getX2_0() > l_unitLayer.getXP_0()))) {
            l_diff := JR.i32(l_ownerLayer.getWidth_0() + 1)
            this.f_layerPartialCellPositionsUtil.getAllDXY_5(l_basicGeographicMap, l_ownerLayer, JR.i32(-(l_diff)), 0, l_partialPositionList)
            if ((!l_dropCellPositionHistory.anyCellPositionWithDrop_1(l_partialPositionList))) {
                l_x := JR.i32(l_unitLayer.getXP_0() - l_diff)
                l_y := l_ownerLayer.getYP_0()
                l_x := l_tiledLayerUtil.keepOnMapX_3(l_tiledLayer, l_x, l_ownerLayer.getWidth_0())
                l_y := l_tiledLayerUtil.keepOnMapY_3(l_tiledLayer, l_y, l_ownerLayer.getHeight_0())
                l_ownerLayer.setPosition_3(l_x, l_y, l_ownerLayer.getZP_0())
            }
            this.f_layerPartialCellPositionsUtil.getAllDXY_5(l_basicGeographicMap, l_unitLayer, l_diff, 0, l_partialPositionList)
            if ((!l_dropCellPositionHistory.anyCellPositionWithDrop_1(l_partialPositionList))) {
                l_x := JR.i32(l_unitLayer.getXP_0() + l_diff)
                l_y := l_unitLayer.getYP_0()
                l_x := l_tiledLayerUtil.keepOnMapX_3(l_tiledLayer, l_x, l_unitLayer.getWidth_0())
                l_y := l_tiledLayerUtil.keepOnMapY_3(l_tiledLayer, l_y, l_unitLayer.getHeight_0())
                l_unitLayer.setPosition_3(l_x, l_y, l_unitLayer.getZP_0())
            }
        }
        if (((l_ownerLayer.getYP_0() < l_unitLayer.getYP_0()) && (l_ownerLayer.getY2_0() > l_unitLayer.getYP_0()))) {
            l_diff := JR.i32(l_ownerLayer.getHeight_0() + 1)
            this.f_layerPartialCellPositionsUtil.getAllDXY_5(l_basicGeographicMap, l_ownerLayer, 0, JR.i32(-(l_diff)), l_partialPositionList)
            if ((!l_dropCellPositionHistory.anyCellPositionWithDrop_1(l_partialPositionList))) {
                l_x := l_ownerLayer.getXP_0()
                l_y := JR.i32(l_unitLayer.getYP_0() - l_diff)
                l_x := l_tiledLayerUtil.keepOnMapX_3(l_tiledLayer, l_x, l_ownerLayer.getWidth_0())
                l_y := l_tiledLayerUtil.keepOnMapY_3(l_tiledLayer, l_y, l_ownerLayer.getHeight_0())
                l_ownerLayer.setPosition_3(l_x, l_y, l_ownerLayer.getZP_0())
            }
            this.f_layerPartialCellPositionsUtil.getAllDXY_5(l_basicGeographicMap, l_unitLayer, 0, l_diff, l_partialPositionList)
            if ((!l_dropCellPositionHistory.anyCellPositionWithDrop_1(l_partialPositionList))) {
                l_x := l_unitLayer.getXP_0()
                l_y := JR.i32(l_unitLayer.getYP_0() + l_diff)
                l_x := l_tiledLayerUtil.keepOnMapX_3(l_tiledLayer, l_x, l_unitLayer.getWidth_0())
                l_y := l_tiledLayerUtil.keepOnMapY_3(l_tiledLayer, l_y, l_unitLayer.getHeight_0())
                l_unitLayer.setPosition_3(l_x, l_y, l_unitLayer.getZP_0())
            }
        }
    }
}

class CollidableUnitBehavior_SimpleSteeringVisitor extends SteeringVisitor {

    initFields_CollidableUnitBehavior_SimpleSteeringVisitor() {
    }

    jinit_CollidableUnitBehavior_SimpleSteeringVisitor_0() {
        this.jinit_SteeringVisitor_0()
        this.initFields_CollidableUnitBehavior_SimpleSteeringVisitor()
        return this
    }
        visit_1(l_anyType) {
            l_logUtil := LogUtil.getInstance_0()
            try {
                l_ownerLayer := l_anyType
                if ((this.getList_0().size_0() > 0)) {
                    l_allbinaryLayer := this.getList_0().get_1(0)
                    l_clear := this.steer_2(l_ownerLayer, l_allbinaryLayer)
                    if (l_clear) {
                        this.getList_0().clear_0()
                        return NullUtil.getInstance_0().f_NULL_OBJECT
                    }
                    return BooleanFactory.getInstance_0().f_TRUE
                }
                return NullUtil.getInstance_0().f_NULL_OBJECT
            } catch Any as jcaughtN86941e {
                jcaughtN86941 := JR.caught(jcaughtN86941e)
                if (JR.instanceOf(jcaughtN86941, "Exception")) {
                    l_e := jcaughtN86941
                l_commonStrings := CommonStrings.getInstance_0()
                l_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, "visit", l_e)
                return NullUtil.getInstance_0().f_NULL_OBJECT
                } else {
                    throw jcaughtN86941
                }
            }
        }
}


