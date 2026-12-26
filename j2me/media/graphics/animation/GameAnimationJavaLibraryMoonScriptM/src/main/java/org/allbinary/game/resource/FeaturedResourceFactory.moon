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
-- package org.allbinary.game.resource
FeaturedResourceFactory = {}
package.loaded['org.allbinary.game.resource.FeaturedResourceFactory'] = FeaturedResourceFactory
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
GameFeatureControlledInterface = java_lazy('org.allbinary.game.configuration.feature.GameFeatureControlledInterface')
GraphicsFeatureFactory = java_lazy('org.allbinary.game.configuration.feature.GraphicsFeatureFactory')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
ResourceLoadingLevelFactory = java_lazy('org.allbinary.game.resource.ResourceLoadingLevelFactory')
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
FeaturedResourceFactory.__index = FeaturedResourceFactory
FeaturedResourceFactory.className = 'FeaturedResourceFactory'
FeaturedResourceFactory.javaClassName = 'org.allbinary.game.resource.FeaturedResourceFactory'
FeaturedResourceFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.list_pFeaturedResourceFactory = BasicArrayListD.new()
  self.commonStrings_pFeaturedResourceFactory = CommonStrings.getInstance()
  self.ANIMATION_FEATURES_pFeaturedResourceFactory = 'Animation Features: Vector: '
  self.IMAGE_LABEL_pFeaturedResourceFactory = ' Image: '
  self.IMAGE_GRAPHICS_ARRAY_pFeaturedResourceFactory = 'Image Array: '
  self.IMAGE_GRAPHICS_ROTATION_pFeaturedResourceFactory = 'Image Rotate: '
  self.SPRITE_QUARTER_pFeaturedResourceFactory = ' Sprite Quarter: '
  self.SPRITE_FULL_pFeaturedResourceFactory = ' Sprite Full: '
  self.IS_LOADING_LEVEL_LABEL_pFeaturedResourceFactory = ' isLoadingLevel '
  self.IS_FEATURE_pFeaturedResourceFactory = ' isFeature: '
  self.GAME_FEATURE_CONTROLLED_pFeaturedResourceFactory = 'GameFeatureControlledInterface: '
  return
FeaturedResourceFactory._jinit = (self) ->
  FeaturedResourceFactory._init_fields(self)
  return self
FeaturedResourceFactory.new = (...) ->
  self = setmetatable({}, FeaturedResourceFactory)
  FeaturedResourceFactory._jinit(self, ...)
  return self
FeaturedResourceFactory.init = (level) =>
  size = self.list_pFeaturedResourceFactory\size()
  for index = 0, size - 1
    featureInterface = self.list_pFeaturedResourceFactory.objectArray[index + 1]
    isLoadingLevel = featureInterface\isLoadingLevel(level)
    isFeature = featureInterface\isFeature()
    self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append(self.GAME_FEATURE_CONTROLLED_pFeaturedResourceFactory)\append(require('allbinary_java').to_string(featureInterface))\append(self.IS_LOADING_LEVEL_LABEL_pFeaturedResourceFactory)\append(ResourceLoadingLevelFactory.getInstance()\getLevelString(level))\append(CommonSeps.getInstance().COLON_SEP)\appendboolean(isLoadingLevel)\append(self.IS_FEATURE_pFeaturedResourceFactory)\appendboolean(isFeature)), self, self.commonStrings_pFeaturedResourceFactory.INIT)
    if isLoadingLevel and isFeature
      featureInterface\init(level)
  features = Features.getInstance()
  graphicsFeatureFactory = GraphicsFeatureFactory.getInstance()
  stringBuffer = StringMaker.new()
  stringBuffer\append(self.ANIMATION_FEATURES_pFeaturedResourceFactory)
  stringBuffer\appendboolean(features\isFeature(graphicsFeatureFactory.VECTOR_GRAPHICS))
  stringBuffer\append(self.IMAGE_LABEL_pFeaturedResourceFactory)
  stringBuffer\appendboolean(features\isFeature(graphicsFeatureFactory.IMAGE_GRAPHICS))
  self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, self.commonStrings_pFeaturedResourceFactory.INIT)
  if features\isFeature(graphicsFeatureFactory.IMAGE_GRAPHICS)
    stringBuffer\delete(0, stringBuffer\length())
    stringBuffer\append(self.IMAGE_GRAPHICS_ARRAY_pFeaturedResourceFactory)
    stringBuffer\appendboolean(features\isFeature(graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS))
    stringBuffer\append(self.IMAGE_GRAPHICS_ROTATION_pFeaturedResourceFactory)
    stringBuffer\appendboolean(features\isFeature(graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS))
    stringBuffer\append(self.SPRITE_QUARTER_pFeaturedResourceFactory)
    stringBuffer\appendboolean(features\isFeature(graphicsFeatureFactory.SPRITE_QUARTER_ROTATION_GRAPHICS))
    stringBuffer\append(self.SPRITE_FULL_pFeaturedResourceFactory)
    stringBuffer\appendboolean(features\isFeature(graphicsFeatureFactory.SPRITE_FULL_GRAPHICS))
    self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, self.commonStrings_pFeaturedResourceFactory.INIT)
  return
FeaturedResourceFactory.clear = =>
  self.list_pFeaturedResourceFactory\clear()
  return
FeaturedResourceFactory.add = (featureInterface) =>
  self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append(CommonLabels.getInstance().START_LABEL)\append(StringUtil.getInstance()\toString(featureInterface))), self, self.commonStrings_pFeaturedResourceFactory.ADD)
  self.list_pFeaturedResourceFactory\add(featureInterface)
  return
FeaturedResourceFactory.getList = =>
  return self.list_pFeaturedResourceFactory
return FeaturedResourceFactory

