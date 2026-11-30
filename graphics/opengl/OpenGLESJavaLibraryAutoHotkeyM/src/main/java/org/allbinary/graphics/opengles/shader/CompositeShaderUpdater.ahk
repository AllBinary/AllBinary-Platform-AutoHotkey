; Generated Code Do Not Modify
; package org.allbinary.graphics.opengles.shader

class CompositeShaderUpdater extends ShaderUpdater {
    f_commonSeps := JNull
    f_shaderStrings := JNull
    f_uniformBlockHandleArray := JNull
    f_uniformBlockArray := JNull
    f_uniformHandleArray := JNull
    f_uniformArray := JNull
    f_attributeHandleArray := JNull
    f_attributeArray := JNull
    static f_instanceC := JNull

    static __New() {
        if (this.Prototype.__Class != "CompositeShaderUpdater")
            return
        CompositeShaderUpdater.f_instanceC := CompositeShaderUpdater().jinit_CompositeShaderUpdater_4(StringUtil.getInstance_0().getArrayInstance_0(), StringUtil.getInstance_0().getArrayInstance_0(), StringUtil.getInstance_0().getArrayInstance_0(), NullUtil.getInstance_0().f_NULL_INT_ARRAY)
    }

    initFields_CompositeShaderUpdater() {
        this.f_commonSeps := CommonSeps.getInstance_0()
        this.f_shaderStrings := ShaderStrings.getInstance_0()
    }
    static getInstance_0() {
        return CompositeShaderUpdater.f_instanceC
    }
    jinit_CompositeShaderUpdater_4(l_uniformBlockArray, l_uniformArray, l_attributeArray, l_attributeHandleArray) {
        this.jinit_ShaderUpdater_0()
        this.initFields_CompositeShaderUpdater()
        this.f_uniformBlockArray := l_uniformBlockArray
        this.f_uniformBlockHandleArray := JR.newArray(this.f_uniformBlockArray.Length, 0)
        this.f_uniformArray := l_uniformArray
        this.f_uniformHandleArray := JR.newArray(this.f_uniformArray.Length, 0)
        this.f_attributeArray := l_attributeArray
        this.f_attributeHandleArray := l_attributeHandleArray
        return this
    }
    onSurfaceCreated_3(l_gl, l_eglConfig, l_programHandle) {
    }
    onSurfaceDestroyed_1(l_gl) {
    }
}


