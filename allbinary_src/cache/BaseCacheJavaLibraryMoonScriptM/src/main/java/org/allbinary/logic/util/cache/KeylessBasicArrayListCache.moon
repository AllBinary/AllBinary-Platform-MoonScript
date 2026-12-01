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
-- package org.allbinary.logic.util.cache
KeylessBasicArrayListCache = {}
package.loaded['org.allbinary.logic.util.cache.KeylessBasicArrayListCache'] = KeylessBasicArrayListCache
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
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListUtil = java_lazy('org.allbinary.util.BasicArrayListUtil')
IndexedBasicArrayListCache = require('org.allbinary.logic.util.cache.IndexedBasicArrayListCache')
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
KeylessBasicArrayListCache.__index = KeylessBasicArrayListCache
KeylessBasicArrayListCache.className = 'KeylessBasicArrayListCache'
KeylessBasicArrayListCache.javaClassName = 'org.allbinary.logic.util.cache.KeylessBasicArrayListCache'
setmetatable(KeylessBasicArrayListCache, {__index: IndexedBasicArrayListCache})
KeylessBasicArrayListCache._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.basicArrayListUtil = BasicArrayListUtil.getInstance()
  return
KeylessBasicArrayListCache._jinit = (self) ->
  java_super_init(IndexedBasicArrayListCache, self)
  KeylessBasicArrayListCache._init_fields(self)
  return self
KeylessBasicArrayListCache.new = (...) ->
  self = setmetatable({}, KeylessBasicArrayListCache)
  KeylessBasicArrayListCache._jinit(self, ...)
  return self
KeylessBasicArrayListCache.get = =>
  jm_fn_3 = ->
    if self.index >= self.list\size()
      self\addDefault()
    jm_fn_4 = ->
      value = self.index
      self.index = value + 1
      return value
    list = self\getAt((jm_fn_4)())
    do
      return '__jreturn', list
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.GET, e)
    return self.basicArrayListUtil\getImmutableInstance()
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(KeylessBasicArrayListCache, 'get', 0)
KeylessBasicArrayListCache.clear = =>
  java_super(IndexedBasicArrayListCache, 'clear', 0)(self)
  basicArrayList = nil
  for index = self.list\size() - 1, 0, -1
    basicArrayList = (self.list.objectArray[index + 1])
    basicArrayList\clear()
  return
java_overload(KeylessBasicArrayListCache, 'clear', 0)
KeylessBasicArrayListCache.log = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append('S: ')
  stringBuffer\appendint(self.list\size())
  S_LABEL = ' s: '
  basicArrayList = nil
  for index = self.list\size() - 1, 0, -1
    stringBuffer\append(S_LABEL)
    basicArrayList = (self.list.objectArray[index + 1])
    stringBuffer\appendint(basicArrayList\size())
  return tostring(stringBuffer)
java_overload(KeylessBasicArrayListCache, 'log', 0)
return KeylessBasicArrayListCache

