-- Generated Code Do Not Modify
-- package org.allbinary.game.terrain
TerrainEventListener = {}
package.loaded['org.allbinary.game.terrain.TerrainEventListener'] = TerrainEventListener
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
ForcedLogUtil = java_lazy('org.allbinary.logic.communication.log.ForcedLogUtil')
AllBinaryEventObject = java_lazy('org.allbinary.logic.util.event.AllBinaryEventObject')
EventStrings = java_lazy('org.allbinary.logic.util.event.EventStrings')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
TerrainEventListenerInterface = require('org.allbinary.game.terrain.TerrainEventListenerInterface')
TerrainEvent = java_lazy('org.allbinary.game.terrain.TerrainEvent')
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
TerrainEventListener.__index = TerrainEventListener
TerrainEventListener.className = 'TerrainEventListener'
TerrainEventListener.javaClassName = 'org.allbinary.game.terrain.TerrainEventListener'
TerrainEventListener.java_implements = ' TerrainEventListenerInterface '
TerrainEventListener.java_interfaces = ->
  return {TerrainEventListenerInterface}
TerrainEventListener._init_fields = =>
  self.list = BasicArrayListD.new()
  return
TerrainEventListener._jinit = (self) ->
  TerrainEventListener._init_fields(self)
  return self
TerrainEventListener.new = ->
  return TerrainEventListener._jinit(setmetatable({}, TerrainEventListener))
TerrainEventListener.onEvent = (eventObject) =>
  ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, self)
  return
TerrainEventListener.onTerrainEvent = (terrainEvent) =>
  self.list\clear()
  self.list\add(terrainEvent)
  return
TerrainEventListener.getList = =>
  return self.list
return TerrainEventListener

