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
-- package org.allbinary.logic.io.file
AbFileSystem = {}
package.loaded['org.allbinary.logic.io.file.AbFileSystem'] = AbFileSystem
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
File = java_lazy('java.io.File')
FileInputStream = java_lazy('java.io.FileInputStream')
InputStream = java_lazy('java.io.InputStream')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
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
AbFileSystem.__index = AbFileSystem
AbFileSystem.className = 'AbFileSystem'
AbFileSystem.javaClassName = 'org.allbinary.logic.io.file.AbFileSystem'
AbFileSystem._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  return
AbFileSystem._jinit = (self) ->
  AbFileSystem._init_fields(self)
  return self
AbFileSystem.new = ->
  return AbFileSystem._jinit(setmetatable({}, AbFileSystem))
AbFileSystem.getInstance = ->
  return AbFileSystem.instance_f
AbFileSystem.isDirectoryOrFile = (path) =>
  file = File.new(path)
  return file\isDirectory() or file\isFile()
AbFileSystem.isDirectory = (path) =>
  return File.new(path)\isDirectory()
AbFileSystem.getFilesAsStringArrayForPath = (currentDirPath) =>
  file = File.new(currentDirPath)
  if file\exists()
    return file\list()
  else
    return StringUtil.getInstance()\getArrayInstance()
  return
AbFileSystem.readAsString_j1 = (fileName) =>
  bytes = java_typed_array('B', java_new_array(0, 1000000))
  return self\readAsString(fileName, bytes)
AbFileSystem.readAsString_j2 = (fileName, bytes) =>
  closeable = NullUtil.getInstance().NULL_OBJECT
  jm_fn_3 = ->
    idFile = FileInputStream.new(fileName)
    closeable = idFile
    size = idFile\read(bytes)
    if size > 0
      do
        jm_fn_4 = (value) ->
          parts = {}
          for index = 1, value.n or (#value)
            parts[index] = string.char(value[index] & 0xFF)
          return table.concat(parts)
        return '__jreturn', (jm_fn_4)(bytes, 0, size)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'readAsString', e)
  do
    self\close(closeable)
  if try_ok and try_error == '__jreturn'
    return try_value
  return StringUtil.getInstance().EMPTY_STRING
AbFileSystem.readAsString = (...) =>
  count = select('#', ...)
  if count == 1
    return self\readAsString_j1(...)
  if count == 2
    return self\readAsString_j2(...)
  error('No method readAsString takes ' .. count .. ' arguments')
  return
AbFileSystem.readAsString__jdispatcher = AbFileSystem.readAsString
AbFileSystem.close = (closeable) =>
  jm_fn_5 = ->
    if not rawequal(closeable, nil)
      inputStream = (closeable)
      inputStream\close()
    do
      return '__jreturn', true
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.CLOSE, e)
    return false
  if try_ok and try_error == '__jreturn'
    return try_value
  return
AbFileSystem.main = (args) ->
  isDirectory = AbFileSystem.getInstance()\isDirectory('c:')
  print(require('allbinary_java').to_string('isDirectory: ') .. require('allbinary_java').to_string(isDirectory))
  return
AbFileSystem.instance_f = AbFileSystem.new()
return AbFileSystem

