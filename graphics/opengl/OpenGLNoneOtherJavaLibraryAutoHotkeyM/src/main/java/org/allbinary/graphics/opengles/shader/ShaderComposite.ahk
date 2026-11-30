; Generated Code Do Not Modify
; package org.allbinary.graphics.opengles.shader

class ShaderComposite extends JObject {
    f_disableProgramShaderOpenGLProcessor := JNull
    f_requiresOpenGLVersion := JNull
    f_shaderArray := JNull
    f_shaderInitializer := JNull
    f_compositeShaderUpdater := JNull
    f_modelViewProjection := JNull
    f_colorOpenGLProcessor := JNull
    f_vertexOpenGLProcessor := JNull
    f_useProgramShaderOpenGLProcessor := JNull
    f_shaderMatrixOpenGLProcessor := JNull
    f_colorEnableVertexAttribArrayOpenGLProcessor := JNull
    f_normalEnableVertexAttribArrayOpenGLProcessor := JNull
    f_vertexEnableVertexAttribArrayOpenGLProcessor := JNull
    f_textureEnableVertexAttribArrayOpenGLProcessor := JNull
    f_colorDisableVertexAttribArrayOpenGLProcessor := JNull
    f_normalDisableVertexAttribArrayOpenGLProcessor := JNull
    f_vertexDisableVertexAttribArrayOpenGLProcessor := JNull
    f_textureDisableVertexAttribArrayOpenGLProcessor := JNull
    f_uniformLightPositionOpenGLProcessor := JNull
    f_uniformLightColorOpenGLProcessor := JNull
    f_uniformCameraPositionOpenGLProcessor := JNull
    f_uniformTextureUnitOpenGLProcessor := JNull
    f_programHandle := 0

    initFields_ShaderComposite() {
        this.f_useProgramShaderOpenGLProcessor := NullOpenGLProcessorFactory.getInstance_0()
        this.f_shaderMatrixOpenGLProcessor := NullOpenGLProcessorFactory.getInstance_0()
        this.f_colorEnableVertexAttribArrayOpenGLProcessor := NullOpenGLProcessorFactory.getInstance_0()
        this.f_normalEnableVertexAttribArrayOpenGLProcessor := NullOpenGLProcessorFactory.getInstance_0()
        this.f_vertexEnableVertexAttribArrayOpenGLProcessor := NullOpenGLProcessorFactory.getInstance_0()
        this.f_textureEnableVertexAttribArrayOpenGLProcessor := NullOpenGLProcessorFactory.getInstance_0()
        this.f_colorDisableVertexAttribArrayOpenGLProcessor := NullOpenGLProcessorFactory.getInstance_0()
        this.f_normalDisableVertexAttribArrayOpenGLProcessor := NullOpenGLProcessorFactory.getInstance_0()
        this.f_vertexDisableVertexAttribArrayOpenGLProcessor := NullOpenGLProcessorFactory.getInstance_0()
        this.f_textureDisableVertexAttribArrayOpenGLProcessor := NullOpenGLProcessorFactory.getInstance_0()
        this.f_uniformLightPositionOpenGLProcessor := NullOpenGLTextureProcessor.getInstance_0()
        this.f_uniformLightColorOpenGLProcessor := NullOpenGLTextureProcessor.getInstance_0()
        this.f_uniformCameraPositionOpenGLProcessor := NullOpenGLTextureProcessor.getInstance_0()
        this.f_uniformTextureUnitOpenGLProcessor := NullOpenGLTextureProcessor.getInstance_0()
    }
    jinit_ShaderComposite_8(l_requiresOpenGLVersion, l_shaderArray, l_compositeShaderUpdater, l_shaderInitializer, l_modelViewProjection, l_colorOpenGLProcessor, l_vertexOpenGLProcessor, l_disableProgramShaderOpenGLProcessor) {
        this.jinit_JObject_0()
        this.initFields_ShaderComposite()
        this.f_requiresOpenGLVersion := l_requiresOpenGLVersion
        this.f_shaderArray := l_shaderArray
        this.f_shaderInitializer := l_shaderInitializer
        this.f_compositeShaderUpdater := l_compositeShaderUpdater
        this.f_modelViewProjection := l_modelViewProjection
        this.f_colorOpenGLProcessor := l_colorOpenGLProcessor
        this.f_vertexOpenGLProcessor := l_vertexOpenGLProcessor
        this.f_disableProgramShaderOpenGLProcessor := l_disableProgramShaderOpenGLProcessor
        return this
    }
    init_1(l_gl) {
        this.f_programHandle := this.f_shaderInitializer.init_3(l_gl, this.f_shaderArray, StringUtil.getInstance_0().getArrayInstance_0())
    }
}


