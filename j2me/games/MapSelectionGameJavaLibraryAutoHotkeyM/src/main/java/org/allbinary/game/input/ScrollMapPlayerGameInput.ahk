; Generated Code Do Not Modify
; package org.allbinary.game.input

class ScrollMapPlayerGameInput extends PlayerGameInput {
    f_inputProcessorArray := JNull
    f_border := 0
    f_inputList := JNull
    f_isSingleKeyProcessing := false
    f_geographicMapInterface := JNull
    f_maxBottom := 0
    f_maxRight := 0
    f_scrollMapEvent := JNull

    initFields_ScrollMapPlayerGameInput() {
        this.f_inputProcessorArray := JR.newArray(InputFactory.getInstance_0().f_MAX, JNull)
        this.f_border := 150
        this.f_isSingleKeyProcessing := (Features.getInstance_0().isFeature_1(InputFeatureFactory.getInstance_0().f_SINGLE_KEY_REPEAT_PRESS) || Features.getInstance_0().isFeature_1(InputFeatureFactory.getInstance_0().f_SINGLE_KEY_PRESS))
        this.f_scrollMapEvent := ScrollMapEvent().jinit_ScrollMapEvent_1(this)
    }
    jinit_ScrollMapPlayerGameInput_3(l_geographicMapInterface, l_list, l_playerInputId) {
        this.jinit_PlayerGameInput_3(l_list, BasicArrayListD().jinit_BasicArrayListD_0(), l_playerInputId)
        this.initFields_ScrollMapPlayerGameInput()
        this.initInputProcessors_0()
        this.f_geographicMapInterface := l_geographicMapInterface
        this.f_inputList := l_list
        this.init_0()
        return this
    }
    move_2(l_dx, l_dy) {
        l_terrainTiledLayer := this.f_geographicMapInterface.getAllBinaryTiledLayer_0()
        l_terrainTiledLayer.moveDXY_2(JR.i32(-(l_dx)), JR.i32(-(l_dy)))
        this.f_scrollMapEvent.setDxDy_2(JR.i32(-(l_dx)), JR.i32(-(l_dy)))
        ScrollMapEventHandler.getInstance_0().fireEvent_1(this.f_scrollMapEvent)
    }
    init_0() {
        this.f_maxBottom := this.getSpecialHeight_0()
        this.f_maxRight := this.getSpecialWidth_0()
    }
    scrollMiddleX_0() {
        l_terrainTiledLayer := this.f_geographicMapInterface.getAllBinaryTiledLayer_0()
        l_displayInfo := DisplayInfoSingleton.getInstance_0()
        this.move_2(JR.i32(-(l_terrainTiledLayer.getXP_0())), 0)
        if ((l_terrainTiledLayer.getWidth_0() < l_displayInfo.getLastWidth_0())) {
            l_diffX := (((JR.i32(l_displayInfo.getLastWidth_0() - l_terrainTiledLayer.getWidth_0())) >> ((1) & 31)))
            this.move_2(JR.i32(-(l_diffX)), 0)
        } else {
            l_diffX := (((JR.i32(l_terrainTiledLayer.getWidth_0() - l_displayInfo.getLastWidth_0())) >> ((1) & 31)))
            this.move_2(l_diffX, 0)
        }
    }
    scrollY_1(l_anchor) {
        l_terrainTiledLayer := this.f_geographicMapInterface.getAllBinaryTiledLayer_0()
        l_displayInfo := DisplayInfoSingleton.getInstance_0()
        if ((l_anchor == Graphics.f_TOP)) {
            this.f_logUtil.putF_3("Top", this, "scrollY")
        } else if ((l_anchor == Graphics.f_BOTTOM)) {
            this.f_logUtil.putF_3("Bottom", this, "scrollY")
            l_diffY := (JR.i32(l_terrainTiledLayer.getHeight_0() - l_displayInfo.getLastHeight_0()))
            this.move_2(0, l_diffY)
        } else if ((l_anchor == Graphics.f_VCENTER)) {
            this.f_logUtil.putF_3("Center", this, "scrollY")
            l_diffY := JR.idiv((JR.i32(l_terrainTiledLayer.getHeight_0() - l_displayInfo.getLastHeight_0())), 2)
            this.move_2(0, l_diffY)
        } else {
            throw JR.throwable(Exception().jinit_Exception_1("No Such Anchor Supported"))
        }
    }
    up_0() {
        l_y := JR.i32(this.f_geographicMapInterface.getAllBinaryTiledLayer_0().getYP_0() - 10)
        if (this.keepOnMapMinY_1(l_y)) {
            this.move_2(0, JR.i32(-(10)))
        }
    }
    down_0() {
        l_y := JR.i32(JR.i32(-(this.f_geographicMapInterface.getAllBinaryTiledLayer_0().getYP_0())) + 10)
        if (this.keepOnMapMaxY_1(l_y)) {
            this.move_2(0, 10)
        }
    }
    right_0() {
        l_x := JR.i32(this.f_geographicMapInterface.getAllBinaryTiledLayer_0().getYP_0() + 10)
        if (this.keepOnMapMinX_1(l_x)) {
            this.move_2(10, 0)
        }
    }
    left_0() {
        l_x := JR.i32(JR.i32(-(this.f_geographicMapInterface.getAllBinaryTiledLayer_0().getYP_0())) - 10)
        if (this.keepOnMapMaxX_1(l_x)) {
            this.move_2(JR.i32(-(10)), 0)
        }
    }
    initInputProcessors_0() {
        this.f_inputProcessorArray[Canvas.f_UP + 1] := ScrollMapUpGameInputProcessor().jinit_ScrollMapUpGameInputProcessor_1(this)
        this.f_inputProcessorArray[Canvas.f_DOWN + 1] := ScrollMapDownGameInputProcessor().jinit_ScrollMapDownGameInputProcessor_1(this)
        this.f_inputProcessorArray[Canvas.f_KEY_NUM9 + 1] := ScrollMapRightGameInputProcessor().jinit_ScrollMapRightGameInputProcessor_1(this)
        this.f_inputProcessorArray[Canvas.f_KEY_NUM7 + 1] := ScrollMapLeftGameInputProcessor().jinit_ScrollMapLeftGameInputProcessor_1(this)
        GameInputProcessorUtil.init_1(this.f_inputProcessorArray)
    }
    processInputKey_1(l_key) {
        this.f_inputProcessorArray[l_key + 1].processEvent_2(AllBinaryGameLayerManager.getNullInstance_0(), GameKeyEvent.f_NONE)
    }
    processInput_1(l_layerManager) {
        try {
            l_size := this.f_inputList.size_0()
            l_key := 0
            l_index := 0
            jforN81955 := true
            while ((jforN81955 ? (jforN81955 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_gameKeyEvent := this.f_inputList.get_1(l_index)
                l_key := l_gameKeyEvent.getKey_0()
                this.processInputKey_1(l_key)
            }
            if (this.f_isSingleKeyProcessing) {
                this.clear_0()
            } else {
                this.update_0()
            }
        } catch Any as jcaughtN81878e {
            jcaughtN81878 := JR.caught(jcaughtN81878e)
            if (JR.instanceOf(jcaughtN81878, "Exception")) {
                l_e := jcaughtN81878
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_gameInputStrings.f_PROCESS_INPUT, l_e)
            } else {
                throw jcaughtN81878
            }
        }
    }
    getSpecialHeight_0() {
        l_terrainTiledLayer := this.f_geographicMapInterface.getAllBinaryTiledLayer_0()
        l_displayInfo := DisplayInfoSingleton.getInstance_0()
        if ((l_terrainTiledLayer.getHeight_0() > l_displayInfo.getLastHeight_0())) {
            return JR.i32(l_terrainTiledLayer.getHeight_0() - l_displayInfo.getLastHeight_0())
        } else {
            return JR.i32(JR.i32(l_displayInfo.getLastHeight_0() - l_terrainTiledLayer.getHeight_0()) + l_terrainTiledLayer.getCellHeight_0())
        }
    }
    getSpecialWidth_0() {
        l_terrainTiledLayer := this.f_geographicMapInterface.getAllBinaryTiledLayer_0()
        l_displayInfo := DisplayInfoSingleton.getInstance_0()
        if ((l_terrainTiledLayer.getWidth_0() > l_displayInfo.getLastWidth_0())) {
            return JR.i32(l_terrainTiledLayer.getWidth_0() - l_displayInfo.getLastWidth_0())
        } else {
            return JR.i32(JR.i32(l_displayInfo.getLastWidth_0() - l_terrainTiledLayer.getWidth_0()) + l_terrainTiledLayer.getCellWidth_0())
        }
    }
    keepOnMapMaxY_1(l_newY) {
        l_y := this.f_geographicMapInterface.getAllBinaryTiledLayer_0().getYP_0()
        if ((l_y > JR.i32(this.f_maxBottom + this.f_border))) {
            return false
        } else {
            return true
        }
    }
    keepOnMapMinY_1(l_newY) {
        l_y := this.f_geographicMapInterface.getAllBinaryTiledLayer_0().getYP_0()
        if ((l_y < JR.i32(-(this.f_border)))) {
            return false
        } else {
            return true
        }
    }
    keepOnMapMaxX_1(l_newX) {
        l_x := this.f_geographicMapInterface.getAllBinaryTiledLayer_0().getXP_0()
        if ((l_x < JR.i32(JR.i32(-(this.f_maxRight)) - this.f_border))) {
            return false
        } else {
            return true
        }
    }
    keepOnMapMinX_1(l_newX) {
        l_x := this.f_geographicMapInterface.getAllBinaryTiledLayer_0().getXP_0()
        if ((l_x > this.f_border)) {
            return false
        } else {
            return true
        }
    }
}


