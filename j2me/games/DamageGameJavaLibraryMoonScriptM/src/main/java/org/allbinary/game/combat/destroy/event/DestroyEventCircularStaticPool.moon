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
-- package org.allbinary.game.combat.destroy.event
DestroyEventCircularStaticPool = {}
package.loaded['org.allbinary.game.combat.destroy.event.DestroyEventCircularStaticPool'] = DestroyEventCircularStaticPool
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
AllBinaryGameCanvas = java_lazy('org.allbinary.game.displayable.canvas.AllBinaryGameCanvas')
AllBinaryLayer = java_lazy('org.allbinary.layer.AllBinaryLayer')
AllBinaryEventCircularPool = java_lazy('org.allbinary.logic.util.event.AllBinaryEventCircularPool')
DestroyEventFactory = java_lazy('org.allbinary.game.combat.destroy.event.DestroyEventFactory')
DestroyedEvent = java_lazy('org.allbinary.game.combat.destroy.event.DestroyedEvent')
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
DestroyEventCircularStaticPool.__index = DestroyEventCircularStaticPool
DestroyEventCircularStaticPool.className = 'DestroyEventCircularStaticPool'
DestroyEventCircularStaticPool.javaClassName = 'org.allbinary.game.combat.destroy.event.DestroyEventCircularStaticPool'
DestroyEventCircularStaticPool._init_fields = =>
  self.EVENT_POOL = AllBinaryEventCircularPool.new(20)
  return
DestroyEventCircularStaticPool.getInstance = ->
  return DestroyEventCircularStaticPool.instance_f
DestroyEventCircularStaticPool._jinit = (self) ->
  DestroyEventCircularStaticPool._init_fields(self)
  return self
DestroyEventCircularStaticPool.new = (...) ->
  self = setmetatable({}, DestroyEventCircularStaticPool)
  DestroyEventCircularStaticPool._jinit(self, ...)
  return self
DestroyEventCircularStaticPool.init = (combatGameCanvas) =>
  self.EVENT_POOL\initAllBinaryEventCircularPool(DestroyEventFactory.new(combatGameCanvas))
  return
DestroyEventCircularStaticPool.getInstanceForLayer = (layerInterface) =>
  destroyedEvent = self.EVENT_POOL\getNextInstance()
  destroyedEvent\setLayerInterfaceForCircularStaticPool(layerInterface)
  return destroyedEvent
DestroyEventCircularStaticPool.instance_f = DestroyEventCircularStaticPool.new()
return DestroyEventCircularStaticPool

