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
-- package org.allbinary.game.configuration
InGameFeatures = {}
package.loaded['org.allbinary.game.configuration.InGameFeatures'] = InGameFeatures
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
Features = java_lazy('org.allbinary.game.configuration.feature.Features')
GameFeatureChoiceGroups = java_lazy('org.allbinary.game.configuration.feature.GameFeatureChoiceGroups')
InGameFeatureChoiceGroups = java_lazy('org.allbinary.game.configuration.feature.InGameFeatureChoiceGroups')
SensorFeatureFactory = java_lazy('org.allbinary.game.configuration.feature.SensorFeatureFactory')
TouchFeatureFactory = java_lazy('org.allbinary.game.configuration.feature.TouchFeatureFactory')
Init = require('org.allbinary.init.Init')
OrientationData = java_lazy('org.allbinary.input.gyro.OrientationData')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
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
InGameFeatures.__index = InGameFeatures
InGameFeatures.className = 'InGameFeatures'
InGameFeatures.javaClassName = 'org.allbinary.game.configuration.InGameFeatures'
setmetatable(InGameFeatures, {__index: Init})
InGameFeatures._jinit = (self) ->
  java_super_init(Init, self)
  return self
InGameFeatures.new = ->
  return InGameFeatures._jinit(setmetatable({}, InGameFeatures))
InGameFeatures.init = =>
  LABEL = 'Screen Buttons'
  orientationData = OrientationData.getInstance()
  exclusiveOrientationSensorVector = GameFeatureChoiceGroups.getExclusiveInstance()\get()\get(orientationData.ORIENTATION_SENSOR_INPUT)
  inGameFeatureChoiceGroups = InGameFeatureChoiceGroups.getExclusiveInstance()
  if not rawequal(exclusiveOrientationSensorVector, nil)
    inGameExclusiveOrientationSensorVectorCanBeNull = inGameFeatureChoiceGroups\get()\get(orientationData.ORIENTATION_SENSOR_INPUT)
    if rawequal(inGameExclusiveOrientationSensorVectorCanBeNull, nil)
      self\addToInGameMenu()
    else
      inGameExclusiveOrientationSensorVector = inGameExclusiveOrientationSensorVectorCanBeNull
      if rawequal(inGameExclusiveOrientationSensorVector\size(), 0)
        self\addToInGameMenu()
  features = Features.getInstance()
  if features\isFeature(TouchFeatureFactory.getInstance().SHOW_SCREEN_BUTTONS) or features\isFeature(TouchFeatureFactory.getInstance().AUTO_HIDE_SHOW_SCREEN_BUTTONS) or features\isFeature(TouchFeatureFactory.getInstance().HIDE_SCREEN_BUTTONS)
    exclusiveScreenButtonsVector = BasicArrayListD.new()
    touchFeatureFactory = TouchFeatureFactory.getInstance()
    exclusiveScreenButtonsVector\add(touchFeatureFactory.AUTO_HIDE_SHOW_SCREEN_BUTTONS)
    exclusiveScreenButtonsVector\add(touchFeatureFactory.SHOW_SCREEN_BUTTONS)
    exclusiveScreenButtonsVector\add(touchFeatureFactory.HIDE_SCREEN_BUTTONS)
    inGameFeatureChoiceGroups\add(LABEL, exclusiveScreenButtonsVector)
  return
java_overload(InGameFeatures, 'init', 0)
InGameFeatures.addToInGameMenu = =>
  orientationData = OrientationData.getInstance()
  inGameExclusiveOrientationSensorVector = BasicArrayListD.new()
  inGameExclusiveOrientationSensorVector\add(SensorFeatureFactory.getInstance().ORIENTATION_SENSORS)
  inGameExclusiveOrientationSensorVector\add(SensorFeatureFactory.getInstance().NO_ORIENTATION)
  InGameFeatureChoiceGroups.getExclusiveInstance()\add(orientationData.ORIENTATION_SENSOR_INPUT, inGameExclusiveOrientationSensorVector)
  return
java_overload(InGameFeatures, 'addToInGameMenu', 0)
InGameFeatures.isAny = =>
  features = Features.getInstance()
  touchFeatureFactory = TouchFeatureFactory.getInstance()
  if features\isFeature(touchFeatureFactory.SHOW_SCREEN_BUTTONS) or features\isFeature(touchFeatureFactory.AUTO_HIDE_SHOW_SCREEN_BUTTONS) or features\isFeature(touchFeatureFactory.HIDE_SCREEN_BUTTONS)
    return true
  exclusiveOrientationSensorVector = GameFeatureChoiceGroups.getExclusiveInstance()\get()\get(OrientationData.getInstance().ORIENTATION_SENSOR_INPUT)
  if not rawequal(exclusiveOrientationSensorVector, nil)
    return true
  return false
java_overload(InGameFeatures, 'isAny', 0)
return InGameFeatures

