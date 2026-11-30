; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.map.racetrack

class RaceTracksPathPrinter extends JObject {

    initFields_RaceTracksPathPrinter() {
    }

    jinit_RaceTracksPathPrinter_0() {
        this.jinit_JObject_0()
        this.initFields_RaceTracksPathPrinter()
        return this
    }
    printPath_1(l_list) {
        l_size := l_list.size_0()
        l_index := 0
        jforN67057 := true
        while ((jforN67057 ? (jforN67057 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_anyType := l_list.get_1(l_index)
            PreLogUtil.put_3(StringMaker().jinit_StringMaker_0().append_1("pathList.add(cellPositionFactory.getInstance").append_1(l_anyType.toString_0()).append_1(")`;").toString_0(), this, "printPath")
        }
    }
    printPaths_1(l_list) {
        l_size := l_list.size_0()
        l_index := 0
        jforN67388 := true
        while ((jforN67388 ? (jforN67388 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            System.f_out.println_1(StringMaker().jinit_StringMaker_0().append_1(" Path ").appendint_1(l_index).append_1(CommonLabels.getInstance_0().f_COLON_SEP).toString_0())
            this.printPath_1(l_list.get_1(l_index))
        }
    }
}


