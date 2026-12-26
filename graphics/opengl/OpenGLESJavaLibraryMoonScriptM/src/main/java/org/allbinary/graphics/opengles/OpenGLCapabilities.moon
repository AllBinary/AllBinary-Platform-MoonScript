-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2011 AllBinary
-- 
-- By agreeing to this license you and any business entity you represent are
-- legally bound to the AllBinary Open License Version 1 legal agreement.
-- 
-- You may obtain the AllBinary Open License Version 1 legal agreement from
-- AllBinary or the root directory of AllBinary's AllBinary Platform repository.
-- 
-- Created By: Travis Berthelot
-- 
-- Generated Code Do Not Modify
-- package org.allbinary.graphics.opengles
OpenGLCapabilities = {}
package.loaded['org.allbinary.graphics.opengles.OpenGLCapabilities'] = OpenGLCapabilities
require('java.lang.String')
local java_lazy
java_lazy = (name) ->
  local module
  jm_fn_1 = (_, key) ->
    module = module or require(name)
    return module[key]
  jm_fn_2 = (_, key, value) ->
    module = module or require(name)
    module[key] = value
    return
  return setmetatable({}, {__jmodule: name, __index: jm_fn_1, __newindex: jm_fn_2})
local java_real
java_real = (class_jm) ->
  metatable = type(class_jm) == 'table' and getmetatable(class_jm)
  if metatable and rawget(metatable, '__jmodule')
    return require(metatable.__jmodule)
  return class_jm
GL10 = java_lazy('javax.microedition.khronos.opengles.GL10')
GL11 = java_lazy('javax.microedition.khronos.opengles.GL11')
AndroidUtil = java_lazy('org.allbinary.AndroidUtil')
OpenGLESGL10ImageFactory = java_lazy('org.allbinary.image.opengles.OpenGLESGL10ImageFactory')
OpenGLESGL11VBOImageFactory = java_lazy('org.allbinary.image.opengles.OpenGLESGL11VBOImageFactory')
OpenGLImageSpecificFactory = java_lazy('org.allbinary.image.opengles.OpenGLImageSpecificFactory')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
Tokenizer = java_lazy('org.allbinary.logic.string.tokens.Tokenizer')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
Features = java_lazy('org.allbinary.game.configuration.feature.Features')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
OpenGLFeature = java_lazy('org.allbinary.graphics.opengles.OpenGLFeature')
OpenGLFeatureFactory = java_lazy('org.allbinary.graphics.opengles.OpenGLFeatureFactory')
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  if select('#', ...) > 0
    for index = 1, size
      array[index] = java_new_array(default, ...)
  else
    for index = 1, size
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
local java_instanceof_interface
java_instanceof_interface = (interface, wanted, depth) ->
  interface = java_real(interface)
  if interface == wanted
    return true
  if type(interface) != 'table' or depth > 32
    return false
  interfaces = rawget(interface, 'java_interfaces')
  if interfaces != nil
    for _, each in pairs(interfaces())
      if java_instanceof_interface(each, wanted, depth + 1)
        return true
  return false
local java_instanceof
java_instanceof = (object, class_jm) ->
  class_jm = java_real(class_jm)
  metatable = getmetatable(object)
  while metatable
    if metatable == class_jm
      return true
    interfaces = rawget(metatable, 'java_interfaces')
    if interfaces != nil
      for _, each in pairs(interfaces())
        if java_instanceof_interface(each, class_jm, 0)
          return true
    parent = getmetatable(metatable)
    metatable = parent and java_real(parent.__index)
  return false
java_fmod = math.fmod
local java_div_zero
java_div_zero = ->
  error(require('java.lang.ArithmeticException').new('/ by zero'), 0)
  return
local java_idiv
java_idiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  if q == 0x80000000
    return -0x80000000
  return q | 0
local java_ldiv
java_ldiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  return q | 0
local java_irem
java_irem = (a, b) ->
  if b == 0
    java_div_zero()
  return java_fmod(a, b)
local java_div
java_div = (a, b) ->
  if math.type(a) == 'integer' and math.type(b) == 'integer'
    if b == 0
      java_div_zero()
    q = a // b
    if q < 0 and q * b != a
      q = q + 1
    return q
  return a / b
local java_rem
java_rem = (a, b) ->
  if b == 0 and math.type(a) == 'integer' and math.type(b) == 'integer'
    java_div_zero()
  return java_fmod(a, b)
local java_lsar
java_lsar = (a, n) ->
  n = n & 63
  if n == 63
    if a < 0
      return -1
    return 0
  return a // (1 << n)
local java_int
java_int = (value) ->
  if math.type(value) == 'integer'
    return (value + 0x80000000 & 0xFFFFFFFF) - 0x80000000
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value != value
    return 0
  if value >= 2147483647
    return 2147483647
  if value <= (-2147483648)
    return -2147483648
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
local java_long
java_long = (value) ->
  if math.type(value) == 'integer'
    return value
  if type(value) == 'string'
    return java_int(value)
  if value != value
    return 0
  if value >= 9.2233720368547758e18
    return math.maxinteger
  if value <= (-9.2233720368547758e18)
    return math.mininteger
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
OpenGLCapabilities.__index = OpenGLCapabilities
OpenGLCapabilities.className = 'OpenGLCapabilities'
OpenGLCapabilities.javaClassName = 'org.allbinary.graphics.opengles.OpenGLCapabilities'
OpenGLCapabilities._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.CUSTOM_GL_SURFACE_VIEW = true
  self.stringUtil_pOpenGLCapabilities = StringUtil.getInstance()
  self.initialized_pOpenGLCapabilities = false
  self.glVersionString_pOpenGLCapabilities = self.stringUtil_pOpenGLCapabilities.EMPTY_STRING
  self.glShaderVersionString_pOpenGLCapabilities = self.stringUtil_pOpenGLCapabilities.EMPTY_STRING
  self.shaderVersion = 0
  self.glRenderer_pOpenGLCapabilities = self.stringUtil_pOpenGLCapabilities.EMPTY_STRING
  self.glVendor_pOpenGLCapabilities = self.stringUtil_pOpenGLCapabilities.EMPTY_STRING
  self.glExtensions_pOpenGLCapabilities = self.stringUtil_pOpenGLCapabilities.EMPTY_STRING
  if self.possiblyAccelerated_pOpenGLCapabilities == nil
    self.possiblyAccelerated_pOpenGLCapabilities = false
  self.acceleratedString_pOpenGLCapabilities = self.stringUtil_pOpenGLCapabilities.EMPTY_STRING
  self.maxTextureSize = 64
  self.VERSION_1_0 = '1.0'
  self.VERSION_1_1 = '1.1'
  self.VERSION_2_0 = '2.0'
  self.VERSION_3_0 = '3.0'
  self.VERSION_3_1 = '3.1'
  self.VERSION_3_2 = '3.2'
  self.VERSION_HIGHER_THAN_EXISTS = '999.999'
  self.VERSION_UNK = 'Unk'
  self.GL_EXT_GPU_SHADER_100 = 'GL_ARB_shading_language_100'
  self.GL_EXT_GPU_SHADER4 = 'GL_EXT_gpu_shader4'
  self.glVersion_pOpenGLCapabilities = self.glVersionString_pOpenGLCapabilities
  self.glInstanceVersion = self.VERSION_UNK
  if self.glExtensionDrawTexture_pOpenGLCapabilities == nil
    self.glExtensionDrawTexture_pOpenGLCapabilities = false
  if self.glThreedDrawTexture_pOpenGLCapabilities == nil
    self.glThreedDrawTexture_pOpenGLCapabilities = false
  if self.glExtensionGPUShader4_pOpenGLCapabilities == nil
    self.glExtensionGPUShader4_pOpenGLCapabilities = false
  if self.glExtensionGPUShader100_pOpenGLCapabilities == nil
    self.glExtensionGPUShader100_pOpenGLCapabilities = false
  if self.vertexBufferObjectSupport_pOpenGLCapabilities == nil
    self.vertexBufferObjectSupport_pOpenGLCapabilities = false
  return
OpenGLCapabilities.getInstance = ->
  return OpenGLCapabilities.instance_f
OpenGLCapabilities._jinit = (self) ->
  OpenGLCapabilities._init_fields(self)
  return self
OpenGLCapabilities.new = (...) ->
  self = setmetatable({}, OpenGLCapabilities)
  OpenGLCapabilities._jinit(self, ...)
  return self
OpenGLCapabilities.isInitialized = =>
  return self.initialized_pOpenGLCapabilities
OpenGLCapabilities.requireInitialization = =>
  return
OpenGLCapabilities.initCapabilities = (gl) =>
  METHOD_NAME = 'initGLCapabilities'
  jm_fn_3 = ->
    features = Features.getInstance()
    openGLFeatureFactory = OpenGLFeatureFactory.getInstance()
    openGLImageSpecificFactory = OpenGLImageSpecificFactory.getInstance()
    stringBuffer = StringMaker.new()
    self.glVersionString_pOpenGLCapabilities = gl\glGetString(GL10.GL_VERSION)
    GL_SHADING_LANGUAGE_VERSION = 0x8b8c
    fixedES = (not rawequal(self.glVersionString_pOpenGLCapabilities, nil)) and ((string.sub(self.glVersionString_pOpenGLCapabilities, 1, #'OpenGL ES-CM 1.') == 'OpenGL ES-CM 1.') or (string.sub(self.glVersionString_pOpenGLCapabilities, 1, #'OpenGL ES-CL 1.') == 'OpenGL ES-CL 1.') or (string.sub(self.glVersionString_pOpenGLCapabilities, 1, #'OpenGL ES 1.') == 'OpenGL ES 1.'))
    jm_fn_4 = ->
      if fixedES
        return nil
      else
        return gl\glGetString(GL_SHADING_LANGUAGE_VERSION)
      return
    self.glShaderVersionString_pOpenGLCapabilities = (jm_fn_4)()
    if rawequal(self.glShaderVersionString_pOpenGLCapabilities, nil)
      self.glShaderVersionString_pOpenGLCapabilities = self.stringUtil_pOpenGLCapabilities.EMPTY_STRING
    jm_fn_5 = ->
      if (not rawequal(self.glShaderVersionString_pOpenGLCapabilities, nil)) and ((string.find(self.glShaderVersionString_pOpenGLCapabilities, '.', 1, true) or 0) - 1) >= 0
        startIndex = self.glShaderVersionString_pOpenGLCapabilities\lastIndexOf(' ')
        if startIndex >= 0
          self.glShaderVersionString_pOpenGLCapabilities = string.sub(self.glShaderVersionString_pOpenGLCapabilities, ((((startIndex + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1)
        self.shaderVersion = require('java.lang.Integer').parseInt(self.glShaderVersionString_pOpenGLCapabilities\replace(CommonSeps.getInstance().PERIOD, StringUtil.getInstance().EMPTY_STRING))
      return
    try_ok, try_error, try_value = pcall(jm_fn_5)
    if not try_ok
      try_error = require('allbinary_java').throwable(try_error)
      if require('allbinary_java').catches(try_error, 'Exception')
        try_ok = true
        e = try_error
        commonStrings = CommonStrings.getInstance()
        self.logUtil\put(commonStrings.EXCEPTION, self, METHOD_NAME, e)
    if not try_ok
      error(try_error, 0)
    self.glRenderer_pOpenGLCapabilities = gl\glGetString(GL10.GL_RENDERER)
    self.glVendor_pOpenGLCapabilities = gl\glGetString(GL10.GL_VENDOR)
    self.glExtensions_pOpenGLCapabilities = gl\glGetString(GL10.GL_EXTENSIONS)
    if ((string.find(self.glExtensions_pOpenGLCapabilities, self.GL_EXT_GPU_SHADER_100, 1, true) or 0) - 1) >= 0
      self.glExtensionGPUShader100_pOpenGLCapabilities = true
    else
      self.glExtensionGPUShader100_pOpenGLCapabilities = false
    if ((string.find(self.glExtensions_pOpenGLCapabilities, self.GL_EXT_GPU_SHADER4, 1, true) or 0) - 1) >= 0
      self.glExtensionGPUShader4_pOpenGLCapabilities = true
    else
      self.glExtensionGPUShader4_pOpenGLCapabilities = false
    if rawequal(self.glRenderer_pOpenGLCapabilities, nil)
      self.glRenderer_pOpenGLCapabilities = self.stringUtil_pOpenGLCapabilities.EMPTY_STRING
    if ((string.find(string.lower(self.glRenderer_pOpenGLCapabilities), 'pixelflinger', 1, true) or 0) - 1) >= 0
      self.acceleratedString_pOpenGLCapabilities = 'Probably Not for ' .. require('allbinary_java').to_string(self.glRenderer_pOpenGLCapabilities)
      self.possiblyAccelerated_pOpenGLCapabilities = false
    else
      self.acceleratedString_pOpenGLCapabilities = 'Probably for ' .. require('allbinary_java').to_string(self.glRenderer_pOpenGLCapabilities)
      self.possiblyAccelerated_pOpenGLCapabilities = true
    self.glExtensionDrawTexture_pOpenGLCapabilities = false
    if rawequal(self.glVersionString_pOpenGLCapabilities, nil)
      self.glVersionString_pOpenGLCapabilities = self.stringUtil_pOpenGLCapabilities.EMPTY_STRING
      self.glVersion_pOpenGLCapabilities = self.VERSION_UNK
    elseif ((string.find(self.glVersionString_pOpenGLCapabilities, ' 1.0', 1, true) or 0) - 1) >= 0
      self.glVersion_pOpenGLCapabilities = self.VERSION_1_0
    elseif ((string.find(self.glVersionString_pOpenGLCapabilities, ' 1.1', 1, true) or 0) - 1) >= 0
      self.glVersion_pOpenGLCapabilities = self.VERSION_1_1
    elseif (string.sub(self.glVersionString_pOpenGLCapabilities, 1, #'OpenGL ES 2.0') == 'OpenGL ES 2.0')
      self.glVersion_pOpenGLCapabilities = self.VERSION_2_0
    elseif (string.sub(self.glVersionString_pOpenGLCapabilities, 1, #'OpenGL ES 3.0') == 'OpenGL ES 3.0')
      self.glVersion_pOpenGLCapabilities = self.VERSION_3_0
    elseif (string.sub(self.glVersionString_pOpenGLCapabilities, 1, #'OpenGL ES 3.1') == 'OpenGL ES 3.1')
      self.glVersion_pOpenGLCapabilities = self.VERSION_3_1
    elseif (string.sub(self.glVersionString_pOpenGLCapabilities, 1, #'OpenGL ES 3.2') == 'OpenGL ES 3.2')
      self.glVersion_pOpenGLCapabilities = self.VERSION_3_2
    else
      self.glVersion_pOpenGLCapabilities = self.VERSION_UNK
    if java_instanceof(gl, GL11)
      self.glInstanceVersion = self.VERSION_1_1
    elseif java_instanceof(gl, GL10)
      self.glInstanceVersion = self.VERSION_1_0
    if rawequal(self.glVendor_pOpenGLCapabilities, nil)
      self.glVendor_pOpenGLCapabilities = self.stringUtil_pOpenGLCapabilities.EMPTY_STRING
    if rawequal(self.glExtensions_pOpenGLCapabilities, nil)
      self.glExtensions_pOpenGLCapabilities = self.stringUtil_pOpenGLCapabilities.EMPTY_STRING
    if self.possiblyAccelerated_pOpenGLCapabilities
      PreLogUtil.put(require('allbinary_java').to_string(StringMaker.new()\append('VBO:?')\appendboolean((rawequal(self.glInstanceVersion, self.VERSION_1_1)))\append('||')\appendboolean(self\isExtension(openGLFeatureFactory.OPENGL_VERTEX_BUFFER_OBJECT))), self, METHOD_NAME)
      if (rawequal(self.glInstanceVersion, self.VERSION_1_1) or self\isExtension(openGLFeatureFactory.OPENGL_VERTEX_BUFFER_OBJECT))
        if AndroidUtil.isAndroid()
          PreLogUtil.put('VBO implementation was detected, but disabled by default for Android', self, METHOD_NAME)
        else
          PreLogUtil.put('VBO implementation was detected, but disabled for now', self, METHOD_NAME)
    stringUtil = StringUtil.getInstance()
    if features\isDefault(openGLFeatureFactory.OPENGL_AUTO_SELECT)
      if self.vertexBufferObjectSupport_pOpenGLCapabilities
        openGLImageSpecificFactory\setImageFactory(OpenGLESGL11VBOImageFactory.new())
      else
        stringBuffer\append('OpenGL is on but ')
        stringBuffer\append(stringUtil\toString(openGLFeatureFactory.OPENGL_DRAW_TEXTURE))
        stringBuffer\append(' was not available')
        PreLogUtil.put(require('allbinary_java').to_string(stringBuffer), self, METHOD_NAME)
        openGLImageSpecificFactory\setImageFactory(OpenGLESGL10ImageFactory.new())
    else
      stringBuffer\append(stringUtil\toString(openGLFeatureFactory.OPENGL_AUTO_SELECT))
      stringBuffer\append(' is not on')
      PreLogUtil.put(require('allbinary_java').to_string(stringBuffer), self, METHOD_NAME)
      openGLImageSpecificFactory\setImageFactory(OpenGLESGL10ImageFactory.new())
    maxTextureSizeArray = java_typed_array('I', java_new_array(0, 1))
    gl\glGetIntegerv(GL10.GL_MAX_TEXTURE_SIZE, maxTextureSizeArray, 0)
    self.maxTextureSize = maxTextureSizeArray[1]
    self.initialized_pOpenGLCapabilities = true
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      commonStrings = CommonStrings.getInstance()
      self.logUtil\put(commonStrings.EXCEPTION, self, METHOD_NAME, e)
  if not try_ok
    error(try_error, 0)
  return
OpenGLCapabilities.isExtension = (gameFeature) =>
  index = ((string.find(self.glExtensions_pOpenGLCapabilities, gameFeature\getName(), 1, true) or 0) - 1)
  if index >= 0
    return true
  else
    return false
  return
OpenGLCapabilities.isGlExtensionDrawTexture = =>
  self\requireInitialization()
  return self.glExtensionDrawTexture_pOpenGLCapabilities
OpenGLCapabilities.isGlExtensionGPUShader100 = =>
  return self.glExtensionGPUShader100_pOpenGLCapabilities
OpenGLCapabilities.isGlExtensionGPUShader4 = =>
  self\requireInitialization()
  return self.glExtensionGPUShader4_pOpenGLCapabilities
OpenGLCapabilities.getGlVersion = =>
  self\requireInitialization()
  return self.glVersion_pOpenGLCapabilities
OpenGLCapabilities.getGlVersionString = =>
  self\requireInitialization()
  return self.glVersionString_pOpenGLCapabilities
OpenGLCapabilities.getGlShaderVersion = =>
  self\requireInitialization()
  return self.glShaderVersionString_pOpenGLCapabilities
OpenGLCapabilities.isGlThreedDrawTexture = =>
  self\requireInitialization()
  return self.glThreedDrawTexture_pOpenGLCapabilities
OpenGLCapabilities.getGlRenderer = =>
  self\requireInitialization()
  return self.glRenderer_pOpenGLCapabilities
OpenGLCapabilities.isVertexBufferObjectSupport = =>
  self\requireInitialization()
  return self.vertexBufferObjectSupport_pOpenGLCapabilities
OpenGLCapabilities.isTextureSizeValid = (widthAndHeight) =>
  self\requireInitialization()
  if self.maxTextureSize >= widthAndHeight
    return true
  return false
OpenGLCapabilities.toString = =>
  commonSeps = CommonSeps.getInstance()
  stringBuffer = StringMaker.new()
  stringBuffer\append('GL_VERSION: ')
  stringBuffer\append(self.glVersionString_pOpenGLCapabilities)
  stringBuffer\append(' GL_SHADING_LANGUAGE_VERSION: ')
  stringBuffer\append(self.glShaderVersionString_pOpenGLCapabilities)
  stringBuffer\append(' GL_RENDERER: ')
  stringBuffer\append(self.glRenderer_pOpenGLCapabilities)
  stringBuffer\append(' GL_VENDOR: ')
  stringBuffer\append(self.glVendor_pOpenGLCapabilities)
  stringBuffer\append(commonSeps.NEW_LINE)
  stringBuffer\append(' Is Accelerated: ')
  stringBuffer\append(self.acceleratedString_pOpenGLCapabilities)
  stringBuffer\append(commonSeps.NEW_LINE)
  stringBuffer\append(' VBO Support: ')
  stringBuffer\appendboolean(self\isVertexBufferObjectSupport())
  stringBuffer\append(commonSeps.NEW_LINE)
  stringBuffer\append(' Max Texture Size: ')
  stringBuffer\appendint(self.maxTextureSize)
  stringBuffer\append(commonSeps.NEW_LINE)
  stringBuffer\append(' GL_EXTENSIONS: ')
  jm_fn_6 = ->
    tokenizer = Tokenizer.new(commonSeps.SPACE)
    list = tokenizer\getTokensFromString(self.glExtensions_pOpenGLCapabilities, BasicArrayListD.new())
    size = list\size()
    for index = 0, size - 1
      stringBuffer\append(commonSeps.NEW_LINE)
      stringBuffer\append(self.stringUtil_pOpenGLCapabilities\toString(list.objectArray[index + 1]))
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      commonStrings = CommonStrings.getInstance()
      PreLogUtil.putOE(commonStrings.EXCEPTION, self, commonStrings.TOSTRING, e)
  if not try_ok
    error(try_error, 0)
  return require('allbinary_java').to_string(stringBuffer)
OpenGLCapabilities.__tostring = (self) ->
  return self\toString()
OpenGLCapabilities.instance_f = OpenGLCapabilities.new()
return OpenGLCapabilities

