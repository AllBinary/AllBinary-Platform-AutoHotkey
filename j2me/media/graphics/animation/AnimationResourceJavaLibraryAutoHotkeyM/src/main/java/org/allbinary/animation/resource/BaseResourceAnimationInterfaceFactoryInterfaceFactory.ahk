; Generated Code Do Not Modify
; package org.allbinary.animation.resource

class BaseResourceAnimationInterfaceFactoryInterfaceFactory extends JObject {
    static jinterfaces := " FeatureResourceAnimationInterfaceFactoryInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_hashtable := JNull
    f_rectangleHashtable := JNull
    f_rectangleArrayOfArraysHashtable := JNull
    f_name := JNull
    f_initialized := false

    initFields_BaseResourceAnimationInterfaceFactoryInterfaceFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_BaseResourceAnimationInterfaceFactoryInterfaceFactory_4(l_name, l_hashtable, l_rectangleHashtable, l_rectangleArrayHashtable) {
        this.jinit_JObject_0()
        this.initFields_BaseResourceAnimationInterfaceFactoryInterfaceFactory()
        this.f_hashtable := l_hashtable
        this.f_rectangleHashtable := l_rectangleHashtable
        this.f_rectangleArrayOfArraysHashtable := l_rectangleArrayHashtable
        this.f_name := l_name
        return this
    }
    getName_0() {
        return this.f_name
    }
    init_1(l_level) {
        l_commonStrings := CommonStrings.getInstance_0()
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("Available List of Animations: ").append_1(this.f_hashtable.toString_0()).toString_0(), this, l_commonStrings.f_INIT)
        this.setInitialized_1(true)
    }
    initImageCache_2(l_imageCache, l_level) {
    }
    add_2(l_resource, l_animationInterfaceFactoryInterface) {
        if (this.f_hashtable.containsKey_1(l_resource)) {
            throw JR.throwable(Exception().jinit_Exception_1(StringMaker().jinit_StringMaker_0().append_1("Resource Already Created: ").append_1(l_resource).toString_0()))
        }
        this.f_hashtable.put_2(l_resource, l_animationInterfaceFactoryInterface)
    }
    getBasicAnimationInterfaceFactoryInstance_1(l_resource) {
        l_basicAnimationInterfaceFactoryInterfaceCanBeNull := this.f_hashtable.get_1(l_resource)
        if ((l_basicAnimationInterfaceFactoryInterfaceCanBeNull == JNull)) {
            return NullAnimationFactory.f_NULL_NOT_FOR_USE_ANIMATION_FACTORY
        }
        return l_basicAnimationInterfaceFactoryInterfaceCanBeNull
    }
    getRectangle_1(l_resource) {
        l_rectangleCanBeNull := this.f_rectangleHashtable.get_1(l_resource)
        if ((l_rectangleCanBeNull == JNull)) {
            return RectangleFactory.f_SINGLETON
        }
        return l_rectangleCanBeNull
    }
    addRectangle_2(l_resource, l_rectangle) {
        this.f_rectangleHashtable.put_2(l_resource, l_rectangle)
    }
    getRectangleArrayOfArrays_1(l_resource) {
        l_valueCanBeNull := this.f_rectangleArrayOfArraysHashtable.get_1(l_resource)
        if ((l_valueCanBeNull != JNull)) {
            l_rectangleArrayOfArrays := l_valueCanBeNull
            return l_rectangleArrayOfArrays
        } else {
            return RectangleFactory.f_ARRAY_OF_ARRAYS
        }
    }
    addRectangleArrayOfArrays_2(l_resource, l_rectangleArrayOfArrays) {
        this.f_rectangleArrayOfArraysHashtable.put_2(l_resource, l_rectangleArrayOfArrays)
    }
    isFeature_0() {
        return false
    }
    isLoadingLevel_1(l_level) {
        l_resourceLoadingLevelFactory := ResourceLoadingLevelFactory.getInstance_0()
        if ((l_level == l_resourceLoadingLevelFactory.f_LOAD_ALL.getLevel_0())) {
            return true
        } else {
            return false
        }
    }
    toString_0() {
        return StringMaker().jinit_StringMaker_0().append_1(JR.getClass(this).getName_0()).append_1(CommonSeps.getInstance_0().f_SEMICOLON).append_1(CommonSeps.getInstance_0().f_SPACE).append_1(this.f_name).toString_0()
    }
    getHashtable_0() {
        return this.f_hashtable
    }
    getRectangleHashtable_0() {
        return this.f_rectangleHashtable
    }
    getRectangleArrayOfArraysHashtable_0() {
        return this.f_rectangleArrayOfArraysHashtable
    }
    setInitialized_1(l_initialized) {
        this.f_initialized := l_initialized
    }
    isInitialized_0() {
        return this.f_initialized
    }
}


