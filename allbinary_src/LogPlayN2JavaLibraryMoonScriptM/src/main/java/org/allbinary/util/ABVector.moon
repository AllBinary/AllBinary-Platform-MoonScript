-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2026 AllBinary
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
-- package org.allbinary.util
ABVector = {}
package.loaded['org.allbinary.util.ABVector'] = ABVector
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
Vector = require('java.util.Vector')
JsType = java_lazy('jsinterop.annotations.JsType')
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
ABVector.__index = ABVector
ABVector.className = 'ABVector'
ABVector.javaClassName = 'org.allbinary.util.ABVector'
setmetatable(ABVector, {__index: Vector})
ABVector._jinit = (self) ->
  java_super_init(Vector, self)
  return self
ABVector.new = ->
  return ABVector._jinit(setmetatable({}, ABVector))
ABVector.ensureCapacity = (minCapacity) =>
  java_super(Vector, 'ensureCapacity', 1)(self, minCapacity)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(ABVector, 'ensureCapacity', 1, jm_fn_3)
ABVector.capacity = =>
  return java_super(Vector, 'capacity', 0)(self)
java_overload(ABVector, 'capacity', 0)
ABVector.size = =>
  return java_super(Vector, 'size', 0)(self)
java_overload(ABVector, 'size', 0)
ABVector.isEmpty = =>
  return java_super(Vector, 'isEmpty', 0)(self)
java_overload(ABVector, 'isEmpty', 0)
ABVector.contains = (obj) =>
  return java_super(Vector, 'contains', 1)(self, obj)
java_overload(ABVector, 'contains', 1)
ABVector.indexOf = (obj) =>
  return java_super(Vector, 'indexOf', 1)(self, obj)
java_overload(ABVector, 'indexOf', 1)
ABVector.lastIndexOf = (obj) =>
  return java_super(Vector, 'lastIndexOf', 1)(self, obj)
java_overload(ABVector, 'lastIndexOf', 1)
ABVector.elementAt = (index) =>
  return java_super(Vector, 'elementAt', 1)(self, index)
do
  jm_fn_4 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(ABVector, 'elementAt', 1, jm_fn_4)
ABVector.firstElement = =>
  return java_super(Vector, 'firstElement', 0)(self)
java_overload(ABVector, 'firstElement', 0)
ABVector.lastElement = =>
  return java_super(Vector, 'lastElement', 0)(self)
java_overload(ABVector, 'lastElement', 0)
ABVector.setElementAt = (obj, index) =>
  java_super(Vector, 'setElementAt', 2)(self, obj, index)
  return
do
  jm_fn_5 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'E')) and type(java_a2) == 'number'
  java_overload(ABVector, 'setElementAt', 2, jm_fn_5)
ABVector.removeElementAt = (index) =>
  java_super(Vector, 'removeElementAt', 1)(self, index)
  return
do
  jm_fn_6 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(ABVector, 'removeElementAt', 1, jm_fn_6)
ABVector.addElement = (obj) =>
  java_super(Vector, 'addElement', 1)(self, obj)
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'E'))
  java_overload(ABVector, 'addElement', 1, jm_fn_7)
ABVector.insertElementAt = (obj, index) =>
  java_super(Vector, 'insertElementAt', 2)(self, obj, index)
  return
do
  jm_fn_8 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'E')) and type(java_a2) == 'number'
  java_overload(ABVector, 'insertElementAt', 2, jm_fn_8)
ABVector.removeElement = (obj) =>
  return java_super(Vector, 'removeElement', 1)(self, obj)
java_overload(ABVector, 'removeElement', 1)
ABVector.removeAllElements = =>
  java_super(Vector, 'removeAllElements', 0)(self)
  return
java_overload(ABVector, 'removeAllElements', 0)
ABVector.clone = =>
  return java_super(Vector, 'clone', 0)(self)
java_overload(ABVector, 'clone', 0)
ABVector.toArray = =>
  return java_super(Vector, 'toArray', 0)(self)
java_overload(ABVector, 'toArray', 0)
ABVector.set = (index, element) =>
  return java_super(Vector, 'set', 2)(self, index, element)
do
  jm_fn_9 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and (java_a2 == nil or java_is(java_a2, 'E'))
  java_overload(ABVector, 'set', 2, jm_fn_9)
ABVector.add_j1 = (element) =>
  return java_super(Vector, 'add', 1)(self, element)
ABVector.remove_j1_1 = (obj) =>
  return java_super(Vector, 'remove', 1)(self, obj)
ABVector.add_j2 = (index, element) =>
  java_super(Vector, 'add', 2)(self, index, element)
  return
ABVector.add = (...) =>
  count = select('#', ...)
  if count == 1
    return self\add_j1(...)
  if count == 2
    return self\add_j2(...)
  parent = getmetatable(ABVector).__index
  if parent.add
    return parent.add(self, ...)
  error('No method add takes ' .. count .. ' arguments')
  return
ABVector.add__jdispatcher = ABVector.add
ABVector.remove_j1_2 = (index) =>
  return java_super(Vector, 'remove', 1)(self, index)
ABVector.remove = (...) =>
  count = select('#', ...)
  if count == 1
    return self\remove_j1(...)
  parent = getmetatable(ABVector).__index
  if parent.remove
    return parent.remove(self, ...)
  error('No method remove takes ' .. count .. ' arguments')
  return
ABVector.remove__jdispatcher = ABVector.remove
ABVector.remove_j1 = (...) =>
  java_a1 = ...
  if true and math.type(java_a1) == 'integer'
    return ABVector.remove_j1_2(self, ...)
  return ABVector.remove_j1_1(self, ...)
ABVector.clear = =>
  java_super(Vector, 'clear', 0)(self)
  return
java_overload(ABVector, 'clear', 0)
ABVector.equals = (obj) =>
  return java_super(Vector, 'equals', 1)(self, obj)
java_overload(ABVector, 'equals', 1)
ABVector.__eq = (self, other) ->
  return self\equals(other)
ABVector.hashCode = =>
  return java_super(Vector, 'hashCode', 0)(self)
java_overload(ABVector, 'hashCode', 0)
ABVector.toString = =>
  return tostring(Vector)
java_overload(ABVector, 'toString', 0)
ABVector.__tostring = (self) ->
  return self\toString()
ABVector.removeRange = (fromIndex, toIndex) =>
  java_super(Vector, 'removeRange', 2)(self, fromIndex, toIndex)
  return
do
  jm_fn_10 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(ABVector, 'removeRange', 2, jm_fn_10)
return ABVector

