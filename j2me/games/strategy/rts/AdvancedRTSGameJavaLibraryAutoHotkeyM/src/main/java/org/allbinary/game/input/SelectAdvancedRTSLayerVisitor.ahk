; Generated Code Do Not Modify
; package org.allbinary.game.input

class SelectAdvancedRTSLayerVisitor extends Visitor {
    f_selectedRTSLayersPlayerGameInput := JNull

    initFields_SelectAdvancedRTSLayerVisitor() {
    }
    jinit_SelectAdvancedRTSLayerVisitor_1(l_selectedRTSLayersPlayerGameInput) {
        this.jinit_Visitor_0()
        this.initFields_SelectAdvancedRTSLayerVisitor()
        this.f_selectedRTSLayersPlayerGameInput := l_selectedRTSLayersPlayerGameInput
        return this
    }
    visit_1(l_anyType) {
        l_selectedLayer := l_anyType
        if (((!JR.eq(l_selectedLayer, CollidableDestroyableDamageableLayer.getNullInstance_0())) && (l_selectedLayer.getType_0() == BuildingLayer.getStaticType_0()))) {
            l_rtsGameLayer := l_selectedLayer
            l_assignWaypointsUtil := AssignWaypointsUtil.getInstance_0()
            l_list := this.f_selectedRTSLayersPlayerGameInput.getSelectedBasicArrayList_0()
            l_currentRTSLayer := JNull
            l_unitLayer := JNull
            l_index := JR.i32(l_list.size_0() - 1)
            jforN78927 := true
            while ((jforN78927 ? (jforN78927 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
                l_currentRTSLayer := l_list.get_1(l_index)
                if ((l_currentRTSLayer.getType_0() == UnitLayer.getStaticType_0())) {
                    l_unitLayer := l_currentRTSLayer
                    l_unitLayer.setParentLayer_1(l_rtsGameLayer)
                    l_assignWaypointsUtil.set_2(l_unitLayer, l_rtsGameLayer)
                }
            }
        }
        return NullUtil.getInstance_0().f_NULL_OBJECT
    }
}


