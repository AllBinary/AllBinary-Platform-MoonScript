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
OnDemandLoader.__index = OnDemandLoader
OnDemandLoader.className = 'OnDemandLoader'
OnDemandLoader.javaClassName = 'org.allbinary.game.layer.resources.OnDemandLoader'
OnDemandLoader._init_fields = =>
  if self.onDemandResourcesFactory_pOnDemandLoader == nil
    self.onDemandResourcesFactory_pOnDemandLoader = nil
  if self.gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory_pOnDemandLoader == nil
    self.gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory_pOnDemandLoader = nil
  if self.resourceAnimationInterfaceFactoryInterfaceFactory_pOnDemandLoader == nil
    self.resourceAnimationInterfaceFactoryInterfaceFactory_pOnDemandLoader = nil
  return
OnDemandLoader._jinit = (self, onDemandResourcesFactory, gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory, resourceAnimationInterfaceFactoryInterfaceFactory) ->
  OnDemandLoader._init_fields(self)
  self.onDemandResourcesFactory_pOnDemandLoader = onDemandResourcesFactory
  self.gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory_pOnDemandLoader = gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory
  self.resourceAnimationInterfaceFactoryInterfaceFactory_pOnDemandLoader = resourceAnimationInterfaceFactoryInterfaceFactory
  return self
OnDemandLoader.new = (...) ->
  self = setmetatable({}, OnDemandLoader)
  OnDemandLoader._jinit(self, ...)
  return self
OnDemandLoader.init = (imageCache, level, loadingString) =>
  resourceLoadingLevelFactory = ResourceLoadingLevelFactory.getInstance()
  if Features.getInstance()\isFeature(MainFeatureFactory.getInstance().LOAD_ALL)
    if self.resourceAnimationInterfaceFactoryInterfaceFactory_pOnDemandLoader\isInitialized()
      return
    self\initAll(imageCache, loadingString)
  elseif not rawequal(level, resourceLoadingLevelFactory.LOAD_ALL\getLevel())
    layerPlacementInterfaceBasicArrayListFactoryInterface = self.gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory_pOnDemandLoader\getInstance(level)
    self\initLevel(layerPlacementInterfaceBasicArrayListFactoryInterface, imageCache, level, loadingString)
  return
OnDemandLoader.initAll = (imageCache, loadingString) =>
  index = 0
  portion = 120
  onDemandResources = nil
  do
    onDemandIndex = self.onDemandResourcesFactory_pOnDemandLoader\size()
    jm_fn_3 = ->
      java_v = (((onDemandIndex - (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      onDemandIndex = java_v
      return java_v
    while (jm_fn_3)() >= 0
      onDemandResources = self.onDemandResourcesFactory_pOnDemandLoader\remove(onDemandIndex)
      if not rawequal(onDemandResources, OnDemandResources.NULL_ON_DEMAND_RESOURCES)
        index = onDemandResources\initAt(imageCache, self.resourceAnimationInterfaceFactoryInterfaceFactory_pOnDemandLoader, portion, loadingString, index)
  return
OnDemandLoader.initLevel = (layerPlacementInterfaceBasicArrayListFactoryInterface, imageCache, level, loadingString) =>
  commonStrings = CommonStrings.getInstance()
  portion = 120
  index = 0
  onDemandArray = layerPlacementInterfaceBasicArrayListFactoryInterface\getOnDemandResources()
  PreLogUtil.put(require('allbinary_java').to_string(StringMaker.new()\append(commonStrings.START)\appendint((onDemandArray.n or (#onDemandArray)))), self, 'initLevel')
  onDemandResources = nil
  do
    onDemandIndex = (onDemandArray.n or (#onDemandArray))
    jm_fn_4 = ->
      java_v = (((onDemandIndex - (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      onDemandIndex = java_v
      return java_v
    while (jm_fn_4)() >= 0
      onDemandResources = self.onDemandResourcesFactory_pOnDemandLoader\remove(onDemandArray[onDemandIndex + 1])
      if not rawequal(onDemandResources, OnDemandResources.NULL_ON_DEMAND_RESOURCES)
        index = onDemandResources\initAt(imageCache, self.resourceAnimationInterfaceFactoryInterfaceFactory_pOnDemandLoader, portion, loadingString, index)
  return
return OnDemandLoader

