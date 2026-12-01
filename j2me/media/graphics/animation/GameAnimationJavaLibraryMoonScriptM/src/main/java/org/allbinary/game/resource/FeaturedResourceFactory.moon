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
FeaturedResourceFactory.__index = FeaturedResourceFactory
FeaturedResourceFactory.className = 'FeaturedResourceFactory'
FeaturedResourceFactory.javaClassName = 'org.allbinary.game.resource.FeaturedResourceFactory'
FeaturedResourceFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.list = BasicArrayListD.new()
  self.commonStrings = CommonStrings.getInstance()
  self.ANIMATION_FEATURES = 'Animation Features: Vector: '
  self.IMAGE_LABEL = ' Image: '
  self.IMAGE_GRAPHICS_ARRAY = 'Image Array: '
  self.IMAGE_GRAPHICS_ROTATION = 'Image Rotate: '
  self.SPRITE_QUARTER = ' Sprite Quarter: '
  self.SPRITE_FULL = ' Sprite Full: '
  self.IS_LOADING_LEVEL_LABEL = ' isLoadingLevel '
  self.IS_FEATURE = ' isFeature: '
  self.GAME_FEATURE_CONTROLLED = 'GameFeatureControlledInterface: '
  return
FeaturedResourceFactory._jinit = (self) ->
  FeaturedResourceFactory._init_fields(self)
  return self
FeaturedResourceFactory.new = (...) ->
  self = setmetatable({}, FeaturedResourceFactory)
  FeaturedResourceFactory._jinit(self, ...)
  return self
FeaturedResourceFactory.init = (level) =>
  size = self.list\size()
  for index = 0, size - 1
    featureInterface = self.list.objectArray[index + 1]
    isLoadingLevel = featureInterface\isLoadingLevel(level)
    isFeature = featureInterface\isFeature()
    self.logUtil\putF(tostring(StringMaker.new()\append(self.GAME_FEATURE_CONTROLLED)\append(tostring(featureInterface))\append(self.IS_LOADING_LEVEL_LABEL)\append(ResourceLoadingLevelFactory.getInstance()\getLevelString(level))\append(CommonSeps.getInstance().COLON_SEP)\appendboolean(isLoadingLevel)\append(self.IS_FEATURE)\appendboolean(isFeature)), self, self.commonStrings.INIT)
    if isLoadingLevel and isFeature
      featureInterface\init(level)
  features = Features.getInstance()
  graphicsFeatureFactory = GraphicsFeatureFactory.getInstance()
  stringBuffer = StringMaker.new()
  stringBuffer\append(self.ANIMATION_FEATURES)
  stringBuffer\appendboolean(features\isFeature(graphicsFeatureFactory.VECTOR_GRAPHICS))
  stringBuffer\append(self.IMAGE_LABEL)
  stringBuffer\appendboolean(features\isFeature(graphicsFeatureFactory.IMAGE_GRAPHICS))
  self.logUtil\putF(tostring(stringBuffer), self, self.commonStrings.INIT)
  if features\isFeature(graphicsFeatureFactory.IMAGE_GRAPHICS)
    stringBuffer\delete(0, stringBuffer\length())
    stringBuffer\append(self.IMAGE_GRAPHICS_ARRAY)
    stringBuffer\appendboolean(features\isFeature(graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS))
    stringBuffer\append(self.IMAGE_GRAPHICS_ROTATION)
    stringBuffer\appendboolean(features\isFeature(graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS))
    stringBuffer\append(self.SPRITE_QUARTER)
    stringBuffer\appendboolean(features\isFeature(graphicsFeatureFactory.SPRITE_QUARTER_ROTATION_GRAPHICS))
    stringBuffer\append(self.SPRITE_FULL)
    stringBuffer\appendboolean(features\isFeature(graphicsFeatureFactory.SPRITE_FULL_GRAPHICS))
    self.logUtil\putF(tostring(stringBuffer), self, self.commonStrings.INIT)
  return
FeaturedResourceFactory.clear = =>
  self.list\clear()
  return
FeaturedResourceFactory.add = (featureInterface) =>
  self.logUtil\putF(tostring(StringMaker.new()\append(CommonLabels.getInstance().START_LABEL)\append(StringUtil.getInstance()\toString(featureInterface))), self, self.commonStrings.ADD)
  self.list\add(featureInterface)
  return
FeaturedResourceFactory.getList = =>
  return self.list
return FeaturedResourceFactory

