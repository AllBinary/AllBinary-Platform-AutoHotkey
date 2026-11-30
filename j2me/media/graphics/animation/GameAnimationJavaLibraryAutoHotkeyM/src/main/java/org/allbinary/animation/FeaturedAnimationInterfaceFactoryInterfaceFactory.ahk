; Generated Code Do Not Modify
; package org.allbinary.animation

class FeaturedAnimationInterfaceFactoryInterfaceFactory extends FeaturedResourceFactory {
    static f_INSTANCE := JNull

    static __New() {
        if (this.Prototype.__Class != "FeaturedAnimationInterfaceFactoryInterfaceFactory")
            return
        FeaturedAnimationInterfaceFactoryInterfaceFactory.f_INSTANCE := FeaturedAnimationInterfaceFactoryInterfaceFactory().jinit_FeaturedAnimationInterfaceFactoryInterfaceFactory_0()
    }

    initFields_FeaturedAnimationInterfaceFactoryInterfaceFactory() {
    }
    jinit_FeaturedAnimationInterfaceFactoryInterfaceFactory_0() {
        this.jinit_FeaturedResourceFactory_0()
        this.initFields_FeaturedAnimationInterfaceFactoryInterfaceFactory()
        return this
    }
    static getInstance_0() {
        return FeaturedAnimationInterfaceFactoryInterfaceFactory.f_INSTANCE
    }
    getRectangle_1(l_resource) {
        return this.getRectangleXY_3(l_resource, 0, 0)
    }
    getRectangleXY_3(l_resource, l_x, l_y) {
        l_pointFactory := PointFactory.getInstance_0()
        l_list := this.getList_0()
        l_scale := GameConfigurationCentral.getInstance_0().f_SCALE.getValue_0().intValue_0()
        l_size := this.getList_0().size_0()
        l_index := 0
        jforN69189 := true
        while ((jforN69189 ? (jforN69189 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_featureInterface := l_list.f_objectArray[l_index + 1]
            if (l_featureInterface.isFeature_0()) {
                l_rectangle := l_featureInterface.getRectangle_1(l_resource)
                if ((!JR.eq(l_rectangle, RectangleFactory.f_SINGLETON))) {
                    return Rectangle().jinit_Rectangle_3(l_pointFactory.createXY_2(l_x, l_y), (((JR.i32(l_rectangle.getWidth_0() * l_scale)) >> ((1) & 31))), (((JR.i32(l_rectangle.getHeight_0() * l_scale)) >> ((1) & 31))))
                }
            }
        }
        throw JR.throwable(Exception().jinit_Exception_1(StringMaker().jinit_StringMaker_0().append_1("No rectangle available for current feature selection or Resource: ").append_1(l_resource).toString_0()))
    }
    getProcedural_1(l_resource) {
        return this.getBasicAnimationInterfaceFactoryInstance_1(l_resource)
    }
    get_1(l_resource) {
        return this.getBasicAnimationInterfaceFactoryInstance_1(l_resource)
    }
    getBasicAnimationInterfaceFactoryInstance_1(l_resource) {
        l_list := this.getList_0()
        l_resourceTypeAvailableList := BasicArrayListD().jinit_BasicArrayListD_0()
        l_size := this.getList_0().size_0()
        l_featureInterface := JNull
        l_animationInterfaceFactoryInterface := JNull
        l_index := 0
        jforN70184 := true
        while ((jforN70184 ? (jforN70184 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_featureInterface := l_list.f_objectArray[l_index + 1]
            if (l_featureInterface.isFeature_0()) {
                l_resourceTypeAvailableList.add_1(l_featureInterface)
                l_animationInterfaceFactoryInterface := l_featureInterface.getBasicAnimationInterfaceFactoryInstance_1(l_resource)
                if ((!JR.eq(l_animationInterfaceFactoryInterface, NullAnimationFactory.f_NULL_NOT_FOR_USE_ANIMATION_FACTORY))) {
                    return l_animationInterfaceFactoryInterface
                }
            }
        }
        if ((l_resourceTypeAvailableList.size_0() > 0)) {
            l_NO_ANIMATION_AVAILABLE_FROM := "No animation available from: "
            l_FOR_FACTORIES := " factories: "
            l_FOR_RESOURCE := " for Resource: "
            l_HAS_KEY := " has: "
            l_RESOURCES_LABEL := " resources "
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1(l_NO_ANIMATION_AVAILABLE_FROM)
            l_stringBuffer.appendint_1(l_resourceTypeAvailableList.size_0())
            l_stringBuffer.append_1(CommonSeps.getInstance_0().f_FORWARD_SLASH)
            l_stringBuffer.appendint_1(l_size)
            l_stringBuffer.append_1(l_FOR_FACTORIES)
            l_size2 := l_resourceTypeAvailableList.size_0()
            l_index := 0
            jforN71429 := true
            while ((jforN71429 ? (jforN71429 := false, true) : (l_index++, true)) && ((l_index < l_size2))) {
                l_stringBuffer.append_1(l_resourceTypeAvailableList.get_1(l_index).toString_0())
                l_stringBuffer.append_1(CommonSeps.getInstance_0().f_COMMA_SEP)
            }
            l_stringBuffer.append_1(l_FOR_RESOURCE)
            l_stringBuffer.append_1(l_resource)
            l_index := 0
            jforN71670 := true
            while ((jforN71670 ? (jforN71670 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_stringBuffer.append_1(CommonSeps.getInstance_0().f_NEW_LINE)
                l_featureInterface := l_list.f_objectArray[l_index + 1]
                if (l_featureInterface.isFeature_0()) {
                    l_stringBuffer.append_1(StringUtil.getInstance_0().toString_1(l_featureInterface))
                    l_stringBuffer.append_1(l_HAS_KEY)
                    l_stringBuffer.appendint_1(l_featureInterface.getHashtable_0().size_0())
                    l_stringBuffer.append_1(l_RESOURCES_LABEL)
                }
            }
            throw JR.throwable(Exception().jinit_Exception_1(l_stringBuffer.toString_0()))
        } else {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_index := 0
            jforN70548 := true
            while ((jforN70548 ? (jforN70548 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_featureInterface := l_list.f_objectArray[l_index + 1]
                l_stringBuffer.append_1(l_featureInterface.toString_0())
                l_stringBuffer.append_1(CommonSeps.getInstance_0().f_SPACE)
            }
            l_result := l_stringBuffer.toString_0()
            l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
            throw JR.throwable(Exception().jinit_Exception_1(l_stringBuffer.append_1("No feature resource type available for Resource: ").append_1(l_resource).append_1(" Resource Factories Available: ").append_1(l_result).toString_0()))
        }
    }
}


