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
-- package org.allbinary.game.combat.canvas
CombatGameCanvas = {}
package.loaded['org.allbinary.game.combat.canvas.CombatGameCanvas'] = CombatGameCanvas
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
CommandListener = java_lazy('javax.microedition.lcdui.CommandListener')
DestroyedLayerProcessor = java_lazy('org.allbinary.game.combat.destroy.DestroyedLayerProcessor')
DestroyEventCircularStaticPool = java_lazy('org.allbinary.game.combat.destroy.event.DestroyEventCircularStaticPool')
DestroyedEventHandler = java_lazy('org.allbinary.game.combat.destroy.event.DestroyedEventHandler')
Features = java_lazy('org.allbinary.game.configuration.feature.Features')
GameFeatureFactory = java_lazy('org.allbinary.game.configuration.feature.GameFeatureFactory')
AllBinaryGameCanvas = require('org.allbinary.game.displayable.canvas.AllBinaryGameCanvas')
BasicBuildGameInitializerFactory = java_lazy('org.allbinary.game.init.BasicBuildGameInitializerFactory')
AllBinaryGameLayerManager = java_lazy('org.allbinary.game.layer.AllBinaryGameLayerManager')
DropLayerProcessor = java_lazy('org.allbinary.game.layer.drop.DropLayerProcessor')
GroupLayerManagerListener = java_lazy('org.allbinary.game.layer.identification.GroupLayerManagerListener')
HighScoresFactoryInterface = java_lazy('org.allbinary.game.score.HighScoresFactoryInterface')
ProgressCanvasFactory = java_lazy('org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory')
BasicLayerProcessor = java_lazy('org.allbinary.layer.BasicLayerProcessor')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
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
local java_is_interface
java_is_interface = (interface, name, depth) ->
  interface = java_real(interface)
  if type(interface) != 'table' or depth > 32
    return false
  if rawget(interface, 'className') == name
    return true
  interfaces = rawget(interface, 'java_interfaces')
  if interfaces != nil
    for _, each in pairs(interfaces())
      if java_is_interface(each, name, depth + 1)
        return true
  parent = getmetatable(interface)
  return parent != nil and parent.__index != interface and java_is_interface(parent.__index, name, depth + 1)
local java_class_matches
java_class_matches = (class_jm, name) ->
  while type(class_jm) == 'table'
    class_jm = java_real(class_jm)
    if rawget(class_jm, 'className') == name
      return true
    implements = rawget(class_jm, 'java_implements')
    if implements != nil and string.find(implements, ' ' .. name .. ' ', 1, true)
      return true
    interfaces = rawget(class_jm, 'java_interfaces')
    if interfaces != nil
      for _, each in pairs(interfaces())
        if java_is_interface(each, name, 0)
          return true
    parent = getmetatable(class_jm)
    if parent != nil
      class_jm = parent.__index
    else
      index = rawget(class_jm, '__index')
      if index != class_jm
        class_jm = index
      else
        class_jm = nil
  return false
java_type_matches = setmetatable({}, {__mode: 'k'})
local java_is
java_is = (object, name) ->
  if type(object) != 'table'
    return false
  class_jm = getmetatable(object)
  if type(class_jm) != 'table'
    return false
  matches = java_type_matches[class_jm]
  if matches and matches[name]
    return true
  if not java_class_matches(class_jm, name)
    return false
  if not matches
    matches = {}
    java_type_matches[class_jm] = matches
  matches[name] = true
  return true
local java_super_init
java_super_init = (base, self, ...) ->
  init = rawget(base, '_jinit')
  if init != nil
    return init(self, ...)
  if base.new != nil
    object = base.new(...)
    if type(object) == 'table'
      for key, value in pairs(object)
        if rawget(self, key) == nil
          self[key] = value
  return
local java_overload
java_overload = (class_jm, name, count, test) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  typed = (self, ...) ->
    if test == nil or test(...)
      return override(self, ...)
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return override(self, ...)
    return inherited(self, ...)
  class_jm[mangled] = typed
  dispatcher = (self, ...) ->
    if select('#', ...) == count
      return typed(self, ...)
    inherited = base[name]
    if inherited == nil
      return override(self, ...)
    return inherited(self, ...)
  class_jm[name] = dispatcher
  class_jm[name .. '__jdispatcher'] = dispatcher
  return
local java_super
java_super = (class_jm, name, count) ->
  mangled = name .. '_j' .. count
  current = class_jm
  while type(current) == 'table'
    method = rawget(current, mangled)
    if method != nil
      return method
    method = rawget(current, name)
    if method != nil and method != rawget(current, name .. '__jdispatcher')
      return method
    parent = getmetatable(current)
    index = parent and parent.__index
    if index == current
      index = nil
    current = index
  return class_jm[name]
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
CombatGameCanvas.__index = CombatGameCanvas
CombatGameCanvas.className = 'CombatGameCanvas'
CombatGameCanvas.javaClassName = 'org.allbinary.game.combat.canvas.CombatGameCanvas'
setmetatable(CombatGameCanvas, {__index: AllBinaryGameCanvas})
CombatGameCanvas._jinit = (self, cmdListener, gameLayerManager, highScoresFactoryInterface, gameInitializationInterfaceFactoryInterface, buffered) ->
  java_super_init(AllBinaryGameCanvas, self, cmdListener, gameLayerManager, highScoresFactoryInterface, gameInitializationInterfaceFactoryInterface, buffered)
  return self
CombatGameCanvas.new = (...) ->
  self = setmetatable({}, CombatGameCanvas)
  CombatGameCanvas._jinit(self, ...)
  return self
CombatGameCanvas.CombatGameCanvas_init = =>
  DestroyEventCircularStaticPool.getInstance()\init(self)
  ProgressCanvasFactory.getInstance()\addNormalPortion(50, 'Destroy Events')
  return
java_overload(CombatGameCanvas, 'CombatGameCanvas_init', 0)
CombatGameCanvas.initApp = (abeClientInformation) =>
  self\CombatGameCanvas_init()
  java_super(AllBinaryGameCanvas, 'initApp', 1)(self, abeClientInformation)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AbeClientInformationInterface'))
  java_overload(CombatGameCanvas, 'initApp', 1, jm_fn_3)
CombatGameCanvas.initConfigurablePortion = (portion) =>
  DestroyedLayerProcessor.init()
  ProgressCanvasFactory.getInstance()\addNormalPortion(portion, 'Basic Processors')
  features = Features.getInstance()
  gameFeatureFactory = GameFeatureFactory.getInstance()
  if features\isFeature(gameFeatureFactory.DROPPED_ITEMS) and features\isFeature(gameFeatureFactory.DROPPED_ITEMS_FROM_DEATH)
    CombatGameCanvas.basicLayerProcessor = java_new_array(nil, 2)
    CombatGameCanvas.basicLayerProcessor[1] = DestroyedLayerProcessor.getInstance()
    CombatGameCanvas.basicLayerProcessor[2] = DropLayerProcessor.getInstance()
  else
    CombatGameCanvas.basicLayerProcessor = java_new_array(nil, 1)
    CombatGameCanvas.basicLayerProcessor[1] = DestroyedLayerProcessor.getInstance()
  return
do
  jm_fn_4 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(CombatGameCanvas, 'initConfigurablePortion', 1, jm_fn_4)
CombatGameCanvas.processPlayingGame = =>
  java_super(AllBinaryGameCanvas, 'processPlayingGame', 0)(self)
  do
    index = (CombatGameCanvas.basicLayerProcessor.n or (#CombatGameCanvas.basicLayerProcessor))
    jm_fn_5 = ->
      index = index - 1
      return index
    while (jm_fn_5)() >= 0
      CombatGameCanvas.basicLayerProcessor[index + 1]\process(self.gameLayerManager)
  return
java_overload(CombatGameCanvas, 'processPlayingGame', 0)
CombatGameCanvas.cleanupGame = =>
  java_super(AllBinaryGameCanvas, 'cleanupGame', 0)(self)
  do
    index = (CombatGameCanvas.basicLayerProcessor.n or (#CombatGameCanvas.basicLayerProcessor))
    jm_fn_6 = ->
      index = index - 1
      return index
    while (jm_fn_6)() >= 0
      CombatGameCanvas.basicLayerProcessor[index + 1]\getList()\clear()
  GroupLayerManagerListener.getInstance()\clear()
  GroupLayerManagerListener.getInstance()\log()
  DestroyedEventHandler.getInstance()\removeAllListeners()
  self\cleanupManager()
  return
java_overload(CombatGameCanvas, 'cleanupGame', 0)
CombatGameCanvas.cleanupManager = =>
  self.gameLayerManager\cleanup()
  return
java_overload(CombatGameCanvas, 'cleanupManager', 0)
CombatGameCanvas.basicLayerProcessor = java_new_array(nil, 0)
return CombatGameCanvas

