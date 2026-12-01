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
  jm_fn_1 = (_, key) ->
    return require(name)[key]
  jm_fn_2 = (_, key, value) ->
    require(name)[key] = value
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
  for index = 1, size
    if select('#', ...) > 0
      array[index] = java_new_array(default, ...)
    else
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
local java_instanceof
java_instanceof = (object, class_jm) ->
  class_jm = java_real(class_jm)
  metatable = getmetatable(object)
  while metatable
    if metatable == class_jm
      return true
    parent = getmetatable(metatable)
    metatable = parent and parent.__index
  return false
local java_idiv
java_idiv = (a, b) ->
  q = a / b
  if q < 0
    return math.ceil(q)
  return math.floor(q)
local java_int
java_int = (value) ->
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value < 0
    return math.tointeger(math.ceil(value))
  return math.tointeger(math.floor(value))
OpenGLCapabilities.__index = OpenGLCapabilities
OpenGLCapabilities.className = 'OpenGLCapabilities'
OpenGLCapabilities.javaClassName = 'org.allbinary.graphics.opengles.OpenGLCapabilities'
OpenGLCapabilities._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.CUSTOM_GL_SURFACE_VIEW = true
  self.stringUtil = StringUtil.getInstance()
  self.initialized = false
  self.glVersionString = self.stringUtil.EMPTY_STRING
  self.glShaderVersionString = self.stringUtil.EMPTY_STRING
  self.shaderVersion = 0
  self.glRenderer = self.stringUtil.EMPTY_STRING
  self.glVendor = self.stringUtil.EMPTY_STRING
  self.glExtensions = self.stringUtil.EMPTY_STRING
  if self.possiblyAccelerated == nil
    self.possiblyAccelerated = false
  self.acceleratedString = self.stringUtil.EMPTY_STRING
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
  self.glVersion = self.glVersionString
  self.glInstanceVersion = self.VERSION_UNK
  if self.glExtensionDrawTexture == nil
    self.glExtensionDrawTexture = false
  if self.glThreedDrawTexture == nil
    self.glThreedDrawTexture = false
  if self.glExtensionGPUShader4 == nil
    self.glExtensionGPUShader4 = false
  if self.glExtensionGPUShader100 == nil
    self.glExtensionGPUShader100 = false
  if self.vertexBufferObjectSupport == nil
    self.vertexBufferObjectSupport = false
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
  return self.initialized
OpenGLCapabilities.requireInitialization = =>
  return
OpenGLCapabilities.initCapabilities = (gl) =>
  METHOD_NAME = 'initGLCapabilities'
  jm_fn_3 = ->
    features = Features.getInstance()
    openGLFeatureFactory = OpenGLFeatureFactory.getInstance()
    openGLImageSpecificFactory = OpenGLImageSpecificFactory.getInstance()
    stringBuffer = StringMaker.new()
    self.glVersionString = gl\glGetString(GL10.GL_VERSION)
    GL_SHADING_LANGUAGE_VERSION = 0x8b8c
    self.glShaderVersionString = gl\glGetString(GL_SHADING_LANGUAGE_VERSION)
    if rawequal(self.glShaderVersionString, nil)
      self.glShaderVersionString = self.stringUtil.EMPTY_STRING
    jm_fn_4 = ->
      if (not rawequal(self.glShaderVersionString, nil)) and ((string.find(self.glShaderVersionString, '.', 1, true) or 0) - 1) >= 0
        startIndex = self.glShaderVersionString\lastIndexOf(' ')
        if startIndex >= 0
          self.glShaderVersionString = string.sub(self.glShaderVersionString, (startIndex + 1) + 1)
        self.shaderVersion = math.tointeger(tonumber(self.glShaderVersionString\replace(CommonSeps.getInstance().PERIOD, StringUtil.getInstance().EMPTY_STRING)))
      return
    try_ok, try_error, try_value = pcall(jm_fn_4)
    if not try_ok
      e = try_error
      if type(e) != 'table'
        e = require('java.lang.RuntimeException').new(tostring(e))
      commonStrings = CommonStrings.getInstance()
      self.logUtil\put(commonStrings.EXCEPTION, self, METHOD_NAME, e)
    self.glRenderer = gl\glGetString(GL10.GL_RENDERER)
    self.glVendor = gl\glGetString(GL10.GL_VENDOR)
    self.glExtensions = gl\glGetString(GL10.GL_EXTENSIONS)
    if ((string.find(self.glExtensions, self.GL_EXT_GPU_SHADER_100, 1, true) or 0) - 1) >= 0
      self.glExtensionGPUShader100 = true
    else
      self.glExtensionGPUShader100 = false
    if ((string.find(self.glExtensions, self.GL_EXT_GPU_SHADER4, 1, true) or 0) - 1) >= 0
      self.glExtensionGPUShader4 = true
    else
      self.glExtensionGPUShader4 = false
    if rawequal(self.glRenderer, nil)
      self.glRenderer = self.stringUtil.EMPTY_STRING
    if ((string.find(string.lower(self.glRenderer), 'pixelflinger', 1, true) or 0) - 1) >= 0
      self.acceleratedString = require('allbinary_java').to_string('Probably Not for ') .. require('allbinary_java').to_string(self.glRenderer)
      self.possiblyAccelerated = false
    else
      self.acceleratedString = require('allbinary_java').to_string('Probably for ') .. require('allbinary_java').to_string(self.glRenderer)
      self.possiblyAccelerated = true
    self.glExtensionDrawTexture = false
    if rawequal(self.glVersionString, nil)
      self.glVersionString = self.stringUtil.EMPTY_STRING
      self.glVersion = self.VERSION_UNK
    elseif ((string.find(self.glVersionString, ' 1.0', 1, true) or 0) - 1) >= 0
      self.glVersion = self.VERSION_1_0
    elseif ((string.find(self.glVersionString, ' 1.1', 1, true) or 0) - 1) >= 0
      self.glVersion = self.VERSION_1_1
    else
      self.glVersion = self.VERSION_UNK
    if java_instanceof(gl, GL11)
      self.glInstanceVersion = self.VERSION_1_1
    elseif java_instanceof(gl, GL10)
      self.glInstanceVersion = self.VERSION_1_0
    if rawequal(self.glVendor, nil)
      self.glVendor = self.stringUtil.EMPTY_STRING
    if rawequal(self.glExtensions, nil)
      self.glExtensions = self.stringUtil.EMPTY_STRING
    if self.possiblyAccelerated
      PreLogUtil.put(tostring(StringMaker.new()\append('VBO:?')\appendboolean((rawequal(self.glInstanceVersion, self.VERSION_1_1)))\append('||')\appendboolean(self\isExtension(openGLFeatureFactory.OPENGL_VERTEX_BUFFER_OBJECT))), self, METHOD_NAME)
      if (rawequal(self.glInstanceVersion, self.VERSION_1_1) or self\isExtension(openGLFeatureFactory.OPENGL_VERTEX_BUFFER_OBJECT))
        if AndroidUtil.isAndroid()
          PreLogUtil.put('VBO implementation was detected, but disabled by default for Android', self, METHOD_NAME)
        else
          PreLogUtil.put('VBO implementation was detected, but disabled for now', self, METHOD_NAME)
    stringUtil = StringUtil.getInstance()
    if features\isDefault(openGLFeatureFactory.OPENGL_AUTO_SELECT)
      if self.vertexBufferObjectSupport
        openGLImageSpecificFactory\setImageFactory(OpenGLESGL11VBOImageFactory.new())
      else
        stringBuffer\append('OpenGL is on but ')
        stringBuffer\append(stringUtil\toString(openGLFeatureFactory.OPENGL_DRAW_TEXTURE))
        stringBuffer\append(' was not available')
        PreLogUtil.put(tostring(stringBuffer), self, METHOD_NAME)
        openGLImageSpecificFactory\setImageFactory(OpenGLESGL10ImageFactory.new())
    else
      stringBuffer\append(stringUtil\toString(openGLFeatureFactory.OPENGL_AUTO_SELECT))
      stringBuffer\append(' is not on')
      PreLogUtil.put(tostring(stringBuffer), self, METHOD_NAME)
      openGLImageSpecificFactory\setImageFactory(OpenGLESGL10ImageFactory.new())
    maxTextureSizeArray = java_typed_array('I', java_new_array(0, 1))
    gl\glGetIntegerv(GL10.GL_MAX_TEXTURE_SIZE, maxTextureSizeArray, 0)
    self.maxTextureSize = maxTextureSizeArray[1]
    self.initialized = true
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonStrings = CommonStrings.getInstance()
    self.logUtil\put(commonStrings.EXCEPTION, self, METHOD_NAME, e)
  return
OpenGLCapabilities.isExtension = (gameFeature) =>
  index = ((string.find(self.glExtensions, gameFeature\getName(), 1, true) or 0) - 1)
  if index >= 0
    return true
  else
    return false
  return
OpenGLCapabilities.isGlExtensionDrawTexture = =>
  self\requireInitialization()
  return self.glExtensionDrawTexture
OpenGLCapabilities.isGlExtensionGPUShader100 = =>
  return self.glExtensionGPUShader100
OpenGLCapabilities.isGlExtensionGPUShader4 = =>
  self\requireInitialization()
  return self.glExtensionGPUShader4
OpenGLCapabilities.getGlVersion = =>
  self\requireInitialization()
  return self.glVersion
OpenGLCapabilities.getGlVersionString = =>
  self\requireInitialization()
  return self.glVersionString
OpenGLCapabilities.getGlShaderVersion = =>
  self\requireInitialization()
  return self.glShaderVersionString
OpenGLCapabilities.isGlThreedDrawTexture = =>
  self\requireInitialization()
  return self.glThreedDrawTexture
OpenGLCapabilities.getGlRenderer = =>
  self\requireInitialization()
  return self.glRenderer
OpenGLCapabilities.isVertexBufferObjectSupport = =>
  self\requireInitialization()
  return self.vertexBufferObjectSupport
OpenGLCapabilities.isTextureSizeValid = (widthAndHeight) =>
  self\requireInitialization()
  if self.maxTextureSize >= widthAndHeight
    return true
  return false
OpenGLCapabilities.toString = =>
  commonSeps = CommonSeps.getInstance()
  stringBuffer = StringMaker.new()
  stringBuffer\append('GL_VERSION: ')
  stringBuffer\append(self.glVersionString)
  stringBuffer\append(' GL_SHADING_LANGUAGE_VERSION: ')
  stringBuffer\append(self.glShaderVersionString)
  stringBuffer\append(' GL_RENDERER: ')
  stringBuffer\append(self.glRenderer)
  stringBuffer\append(' GL_VENDOR: ')
  stringBuffer\append(self.glVendor)
  stringBuffer\append(commonSeps.NEW_LINE)
  stringBuffer\append(' Is Accelerated: ')
  stringBuffer\append(self.acceleratedString)
  stringBuffer\append(commonSeps.NEW_LINE)
  stringBuffer\append(' VBO Support: ')
  stringBuffer\appendboolean(self\isVertexBufferObjectSupport())
  stringBuffer\append(commonSeps.NEW_LINE)
  stringBuffer\append(' Max Texture Size: ')
  stringBuffer\appendint(self.maxTextureSize)
  stringBuffer\append(commonSeps.NEW_LINE)
  stringBuffer\append(' GL_EXTENSIONS: ')
  jm_fn_5 = ->
    tokenizer = Tokenizer.new(commonSeps.SPACE)
    list = tokenizer\getTokensFromString(self.glExtensions, BasicArrayListD.new())
    size = list\size()
    for index = 0, size - 1
      stringBuffer\append(commonSeps.NEW_LINE)
      stringBuffer\append(self.stringUtil\toString(list.objectArray[index + 1]))
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonStrings = CommonStrings.getInstance()
    PreLogUtil.putOE(commonStrings.EXCEPTION, self, commonStrings.TOSTRING, e)
  return tostring(stringBuffer)
OpenGLCapabilities.__tostring = (self) ->
  return self\toString()
OpenGLCapabilities.instance_f = OpenGLCapabilities.new()
return OpenGLCapabilities

