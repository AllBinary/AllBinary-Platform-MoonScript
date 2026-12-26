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
-- package org.allbinary.game.layer.resources
GameGraphicsResourceUtil = {}
package.loaded['org.allbinary.game.layer.resources.GameGraphicsResourceUtil'] = GameGraphicsResourceUtil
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
Features = java_lazy('org.allbinary.game.configuration.feature.Features')
GraphicsFeature = java_lazy('org.allbinary.game.configuration.feature.GraphicsFeature')
GraphicsFeatureFactory = java_lazy('org.allbinary.game.configuration.feature.GraphicsFeatureFactory')
CanvasStrings = java_lazy('org.allbinary.graphics.displayable.CanvasStrings')
OpenGLFeatureUtil = java_lazy('org.allbinary.graphics.opengles.OpenGLFeatureUtil')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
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
GameGraphicsResourceUtil.__index = GameGraphicsResourceUtil
GameGraphicsResourceUtil.className = 'GameGraphicsResourceUtil'
GameGraphicsResourceUtil.javaClassName = 'org.allbinary.game.layer.resources.GameGraphicsResourceUtil'
GameGraphicsResourceUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.SPRITE = '_sprite'
  self.QUARTER = '_quarter'
  self.name_f_pGameGraphicsResourceUtil = StringUtil.getInstance().EMPTY_STRING
  return
GameGraphicsResourceUtil.getInstance = ->
  if rawequal(GameGraphicsResourceUtil.instance_f, NullUtil.getInstance().NULL_OBJECT)
    GameGraphicsResourceUtil.instance_f = GameGraphicsResourceUtil.new()
  return GameGraphicsResourceUtil.instance_f
GameGraphicsResourceUtil._jinit = (self) ->
  GameGraphicsResourceUtil._init_fields(self)
  jm_fn_4 = ->
    self.name_f_pGameGraphicsResourceUtil = self\getString()
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      commonStrings = CommonStrings.getInstance()
      self.logUtil\put(commonStrings.EXCEPTION, self, commonStrings.CONSTRUCTOR, e)
  if not try_ok
    error(try_error, 0)
  return self
GameGraphicsResourceUtil.new = (...) ->
  self = setmetatable({}, GameGraphicsResourceUtil)
  GameGraphicsResourceUtil._jinit(self, ...)
  return self
GameGraphicsResourceUtil.getString = =>
  graphicsFeatureFactory = GraphicsFeatureFactory.getInstance()
  graphicsFeature = graphicsFeatureFactory.NONE
  features = Features.getInstance()
  if features\isFeature(graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS)
    graphicsFeature = graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS
  elseif features\isFeature(graphicsFeatureFactory.SPRITE_FULL_GRAPHICS)
    graphicsFeature = graphicsFeatureFactory.SPRITE_FULL_GRAPHICS
  elseif features\isFeature(graphicsFeatureFactory.SPRITE_QUARTER_ROTATION_GRAPHICS)
    graphicsFeature = graphicsFeatureFactory.SPRITE_QUARTER_ROTATION_GRAPHICS
  elseif features\isFeature(graphicsFeatureFactory.IMAGE_ROTATION_ON_THE_FLY)
    graphicsFeature = graphicsFeatureFactory.IMAGE_ROTATION_ON_THE_FLY
  return self\getStringForFeature(graphicsFeature)
GameGraphicsResourceUtil.getStringForFeature = (graphicsFeature) =>
  stringBuffer = StringMaker.new()
  graphicsFeatureFactory = GraphicsFeatureFactory.getInstance()
  stringBuffer\delete(0, stringBuffer\length())
  features = Features.getInstance()
  if features\isFeature(graphicsFeatureFactory.VECTOR_GRAPHICS)
    nil
  elseif features\isFeature(graphicsFeatureFactory.IMAGE_GRAPHICS)
    if rawequal(graphicsFeature, graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS) or rawequal(graphicsFeature, graphicsFeatureFactory.IMAGE_ROTATION_ON_THE_FLY)
      nil
    elseif rawequal(graphicsFeature, graphicsFeatureFactory.SPRITE_FULL_GRAPHICS)
      stringBuffer\append(self.SPRITE)
    elseif rawequal(graphicsFeature, graphicsFeatureFactory.SPRITE_QUARTER_ROTATION_GRAPHICS)
      stringBuffer\append(self.QUARTER)
      stringBuffer\append(self.SPRITE)
    else
      error(require('java.lang.Exception').new('None/Unknown Sub Image Resource Type Specified'), 0)
  elseif OpenGLFeatureUtil.getInstance()\isAnyThreed()
    stringBuffer\append(CanvasStrings.getInstance().OBJ_MODEL)
  else
    error(require('java.lang.Exception').new('None/Unknown Main Image Resource Type Specified'), 0)
  return require('allbinary_java').to_string(stringBuffer)
GameGraphicsResourceUtil.getName = =>
  return self.name_f_pGameGraphicsResourceUtil
GameGraphicsResourceUtil.instance_f = NullUtil.getInstance().NULL_OBJECT
return GameGraphicsResourceUtil

