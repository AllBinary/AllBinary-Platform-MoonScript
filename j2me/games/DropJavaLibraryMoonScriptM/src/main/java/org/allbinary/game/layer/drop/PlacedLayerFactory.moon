-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.drop
PlacedLayerFactory = {}
package.loaded['org.allbinary.game.layer.drop.PlacedLayerFactory'] = PlacedLayerFactory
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
AllBinaryLayerFactoryInterface = java_lazy('org.allbinary.layer.AllBinaryLayerFactoryInterface')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
BasicArrayListUtil = java_lazy('org.allbinary.util.BasicArrayListUtil')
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
PlacedLayerFactory.__index = PlacedLayerFactory
PlacedLayerFactory.className = 'PlacedLayerFactory'
PlacedLayerFactory.javaClassName = 'org.allbinary.game.layer.drop.PlacedLayerFactory'
PlacedLayerFactory._init_fields = =>
  self.list = BasicArrayListD.new()
  self.basicArrayListUtil = BasicArrayListUtil.getInstance()
  return
PlacedLayerFactory._jinit = (self) ->
  PlacedLayerFactory._init_fields(self)
  return self
PlacedLayerFactory.new = (...) ->
  self = setmetatable({}, PlacedLayerFactory)
  PlacedLayerFactory._jinit(self, ...)
  return self
PlacedLayerFactory.clear = =>
  self.list\clear()
  return
PlacedLayerFactory.getInstance = ->
  return PlacedLayerFactory.instance_f
PlacedLayerFactory.getSize = =>
  return self.list\size()
PlacedLayerFactory.getRandomInstance = =>
  return self.basicArrayListUtil\getRandom(self.list)
PlacedLayerFactory.add = (layerInterfaceFactoryInterface) =>
  self.list\add(layerInterfaceFactoryInterface)
  return
PlacedLayerFactory.instance_f = PlacedLayerFactory.new()
return PlacedLayerFactory

