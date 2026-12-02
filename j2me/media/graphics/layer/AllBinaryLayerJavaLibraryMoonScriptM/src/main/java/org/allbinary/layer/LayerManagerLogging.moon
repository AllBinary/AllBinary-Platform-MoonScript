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
-- package org.allbinary.layer
LayerManagerLogging = {}
package.loaded['org.allbinary.layer.LayerManagerLogging'] = LayerManagerLogging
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
TsUtil = java_lazy('org.allbinary.TsUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
LayerManagerLoggingBase = require('org.allbinary.layer.LayerManagerLoggingBase')
AllBinaryLayer = java_lazy('org.allbinary.layer.AllBinaryLayer')
LayerManager = java_lazy('org.allbinary.layer.LayerManager')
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
LayerManagerLogging.__index = LayerManagerLogging
LayerManagerLogging.className = 'LayerManagerLogging'
LayerManagerLogging.javaClassName = 'org.allbinary.layer.LayerManagerLogging'
setmetatable(LayerManagerLogging, {__index: LayerManagerLoggingBase})
LayerManagerLogging._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.stringBuilder = StringMaker.new()
  self.APPEND = 'append'
  self.APPEND_ = ' append: '
  self._AT_ = ' at: '
  self.ATTEMPT_REMOVE_ = ' Remove Attempt: '
  self.REMOVE_ = ' Remove: '
  self.REMOVE = 'remove'
  self.DID_NOT_REMOVE = ' Did not remove: '
  self.CLEAR = ' Clear List'
  return
LayerManagerLogging._jinit = (self) ->
  java_super_init(LayerManagerLoggingBase, self)
  LayerManagerLogging._init_fields(self)
  return self
LayerManagerLogging.new = ->
  return LayerManagerLogging._jinit(setmetatable({}, LayerManagerLogging))
LayerManagerLogging.getInstance = ->
  return LayerManagerLogging.instance_f
LayerManagerLogging.append = (layerInterface) =>
  self.stringBuilder\delete(0, self.stringBuilder\length())
  self.logUtil\putF(tostring(self.stringBuilder\appendint(java_int(TsUtil.getInstance()\hashCode(self)))\append(self.APPEND_)\append(layerInterface\getName())), self, self.APPEND)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayer'))
  java_overload(LayerManagerLogging, 'append', 1, jm_fn_3)
LayerManagerLogging.appendAt = (layerInterface, index) =>
  self.stringBuilder\delete(0, self.stringBuilder\length())
  self.logUtil\putF(tostring(self.stringBuilder\appendint(java_int(TsUtil.getInstance()\hashCode(self)))\append(self.APPEND_)\append(layerInterface\getName())\append(self._AT_)\appendint(index)), self, self.APPEND)
  return
do
  jm_fn_4 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayer')) and type(java_a2) == 'number'
  java_overload(LayerManagerLogging, 'appendAt', 2, jm_fn_4)
LayerManagerLogging.remove = (layerInterface) =>
  if rawequal(layerInterface, nil)
    self.stringBuilder\delete(0, self.stringBuilder\length())
    self.logUtil\putF(tostring(self.stringBuilder\appendint(java_int(TsUtil.getInstance()\hashCode(self)))\append(self.ATTEMPT_REMOVE_)\append(StringUtil.getInstance()\toString(layerInterface))), self, self.REMOVE)
  else
    self.stringBuilder\delete(0, self.stringBuilder\length())
    self.logUtil\putF(tostring(self.stringBuilder\appendint(java_int(TsUtil.getInstance()\hashCode(self)))\append(self.ATTEMPT_REMOVE_)\append(layerInterface\getName())), self, self.REMOVE)
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayer'))
  java_overload(LayerManagerLogging, 'remove', 1, jm_fn_5)
LayerManagerLogging.removeResult = (layerManager, layerInterface, result) =>
  if rawequal(layerInterface, nil)
    self.stringBuilder\delete(0, self.stringBuilder\length())
    self.logUtil\putF(tostring(self.stringBuilder\appendint(java_int(TsUtil.getInstance()\hashCode(self)))\append(self.REMOVE_)\append(StringUtil.getInstance()\toString(layerInterface))), self, self.REMOVE)
  elseif result
    if LayerManagerLogging.removeFailed
      self.stringBuilder\delete(0, self.stringBuilder\length())
      self.logUtil\putF(tostring(self.stringBuilder\appendint(java_int(TsUtil.getInstance()\hashCode(self)))\append(self.REMOVE_)\append(layerInterface\getName())), self, self.REMOVE)
  else
    self.stringBuilder\delete(0, self.stringBuilder\length())
    self.logUtil\putF(tostring(self.stringBuilder\appendint(java_int(TsUtil.getInstance()\hashCode(self)))\append(self.DID_NOT_REMOVE)\append(layerInterface\getName())), self, self.REMOVE)
    LayerManagerLogging.removeFailed = true
  return
do
  jm_fn_6 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'LayerManager')) and (java_a2 == nil or java_is(java_a2, 'AllBinaryLayer')) and type(java_a3) == 'boolean'
  java_overload(LayerManagerLogging, 'removeResult', 3, jm_fn_6)
LayerManagerLogging.log = (layerManager) =>
  self.stringBuilder\delete(0, self.stringBuilder\length())
  size = layerManager\getSize()
  commonSeps = CommonSeps.getInstance()
  self.stringBuilder\append(string.format('%x', TsUtil.getInstance()\hashCode(layerManager)))\append(commonSeps.COLON_SEP)
  self.stringBuilder\appendint(size)\append(commonSeps.COLON_SEP)
  allBinaryLayer = nil
  for index = 0, size - 1
    allBinaryLayer = (layerManager\getLayerAt(index))
    self.stringBuilder\append(allBinaryLayer\getName())\append(commonSeps.COMMA)
  self.logUtil\putF(tostring(self.stringBuilder), self, self.REMOVE)
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'LayerManager'))
  java_overload(LayerManagerLogging, 'log', 1, jm_fn_7)
LayerManagerLogging.clear = =>
  self.stringBuilder\delete(0, self.stringBuilder\length())
  self.logUtil\putF(tostring(self.stringBuilder\appendint(java_int(TsUtil.getInstance()\hashCode(self)))\append(self.CLEAR)), self, self.CLEAR)
  return
java_overload(LayerManagerLogging, 'clear', 0)
LayerManagerLogging.instance_f = LayerManagerLogging.new()
LayerManagerLogging.removeFailed = false
return LayerManagerLogging

