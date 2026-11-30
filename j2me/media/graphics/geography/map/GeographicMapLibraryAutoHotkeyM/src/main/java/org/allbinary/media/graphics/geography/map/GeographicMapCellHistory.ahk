; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.map

class GeographicMapCellHistory extends JObject {
    static jinterfaces := " UpdateMyFontInterface "
    f_logUtil := JNull
    f_booleanFactory := JNull
    f_list := JNull
    f_visitedList := JNull
    f_MISSED_INFO := JNull
    f_animation := JNull
    f_myFontProcessor := JNull
    f_totalVisited := 0
    f_halfWidth := 0
    f_fontHeight := 0
    f_RED := 0
    static f_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY := JNull

    static __New() {
        if (this.Prototype.__Class != "GeographicMapCellHistory")
            return
        GeographicMapCellHistory.f_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY := JR.newArray(0, JNull)
    }

    initFields_GeographicMapCellHistory() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_booleanFactory := BooleanFactory.getInstance_0()
        this.f_MISSED_INFO := "Missed"
        this.f_animation := TextAnimation().jinit_TextAnimation_2(this.f_MISSED_INFO, AnimationBehavior.getInstance_0())
        this.f_myFontProcessor := UpdateMyFontProcessor().jinit_UpdateMyFontProcessor_1(this)
        this.f_halfWidth := 0
        this.f_fontHeight := 0
        this.f_RED := BasicColorFactory.getInstance_0().f_RED.intValue_0()
    }
    jinit_GeographicMapCellHistory_0() {
        this.jinit_JObject_0()
        this.initFields_GeographicMapCellHistory()
        this.f_list := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_visitedList := BasicArrayListD().jinit_BasicArrayListD_0()
        this.init_0()
        return this
    }
    updateMeasurement_1(l_graphics) {
        l_font := l_graphics.getFont_0()
        this.f_fontHeight := l_font.getHeight_0()
        this.f_myFontProcessor := MyFontProcessor.getInstance_0()
    }
    getTotalVisited_0() {
        return this.f_totalVisited
    }
    getTotalNotVisited_0() {
        return JR.i32(this.getSize_0() - this.f_totalVisited)
    }
    getSize_0() {
        return this.f_list.size_0()
    }
    trackAll_1(l_list) {
        l_size := l_list.size_0()
        this.f_list.ensureCapacity_1(l_size)
        this.f_visitedList.ensureCapacity_1(l_size)
        l_geographicMapCellPosition := JNull
        l_index := 0
        jforN74064 := true
        while ((jforN74064 ? (jforN74064 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_geographicMapCellPosition := l_list.get_1(l_index)
            this.track_1(l_geographicMapCellPosition)
        }
    }
    track_1(l_geographicMapCellPosition) {
        if ((!this.f_list.contains_1(l_geographicMapCellPosition))) {
            this.f_list.add_1(l_geographicMapCellPosition)
            this.f_visitedList.add_1(this.f_booleanFactory.f_FALSE)
        }
    }
    getTracked_0() {
        return this.f_list
    }
    getVisited_0() {
        return this.f_visitedList
    }
    getAfterIfNotLast_1(l_geographicMapCellPosition) {
        l_localList := this.f_list
        l_index := l_localList.indexOf_1(l_geographicMapCellPosition)
        if ((l_localList.size_0() > JR.i32(l_index + 1))) {
            return l_localList.get_1(JR.i32(l_index + 1))
        }
        return l_geographicMapCellPosition
    }
    getFirstUnvisited_0() {
        l_localList := this.f_list
        l_localVisitedList := this.f_visitedList
        l_size := l_localVisitedList.size_0()
        l_value := JNull
        l_index := 0
        jforN74980 := true
        while ((jforN74980 ? (jforN74980 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_value := this.f_visitedList.get_1(l_index)
            if ((JR.eq(l_value, this.f_booleanFactory.f_FALSE))) {
                return l_localList.get_1(l_index)
            }
        }
        return l_localList.get_1(0)
    }
    getFirstUnvisitedIndex_0() {
        l_localVisitedList := this.f_visitedList
        l_size := l_localVisitedList.size_0()
        l_value := JNull
        l_index := 0
        jforN75373 := true
        while ((jforN75373 ? (jforN75373 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_value := this.f_visitedList.get_1(l_index)
            if ((JR.eq(l_value, this.f_booleanFactory.f_FALSE))) {
                return l_index
            }
        }
        return 0
    }
    getInPathButNotTracked_1(l_pathList) {
        l_inPathButNotTrackedList := BasicArrayListD().jinit_BasicArrayListD_0()
        l_localList := this.f_list
        l_size := l_pathList.size_0()
        l_geographicMapCellPosition := JNull
        l_index := 0
        jforN75760 := true
        while ((jforN75760 ? (jforN75760 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_geographicMapCellPosition := l_pathList.get_1(l_index)
            if ((!l_localList.contains_1(l_geographicMapCellPosition))) {
                l_inPathButNotTrackedList.add_1(l_geographicMapCellPosition)
            }
        }
        return l_inPathButNotTrackedList
    }
    isVisited_1(l_geographicMapCellPosition) {
        l_index := this.f_list.indexOf_1(l_geographicMapCellPosition)
        if ((l_index != JR.i32(-(1)))) {
            l_value := this.f_visitedList.get_1(l_index)
            if ((JR.eq(l_value, this.f_booleanFactory.f_TRUE))) {
                return true
            }
        } else {
        }
        return false
    }
    visit_1(l_geographicMapCellPosition) {
        l_index := this.f_list.indexOf_1(l_geographicMapCellPosition)
        l_value := JNull
        if ((l_index != JR.i32(-(1)))) {
            l_value := this.f_visitedList.get_1(l_index)
            l_TRUE := this.f_booleanFactory.f_TRUE
            if ((!JR.eq(l_value, l_TRUE))) {
                this.f_visitedList.set_2(l_index, l_TRUE)
                this.f_totalVisited++
                return true
            }
        } else {
        }
        return false
    }
    isAllVisited_0() {
        if ((this.f_totalVisited == JR.i32(this.getSize_0() - 1))) {
            return true
        } else {
            return false
        }
    }
    isAllVisited2_0() {
        if ((this.f_totalVisited == this.getSize_0())) {
            return true
        } else {
            return false
        }
    }
    isPortionVisited_1(l_basicDecimal) {
        l_size := this.getSize_0()
        l_numberRequired := JR.idiv((JR.i32(l_size << ((l_basicDecimal.getScaledFactor_0()) & 31))), JR.i32(l_basicDecimal.getUnscaled_0()))
        l_numberNotVisited := JR.i32(JR.i32(this.getSize_0() - 1) - this.f_totalVisited)
        if ((JR.i32(l_size - l_numberNotVisited) > l_numberRequired)) {
            return true
        } else {
            return false
        }
    }
    reset_0() {
        l_localVisitedList := this.f_visitedList
        l_localFalseBoolean := this.f_booleanFactory.f_FALSE
        l_size := l_localVisitedList.size_0()
        l_index := JR.i32(l_size - 1)
        jforN77378 := true
        while ((jforN77378 ? (jforN77378 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            l_localVisitedList.set_2(l_index, l_localFalseBoolean)
        }
        this.f_totalVisited := 0
    }
    paintNotVisitedRelativeToPoint_3(l_graphics, l_tiledLayer, l_point) {
        l_x := JR.i32(l_point.getX_0() - l_tiledLayer.getXP_0())
        l_y := JR.i32(l_point.getY_0() - l_tiledLayer.getYP_0())
        if ((this.f_halfWidth == 0)) {
            this.f_halfWidth := ((l_graphics.getFont_0().stringWidth_1(this.f_MISSED_INFO) >> ((1) & 31)))
        }
        l_height := JR.i32(2 * this.f_fontHeight)
        this.f_animation.paintXY_3(l_graphics, JR.i32(l_x + this.f_halfWidth), JR.i32(l_y + (l_height)))
    }
    paintNotVisited_2(l_graphics, l_geographicMapInterface) {
        try {
            this.f_myFontProcessor.process_1(l_graphics)
            l_graphics.setColor_1(this.f_RED)
            l_localVisitedList := this.f_visitedList
            l_size := l_localVisitedList.size_0()
            l_geographicMapCellPosition := JNull
            l_isCellVisitedBoolean := JNull
            l_index := l_size
            while ((((--l_index) >= 0))) {
                l_geographicMapCellPosition := this.f_list.get_1(l_index)
                l_isCellVisitedBoolean := l_localVisitedList.get_1(l_index)
                if ((!l_isCellVisitedBoolean.booleanValue_0())) {
                    this.paintNotVisitedRelativeToPoint_3(l_graphics, l_geographicMapInterface.getAllBinaryTiledLayer_0(), l_geographicMapCellPosition.getPoint_0())
                }
            }
        } catch Any as jcaughtN78101e {
            jcaughtN78101 := JR.caught(jcaughtN78101e)
            if (JR.instanceOf(jcaughtN78101, "Exception")) {
                l_e := jcaughtN78101
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, "paintNotVisited", l_e)
            } else {
                throw jcaughtN78101
            }
        }
    }
    init_0() {
        this.f_list.clear_0()
        this.f_visitedList.clear_0()
        this.f_totalVisited := 0
    }
}


