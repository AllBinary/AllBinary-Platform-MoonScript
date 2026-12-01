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
UnitItemArrayFactory.__index = UnitItemArrayFactory
UnitItemArrayFactory.className = 'UnitItemArrayFactory'
UnitItemArrayFactory.javaClassName = 'org.allbinary.game.layer.unit.UnitItemArrayFactory'
UnitItemArrayFactory.java_implements = ' ItemArraySingletonFactoryInterface '
UnitItemArrayFactory.java_interfaces = ->
  return {ItemArraySingletonFactoryInterface}
UnitItemArrayFactory._init_fields = =>
  self.commonSeps = CommonSeps.getInstance()
  self.basicColor = BasicColorFactory.getInstance().WHITE
  if self.resources == nil
    self.resources = nil
  return
UnitItemArrayFactory._jinit = (self, resources) ->
  UnitItemArrayFactory._init_fields(self)
  self.resources = resources
  return self
UnitItemArrayFactory.new = (...) ->
  self = setmetatable({}, UnitItemArrayFactory)
  UnitItemArrayFactory._jinit(self, ...)
  return self
UnitItemArrayFactory.createFlagItem = (flagResources, layerInterfaceFactoryInterface) =>
  name = flagResources.NAME
  index = ((string.find(name, self.commonSeps.SPACE, 1, true) or 0) - 1)
  if index >= 0
    name = string.sub(name, (index) + 1)
  return self\createNamedFlagItem(flagResources, name, layerInterfaceFactoryInterface)
UnitItemArrayFactory.createNamedFlagItem = (flagResources, name, layerInterfaceFactoryInterface) =>
  IMAGE_CACHE = GameFeatureImageCacheFactory.getInstance()
  image = IMAGE_CACHE\getWithKey(flagResources.RESOURCE_ICON)
  item = LayerInterfaceFactoryImageItem.new(name, image, ImageItem.LAYOUT_DEFAULT, flagResources.NAME, self.basicColor, {RTSLayerTextAnimation.new(RTSGameStrings.getInstance().DRAGGABLE, image)}, layerInterfaceFactoryInterface)
  return item
UnitItemArrayFactory.getItems = =>
  return UnitItemArrayFactory.ITEMS
UnitItemArrayFactory.getResources = =>
  return self.resources
UnitItemArrayFactory.indexOf = (basicGameResources) =>
  for index = (self.resources.n or (#self.resources)) - 1, 0, -1
    if rawequal(self.resources[index + 1], basicGameResources)
      return index
  return -1
UnitItemArrayFactory.ITEMS = CustomItemUtil.getInstance().CUSTOM_ITEM_ARRAY
return UnitItemArrayFactory

