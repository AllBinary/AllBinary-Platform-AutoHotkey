; Generated Code Do Not Modify
; package org.allbinary.opengles

class JOGL10 extends JObject {
    static jinterfaces := " GL10 "
    f_RED := JNull
    f_GREEN := JNull
    f_BLUE := JNull
    f_ALPHA := JNull
    f_PNAME := JNull
    f__PNAME := JNull
    f_PARAM := JNull
    f_PARAMS := JNull
    f_LIGHT := JNull
    f_FACE := JNull
    f_TARGET := JNull
    f_gl10 := JNull
    f_glu := JNull
    f_GL_LINE := 0
    f_GL_QUAD_STRIP := 0

    initFields_JOGL10() {
        this.f_RED := "red: "
        this.f_GREEN := " green: "
        this.f_BLUE := " blue: "
        this.f_ALPHA := " alpha: "
        this.f_PNAME := "pname: "
        this.f__PNAME := " pname: "
        this.f_PARAM := " param: "
        this.f_PARAMS := " params: "
        this.f_LIGHT := "light: "
        this.f_FACE := "face: "
        this.f_TARGET := "target: "
    }
    jinit_JOGL10_2(l_gl, l_gl2) {
        this.jinit_JObject_0()
        this.initFields_JOGL10()
        this.f_gl10 := l_gl2
        this.f_glu := GLU.createGLU_1(this.f_gl10)
        this.f_GL_LINE := GL2.f_GL_LINE
        this.f_GL_QUAD_STRIP := GL2.f_GL_QUAD_STRIP
        return this
    }
    getJOGLGL_0() {
        return this.f_gl10
    }
    glActiveTexture_1(l_texture) {
        this.f_gl10.glActiveTexture_1(l_texture)
    }
    glAlphaFunc_2(l_func, l_ref) {
        this.f_gl10.glAlphaFunc_2(l_func, l_ref)
    }
    glBindTexture_2(l_target, l_texture) {
        this.f_gl10.glBindTexture_2(l_target, l_texture)
    }
    glBlendFunc_2(l_sfactor, l_dfactor) {
        this.f_gl10.glBlendFunc_2(l_sfactor, l_dfactor)
    }
    glClear_1(l_mask) {
        this.f_gl10.glClear_1(l_mask)
    }
    glClearColor_4(l_red, l_green, l_blue, l_alpha) {
        this.f_gl10.glClearColor_4(l_red, l_green, l_blue, l_alpha)
    }
    glClearDepthf_1(l_depth) {
        this.f_gl10.glClearDepthf_1(l_depth)
    }
    glClearStencil_1(l_s) {
        this.f_gl10.glClearStencil_1(l_s)
    }
    glClientActiveTexture_1(l_texture) {
        this.f_gl10.glClientActiveTexture_1(l_texture)
    }
    glColor4f_4(l_red, l_green, l_blue, l_alpha) {
        this.f_gl10.glColor4f_4(l_red, l_green, l_blue, l_alpha)
    }
    glColorMask_4(l_red, l_green, l_blue, l_alpha) {
        this.f_gl10.glColorMask_4(l_red, l_green, l_blue, l_alpha)
    }
    glColorPointer_4(l_size, l_type, l_stride, l_pointer) {
        this.f_gl10.glColorPointer_4(l_size, l_type, l_stride, l_pointer)
    }
    glCompressedTexImage2D_8(l_target, l_level, l_internalformat, l_width, l_height, l_border, l_imageSize, l_data) {
        this.f_gl10.glCompressedTexImage2D_8(l_target, l_level, l_internalformat, l_width, l_height, l_border, l_imageSize, l_data)
    }
    glCompressedTexSubImage2D_9(l_target, l_level, l_xoffset, l_yoffset, l_width, l_height, l_format, l_imageSize, l_data) {
        this.f_gl10.glCompressedTexSubImage2D_9(l_target, l_level, l_xoffset, l_yoffset, l_width, l_height, l_format, l_imageSize, l_data)
    }
    glCopyTexImage2D_8(l_target, l_level, l_internalformat, l_x, l_y, l_width, l_height, l_border) {
        this.f_gl10.glCopyTexImage2D_8(l_target, l_level, l_internalformat, l_x, l_y, l_width, l_height, l_border)
    }
    glCopyTexSubImage2D_8(l_target, l_level, l_xoffset, l_yoffset, l_x, l_y, l_width, l_height) {
        this.f_gl10.glCopyTexSubImage2D_8(l_target, l_level, l_xoffset, l_yoffset, l_x, l_y, l_width, l_height)
    }
    glCullFace_1(l_mode) {
        this.f_gl10.glCullFace_1(l_mode)
    }
    glDeleteTextures_3(l_n, l_textures, l_offset) {
        this.f_gl10.glDeleteTextures_3(l_n, l_textures, l_offset)
    }
    glDeleteTextures_2(l_n, l_textures) {
        this.f_gl10.glDeleteTextures_2(l_n, l_textures)
    }
    glDepthFunc_1(l_func) {
        this.f_gl10.glDepthFunc_1(l_func)
    }
    glDepthMask_1(l_flag) {
        this.f_gl10.glDepthMask_1(l_flag)
    }
    glDepthRangef_2(l_zNear, l_zFar) {
        this.f_gl10.glDepthRangef_2(l_zNear, l_zFar)
    }
    glDisable_1(l_cap) {
        this.f_gl10.glDisable_1(l_cap)
    }
    glDisableClientState_1(l_array) {
        this.f_gl10.glDisableClientState_1(l_array)
    }
    glDrawArrays_3(l_mode, l_first, l_count) {
        this.f_gl10.glDrawArrays_3(l_mode, l_first, l_count)
    }
    glDrawElements_4(l_mode, l_count, l_type, l_indices) {
        this.f_gl10.glDrawElements_4(l_mode, l_count, l_type, l_indices)
    }
    glEnable_1(l_cap) {
        this.f_gl10.glEnable_1(l_cap)
    }
    glEnableClientState_1(l_array) {
        this.f_gl10.glEnableClientState_1(l_array)
    }
    glFinish_0() {
        this.f_gl10.glFinish_0()
    }
    glFlush_0() {
        this.f_gl10.glFlush_0()
    }
    glFogf_2(l_pname, l_param) {
        this.f_gl10.glFogf_2(l_pname, l_param)
    }
    glFogfv_3(l_pname, l_params, l_offset) {
        this.f_gl10.glFogfv_3(l_pname, l_params, l_offset)
    }
    glFogfv_2(l_pname, l_params) {
        this.f_gl10.glFogfv_2(l_pname, l_params)
    }
    glFrontFace_1(l_mode) {
        this.f_gl10.glFrontFace_1(l_mode)
    }
    glFrustumf_6(l_left, l_right, l_bottom, l_top, l_zNear, l_zFar) {
        this.f_gl10.glFrustumf_6(l_left, l_right, l_bottom, l_top, l_zNear, l_zFar)
    }
    glGenTextures_3(l_n, l_textures, l_offset) {
        this.f_gl10.glGenTextures_3(l_n, l_textures, l_offset)
    }
    glGenTextures_2(l_n, l_textures) {
        this.f_gl10.glGenTextures_2(l_n, l_textures)
    }
    glGetError_0() {
        return this.f_gl10.glGetError_0()
    }
    glGetIntegerv_3(l_pname, l_params, l_offset) {
        this.f_gl10.glGetIntegerv_3(l_pname, l_params, l_offset)
    }
    glGetIntegerv_2(l_pname, l_params) {
        this.f_gl10.glGetIntegerv_2(l_pname, l_params)
    }
    glGetString_1(l_name) {
        return this.f_gl10.glGetString_1(l_name)
    }
    glHint_2(l_target, l_mode) {
        this.f_gl10.glHint_2(l_target, l_mode)
    }
    glLightModelf_2(l_pname, l_param) {
        this.f_gl10.glLightModelf_2(l_pname, l_param)
    }
    glLightModelfv_3(l_pname, l_params, l_offset) {
        this.f_gl10.glLightModelfv_3(l_pname, l_params, l_offset)
    }
    glLightModelfv_2(l_pname, l_params) {
        this.f_gl10.glLightModelfv_2(l_pname, l_params)
    }
    glLightf_3(l_light, l_pname, l_param) {
        this.f_gl10.glLightf_3(l_light, l_pname, l_param)
    }
    glLightfv_4(l_light, l_pname, l_params, l_offset) {
        this.f_gl10.glLightfv_4(l_light, l_pname, l_params, l_offset)
    }
    glLightfv_3(l_light, l_pname, l_params) {
        this.f_gl10.glLightfv_3(l_light, l_pname, l_params)
    }
    glLineWidth_1(l_width) {
        this.f_gl10.glLineWidth_1(l_width)
    }
    glLoadIdentity_0() {
        this.f_gl10.glLoadIdentity_0()
    }
    glLoadMatrixf_2(l_m, l_offset) {
        this.f_gl10.glLoadMatrixf_2(l_m, l_offset)
    }
    glLoadMatrixf_1(l_m) {
        this.f_gl10.glLoadMatrixf_1(l_m)
    }
    glLogicOp_1(l_opcode) {
        this.f_gl10.glLogicOp_1(l_opcode)
    }
    glMaterialf_3(l_face, l_pname, l_param) {
        this.f_gl10.glMaterialf_3(l_face, l_pname, l_param)
    }
    glMaterialfv_4(l_face, l_pname, l_params, l_offset) {
        this.f_gl10.glMaterialfv_4(l_face, l_pname, l_params, l_offset)
    }
    glMaterialfv_3(l_face, l_pname, l_params) {
        this.f_gl10.glMaterialfv_3(l_face, l_pname, l_params)
    }
    glMatrixMode_1(l_mode) {
        this.f_gl10.glMatrixMode_1(l_mode)
    }
    glMultMatrixf_2(l_m, l_offset) {
        this.f_gl10.glMultMatrixf_2(l_m, l_offset)
    }
    glMultMatrixf_1(l_m) {
        this.f_gl10.glMultMatrixf_1(l_m)
    }
    glMultiTexCoord4f_5(l_target, l_s, l_t, l_r, l_q) {
        this.f_gl10.glMultiTexCoord4f_5(l_target, l_s, l_t, l_r, l_q)
    }
    glNormal3f_3(l_nx, l_ny, l_nz) {
        this.f_gl10.glNormal3f_3(l_nx, l_ny, l_nz)
    }
    glNormalPointer_3(l_type, l_stride, l_pointer) {
        this.f_gl10.glNormalPointer_3(l_type, l_stride, l_pointer)
    }
    glOrthof_6(l_left, l_right, l_bottom, l_top, l_zNear, l_zFar) {
        this.f_gl10.glOrthof_6(l_left, l_right, l_bottom, l_top, l_zNear, l_zFar)
    }
    glPixelStorei_2(l_pname, l_param) {
        this.f_gl10.glPixelStorei_2(l_pname, l_param)
    }
    glPointSize_1(l_size) {
        this.f_gl10.glPointSize_1(l_size)
    }
    glPolygonOffset_2(l_factor, l_units) {
        this.f_gl10.glPolygonOffset_2(l_factor, l_units)
    }
    glPopMatrix_0() {
        this.f_gl10.glPopMatrix_0()
    }
    glPushMatrix_0() {
        this.f_gl10.glPushMatrix_0()
    }
    glReadPixels_7(l_x, l_y, l_width, l_height, l_format, l_type, l_pixels) {
        this.f_gl10.glReadPixels_7(l_x, l_y, l_width, l_height, l_format, l_type, l_pixels)
    }
    glRotatef_4(l_angle, l_x, l_y, l_z) {
        this.f_gl10.glRotatef_4(l_angle, l_x, l_y, l_z)
    }
    glRotatex_4(l_angle, l_x, l_y, l_z) {
        this.f_gl10.glRotatef_4(l_angle, l_x, l_y, l_z)
    }
    glSampleCoverage_2(l_value, l_invert) {
        this.f_gl10.glSampleCoverage_2(l_value, l_invert)
    }
    glScalef_3(l_x, l_y, l_z) {
        this.f_gl10.glScalef_3(l_x, l_y, l_z)
    }
    glScalex_3(l_x, l_y, l_z) {
        this.f_gl10.glScalef_3(l_x, l_y, l_z)
    }
    glScissor_4(l_x, l_y, l_width, l_height) {
        this.f_gl10.glScissor_4(l_x, l_y, l_width, l_height)
    }
    glShadeModel_1(l_mode) {
        this.f_gl10.glShadeModel_1(l_mode)
    }
    glStencilFunc_3(l_func, l_ref, l_mask) {
        this.f_gl10.glStencilFunc_3(l_func, l_ref, l_mask)
    }
    glStencilMask_1(l_mask) {
        this.f_gl10.glStencilMask_1(l_mask)
    }
    glStencilOp_3(l_fail, l_zfail, l_zpass) {
        this.f_gl10.glStencilOp_3(l_fail, l_zfail, l_zpass)
    }
    glTexCoordPointer_4(l_size, l_type, l_stride, l_pointer) {
        this.f_gl10.glTexCoordPointer_4(l_size, l_type, l_stride, l_pointer)
    }
    glTexEnvf_3(l_target, l_pname, l_param) {
        this.f_gl10.glTexEnvf_3(l_target, l_pname, l_param)
    }
    glTexEnvfv_4(l_target, l_pname, l_params, l_offset) {
        this.f_gl10.glTexEnvfv_4(l_target, l_pname, l_params, l_offset)
    }
    glTexEnvfv_3(l_target, l_pname, l_params) {
        this.f_gl10.glTexEnvfv_3(l_target, l_pname, l_params)
    }
    glTexImage2D_9(l_target, l_level, l_internalformat, l_width, l_height, l_border, l_format, l_type, l_pixels) {
        this.f_gl10.glTexImage2D_9(l_target, l_level, l_internalformat, l_width, l_height, l_border, l_format, l_type, l_pixels)
    }
    glTexParameterf_3(l_target, l_pname, l_param) {
        this.f_gl10.glTexParameterf_3(l_target, l_pname, l_param)
    }
    glTexParameteri_3(l_target, l_pname, l_param) {
        this.f_gl10.glTexParameteri_3(l_target, l_pname, l_param)
    }
    glTexSubImage2D_9(l_target, l_level, l_xoffset, l_yoffset, l_width, l_height, l_format, l_type, l_pixels) {
        this.f_gl10.glTexSubImage2D_9(l_target, l_level, l_xoffset, l_yoffset, l_width, l_height, l_format, l_type, l_pixels)
    }
    glTranslatef_3(l_x, l_y, l_z) {
        this.f_gl10.glTranslatef_3(l_x, l_y, l_z)
    }
    glVertexPointer_4(l_size, l_type, l_stride, l_pointer) {
        this.f_gl10.glVertexPointer_4(l_size, l_type, l_stride, l_pointer)
    }
    glViewport_4(l_x, l_y, l_width, l_height) {
        this.f_gl10.glViewport_4(l_x, l_y, l_width, l_height)
    }
    glBegin_1(l_i) {
        this.f_gl10.glBegin_1(l_i)
    }
    glEnd_0() {
        this.f_gl10.glEnd_0()
    }
    glVertex3f_3(l_f, l_f2, l_f3) {
        this.f_gl10.glVertex3f_3(l_f, l_f2, l_f3)
    }
    glPolygonMode_2(l_i, l_i1) {
        this.f_gl10.glPolygonMode_2(l_i, l_i1)
    }
}


