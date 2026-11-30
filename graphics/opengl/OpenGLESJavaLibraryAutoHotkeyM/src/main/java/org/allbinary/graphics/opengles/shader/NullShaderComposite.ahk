; Generated Code Do Not Modify
; package org.allbinary.graphics.opengles.shader

class NullShaderComposite extends ShaderComposite {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "NullShaderComposite")
            return
        NullShaderComposite.f_instance := NullShaderComposite_NullShaderComposite_Anon_instance_1().jinit_NullShaderComposite_NullShaderComposite_Anon_instance_1_8(OpenGLCapabilities.getInstance_0().f_VERSION_2_0, [Shader().jinit_Shader_0(), Shader().jinit_Shader_0()], CompositeShaderUpdater.getInstance_0(), ShaderInitializer.getInstance_0(), ModelViewProjection.getInstance_0(), NullOpenGLProcessorFactory.getInstance_0(), NullOpenGLProcessorFactory.getInstance_0(), NullOpenGLProcessorFactory.getInstance_0())
    }

    initFields_NullShaderComposite() {
    }
    static getInstance_0() {
        return NullShaderComposite.f_instance
    }
    jinit_NullShaderComposite_8(l_requiresOpenGLVersion, l_shaderArray, l_compositeShaderUpdater, l_shaderInitializer, l_modelViewProjection, l_colorOpenGLProcessor, l_vertexOpenGLProcessor, l_disableProgramShaderOpenGLProcessor) {
        this.jinit_ShaderComposite_8(l_requiresOpenGLVersion, l_shaderArray, l_compositeShaderUpdater, l_shaderInitializer, l_modelViewProjection, l_colorOpenGLProcessor, l_vertexOpenGLProcessor, l_disableProgramShaderOpenGLProcessor)
        this.initFields_NullShaderComposite()
        this.f_useProgramShaderOpenGLProcessor := NullOpenGLProcessorFactory.getInstance_0()
        return this
    }
}

class NullShaderComposite_NullShaderComposite_Anon_instance_1 extends NullShaderComposite {

    initFields_NullShaderComposite_NullShaderComposite_Anon_instance_1() {
    }
        jinit_NullShaderComposite_NullShaderComposite_Anon_instance_1_8(l_jarg0, l_jarg1, l_jarg2, l_jarg3, l_jarg4, l_jarg5, l_jarg6, l_jarg7) {
            this.jinit_NullShaderComposite_8(l_jarg0, l_jarg1, l_jarg2, l_jarg3, l_jarg4, l_jarg5, l_jarg6, l_jarg7)
            this.initFields_NullShaderComposite_NullShaderComposite_Anon_instance_1()
            return this
        }
        init_1(l_gl) {
        }
}


