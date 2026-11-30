; Generated Code Do Not Modify
; package org.allbinary.game.input.form

class RTSFormInput extends JObject {
    f_logUtil := JNull
    f_groupCommonFactory := JNull
    f_hashtable := JNull
    f_newUnconstructedRTSLayerInterfaceArray := JNull
    f_groupInterfaceArray := JNull
    f_selectedGeographicCellPosition := JNull
    f_stickyItemSelected := false
    f_selectedStickyItemIndex := 0
    f_selectedStickyItem := JNull

    initFields_RTSFormInput() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_groupCommonFactory := GroupCommonFactory.getInstance_0()
        this.f_hashtable := StdUtil.getInstance_0().createHashtable_0()
        this.f_newUnconstructedRTSLayerInterfaceArray := JR.newArray(7, JNull)
        this.f_selectedGeographicCellPosition := SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
        this.f_selectedStickyItem := ABCustomItem.getNullInstance_0()
    }
    jinit_RTSFormInput_1(l_groupInterfaceArray) {
        this.jinit_JObject_0()
        this.initFields_RTSFormInput()
        l_size := this.f_newUnconstructedRTSLayerInterfaceArray.Length
        l_index := 0
        jforN83602 := true
        while ((jforN83602 ? (jforN83602 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            this.f_newUnconstructedRTSLayerInterfaceArray[l_index + 1] := CollidableDestroyableDamageableLayer.getNullInstance_0()
        }
        this.f_groupInterfaceArray := l_groupInterfaceArray
        this.f_hashtable.put_2(DirectionFactory.getInstance_0().f_NAME, DirectionFactory.getInstance_0().f_DOWN)
        if ((l_groupInterfaceArray != JNull)) {
            this.f_hashtable.put_2(this.f_groupCommonFactory.f_ID, l_groupInterfaceArray)
        }
        return this
    }
    setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager) {
    }
    processAtPoint_4(l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_point) {
        l_index := this.getIndexAt_2(l_rtsPlayerLayerInterface, l_point)
        if ((l_index < 0)) {
            return
        }
        l_scrollSelectionForm := l_rtsPlayerLayerInterface.getCurrentScrollSelectionForm_0()
        l_item := l_scrollSelectionForm.get_1(l_index)
        if ((l_item == JNull)) {
            return
        }
        this.processGameSpecific_5(l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_item, l_index)
    }
    process_1(l_layerManager) {
        this.setAllBinaryGameLayerManager_1(l_layerManager)
    }
    processGameSpecific_5(l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_item, l_index) {
    }
    processSticky_4(l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_point) {
        l_index := this.getIndexAt_2(l_rtsPlayerLayerInterface, l_point)
        if ((l_index < 0)) {
            return false
        }
        l_scrollSelectionForm := l_rtsPlayerLayerInterface.getCurrentScrollSelectionForm_0()
        l_item := l_scrollSelectionForm.get_1(l_index)
        if ((l_item == JNull)) {
            return false
        }
        this.processStickyGameSpecific_5(l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_item, l_index)
        return true
    }
    processStickyGameSpecific_5(l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_item, l_index) {
    }
    getItemAt_2(l_rtsPlayerLayerInterface, l_point) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("Point: ").append_1(StringUtil.getInstance_0().toString_1(l_point)).toString_0(), this, "getItemAt")
        l_scrollSelectionForm := l_rtsPlayerLayerInterface.getCurrentScrollSelectionForm_0()
        return l_scrollSelectionForm.getSelectedItem_1(l_point)
    }
    getIndexAt_2(l_rtsPlayerLayerInterface, l_point) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("Point: ").append_1(StringUtil.getInstance_0().toString_1(l_point)).toString_0(), this, "getItemAt")
        l_scrollSelectionForm := l_rtsPlayerLayerInterface.getCurrentScrollSelectionForm_0()
        return l_scrollSelectionForm.getSelectedIndexForPoint_1(l_point)
    }
    getInstance_3(l_layerManager, l_aItem, l_geographicMapCellPosition) {
        l_item := l_aItem
        l_layerInterfaceFactoryInterface := l_item.getLayerInterfaceFactoryInterface_0()
        l_cellPoint := l_geographicMapCellPosition.getPoint_0()
        if ((l_layerInterfaceFactoryInterface != JNull)) {
            this.f_hashtable.put_2(AllBinaryGameLayerManager.f_ID, l_layerManager)
            return l_layerInterfaceFactoryInterface.getNextInstance_4(this.getHashtable_0(), l_cellPoint.getX_0(), l_cellPoint.getY_0(), l_cellPoint.getZ_0())
        }
        return CollidableDestroyableDamageableLayer.getNullInstance_0()
    }
    getSelectedGeographicCellPosition_0() {
        return this.f_selectedGeographicCellPosition
    }
    setSelectedGeographicCellPosition_1(l_selectedGeographicCellPosition) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("Selected GeographicMapCellPosition: ").append_1(l_selectedGeographicCellPosition.toString_0()).toString_0(), this, "setSelectedGeographicCellPosition")
        this.f_selectedGeographicCellPosition := l_selectedGeographicCellPosition
    }
    isStickyItemSelected_0() {
        return this.f_stickyItemSelected
    }
    setStickyItemSelected_1(l_stickyItemSelected) {
        this.f_stickyItemSelected := l_stickyItemSelected
    }
    getSelectedStickyItem_0() {
        return this.f_selectedStickyItem
    }
    setSelectedStickyItem_1(l_selectedStickyItem) {
        this.f_selectedStickyItem := l_selectedStickyItem
    }
    getSelectedStickyItemIndex_0() {
        return this.f_selectedStickyItemIndex
    }
    setSelectedStickyItemIndex_1(l_selectedStickyItemIndex) {
        this.f_selectedStickyItemIndex := l_selectedStickyItemIndex
    }
    getHashtable_0() {
        return this.f_hashtable
    }
}


