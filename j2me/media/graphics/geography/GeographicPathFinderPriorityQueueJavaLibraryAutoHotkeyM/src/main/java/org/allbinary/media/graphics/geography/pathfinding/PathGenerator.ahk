; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.pathfinding

class PathGenerator extends JObject {
    static jinterfaces := " PathGeneratorInterface "
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "PathGenerator")
            return
        PathGenerator.f_SINGLETON := PathGenerator().jinit_PathGenerator_0()
    }

    initFields_PathGenerator() {
    }
    static getInstance_0() {
        return PathGenerator.f_SINGLETON
    }
    jinit_PathGenerator_0() {
        this.jinit_JObject_0()
        this.initFields_PathGenerator()
        return this
    }
    init_2(l_geographicMapInterface, l_totalPaths) {
    }
    getInstanceNoCache_3(l_geographicMapInterface, l_pathFindingInfo, l_totalPaths) {
        l_geographicMapCellPositionBasicArrayList := this.create_3(l_geographicMapInterface, l_pathFindingInfo, l_totalPaths)
        return l_geographicMapCellPositionBasicArrayList
    }
    createList_4(l_geographicMapInterface, l_geographicMapCellHistory, l_pathFindingInfo, l_totalPaths) {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    create_3(l_geographicMapInterface, l_pathFindingInfo, l_totalPaths) {
        l_startPathFindingNodeList := l_pathFindingInfo.getStartPathFindingNodeList_0()
        l_endPathFindingNodeList := l_pathFindingInfo.getEndPathFindingNodeList_0()
        l_geographicPathFinderInterface := l_pathFindingInfo.getPathFinder_0()
        l_geographicMapCellPositionBasicArrayList := l_geographicPathFinderInterface.searchTotalPath_3(l_startPathFindingNodeList, l_endPathFindingNodeList, l_totalPaths)
        return l_geographicMapCellPositionBasicArrayList
    }
    createN_4(l_geographicMapInterface, l_pathFindingInfo, l_totalPaths, l_multipassState) {
        l_startPathFindingNodeList := l_pathFindingInfo.getStartPathFindingNodeList_0()
        l_endPathFindingNodeList := l_pathFindingInfo.getEndPathFindingNodeList_0()
        l_geographicPathFinderInterface := l_pathFindingInfo.getPathFinder_0()
        l_geographicMapCellPositionBasicArrayList := l_geographicPathFinderInterface.searchTotalPathN_4(l_startPathFindingNodeList, l_endPathFindingNodeList, l_totalPaths, l_multipassState)
        return l_geographicMapCellPositionBasicArrayList
    }
    isValid_2(l_pathList, l_geographicMapCellHistory) {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
}


