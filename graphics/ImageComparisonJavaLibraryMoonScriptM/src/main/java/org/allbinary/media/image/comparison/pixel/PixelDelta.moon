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
-- package org.allbinary.media.image.comparison.pixel
PixelDelta = {}
package.loaded['org.allbinary.media.image.comparison.pixel.PixelDelta'] = PixelDelta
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
GPoint = java_lazy('org.allbinary.graphics.GPoint')
TsUtil = java_lazy('org.allbinary.TsUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CacheableInterface = java_lazy('org.allbinary.logic.util.cache.CacheableInterface')
ColorDelta = java_lazy('org.allbinary.media.image.comparison.color.ColorDelta')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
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
PixelDelta.__index = PixelDelta
PixelDelta.className = 'PixelDelta'
PixelDelta.javaClassName = 'org.allbinary.media.image.comparison.pixel.PixelDelta'
PixelDelta.java_implements = ' CacheableInterface '
PixelDelta.java_interfaces = ->
  return {CacheableInterface}
PixelDelta._init_fields = =>
  if self.point == nil
    self.point = nil
  if self.colorDelta == nil
    self.colorDelta = nil
  if self.key == nil
    self.key = nil
  return
PixelDelta._jinit = (self, point, colorDelta) ->
  PixelDelta._init_fields(self)
  self\setPoint(point)
  self\setColorDelta(colorDelta)
  self.key = PixelDelta.getKey(self\getPoint(), self\getColorDelta())
  return self
PixelDelta.new = (...) ->
  self = setmetatable({}, PixelDelta)
  PixelDelta._jinit(self, ...)
  return self
PixelDelta.getKey = =>
  return self.key
PixelDelta.getKey = (point, colorDelta) ->
  return tostring(StringMaker.new()\appendint(java_int(TsUtil.getInstance()\hashCode(point)))\append(CommonSeps.getInstance().UNDERSCORE)\append(tostring(colorDelta\getKey())))
PixelDelta.getPoint = =>
  return self.point
PixelDelta.setPoint = (point) =>
  self.point = point
  return
PixelDelta.getColorDelta = =>
  return self.colorDelta
PixelDelta.setColorDelta = (colorDelta) =>
  self.colorDelta = colorDelta
  return
PixelDelta.toString = =>
  return tostring(StringMaker.new()\append('PixelDelta: Point: ')\append(tostring(self.point))\append(CommonSeps.getInstance().SPACE)\append(tostring(self.colorDelta)))
PixelDelta.__tostring = (self) ->
  return self\toString()
return PixelDelta

