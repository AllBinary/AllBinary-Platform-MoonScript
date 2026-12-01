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
-- package org.allbinary.logic.io
AbFileOutputStream = {}
package.loaded['org.allbinary.logic.io.AbFileOutputStream'] = AbFileOutputStream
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
FileNotFoundException = java_lazy('java.io.FileNotFoundException')
FileOutputStream = java_lazy('java.io.FileOutputStream')
IOException = java_lazy('java.io.IOException')
OutputStream = java_lazy('java.io.OutputStream')
FileChannel = java_lazy('java.nio.channels.FileChannel')
AbFile = java_lazy('org.allbinary.logic.io.file.AbFile')
AbFileNativeUtil = java_lazy('org.allbinary.logic.io.file.AbFileNativeUtil')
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
AbFileOutputStream.__index = AbFileOutputStream
AbFileOutputStream.className = 'AbFileOutputStream'
AbFileOutputStream.javaClassName = 'org.allbinary.logic.io.AbFileOutputStream'
setmetatable(AbFileOutputStream, {__index: OutputStream})
AbFileOutputStream._init_fields = =>
  if self.fileOutputStream == nil
    self.fileOutputStream = nil
  return
AbFileOutputStream.createFromAbFile = (file) ->
  return AbFileOutputStream.new(FileOutputStream.new(AbFileNativeUtil.get(file)))
AbFileOutputStream.createFromAbFileAppend = (file, append) ->
  return AbFileOutputStream.new(FileOutputStream.new(file\getPath()))
AbFileOutputStream.createFromFilePath = (name) ->
  return AbFileOutputStream.new(FileOutputStream.new(name))
AbFileOutputStream.createFromFilePathAppend = (name, append) ->
  return AbFileOutputStream.new(FileOutputStream.new(name))
AbFileOutputStream._jinit = (self, fileOutputStream) ->
  java_super_init(OutputStream, self)
  AbFileOutputStream._init_fields(self)
  self.fileOutputStream = fileOutputStream
  return self
AbFileOutputStream.new = (...) ->
  self = setmetatable({}, AbFileOutputStream)
  AbFileOutputStream._jinit(self, ...)
  return self
AbFileOutputStream.close = =>
  self.fileOutputStream\close()
  return
java_overload(AbFileOutputStream, 'close', 0)
AbFileOutputStream.getChannel = =>
  return self.fileOutputStream\getChannel()
java_overload(AbFileOutputStream, 'getChannel', 0)
AbFileOutputStream.write_j1_1 = (buffer) =>
  self.fileOutputStream\write(buffer)
  return
AbFileOutputStream.write_j3 = (buffer, offset, count) =>
  self.fileOutputStream\write(buffer, offset, count)
  return
AbFileOutputStream.write_j1_2 = (b) =>
  self.fileOutputStream\write(b)
  return
AbFileOutputStream.write = (...) =>
  count = select('#', ...)
  if count == 1
    return self\write_j1(...)
  if count == 3
    return self\write_j3(...)
  parent = getmetatable(AbFileOutputStream).__index
  if parent.write
    return parent.write(self, ...)
  error('No method write takes ' .. count .. ' arguments')
  return
AbFileOutputStream.write__jdispatcher = AbFileOutputStream.write
AbFileOutputStream.write_j1 = (...) =>
  java_a1 = ...
  if true and (java_a1 == nil or (type(java_a1) == 'table' and getmetatable(java_a1) == nil and (java_a1.jt == nil or java_a1.jt == 'B') and (java_a1[1] == nil or math.type(java_a1[1]) == 'integer')))
    return AbFileOutputStream.write_j1_1(self, ...)
  return AbFileOutputStream.write_j1_2(self, ...)
return AbFileOutputStream

