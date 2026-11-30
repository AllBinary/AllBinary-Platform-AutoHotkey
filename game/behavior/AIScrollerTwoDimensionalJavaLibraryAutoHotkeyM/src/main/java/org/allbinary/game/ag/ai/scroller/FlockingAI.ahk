; Generated Code Do Not Modify
; package org.allbinary.game.ag.ai.scroller

class FlockingAI extends BasicAI {
    f_allowedDistance := 0

    initFields_FlockingAI() {
    }
    jinit_FlockingAI_3(l_hashtable, l_ownerLayerInterface, l_gameInput) {
        this.jinit_BasicAI_2(l_ownerLayerInterface, l_gameInput)
        this.initFields_FlockingAI()
        l_allowedDistance := l_hashtable.get_1(BasePatrolAI.f_MAX_DISTANCE)
        this.f_allowedDistance := l_allowedDistance.intValue_0()
        return this
    }
    processAI_1(l_allBinaryLayerManager) {
        l_maxDistance := 0
        l_farAllbinaryLayer := AllBinaryLayer.f_NULL_ALLBINARY_LAYER
        l_groupLayerManagerListener := GroupLayerManagerListener.getInstance_0()
        l_list := l_groupLayerManagerListener.getList_1(BasicGroupFactory.getInstance_0().f_ENEMY)
        l_size := l_list.size_0()
        l_allBinaryLayer := JNull
        l_ownerLayerInterface := JNull
        l_index := 0
        jforN80776 := true
        while ((jforN80776 ? (jforN80776 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_allBinaryLayer := l_list.get_1(l_index)
            if ((l_allBinaryLayer.getType_0() != WeaponLayer.getStaticType_0())) {
                l_distance := this.getXYDistance_1(l_allBinaryLayer)
                if ((l_distance > l_maxDistance)) {
                    l_maxDistance := l_distance
                    l_farAllbinaryLayer := l_allBinaryLayer
                    if ((l_distance > this.f_allowedDistance)) {
                        break
                    }
                }
            }
        }
        if ((l_maxDistance > this.f_allowedDistance)) {
            if ((!JR.eq(l_farAllbinaryLayer, AllBinaryLayer.f_NULL_ALLBINARY_LAYER))) {
                l_ownerLayerInterface := this.getOwnerLayerInterface_0()
                if ((l_farAllbinaryLayer.getXP_0() < l_ownerLayerInterface.getXP_0())) {
                    this.processKeyAI_1(Canvas.f_LEFT)
                } else if ((l_farAllbinaryLayer.getXP_0() > l_ownerLayerInterface.getXP_0())) {
                    this.processKeyAI_1(Canvas.f_RIGHT)
                } else if ((l_farAllbinaryLayer.getYP_0() > l_ownerLayerInterface.getYP_0())) {
                    this.processKeyAI_1(Canvas.f_UP)
                } else if ((l_farAllbinaryLayer.getYP_0() < l_ownerLayerInterface.getYP_0())) {
                    this.processKeyAI_1(Canvas.f_DOWN)
                }
            }
        }
    }
    getXYDistance_1(l_allBinaryLayer) {
        l_ownerLayerInterface := this.getOwnerLayerInterface_0()
        l_xTotalDistance := JR.i32((JR.i32(l_allBinaryLayer.getXP_0() + l_allBinaryLayer.getHalfWidth_0())) - (JR.i32(l_ownerLayerInterface.getXP_0() + l_ownerLayerInterface.getHalfWidth_0())))
        l_yTotalDistance := JR.i32((JR.i32(l_allBinaryLayer.getYP_0() + l_allBinaryLayer.getHalfHeight_0())) - (JR.i32(l_ownerLayerInterface.getYP_0() + l_ownerLayerInterface.getHalfHeight_0())))
        l_mathUtil := MathUtil.getInstance_0()
        l_totalDistance := JR.i32(l_mathUtil.abs_1(l_xTotalDistance) + l_mathUtil.abs_1(l_yTotalDistance))
        return l_totalDistance
    }
}


