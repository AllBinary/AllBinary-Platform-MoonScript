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
OnDemandLoader = {}
package.loaded['org.allbinary.game.layer.resources.OnDemandLoader'] = OnDemandLoader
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
BaseResourceAnimationInterfaceFactoryInterfaceFactory = java_lazy('org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory')
Features = java_lazy('org.allbinary.game.configuration.feature.Features')
MainFeatureFactory = java_lazy('org.allbinary.game.configuration.feature.MainFeatureFactory')
GameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory = java_lazy('org.allbinary.game.layer.GameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory')
LayerPlacementInterfaceBasicArrayListFactoryInterface = java_lazy('org.allbinary.game.layer.LayerPlacementInterfaceBasicArrayListFactoryInterface')
ResourceLoadingLevelFactory = java_lazy('org.allbinary.game.resource.ResourceLoadingLevelFactory')
ImageCache = java_lazy('org.allbinary.image.ImageCache')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
OnDemandResources = java_lazy('org.allbinary.game.layer.resources.OnDemandResources')
OnDemandResourcesFactory = java_lazy('org.allbinary.game.layer.resources.OnDemandResourcesFactory')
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
OnDemandLoader.__index = OnDemandLoader
OnDemandLoader.className = 'OnDemandLoader'
OnDemandLoader.javaClassName = 'org.allbinary.game.layer.resources.OnDemandLoader'
OnDemandLoader._init_fields = =>
  if self.onDemandResourcesFactory == nil
    self.onDemandResourcesFactory = nil
  if self.gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory == nil
    self.gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory = nil
  if self.resourceAnimationInterfaceFactoryInterfaceFactory == nil
    self.resourceAnimationInterfaceFactoryInterfaceFactory = nil
  return
OnDemandLoader._jinit = (self, onDemandResourcesFactory, gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory, resourceAnimationInterfaceFactoryInterfaceFactory) ->
  OnDemandLoader._init_fields(self)
  self.onDemandResourcesFactory = onDemandResourcesFactory
  self.gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory = gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory
  self.resourceAnimationInterfaceFactoryInterfaceFactory = resourceAnimationInterfaceFactoryInterfaceFactory
  return self
OnDemandLoader.new = (...) ->
  self = setmetatable({}, OnDemandLoader)
  OnDemandLoader._jinit(self, ...)
  return self
OnDemandLoader.init = (imageCache, level, loadingString) =>
  resourceLoadingLevelFactory = ResourceLoadingLevelFactory.getInstance()
  if Features.getInstance()\isFeature(MainFeatureFactory.getInstance().LOAD_ALL)
    if self.resourceAnimationInterfaceFactoryInterfaceFactory\isInitialized()
      return
    self\initAll(imageCache, loadingString)
  elseif not rawequal(level, resourceLoadingLevelFactory.LOAD_ALL\getLevel())
    layerPlacementInterfaceBasicArrayListFactoryInterface = self.gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory\getInstance(level)
    self\initLevel(layerPlacementInterfaceBasicArrayListFactoryInterface, imageCache, level, loadingString)
  return
OnDemandLoader.initAll = (imageCache, loadingString) =>
  index = 0
  portion = 120
  onDemandResources = nil
  do
    onDemandIndex = self.onDemandResourcesFactory\size()
    jm_fn_3 = ->
      onDemandIndex = onDemandIndex - 1
      return onDemandIndex
    while (jm_fn_3)() >= 0
      onDemandResources = self.onDemandResourcesFactory\remove(onDemandIndex)
      if not rawequal(onDemandResources, OnDemandResources.NULL_ON_DEMAND_RESOURCES)
        index = onDemandResources\initAt(imageCache, self.resourceAnimationInterfaceFactoryInterfaceFactory, portion, loadingString, index)
  return
OnDemandLoader.initLevel = (layerPlacementInterfaceBasicArrayListFactoryInterface, imageCache, level, loadingString) =>
  commonStrings = CommonStrings.getInstance()
  portion = 120
  index = 0
  onDemandArray = layerPlacementInterfaceBasicArrayListFactoryInterface\getOnDemandResources()
  PreLogUtil.put(tostring(StringMaker.new()\append(commonStrings.START)\appendint((onDemandArray.n or (#onDemandArray)))), self, 'initLevel')
  onDemandResources = nil
  do
    onDemandIndex = (onDemandArray.n or (#onDemandArray))
    jm_fn_4 = ->
      onDemandIndex = onDemandIndex - 1
      return onDemandIndex
    while (jm_fn_4)() >= 0
      onDemandResources = self.onDemandResourcesFactory\remove(onDemandArray[onDemandIndex + 1])
      if not rawequal(onDemandResources, OnDemandResources.NULL_ON_DEMAND_RESOURCES)
        index = onDemandResources\initAt(imageCache, self.resourceAnimationInterfaceFactoryInterfaceFactory, portion, loadingString, index)
  return
return OnDemandLoader

