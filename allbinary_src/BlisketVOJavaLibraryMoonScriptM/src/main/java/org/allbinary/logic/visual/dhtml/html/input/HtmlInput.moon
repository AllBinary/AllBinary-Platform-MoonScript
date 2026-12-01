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
-- package org.allbinary.logic.visual.dhtml.html.input
HtmlInput = {}
package.loaded['org.allbinary.logic.visual.dhtml.html.input.HtmlInput'] = HtmlInput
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
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
HtmlTag = require('org.allbinary.logic.visual.dhtml.html.HtmlTag')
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
HtmlInput.__index = HtmlInput
HtmlInput.className = 'HtmlInput'
HtmlInput.javaClassName = 'org.allbinary.logic.visual.dhtml.html.input.HtmlInput'
setmetatable(HtmlInput, {__index: HtmlTag})
HtmlInput._init_fields = =>
  self.END = '>'
  self.STARTINPUT = '<INPUT '
  self.ENDINPUT = '</INPUT>'
  self.TYPE = 'TYPE=\"'
  self.NAME = 'NAME=\"'
  if self.before == nil
    self.before = nil
  if self.type == nil
    self.type = nil
  if self.name_f == nil
    self.name_f = nil
  if self.after == nil
    self.after = nil
  return
HtmlInput._jinit = (self, before, type, name, after) ->
  java_super_init(HtmlTag, self)
  HtmlInput._init_fields(self)
  self.before = before
  self.type = type
  self.name_f = name
  self.after = after
  return self
HtmlInput.new = (...) ->
  self = setmetatable({}, HtmlInput)
  HtmlInput._jinit(self, ...)
  return self
HtmlInput.toString = =>
  stringUtil = StringUtil.getInstance()
  result = stringUtil.EMPTY_STRING
  attributeKeys = self.otherAttributes\keySet()\toArray()
  attributeSize = (attributeKeys.n or (#attributeKeys))
  result = self.before
  result = result .. tostring(self.STARTINPUT)
  result = result .. tostring(self.TYPE)
  result = result .. tostring(self.type)
  result = result .. tostring('\" ')
  result = result .. tostring(self.NAME)
  result = result .. tostring(self.name_f)
  result = result .. tostring('\" ')
  for i = 0, attributeSize - 1
    key = attributeKeys[i + 1]
    value = self.otherAttributes\get(key)
    if (not rawequal(value, nil)) and (not rawequal(((value < stringUtil.EMPTY_STRING and (-1)) or (value > stringUtil.EMPTY_STRING and 1) or 0), 0))
      result = result .. tostring(key)
      result = result .. tostring('=\"')
      result = result .. tostring(value)
      result = result .. tostring('\" ')
  result = result .. tostring(self.END)
  result = result .. tostring(self.ENDINPUT)
  result = result .. tostring(self.after)
  return result
java_overload(HtmlInput, 'toString', 0)
HtmlInput.__tostring = (self) ->
  return self\toString()
return HtmlInput

