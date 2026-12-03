; Generated Code Do Not Modify
; package javax.microedition.khronos.opengles

class GL11 extends JObject {
    static jinterfaces := " GL10 "
    static f_GL_ACTIVE_TEXTURE := 34016
    static f_GL_ADD_SIGNED := 34164
    static f_GL_ALPHA_SCALE := 3356
    static f_GL_ALPHA_TEST_FUNC := 3009
    static f_GL_ALPHA_TEST_REF := 3010
    static f_GL_ARRAY_BUFFER := 34962
    static f_GL_ARRAY_BUFFER_BINDING := 34964
    static f_GL_BLEND_DST := 3040
    static f_GL_BLEND_SRC := 3041
    static f_GL_BUFFER_ACCESS := 35003
    static f_GL_BUFFER_SIZE := 34660
    static f_GL_BUFFER_USAGE := 34661
    static f_GL_CLIENT_ACTIVE_TEXTURE := 34017
    static f_GL_CLIP_PLANE0 := 12288
    static f_GL_CLIP_PLANE1 := 12289
    static f_GL_CLIP_PLANE2 := 12290
    static f_GL_CLIP_PLANE3 := 12291
    static f_GL_CLIP_PLANE4 := 12292
    static f_GL_CLIP_PLANE5 := 12293
    static f_GL_COLOR_ARRAY_BUFFER_BINDING := 34968
    static f_GL_COLOR_ARRAY_POINTER := 32912
    static f_GL_COLOR_ARRAY_SIZE := 32897
    static f_GL_COLOR_ARRAY_STRIDE := 32899
    static f_GL_COLOR_ARRAY_TYPE := 32898
    static f_GL_COLOR_CLEAR_VALUE := 3106
    static f_GL_COLOR_WRITEMASK := 3107
    static f_GL_COMBINE := 34160
    static f_GL_COMBINE_ALPHA := 34162
    static f_GL_COMBINE_RGB := 34161
    static f_GL_CONSTANT := 34166
    static f_GL_COORD_REPLACE_OES := 34914
    static f_GL_CULL_FACE_MODE := 2885
    static f_GL_CURRENT_COLOR := 2816
    static f_GL_CURRENT_NORMAL := 2818
    static f_GL_CURRENT_TEXTURE_COORDS := 2819
    static f_GL_DEPTH_CLEAR_VALUE := 2931
    static f_GL_DEPTH_FUNC := 2932
    static f_GL_DEPTH_RANGE := 2928
    static f_GL_DEPTH_WRITEMASK := 2930
    static f_GL_DOT3_RGB := 34478
    static f_GL_DOT3_RGBA := 34479
    static f_GL_DYNAMIC_DRAW := 35048
    static f_GL_ELEMENT_ARRAY_BUFFER := 34963
    static f_GL_ELEMENT_ARRAY_BUFFER_BINDING := 34965
    static f_GL_FRONT_FACE := 2886
    static f_GL_GENERATE_MIPMAP := 33169
    static f_GL_GENERATE_MIPMAP_HINT := 33170
    static f_GL_INTERPOLATE := 34165
    static f_GL_LINE_WIDTH := 2849
    static f_GL_LOGIC_OP_MODE := 3056
    static f_GL_MATRIX_MODE := 2976
    static f_GL_MAX_CLIP_PLANES := 3378
    static f_GL_MODELVIEW_MATRIX := 2982
    static f_GL_MODELVIEW_MATRIX_FLOAT_AS_INT_BITS_OES := 35213
    static f_GL_MODELVIEW_STACK_DEPTH := 2979
    static f_GL_NORMAL_ARRAY_BUFFER_BINDING := 34967
    static f_GL_NORMAL_ARRAY_POINTER := 32911
    static f_GL_NORMAL_ARRAY_STRIDE := 32895
    static f_GL_NORMAL_ARRAY_TYPE := 32894
    static f_GL_OPERAND0_ALPHA := 34200
    static f_GL_OPERAND0_RGB := 34192
    static f_GL_OPERAND1_ALPHA := 34201
    static f_GL_OPERAND1_RGB := 34193
    static f_GL_OPERAND2_ALPHA := 34202
    static f_GL_OPERAND2_RGB := 34194
    static f_GL_POINT_DISTANCE_ATTENUATION := 33065
    static f_GL_POINT_FADE_THRESHOLD_SIZE := 33064
    static f_GL_POINT_SIZE := 2833
    static f_GL_POINT_SIZE_ARRAY_BUFFER_BINDING_OES := 35743
    static f_GL_POINT_SIZE_ARRAY_OES := 35740
    static f_GL_POINT_SIZE_ARRAY_POINTER_OES := 35212
    static f_GL_POINT_SIZE_ARRAY_STRIDE_OES := 35211
    static f_GL_POINT_SIZE_ARRAY_TYPE_OES := 35210
    static f_GL_POINT_SIZE_MAX := 33063
    static f_GL_POINT_SIZE_MIN := 33062
    static f_GL_POINT_SPRITE_OES := 34913
    static f_GL_POLYGON_OFFSET_FACTOR := 32824
    static f_GL_POLYGON_OFFSET_UNITS := 10752
    static f_GL_PREVIOUS := 34168
    static f_GL_PRIMARY_COLOR := 34167
    static f_GL_PROJECTION_MATRIX := 2983
    static f_GL_PROJECTION_MATRIX_FLOAT_AS_INT_BITS_OES := 35214
    static f_GL_PROJECTION_STACK_DEPTH := 2980
    static f_GL_RGB_SCALE := 34163
    static f_GL_SAMPLE_BUFFERS := 32936
    static f_GL_SAMPLE_COVERAGE_INVERT := 32939
    static f_GL_SAMPLE_COVERAGE_VALUE := 32938
    static f_GL_SAMPLES := 32937
    static f_GL_SCISSOR_BOX := 3088
    static f_GL_SHADE_MODEL := 2900
    static f_GL_SRC0_ALPHA := 34184
    static f_GL_SRC0_RGB := 34176
    static f_GL_SRC1_ALPHA := 34185
    static f_GL_SRC1_RGB := 34177
    static f_GL_SRC2_ALPHA := 34186
    static f_GL_SRC2_RGB := 34178
    static f_GL_STATIC_DRAW := 35044
    static f_GL_STENCIL_CLEAR_VALUE := 2961
    static f_GL_STENCIL_FAIL := 2964
    static f_GL_STENCIL_FUNC := 2962
    static f_GL_STENCIL_PASS_DEPTH_FAIL := 2965
    static f_GL_STENCIL_PASS_DEPTH_PASS := 2966
    static f_GL_STENCIL_REF := 2967
    static f_GL_STENCIL_VALUE_MASK := 2963
    static f_GL_STENCIL_WRITEMASK := 2968
    static f_GL_SUBTRACT := 34023
    static f_GL_TEXTURE_BINDING_2D := 32873
    static f_GL_TEXTURE_COORD_ARRAY_BUFFER_BINDING := 34970
    static f_GL_TEXTURE_COORD_ARRAY_POINTER := 32914
    static f_GL_TEXTURE_COORD_ARRAY_SIZE := 32904
    static f_GL_TEXTURE_COORD_ARRAY_STRIDE := 32906
    static f_GL_TEXTURE_COORD_ARRAY_TYPE := 32905
    static f_GL_TEXTURE_MATRIX := 2984
    static f_GL_TEXTURE_MATRIX_FLOAT_AS_INT_BITS_OES := 35215
    static f_GL_TEXTURE_STACK_DEPTH := 2981
    static f_GL_VERTEX_ARRAY_BUFFER_BINDING := 34966
    static f_GL_VERTEX_ARRAY_POINTER := 32910
    static f_GL_VERTEX_ARRAY_SIZE := 32890
    static f_GL_VERTEX_ARRAY_STRIDE := 32892
    static f_GL_VERTEX_ARRAY_TYPE := 32891
    static f_GL_VIEWPORT := 2978
    static f_GL_WRITE_ONLY := 35001

    jinit_GL11_0() {
        return this
    }
    glBindBuffer_2(l_target, l_buffer) {
        throw JR.abstractMethod("glBindBuffer")
    }
    glBufferData_4(l_target, l_size, l_data, l_usage) {
        throw JR.abstractMethod("glBufferData")
    }
    glBufferSubData_4(l_target, l_offset, l_size, l_data) {
        throw JR.abstractMethod("glBufferSubData")
    }
    glClipPlanef_3(l_plane, l_equation, l_offset) {
        throw JR.abstractMethod("glClipPlanef")
    }
    glClipPlanef_2(l_plane, l_equation) {
        throw JR.abstractMethod("glClipPlanef")
    }
    glColor4ub_4(l_red, l_green, l_blue, l_alpha) {
        throw JR.abstractMethod("glColor4ub")
    }
    glColorPointer_4(l_size, l_type, l_stride, l_offset) {
        throw JR.abstractMethod("glColorPointer")
    }
    glDeleteBuffers_3(l_n, l_buffers, l_offset) {
        throw JR.abstractMethod("glDeleteBuffers")
    }
    glDeleteBuffers_2(l_n, l_buffers) {
        throw JR.abstractMethod("glDeleteBuffers")
    }
    glDrawElements_4(l_mode, l_count, l_type, l_offset) {
        throw JR.abstractMethod("glDrawElements")
    }
    glGenBuffers_3(l_n, l_buffers, l_offset) {
        throw JR.abstractMethod("glGenBuffers")
    }
    glGenBuffers_2(l_n, l_buffers) {
        throw JR.abstractMethod("glGenBuffers")
    }
    glGetBufferParameteriv_4(l_target, l_pname, l_params, l_offset) {
        throw JR.abstractMethod("glGetBufferParameteriv")
    }
    glGetBufferParameteriv_3(l_target, l_pname, l_params) {
        throw JR.abstractMethod("glGetBufferParameteriv")
    }
    glGetClipPlanef_3(l_pname, l_eqn, l_offset) {
        throw JR.abstractMethod("glGetClipPlanef")
    }
    glGetClipPlanef_2(l_pname, l_eqn) {
        throw JR.abstractMethod("glGetClipPlanef")
    }
    glGetFloatv_3(l_pname, l_params, l_offset) {
        throw JR.abstractMethod("glGetFloatv")
    }
    glGetFloatv_2(l_pname, l_params) {
        throw JR.abstractMethod("glGetFloatv")
    }
    glGetLightfv_4(l_light, l_pname, l_params, l_offset) {
        throw JR.abstractMethod("glGetLightfv")
    }
    glGetLightfv_3(l_light, l_pname, l_params) {
        throw JR.abstractMethod("glGetLightfv")
    }
    glGetMaterialfv_4(l_face, l_pname, l_params, l_offset) {
        throw JR.abstractMethod("glGetMaterialfv")
    }
    glGetMaterialfv_3(l_face, l_pname, l_params) {
        throw JR.abstractMethod("glGetMaterialfv")
    }
    glGetTexEnviv_4(l_env, l_pname, l_params, l_offset) {
        throw JR.abstractMethod("glGetTexEnviv")
    }
    glGetTexEnviv_3(l_env, l_pname, l_params) {
        throw JR.abstractMethod("glGetTexEnviv")
    }
    glGetTexParameterfv_4(l_target, l_pname, l_params, l_offset) {
        throw JR.abstractMethod("glGetTexParameterfv")
    }
    glGetTexParameterfv_3(l_target, l_pname, l_params) {
        throw JR.abstractMethod("glGetTexParameterfv")
    }
    glGetTexParameteriv_4(l_target, l_pname, l_params, l_offset) {
        throw JR.abstractMethod("glGetTexParameteriv")
    }
    glGetTexParameteriv_3(l_target, l_pname, l_params) {
        throw JR.abstractMethod("glGetTexParameteriv")
    }
    glIsBuffer_1(l_buffer) {
        throw JR.abstractMethod("glIsBuffer")
    }
    glIsEnabled_1(l_cap) {
        throw JR.abstractMethod("glIsEnabled")
    }
    glIsTexture_1(l_texture) {
        throw JR.abstractMethod("glIsTexture")
    }
    glNormalPointer_3(l_type, l_stride, l_offset) {
        throw JR.abstractMethod("glNormalPointer")
    }
    glPointParameterf_2(l_pname, l_param) {
        throw JR.abstractMethod("glPointParameterf")
    }
    glPointParameterfv_3(l_pname, l_params, l_offset) {
        throw JR.abstractMethod("glPointParameterfv")
    }
    glPointParameterfv_2(l_pname, l_params) {
        throw JR.abstractMethod("glPointParameterfv")
    }
    glTexCoordPointer_4(l_size, l_type, l_stride, l_offset) {
        throw JR.abstractMethod("glTexCoordPointer")
    }
    glTexEnvi_3(l_target, l_pname, l_param) {
        throw JR.abstractMethod("glTexEnvi")
    }
    glTexEnviv_4(l_target, l_pname, l_params, l_offset) {
        throw JR.abstractMethod("glTexEnviv")
    }
    glTexEnviv_3(l_target, l_pname, l_params) {
        throw JR.abstractMethod("glTexEnviv")
    }
    glTexParameterfv_4(l_target, l_pname, l_params, l_offset) {
        throw JR.abstractMethod("glTexParameterfv")
    }
    glTexParameterfv_3(l_target, l_pname, l_params) {
        throw JR.abstractMethod("glTexParameterfv")
    }
    glTexParameteri_3(l_target, l_pname, l_param) {
        throw JR.abstractMethod("glTexParameteri")
    }
    glTexParameteriv_4(l_target, l_pname, l_params, l_offset) {
        throw JR.abstractMethod("glTexParameteriv")
    }
    glTexParameteriv_3(l_target, l_pname, l_params) {
        throw JR.abstractMethod("glTexParameteriv")
    }
    glVertexPointer_4(l_size, l_type, l_stride, l_offset) {
        throw JR.abstractMethod("glVertexPointer")
    }
}


