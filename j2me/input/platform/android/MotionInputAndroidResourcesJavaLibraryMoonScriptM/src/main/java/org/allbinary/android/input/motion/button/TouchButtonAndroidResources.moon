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
-- package org.allbinary.android.input.motion.button
TouchButtonAndroidResources = {}
package.loaded['org.allbinary.android.input.motion.button.TouchButtonAndroidResources'] = TouchButtonAndroidResources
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
AndroidResources = java_lazy('org.allbinary.AndroidResources')
ResourceUtil = java_lazy('org.allbinary.data.resource.ResourceUtil')
Init = require('org.allbinary.init.Init')
CommonButtons = java_lazy('org.allbinary.input.motion.button.CommonButtons')
TouchButtonBlankResource = java_lazy('org.allbinary.input.motion.button.TouchButtonBlankResource')
TouchButtonDownResource = java_lazy('org.allbinary.input.motion.button.TouchButtonDownResource')
TouchButtonGenericActionResource = java_lazy('org.allbinary.input.motion.button.TouchButtonGenericActionResource')
TouchButtonResource = java_lazy('org.allbinary.input.motion.button.TouchButtonResource')
TouchButtonStartResource = java_lazy('org.allbinary.input.motion.button.TouchButtonStartResource')
TouchButtonStrafeLeftResource = java_lazy('org.allbinary.input.motion.button.TouchButtonStrafeLeftResource')
TouchButtonStrafeRightResource = java_lazy('org.allbinary.input.motion.button.TouchButtonStrafeRightResource')
TouchButtonTurnLeftResource = java_lazy('org.allbinary.input.motion.button.TouchButtonTurnLeftResource')
TouchButtonTurnRightResource = java_lazy('org.allbinary.input.motion.button.TouchButtonTurnRightResource')
TouchButtonUpResource = java_lazy('org.allbinary.input.motion.button.TouchButtonUpResource')
OperatingSystemFactory = java_lazy('org.allbinary.logic.system.os.OperatingSystemFactory')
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
TouchButtonAndroidResources.__index = TouchButtonAndroidResources
TouchButtonAndroidResources.className = 'TouchButtonAndroidResources'
TouchButtonAndroidResources.javaClassName = 'org.allbinary.android.input.motion.button.TouchButtonAndroidResources'
setmetatable(TouchButtonAndroidResources, {__index: Init})
TouchButtonAndroidResources._jinit = (self) ->
  java_super_init(Init, self)
  return self
TouchButtonAndroidResources.new = ->
  return TouchButtonAndroidResources._jinit(setmetatable({}, TouchButtonAndroidResources))
TouchButtonAndroidResources.init = =>
  resourceUtil = ResourceUtil.getInstance()
  androidResources = AndroidResources.getInstance()
  RESOURCE_STRING_ARRAY = {TouchButtonBlankResource.getInstance(), TouchButtonGenericActionResource.getInstance(), TouchButtonStartResource.getInstance(), TouchButtonUpResource.getInstance(), TouchButtonDownResource.getInstance(), TouchButtonTurnLeftResource.getInstance(), TouchButtonTurnRightResource.getInstance(), TouchButtonStrafeLeftResource.getInstance(), TouchButtonStrafeRightResource.getInstance()}
  RESOURCE_ARRAY = java_typed_array('I', java_new_array(0, (RESOURCE_STRING_ARRAY.n or (#RESOURCE_STRING_ARRAY))))
  if rawequal(CommonButtons.getInstance().STANDARD_BUTTON_SIZE, 128)
    RESOURCE_ARRAY[1] = androidResources.raw.touch_button_128_by_128
    RESOURCE_ARRAY[2] = androidResources.raw.touch_button_generic_action_128_by_128
    RESOURCE_ARRAY[3] = androidResources.raw.touch_button_start_128_by_128
    RESOURCE_ARRAY[4] = androidResources.raw.touch_button_up_arrow_128_by_128
    RESOURCE_ARRAY[5] = androidResources.raw.touch_button_down_arrow_128_by_128
    RESOURCE_ARRAY[6] = androidResources.raw.touch_button_turn_left_arrow_128_by_128
    RESOURCE_ARRAY[7] = androidResources.raw.touch_button_turn_right_arrow_128_by_128
    RESOURCE_ARRAY[8] = androidResources.raw.touch_button_strafe_left_arrow_128_by_128
    RESOURCE_ARRAY[9] = androidResources.raw.touch_button_strafe_right_arrow_128_by_128
    if OperatingSystemFactory.getInstance()\getOperatingSystemInstance()\isOverScan()
      resourceUtil\addResource(RESOURCE_STRING_ARRAY[3].HINT, tostring(androidResources.raw.ouya_o))
  else
    RESOURCE_ARRAY[1] = androidResources.raw.touch_button_64_by_64
    RESOURCE_ARRAY[2] = androidResources.raw.touch_button_generic_action_64_by_64
    RESOURCE_ARRAY[3] = androidResources.raw.touch_button_start_64_by_64
    RESOURCE_ARRAY[4] = androidResources.raw.touch_button_up_arrow_64_by_64
    RESOURCE_ARRAY[5] = androidResources.raw.touch_button_down_arrow_64_by_64
    RESOURCE_ARRAY[6] = androidResources.raw.touch_button_turn_left_arrow_64_by_64
    RESOURCE_ARRAY[7] = androidResources.raw.touch_button_turn_right_arrow_64_by_64
    RESOURCE_ARRAY[8] = androidResources.raw.touch_button_strafe_left_arrow_64_by_64
    RESOURCE_ARRAY[9] = androidResources.raw.touch_button_strafe_right_arrow_64_by_64
  for index = 0, (RESOURCE_ARRAY.n or (#RESOURCE_ARRAY)) - 1
    resourceUtil\addResource(RESOURCE_STRING_ARRAY[index + 1].RESOURCE, tostring(RESOURCE_ARRAY[index + 1]))
  return
java_overload(TouchButtonAndroidResources, 'init', 0)
return TouchButtonAndroidResources

