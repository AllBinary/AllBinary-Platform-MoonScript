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
  proxy = getmetatable(base)
  if type(proxy) == 'table' and rawget(proxy, '__jmodule')
    base = require(proxy.__jmodule)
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
java_overload = (class_jm, name, count, test, signature) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  signatureKey = mangled .. '__jsignature'
  resolved = nil
  local resolve
  resolve = ->
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return false
    if signature != nil
      current = base
      while type(current) == 'table'
        if rawget(current, mangled) != nil
          if rawget(current, signatureKey) == signature
            return false
          break
        up = getmetatable(current)
        up = up and up.__index
        if up == current
          up = nil
        current = up
    return inherited
  typed = (self, ...) ->
    if resolved == nil
      resolved = resolve()
    if resolved == false or test == nil or test(...)
      return override(self, ...)
    return resolved(self, ...)
  class_jm[mangled] = typed
  if signature != nil
    class_jm[signatureKey] = signature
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
java_super_found = setmetatable({}, {__mode: 'k'})
local java_super
java_super = (class_jm, name, count) ->
  byName = java_super_found[class_jm]
  byCount = byName and byName[name]
  found = byCount and byCount[count]
  if found != nil
    return found
  mangled = name .. '_j' .. count
  current = class_jm
  while type(current) == 'table'
    method = rawget(current, mangled)
    if method == nil
      method = rawget(current, name)
      if method != nil and method == rawget(current, name .. '__jdispatcher')
        method = nil
    if method != nil
      found = method
      break
    parent = getmetatable(current)
    index = parent and parent.__index
    if index == current
      index = nil
    current = index
  if found == nil
    return class_jm[name]
  if byName == nil
    byName = {}
    java_super_found[class_jm] = byName
  if byCount == nil
    byCount = {}
    byName[name] = byCount
  byCount[count] = found
  return found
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
java_overload(CombatGameCanvas, 'CombatGameCanvas_init', 0, nil, '')
CombatGameCanvas.initApp = (abeClientInformation) =>
  self\CombatGameCanvas_init()
  java_super(AllBinaryGameCanvas, 'initApp', 1)(self, abeClientInformation)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AbeClientInformationInterface'))
  java_overload(CombatGameCanvas, 'initApp', 1, jm_fn_3, 'ClassOrInterfaceType:AbeClientInformationInterface')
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
  java_overload(CombatGameCanvas, 'initConfigurablePortion', 1, jm_fn_4, 'INT:')
CombatGameCanvas.processPlayingGame = =>
  java_super(AllBinaryGameCanvas, 'processPlayingGame', 0)(self)
  do
    index = (CombatGameCanvas.basicLayerProcessor.n or (#CombatGameCanvas.basicLayerProcessor))
    jm_fn_5 = ->
      java_v = (((index - (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      index = java_v
      return java_v
    while (jm_fn_5)() >= 0
      CombatGameCanvas.basicLayerProcessor[index + 1]\process(self.gameLayerManager)
  return
java_overload(CombatGameCanvas, 'processPlayingGame', 0, nil, '')
CombatGameCanvas.cleanupGame = =>
  java_super(AllBinaryGameCanvas, 'cleanupGame', 0)(self)
  do
    index = (CombatGameCanvas.basicLayerProcessor.n or (#CombatGameCanvas.basicLayerProcessor))
    jm_fn_6 = ->
      java_v = (((index - (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      index = java_v
      return java_v
    while (jm_fn_6)() >= 0
      CombatGameCanvas.basicLayerProcessor[index + 1]\getList()\clear()
  GroupLayerManagerListener.getInstance()\clear()
  GroupLayerManagerListener.getInstance()\log()
  DestroyedEventHandler.getInstance()\removeAllListeners()
  self\cleanupManager()
  return
java_overload(CombatGameCanvas, 'cleanupGame', 0, nil, '')
CombatGameCanvas.cleanupManager = =>
  self.gameLayerManager\cleanup()
  return
java_overload(CombatGameCanvas, 'cleanupManager', 0, nil, '')
CombatGameCanvas.basicLayerProcessor = java_new_array(nil, 0)
return CombatGameCanvas

