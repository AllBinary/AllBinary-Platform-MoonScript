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
-- package org.allbinary.game.input.form
TechRTSFormInput = {}
package.loaded['org.allbinary.game.input.form.TechRTSFormInput'] = TechRTSFormInput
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
RTSGameStrings = java_lazy('org.allbinary.game.layer.RTSGameStrings')
RTSInterface = java_lazy('org.allbinary.game.layer.RTSInterface')
RTSPlayerLayerInterface = java_lazy('org.allbinary.game.layer.RTSPlayerLayerInterface')
TechnologyRTSInterfaceImageItem = java_lazy('org.allbinary.game.layer.TechnologyRTSInterfaceImageItem')
Capital = java_lazy('org.allbinary.game.layer.capital.Capital')
TechEventHandler = java_lazy('org.allbinary.game.rts.technology.event.TechEventHandler')
ABCustomItem = java_lazy('org.allbinary.graphics.form.item.ABCustomItem')
BuildingSound = java_lazy('org.allbinary.media.audio.BuildingSound')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BooleanFactory = java_lazy('org.allbinary.logic.java.bool.BooleanFactory')
Group = java_lazy('org.allbinary.game.identification.Group')
AllBinaryGameLayerManager = java_lazy('org.allbinary.game.layer.AllBinaryGameLayerManager')
GameNotificationEvent = java_lazy('org.allbinary.game.layer.hud.event.GameNotificationEvent')
GameNotificationEventHandler = java_lazy('org.allbinary.game.layer.hud.event.GameNotificationEventHandler')
CollidableDestroyableDamageableLayer = java_lazy('org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
AllBinaryLayerManager = java_lazy('org.allbinary.layer.AllBinaryLayerManager')
AllBinaryEventObject = java_lazy('org.allbinary.logic.util.event.AllBinaryEventObject')
SmallIntegerSingletonFactory = java_lazy('org.allbinary.logic.math.SmallIntegerSingletonFactory')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
ErrorSound = java_lazy('org.allbinary.media.audio.ErrorSound')
BasicGeographicMap = java_lazy('org.allbinary.media.graphics.geography.map.BasicGeographicMap')
GeographicMapCompositeInterface = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface')
RTSFormInput = require('org.allbinary.game.input.form.RTSFormInput')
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
TechRTSFormInput.__index = TechRTSFormInput
TechRTSFormInput.className = 'TechRTSFormInput'
TechRTSFormInput.javaClassName = 'org.allbinary.game.input.form.TechRTSFormInput'
setmetatable(TechRTSFormInput, {__index: RTSFormInput})
TechRTSFormInput._init_fields = =>
  self.EVENT = AllBinaryEventObject.new(self)
  if self.noMoneyGameNotificationEvent == nil
    self.noMoneyGameNotificationEvent = nil
  return
TechRTSFormInput._jinit = (self, groupInterface) ->
  java_super_init(RTSFormInput, self, groupInterface)
  TechRTSFormInput._init_fields(self)
  basicColorFactory = BasicColorFactory.getInstance()
  self.noMoneyGameNotificationEvent = GameNotificationEvent.new(self, RTSGameStrings.getInstance().NO_MONEY, SmallIntegerSingletonFactory.getInstance()\getAt(2), basicColorFactory.WHITE, BooleanFactory.getInstance().FALSE)
  return self
TechRTSFormInput.new = (...) ->
  self = setmetatable({}, TechRTSFormInput)
  TechRTSFormInput._jinit(self, ...)
  return self
TechRTSFormInput.setAllBinaryGameLayerManager = (allBinaryGameLayerManager) =>
  java_super(RTSFormInput, 'setAllBinaryGameLayerManager', 1)(self, allBinaryGameLayerManager)
  geographicMapCompositeInterface = allBinaryGameLayerManager
  geographicMapInterface = geographicMapCompositeInterface\getGeographicMapInterface()[1]
  self.noMoneyGameNotificationEvent\setBasicColorP(geographicMapInterface\getForegroundBasicColor())
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryGameLayerManager'))
  java_overload(TechRTSFormInput, 'setAllBinaryGameLayerManager', 1, jm_fn_3)
TechRTSFormInput.processGameSpecific = (associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, itemIndex) =>
  java_super(RTSFormInput, 'process', 1)(self, layerManager)
  commonStrings = CommonStrings.getInstance()
  stringMaker = StringMaker.new()
  technologyRTSInterfaceImageItem = item
  rtsInterface = technologyRTSInterfaceImageItem\getRtsInterface()
  self.logUtil\putF(tostring(stringMaker\append('isUpgradeable: ')\appendboolean(rtsInterface\isUpgradeable())), self, commonStrings.PROCESS)
  if rtsInterface\isUpgradeable()
    cost = rtsInterface\getUpgradeCost()
    capital = rtsPlayerLayerInterface\getCapital()
    stringMaker\delete(0, stringMaker\length())
    self.logUtil\putF(tostring(stringMaker\appendint(cost)\append('<=')\appendint(java_int(capital\getTotalMoney()))), self, commonStrings.PROCESS)
    if cost <= capital\getTotalMoney()
      rtsPlayerLayerInterface\add(BuildingSound.getInstance())
      capital\removeMoney(cost)
      rtsInterface\upgrade()
      technologyRTSInterfaceImageItem\update()
      TechEventHandler.getInstance()\fireEvent(self.EVENT)
    else
      rtsPlayerLayerInterface\add(ErrorSound.getInstance())
      if not (rtsPlayerLayerInterface\implmentsArtificialIntelligenceCompositeInterface())
        GameNotificationEventHandler.getInstance()\fireEvent(self.noMoneyGameNotificationEvent)
  return
do
  jm_fn_4 = (java_a1, java_a2, java_a3, java_a4, java_a5) ->
    return true and (java_a1 == nil or java_is(java_a1, 'CollidableDestroyableDamageableLayer')) and (java_a2 == nil or java_is(java_a2, 'RTSPlayerLayerInterface')) and (java_a3 == nil or java_is(java_a3, 'AllBinaryLayerManager')) and (java_a4 == nil or java_is(java_a4, 'ABCustomItem')) and type(java_a5) == 'number'
  java_overload(TechRTSFormInput, 'processGameSpecific', 5, jm_fn_4)
return TechRTSFormInput

