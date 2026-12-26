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
ABHashMap = {}
package.loaded['org.allbinary.util.ABHashMap'] = ABHashMap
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
HashMap = require('java.util.HashMap')
Map = java_lazy('java.util.Map')
Set = java_lazy('java.util.Set')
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
ABHashMap.__index = ABHashMap
ABHashMap.className = 'ABHashMap'
ABHashMap.javaClassName = 'org.allbinary.util.ABHashMap'
setmetatable(ABHashMap, {__index: HashMap})
ABHashMap._jinit = (self) ->
  java_super_init(HashMap, self)
  return self
ABHashMap.new = ->
  return ABHashMap._jinit(setmetatable({}, ABHashMap))
ABHashMap.size = =>
  return java_super(HashMap, 'size', 0)(self)
java_overload(ABHashMap, 'size', 0, nil, '')
ABHashMap.isEmpty = =>
  return java_super(HashMap, 'isEmpty', 0)(self)
java_overload(ABHashMap, 'isEmpty', 0, nil, '')
ABHashMap.get = (key) =>
  return java_super(HashMap, 'get', 1)(self, key)
java_overload(ABHashMap, 'get', 1, nil, 'ClassOrInterfaceType:Any')
ABHashMap.containsKey = (key) =>
  return java_super(HashMap, 'containsKey', 1)(self, key)
java_overload(ABHashMap, 'containsKey', 1, nil, 'ClassOrInterfaceType:Any')
ABHashMap.put = (key, value) =>
  return java_super(HashMap, 'put', 2)(self, key, value)
do
  jm_fn_3 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'K')) and (java_a2 == nil or java_is(java_a2, 'V'))
  java_overload(ABHashMap, 'put', 2, jm_fn_3, 'ClassOrInterfaceType:K,ClassOrInterfaceType:V')
ABHashMap.putAll = (map) =>
  java_super(HashMap, 'putAll', 1)(self, map)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Map'))
  java_overload(ABHashMap, 'putAll', 1, jm_fn_4, 'ClassOrInterfaceType:Map')
ABHashMap.remove = (key) =>
  return java_super(HashMap, 'remove', 1)(self, key)
java_overload(ABHashMap, 'remove', 1, nil, 'ClassOrInterfaceType:Any')
ABHashMap.clear = =>
  java_super(HashMap, 'clear', 0)(self)
  return
java_overload(ABHashMap, 'clear', 0, nil, '')
ABHashMap.containsValue = (value) =>
  return java_super(HashMap, 'containsValue', 1)(self, value)
java_overload(ABHashMap, 'containsValue', 1, nil, 'ClassOrInterfaceType:Any')
ABHashMap.keySet = =>
  return java_super(HashMap, 'keySet', 0)(self)
java_overload(ABHashMap, 'keySet', 0, nil, '')
ABHashMap.entrySet = =>
  return java_super(HashMap, 'entrySet', 0)(self)
java_overload(ABHashMap, 'entrySet', 0, nil, '')
ABHashMap.getOrDefault = (key, defaultValue) =>
  return java_super(HashMap, 'getOrDefault', 2)(self, key, defaultValue)
do
  jm_fn_5 = (java_a1, java_a2) ->
    return true and (java_a2 == nil or java_is(java_a2, 'V'))
  java_overload(ABHashMap, 'getOrDefault', 2, jm_fn_5, 'ClassOrInterfaceType:Any,ClassOrInterfaceType:V')
ABHashMap.putIfAbsent = (key, value) =>
  return java_super(HashMap, 'putIfAbsent', 2)(self, key, value)
do
  jm_fn_6 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'K')) and (java_a2 == nil or java_is(java_a2, 'V'))
  java_overload(ABHashMap, 'putIfAbsent', 2, jm_fn_6, 'ClassOrInterfaceType:K,ClassOrInterfaceType:V')
ABHashMap.clone = =>
  return java_super(HashMap, 'clone', 0)(self)
java_overload(ABHashMap, 'clone', 0, nil, '')
return ABHashMap

