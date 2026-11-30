; Generated Code Do Not Modify
; package org.allbinary.graphics.opengles.shader

class AppRendererShaderUpdaterFactory extends ShaderUpdater {
    f_NULL_SHADER_COMPOSITE_ARRAY := JNull
    f_shaderCompositeArray := JNull
    f_shaderOpenGLProcessorArray := JNull
    static f_instanceC := JNull

    static __New() {
        if (this.Prototype.__Class != "AppRendererShaderUpdaterFactory")
            return
        AppRendererShaderUpdaterFactory.f_instanceC := AppRendererShaderUpdaterFactory().jinit_AppRendererShaderUpdaterFactory_0()
    }

    initFields_AppRendererShaderUpdaterFactory() {
        this.f_NULL_SHADER_COMPOSITE_ARRAY := JR.newArray(0, JNull)
        this.f_shaderCompositeArray := this.f_NULL_SHADER_COMPOSITE_ARRAY
        this.f_shaderOpenGLProcessorArray := JR.newArray(0, JNull)
    }

    jinit_AppRendererShaderUpdaterFactory_0() {
        this.jinit_ShaderUpdater_0()
        this.initFields_AppRendererShaderUpdaterFactory()
        return this
    }
    static getInstance_0() {
        return AppRendererShaderUpdaterFactory.f_instanceC
    }
    getTestShaders_0() {
        return this.f_shaderOpenGLProcessorArray
    }
    setShaderComposite_1(l_object3d) {
    }
}


