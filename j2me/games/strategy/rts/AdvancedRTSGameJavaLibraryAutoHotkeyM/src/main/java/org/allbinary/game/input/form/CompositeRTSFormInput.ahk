; Generated Code Do Not Modify
; package org.allbinary.game.input.form

class CompositeRTSFormInput extends RTSFormInput {
    f_rtsFormInputArray := JNull
    f_itemIndex := JNull
    f_isPrimaryWaypointCreator := false

    initFields_CompositeRTSFormInput() {
    }
    jinit_CompositeRTSFormInput_3(l_groupInterface, l_isPrimaryWaypointCreator, l_itemIndex) {
        this.jinit_RTSFormInput_1(l_groupInterface)
        this.initFields_CompositeRTSFormInput()
        this.f_itemIndex := l_itemIndex
        this.f_isPrimaryWaypointCreator := l_isPrimaryWaypointCreator
        this.f_rtsFormInputArray := JR.newArray(2, JNull)
        this.f_rtsFormInputArray[1] := WaypointRTSFormInput().jinit_WaypointRTSFormInput_2(this.f_groupInterfaceArray, l_isPrimaryWaypointCreator)
        this.f_rtsFormInputArray[2] := UnitRTSFormInput().jinit_UnitRTSFormInput_1(this.f_groupInterfaceArray)
        return this
    }
    setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager) {
        super.setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager)
        l_geographicMapCompositeInterface := l_allBinaryGameLayerManager
        l_geographicMapInterface := l_geographicMapCompositeInterface.getGeographicMapInterface_0()[1]
        l_size := this.f_rtsFormInputArray.Length
        l_index := 0
        jforN80917 := true
        while ((jforN80917 ? (jforN80917 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            this.f_rtsFormInputArray[l_index + 1].setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager)
        }
    }
    processAtPoint_4(l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_point) {
        l_scrollSelectionForm := l_rtsPlayerLayerInterface.getCurrentScrollSelectionForm_0()
        l_index := l_scrollSelectionForm.getSelectedIndexForPoint_1(l_point)
        if ((this.isStickyItemSelected_0() && (JR.eq(l_associatedRtsLayer, CollidableDestroyableDamageableLayer.getNullInstance_0())))) {
            if ((this.getSelectedStickyItemIndex_0() <= this.f_itemIndex[1])) {
                this.f_rtsFormInputArray[1].processAtPoint_4(l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_point)
            }
        } else if ((l_index > this.f_itemIndex[1])) {
            this.f_rtsFormInputArray[2].processAtPoint_4(l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_point)
        }
    }
    processGameSpecific_5(l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_item, l_index) {
        l_commonStrings := CommonStrings.getInstance_0()
        this.f_logUtil.putF_3((((CommonLabels.getInstance_0().f_INDEX_LABEL . JR.str(l_index)) . " > ") . JR.str(this.f_itemIndex[1])), this, l_commonStrings.f_PROCESS)
        if ((this.isStickyItemSelected_0() && (JR.eq(l_associatedRtsLayer, CollidableDestroyableDamageableLayer.getNullInstance_0())))) {
            if ((this.getSelectedStickyItemIndex_0() <= this.f_itemIndex[1])) {
                this.f_rtsFormInputArray[1].processGameSpecific_5(l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_item, l_index)
            }
        } else if ((l_index > this.f_itemIndex[1])) {
            this.f_rtsFormInputArray[2].processGameSpecific_5(l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_item, l_index)
        }
    }
    processSticky_4(l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_point) {
        return this.f_rtsFormInputArray[1].processSticky_4(l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_point)
    }
    processStickyGameSpecific_5(l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_item, l_index) {
        this.f_rtsFormInputArray[1].processStickyGameSpecific_5(l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_item, l_index)
    }
    getSelectedStickyItemIndex_0() {
        return this.f_rtsFormInputArray[1].getSelectedStickyItemIndex_0()
    }
    isStickyItemSelected_0() {
        return this.f_rtsFormInputArray[1].isStickyItemSelected_0()
    }
    setStickyItemSelected_1(l_stickyItemSelected) {
        this.f_rtsFormInputArray[1].setStickyItemSelected_1(l_stickyItemSelected)
    }
    getSelectedStickyItem_0() {
        return this.f_rtsFormInputArray[1].getSelectedStickyItem_0()
    }
    setSelectedStickyItem_1(l_selectedStickyItem) {
        this.f_rtsFormInputArray[1].setSelectedStickyItem_1(l_selectedStickyItem)
    }
}


