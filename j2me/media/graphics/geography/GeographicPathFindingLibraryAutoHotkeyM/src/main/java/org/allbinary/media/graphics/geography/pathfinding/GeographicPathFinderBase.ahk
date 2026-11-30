; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.pathfinding

class GeographicPathFinderBase extends JObject {
    f_commonStrings := JNull
    static f_NULL_GEOGRAPHIC_PATH_FINDER_BASE := JNull

    static __New() {
        if (this.Prototype.__Class != "GeographicPathFinderBase")
            return
        GeographicPathFinderBase.f_NULL_GEOGRAPHIC_PATH_FINDER_BASE := GeographicPathFinderBase().jinit_GeographicPathFinderBase_0()
    }

    initFields_GeographicPathFinderBase() {
        this.f_commonStrings := CommonStrings.getInstance_0()
    }

    jinit_GeographicPathFinderBase_0() {
        this.jinit_JObject_0()
        this.initFields_GeographicPathFinderBase()
        return this
    }
    searchTotalPath_3(l_startPathFindingNodeList, l_endPathFindingNodeList, l_totalPaths) {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    searchTotalPathN_4(l_startPathFindingNodeList, l_endPathFindingNodeList, l_totalPaths, l_multipassState) {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
}


