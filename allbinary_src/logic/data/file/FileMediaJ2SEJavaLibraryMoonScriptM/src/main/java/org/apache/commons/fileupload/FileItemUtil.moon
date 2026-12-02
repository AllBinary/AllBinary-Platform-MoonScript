-- Generated Code Do Not Modify
-- package org.apache.commons.fileupload
FileItemUtil = {}
package.loaded['org.apache.commons.fileupload.FileItemUtil'] = FileItemUtil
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
ByteArrayOutputStream = java_lazy('java.io.ByteArrayOutputStream')
InputStream = java_lazy('java.io.InputStream')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StreamUtil = java_lazy('org.allbinary.logic.io.StreamUtil')
AbFile = java_lazy('org.allbinary.logic.io.file.AbFile')
AbFileNativeUtil = java_lazy('org.allbinary.logic.io.file.AbFileNativeUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
FileItem = java_lazy('org.apache.commons.fileupload.FileItem')
FileItemStream = java_lazy('org.apache.commons.fileupload.FileItemStream')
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
FileItemUtil.__index = FileItemUtil
FileItemUtil.className = 'FileItemUtil'
FileItemUtil.javaClassName = 'org.apache.commons.fileupload.FileItemUtil'
FileItemUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.DEFAULT_CHARSET = 'ISO-8859-1'
  return
FileItemUtil._jinit = (self) ->
  FileItemUtil._init_fields(self)
  return self
FileItemUtil.new = ->
  return FileItemUtil._jinit(setmetatable({}, FileItemUtil))
FileItemUtil.getInstance = ->
  return FileItemUtil.instance_f
FileItemUtil.getString_j1_1 = (byteArray) =>
  jm_fn_3 = (value) ->
    parts = {}
    for index = 1, value.n or (#value)
      parts[index] = string.char(value[index] & 0xFF)
    return table.concat(parts)
  return (jm_fn_3)(byteArray, self.DEFAULT_CHARSET)
FileItemUtil.getString_j1_2 = (fileItem) =>
  return String.new(self\getBytes(fileItem), self.DEFAULT_CHARSET)
FileItemUtil.getString = (...) =>
  count = select('#', ...)
  if count == 1
    return self\getString_j1(...)
  error('No method getString takes ' .. count .. ' arguments')
  return
FileItemUtil.getString__jdispatcher = FileItemUtil.getString
FileItemUtil.getString_j1 = (...) =>
  java_a1 = ...
  if true and (java_a1 == nil or (type(java_a1) == 'table' and getmetatable(java_a1) == nil and (java_a1.jt == nil or java_a1.jt == 'B') and (java_a1[1] == nil or math.type(java_a1[1]) == 'integer')))
    return FileItemUtil.getString_j1_1(self, ...)
  return FileItemUtil.getString_j1_2(self, ...)
FileItemUtil.getBytes = (fileItem) =>
  streamUtil = StreamUtil.getInstance()
  inputStream = nil
  outputStream = nil
  jm_fn_4 = ->
    inputStream = fileItem\openStream()
    outputStream = require('java.io.ByteArrayOutputStream').new()
    if fileItem\isFormField()
      self.logUtil\putF(require('allbinary_java').to_string('FileItemStream FieldName: ') .. require('allbinary_java').to_string(fileItem\getFieldName()), self, 'write()')
    else
      stringBuffer = StringMaker.new()
      stringBuffer\append('Uploaded File FieldName: ')
      stringBuffer\append(fileItem\getFieldName())
      stringBuffer\append(' name = ')
      stringBuffer\append(fileItem\getName())
      self.logUtil\putF(tostring(stringBuffer), self, 'write()')
    outputStream = streamUtil\get(inputStream, outputStream, java_typed_array('B', java_new_array(0, 16384)))
    do
      return '__jreturn', outputStream\toByteArray()
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  do
    streamUtil\close(outputStream)
    streamUtil\close(inputStream)
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
FileItemUtil.write = (fileItem, file) =>
  fileItem\write(AbFileNativeUtil.get(file))
  return
FileItemUtil.instance_f = FileItemUtil.new()
return FileItemUtil

