; Generated Code Do Not Modify
; package org.allbinary.game.resource

class FeaturedResourceRelativeRelationshipFactory extends FeaturedResourceFactory {
    f_basicArrayListUtil := JNull
    static f_INSTANCE := JNull

    static __New() {
        if (this.Prototype.__Class != "FeaturedResourceRelativeRelationshipFactory")
            return
        FeaturedResourceRelativeRelationshipFactory.f_INSTANCE := FeaturedResourceRelativeRelationshipFactory().jinit_FeaturedResourceRelativeRelationshipFactory_0()
    }

    initFields_FeaturedResourceRelativeRelationshipFactory() {
        this.f_basicArrayListUtil := BasicArrayListUtil.getInstance_0()
    }
    jinit_FeaturedResourceRelativeRelationshipFactory_0() {
        this.jinit_FeaturedResourceFactory_0()
        this.initFields_FeaturedResourceRelativeRelationshipFactory()
        return this
    }
    static getInstance_0() {
        return FeaturedResourceRelativeRelationshipFactory.f_INSTANCE
    }
    getRelativeRelationshipList_2(l_resource, l_layer) {
        l_featureReleaseList := this.getList_0()
        l_size := this.getList_0().size_0()
        l_index := 0
        jforN69850 := true
        while ((jforN69850 ? (jforN69850 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_featureInterface := l_featureReleaseList.f_objectArray[l_index + 1]
            if (l_featureInterface.isFeature_0()) {
                l_list := l_featureInterface.getResourceRelativeRelationshipList_1(l_resource)
                if ((!JR.eq(l_list, this.f_basicArrayListUtil.getImmutableInstance_0()))) {
                    return this.duplicate_2(l_list, l_layer)
                }
            }
        }
        throw JR.throwable(Exception().jinit_Exception_1(StringMaker().jinit_StringMaker_0().append_1("Not available for current feature selection or Resource: ").append_1(l_resource).toString_0()))
    }
    duplicate_2(l_list, l_layer) {
        l_pointFactory := PointFactory.getInstance_0()
        l_newList := BasicArrayListD().jinit_BasicArrayListD_0()
        l_size := l_list.size_0()
        l_index := 0
        jforN70443 := true
        while ((jforN70443 ? (jforN70443 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_relativeRelationship := l_list.f_objectArray[l_index + 1]
            l_newList.add_1(RelativeLayerRelationship().jinit_RelativeLayerRelationship_3(l_layer, l_pointFactory.createXY_2(l_relativeRelationship.getX_0(), l_relativeRelationship.getY_0()), BasicArrayListUtil.getInstance_0().getImmutableInstance_0()))
        }
        return l_newList
    }
}


