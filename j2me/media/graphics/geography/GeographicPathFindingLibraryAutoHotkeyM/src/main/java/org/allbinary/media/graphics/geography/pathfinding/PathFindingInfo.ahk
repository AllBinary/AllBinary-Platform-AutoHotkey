; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.pathfinding

class PathFindingInfo extends JObject {
    static jinterfaces := " PathFindingInfoInterface "
    f_pathFinder := JNull
    f_startPathFindingNodeList := JNull
    f_endPathFindingNodeList := JNull
    f_pathFindingNodeCostInfoFactoryInterface := JNull
    static f_NULL_PATH_FINDING_INFO := JNull

    static __New() {
        if (this.Prototype.__Class != "PathFindingInfo")
            return
        PathFindingInfo.f_NULL_PATH_FINDING_INFO := PathFindingInfo().jinit_PathFindingInfo_3(PathFindingNodeCostInfoFactoryBase.f_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE, BasicArrayListUtil.getInstance_0().getImmutableInstance_0(), BasicArrayListUtil.getInstance_0().getImmutableInstance_0())
    }

    initFields_PathFindingInfo() {
        this.f_pathFinder := GeographicPathFinderBase.f_NULL_GEOGRAPHIC_PATH_FINDER_BASE
    }
    jinit_PathFindingInfo_3(l_pathFindingNodeCostInfoFactoryInterface, l_startPathFindingNodeList, l_endPathFindingNodeList) {
        this.jinit_JObject_0()
        this.initFields_PathFindingInfo()
        this.f_pathFindingNodeCostInfoFactoryInterface := l_pathFindingNodeCostInfoFactoryInterface
        this.f_startPathFindingNodeList := l_startPathFindingNodeList
        this.f_endPathFindingNodeList := l_endPathFindingNodeList
        return this
    }
    getStartPathFindingNodeList_0() {
        return this.f_startPathFindingNodeList
    }
    getEndPathFindingNodeList_0() {
        return this.f_endPathFindingNodeList
    }
    getPathFinder_0() {
        return this.f_pathFinder
    }
    addStartPathFindingNode_1(l_startPathFindingNode) {
        this.f_startPathFindingNodeList.add_1(l_startPathFindingNode)
    }
    addEndPathFindingNode_1(l_endPathFindingNode) {
        this.f_endPathFindingNodeList.add_1(l_endPathFindingNode)
    }
    setPathFinder_1(l_pathFinder) {
        this.f_pathFinder := l_pathFinder
    }
    getPathFindingNodeCostInfoFactoryInterface_0() {
        return this.f_pathFindingNodeCostInfoFactoryInterface
    }
}


