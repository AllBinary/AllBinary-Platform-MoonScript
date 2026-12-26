-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2006 AllBinary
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
-- package org.allbinary.game.layer.unit
UnitItemArrayFactory = {}
package.loaded['org.allbinary.game.layer.unit.UnitItemArrayFactory'] = UnitItemArrayFactory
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
Image = java_lazy('javax.microedition.lcdui.Image')
ImageItem = java_lazy('javax.microedition.lcdui.ImageItem')
RTSGameStrings = java_lazy('org.allbinary.game.layer.RTSGameStrings')
LayerInterfaceFactoryImageItem = java_lazy('org.allbinary.game.layer.item.LayerInterfaceFactoryImageItem')
RTSLayerTextAnimation = java_lazy('org.allbinary.game.layer.item.RTSLayerTextAnimation')
BasicGameResources = java_lazy('org.allbinary.game.layer.resources.BasicGameResources')
FlagGameResources = java_lazy('org.allbinary.game.layer.waypoint.FlagGameResources')
ABCustomItem = java_lazy('org.allbinary.graphics.form.item.ABCustomItem')
GameFeatureImageCacheFactory = java_lazy('org.allbinary.image.GameFeatureImageCacheFactory')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
Animation = java_lazy('org.allbinary.animation.Animation')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
CustomItemUtil = java_lazy('org.allbinary.graphics.form.item.CustomItemUtil')
ItemArraySingletonFactoryInterface = java_lazy('org.allbinary.graphics.form.item.ItemArraySingletonFactoryInterface')
ImageCache = java_lazy('org.allbinary.image.ImageCache')
LayerInterfaceFactoryInterface = java_lazy('org.allbinary.layer.LayerInterfaceFactoryInterface')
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
UnitItemArrayFactory.__index = UnitItemArrayFactory
UnitItemArrayFactory.className = 'UnitItemArrayFactory'
UnitItemArrayFactory.javaClassName = 'org.allbinary.game.layer.unit.UnitItemArrayFactory'
UnitItemArrayFactory.java_implements = ' ItemArraySingletonFactoryInterface '
UnitItemArrayFactory.java_interfaces = ->
  return {ItemArraySingletonFactoryInterface}
UnitItemArrayFactory._init_fields = =>
  self.commonSeps_pUnitItemArrayFactory = CommonSeps.getInstance()
  self.basicColor_pUnitItemArrayFactory = BasicColorFactory.getInstance().WHITE
  if self.resources_pUnitItemArrayFactory == nil
    self.resources_pUnitItemArrayFactory = nil
  return
UnitItemArrayFactory._jinit = (self, resources) ->
  UnitItemArrayFactory._init_fields(self)
  self.resources_pUnitItemArrayFactory = resources
  return self
UnitItemArrayFactory.new = (...) ->
  self = setmetatable({}, UnitItemArrayFactory)
  UnitItemArrayFactory._jinit(self, ...)
  return self
UnitItemArrayFactory.createFlagItem = (flagResources, layerInterfaceFactoryInterface) =>
  name = flagResources.NAME
  index = ((string.find(name, self.commonSeps_pUnitItemArrayFactory.SPACE, 1, true) or 0) - 1)
  if index >= 0
    name = string.sub(name, (index) + 1)
  return self\createNamedFlagItem(flagResources, name, layerInterfaceFactoryInterface)
UnitItemArrayFactory.createNamedFlagItem = (flagResources, name, layerInterfaceFactoryInterface) =>
  IMAGE_CACHE = GameFeatureImageCacheFactory.getInstance()
  image = IMAGE_CACHE\getWithKey(flagResources.RESOURCE_ICON)
  item = LayerInterfaceFactoryImageItem.new(name, image, ImageItem.LAYOUT_DEFAULT, flagResources.NAME, self.basicColor_pUnitItemArrayFactory, {RTSLayerTextAnimation.new(RTSGameStrings.getInstance().DRAGGABLE, image)}, layerInterfaceFactoryInterface)
  return item
UnitItemArrayFactory.getItems = =>
  return UnitItemArrayFactory.ITEMS
UnitItemArrayFactory.getResources = =>
  return self.resources_pUnitItemArrayFactory
UnitItemArrayFactory.indexOf = (basicGameResources) =>
  for index = (self.resources_pUnitItemArrayFactory.n or (#self.resources_pUnitItemArrayFactory)) - 1, 0, -1
    if rawequal(self.resources_pUnitItemArrayFactory[index + 1], basicGameResources)
      return index
  return -(1)
UnitItemArrayFactory.ITEMS = CustomItemUtil.getInstance().CUSTOM_ITEM_ARRAY
return UnitItemArrayFactory

