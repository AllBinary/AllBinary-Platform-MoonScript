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
OpenGLConfiguration = {}
package.loaded['org.allbinary.graphics.opengles.OpenGLConfiguration'] = OpenGLConfiguration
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
Closeable = java_lazy('java.io.Closeable')
DataInputStream = java_lazy('java.io.DataInputStream')
InputStream = java_lazy('java.io.InputStream')
OutputStream = java_lazy('java.io.OutputStream')
TsUtil = java_lazy('org.allbinary.TsUtil')
AbDataOutputStream = java_lazy('org.allbinary.logic.io.AbDataOutputStream')
FileStreamFactory = java_lazy('org.allbinary.logic.io.FileStreamFactory')
StreamUtil = java_lazy('org.allbinary.logic.io.StreamUtil')
FileFactory = java_lazy('org.allbinary.logic.io.file.FileFactory')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
ChangedGameFeatureListener = java_lazy('org.allbinary.game.configuration.event.ChangedGameFeatureListener')
Feature = java_lazy('org.allbinary.game.configuration.feature.Feature')
Features = java_lazy('org.allbinary.game.configuration.feature.Features')
MainFeatureFactory = java_lazy('org.allbinary.game.configuration.feature.MainFeatureFactory')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
NullCloseable = java_lazy('org.allbinary.logic.io.NullCloseable')
OpenGLFeature = java_lazy('org.allbinary.graphics.opengles.OpenGLFeature')
OpenGLFeatureFactory = java_lazy('org.allbinary.graphics.opengles.OpenGLFeatureFactory')
local java_exception
java_exception = (className, message, cause) ->
  if cause == nil and type(message) == 'table'
    cause = message
    message = tostring(message)
  exception = {className: className, message: message, cause: cause}
  exception.getMessage = =>
    return self.message
  exception.getCause = =>
    return self.cause
  exception.printStackTrace = =>
    print(debug.traceback(tostring(self)))
    return
  jm_fn_3 = (self) ->
    if self.message != nil
      return tostring(self.message)
    return self.className
  return setmetatable(exception, {__tostring: jm_fn_3})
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
OpenGLConfiguration.__index = OpenGLConfiguration
OpenGLConfiguration.className = 'OpenGLConfiguration'
OpenGLConfiguration.javaClassName = 'org.allbinary.graphics.opengles.OpenGLConfiguration'
OpenGLConfiguration._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.FILE_pOpenGLConfiguration = 'OpenGLConfiguration.dat'
  self.commonStrings_pOpenGLConfiguration = CommonStrings.getInstance()
  self.tsUtil_pOpenGLConfiguration = TsUtil.getInstance()
  self.opengl_pOpenGLConfiguration = false
  self.type_pOpenGLConfiguration = OpenGLFeatureFactory.getInstance().OPENGL_AS_GAME_THREAD
  self.imageColor_pOpenGLConfiguration = OpenGLFeatureFactory.getInstance().IMAGE_COLOR_DEPTH_4444
  self.color_pOpenGLConfiguration = OpenGLFeatureFactory.getInstance().IMAGE_COLOR_DEPTH_4444
  self.versionSelector_pOpenGLConfiguration = OpenGLFeatureFactory.getInstance().OPENGL_AUTO_SELECT
  return
OpenGLConfiguration.getInstance = ->
  if rawequal(OpenGLConfiguration.instance_f, NullUtil.getInstance().NULL_OBJECT)
    OpenGLConfiguration.instance_f = OpenGLConfiguration.new()
  return OpenGLConfiguration.instance_f
OpenGLConfiguration._jinit = (self) ->
  OpenGLConfiguration._init_fields(self)
  jm_fn_4 = ->
    if FileFactory.getInstance()\isFile(self.FILE_pOpenGLConfiguration)
      self\read()
    else
      self\write()
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pOpenGLConfiguration.EXCEPTION, self, self.commonStrings_pOpenGLConfiguration.CONSTRUCTOR, e)
  if not try_ok
    error(try_error, 0)
  return self
OpenGLConfiguration.new = (...) ->
  self = setmetatable({}, OpenGLConfiguration)
  OpenGLConfiguration._jinit(self, ...)
  return self
OpenGLConfiguration.read = =>
  openGLFeatureFactory = OpenGLFeatureFactory.getInstance()
  fileInputStreamFactory = FileStreamFactory.getInstance()
  fileInputStream = fileInputStreamFactory\getFileInputStreamInstance(StringUtil.getInstance().EMPTY_STRING, self.FILE_pOpenGLConfiguration)
  dataInputStream = DataInputStream.new(fileInputStream)
  openGLValue = dataInputStream\readInt()
  if rawequal(openGLValue, 0)
    self\setOpenGL(false)
  elseif rawequal(openGLValue, 1)
    self\setOpenGL(true)
  else
    error(require('java.lang.Exception').new('Invalid OpenGL Setting'), 0)
  version = dataInputStream\readUTF()
  if rawequal(self.tsUtil_pOpenGLConfiguration\compareTo(version, openGLFeatureFactory.OPENGL_AUTO_SELECT\getName()), 0)
    self\setVersionSelector(openGLFeatureFactory.OPENGL_AUTO_SELECT)
  elseif rawequal(self.tsUtil_pOpenGLConfiguration\compareTo(version, openGLFeatureFactory.OPENGL_MINIMUM\getName()), 0)
    self\setVersionSelector(openGLFeatureFactory.OPENGL_MINIMUM)
  else
    error(require('java.lang.Exception').new('OpenGLConfiguration: Error reading version selector: ' .. require('allbinary_java').to_string(version)), 0)
  type = dataInputStream\readUTF()
  if rawequal(self.tsUtil_pOpenGLConfiguration\compareTo(type, openGLFeatureFactory.OPENGL_AS_GAME_THREAD\getName()), 0)
    self\setType(openGLFeatureFactory.OPENGL_AS_GAME_THREAD)
  elseif rawequal(self.tsUtil_pOpenGLConfiguration\compareTo(type, openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS\getName()), 0)
    self\setType(openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS)
  else
    error(require('java.lang.Exception').new('OpenGLConfiguration: Error reading image color'), 0)
  imageColor = dataInputStream\readUTF()
  if rawequal(self.tsUtil_pOpenGLConfiguration\compareTo(imageColor, openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444\getName()), 0)
    self\setImageColor(openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444)
  elseif rawequal(self.tsUtil_pOpenGLConfiguration\compareTo(imageColor, openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444\getName()), 0)
    self\setImageColor(openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444)
  elseif rawequal(self.tsUtil_pOpenGLConfiguration\compareTo(imageColor, openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444\getName()), 0)
    self\setImageColor(openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444)
  else
    error(require('java.lang.Exception').new('OpenGLConfiguration: Error reading image color: ' .. require('allbinary_java').to_string(imageColor)), 0)
  color = dataInputStream\readUTF()
  if rawequal(self.tsUtil_pOpenGLConfiguration\compareTo(color, openGLFeatureFactory.OPENGL_COLOR_DEPTH_4444\getName()), 0)
    self\setColor(openGLFeatureFactory.OPENGL_COLOR_DEPTH_4444)
  elseif rawequal(self.tsUtil_pOpenGLConfiguration\compareTo(color, openGLFeatureFactory.OPENGL_COLOR_DEPTH_565\getName()), 0)
    self\setColor(openGLFeatureFactory.OPENGL_COLOR_DEPTH_565)
  elseif rawequal(self.tsUtil_pOpenGLConfiguration\compareTo(color, openGLFeatureFactory.OPENGL_COLOR_DEPTH_8888\getName()), 0)
    self\setColor(openGLFeatureFactory.OPENGL_COLOR_DEPTH_8888)
  else
    error(require('java.lang.Exception').new('OpenGLConfiguration: Error reading color: ' .. require('allbinary_java').to_string(color)), 0)
  PreLogUtil.put('Read Configuration: ' .. require('allbinary_java').to_string(require('allbinary_java').to_string(self)), self, 'read')
  return
OpenGLConfiguration.write = =>
  closeable = NullCloseable.NULL_CLOSEABLE
  jm_fn_5 = ->
    PreLogUtil.put('Write Configuration: ' .. require('allbinary_java').to_string(require('allbinary_java').to_string(self)), self, 'write')
    fileInputStreamFactory = FileStreamFactory.getInstance()
    fileOutputStream = fileInputStreamFactory\getFileOutputStreamInstance(StringUtil.getInstance().EMPTY_STRING, self.FILE_pOpenGLConfiguration)
    dataOutputStream = AbDataOutputStream.new(fileOutputStream)
    closeable = dataOutputStream
    if self\isOpenGL()
      dataOutputStream\writeInt(1)
    else
      dataOutputStream\writeInt(0)
    dataOutputStream\writeUTF(self\getVersionSelector()\getName())
    dataOutputStream\writeUTF(self\getType()\getName())
    dataOutputStream\writeUTF(self\getImageColor()\getName())
    dataOutputStream\writeUTF(self\getColor()\getName())
    dataOutputStream\flush()
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      jm_fn_6 = (e) ->
        error(e, 0)
        return
      try_ok, try_error, try_value = pcall(jm_fn_6, try_error)
  do
    StreamUtil.getInstance()\close(closeable)
  if not try_ok
    error(try_error, 0)
  return
OpenGLConfiguration.init = =>
  features = Features.getInstance()
  if ChangedGameFeatureListener.getInstance()\isChangedFeature(MainFeatureFactory.getInstance().STATIC)
    openGLFeatureFactory = OpenGLFeatureFactory.getInstance()
    if self\isOpenGL()
      if features\isFeature(openGLFeatureFactory.OPENGL_2D) or features\isFeature(openGLFeatureFactory.OPENGL_3D) or features\isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D)
        if not (features\isDefault(OpenGLFeatureFactory.getInstance().OPENGL))
          self.logUtil\putF('Turning on OpenGL as Default', self, self.commonStrings_pOpenGLConfiguration.INIT)
          features\addDefault(OpenGLFeatureFactory.getInstance().OPENGL)
          self.logUtil\putF('Using OpenGL Type Feature: ' .. require('allbinary_java').to_string(self\getType()), self, self.commonStrings_pOpenGLConfiguration.INIT)
          features\addDefault(self\getType())
          self.logUtil\putF('Using OpenGL ImageColor Feature: ' .. require('allbinary_java').to_string(self\getImageColor()), self, self.commonStrings_pOpenGLConfiguration.INIT)
          features\addDefault(self\getImageColor())
          self.logUtil\putF('Using OpenGL Color Feature: ' .. require('allbinary_java').to_string(self\getColor()), self, self.commonStrings_pOpenGLConfiguration.INIT)
          features\addDefault(self\getColor())
          self.logUtil\putF('Using OpenGL Version Selector Feature: ' .. require('allbinary_java').to_string(self\getVersionSelector()), self, self.commonStrings_pOpenGLConfiguration.INIT)
          features\addDefault(self\getVersionSelector())
      else
        self.logUtil\putF('OpenGL is enabled, but this game does not support OpenGL (Probably from installing with the same package name from a game that had OpenGL available)', self, self.commonStrings_pOpenGLConfiguration.INIT)
    else
      self.logUtil\putF('OpenGL is Off', self, self.commonStrings_pOpenGLConfiguration.INIT)
  else
    if self\isOpenGL() and (not (features\isDefault(OpenGLFeatureFactory.getInstance().OPENGL)))
      PreLogUtil.put('OpenGL is set but not Enabled since statics where not cleared (Reboot or Complete exit is Required)', self, self.commonStrings_pOpenGLConfiguration.INIT)
  PreLogUtil.put(require('allbinary_java').to_string(self), self, self.commonStrings_pOpenGLConfiguration.INIT)
  return
OpenGLConfiguration.update = (gameFeature, colorLocked) =>
  features = Features.getInstance()
  openGLFeatureFactory = OpenGLFeatureFactory.getInstance()
  modified = false
  if rawequal(gameFeature, openGLFeatureFactory.OPENGL)
    if features\isFeature(gameFeature)
      if not (self\isOpenGL())
        self\setOpenGL(true)
        modified = true
    else
      if self\isOpenGL()
        self\setOpenGL(false)
        modified = true
  if rawequal(gameFeature, openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS) or rawequal(gameFeature, openGLFeatureFactory.OPENGL_AS_GAME_THREAD)
    if features\isFeature(gameFeature)
      if not rawequal(gameFeature, self\getType())
        self\setType(gameFeature)
        modified = true
  if rawequal(gameFeature, openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444) or rawequal(gameFeature, openGLFeatureFactory.IMAGE_COLOR_DEPTH_565) or rawequal(gameFeature, openGLFeatureFactory.IMAGE_COLOR_DEPTH_8888)
    if features\isFeature(gameFeature)
      if not rawequal(self\getImageColor(), gameFeature)
        self\setImageColor(gameFeature)
        if colorLocked
          if rawequal(gameFeature, openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444)
            self\setColor(openGLFeatureFactory.OPENGL_COLOR_DEPTH_4444)
          elseif rawequal(gameFeature, openGLFeatureFactory.IMAGE_COLOR_DEPTH_565)
            self\setColor(openGLFeatureFactory.OPENGL_COLOR_DEPTH_565)
          elseif rawequal(gameFeature, openGLFeatureFactory.IMAGE_COLOR_DEPTH_8888)
            self\setColor(openGLFeatureFactory.OPENGL_COLOR_DEPTH_8888)
        modified = true
  if rawequal(gameFeature, openGLFeatureFactory.OPENGL_COLOR_DEPTH_4444) or rawequal(gameFeature, openGLFeatureFactory.OPENGL_COLOR_DEPTH_565) or rawequal(gameFeature, openGLFeatureFactory.OPENGL_COLOR_DEPTH_8888)
    if features\isFeature(gameFeature)
      if not rawequal(self\getColor(), gameFeature)
        self\setColor(gameFeature)
        modified = true
  if rawequal(gameFeature, openGLFeatureFactory.OPENGL_AUTO_SELECT) or rawequal(gameFeature, openGLFeatureFactory.OPENGL_MINIMUM)
    if features\isFeature(gameFeature)
      self\setVersionSelector(gameFeature)
    modified = true
  if modified
    self\write()
  return
OpenGLConfiguration.setOpenGL = (opengl) =>
  self.opengl_pOpenGLConfiguration = opengl
  return
OpenGLConfiguration.isOpenGL = =>
  return self.opengl_pOpenGLConfiguration
OpenGLConfiguration.setImageColor = (imageColor) =>
  self.imageColor_pOpenGLConfiguration = imageColor
  return
OpenGLConfiguration.getImageColor = =>
  return self.imageColor_pOpenGLConfiguration
OpenGLConfiguration.setColor = (color) =>
  self.color_pOpenGLConfiguration = color
  return
OpenGLConfiguration.getColor = =>
  return self.color_pOpenGLConfiguration
OpenGLConfiguration.setVersionSelector = (versionSelector) =>
  self.versionSelector_pOpenGLConfiguration = versionSelector
  return
OpenGLConfiguration.getVersionSelector = =>
  return self.versionSelector_pOpenGLConfiguration
OpenGLConfiguration.setType = (type) =>
  self.type_pOpenGLConfiguration = type
  return
OpenGLConfiguration.getType = =>
  return self.type_pOpenGLConfiguration
OpenGLConfiguration.toString = =>
  stringBuffer = StringMaker.new()
  stringUtil = StringUtil.getInstance()
  stringBuffer\append(' isOpenGL: ')
  stringBuffer\appendboolean(self\isOpenGL())
  stringBuffer\append(' VersionSelector: ')
  stringBuffer\append(stringUtil\toString(self\getVersionSelector()))
  stringBuffer\append(' Type: ')
  stringBuffer\append(stringUtil\toString(self\getType()))
  stringBuffer\append(' Image Color: ')
  stringBuffer\append(stringUtil\toString(self\getImageColor()))
  stringBuffer\append(' Color: ')
  stringBuffer\append(stringUtil\toString(self\getColor()))
  return require('allbinary_java').to_string(stringBuffer)
OpenGLConfiguration.__tostring = (self) ->
  return self\toString()
OpenGLConfiguration.instance_f = NullUtil.getInstance().NULL_OBJECT
return OpenGLConfiguration

