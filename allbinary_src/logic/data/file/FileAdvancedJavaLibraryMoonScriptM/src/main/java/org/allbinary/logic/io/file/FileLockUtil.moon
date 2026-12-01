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
-- package org.allbinary.logic.io.file
FileLockUtil = {}
package.loaded['org.allbinary.logic.io.file.FileLockUtil'] = FileLockUtil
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
FileChannel = java_lazy('java.nio.channels.FileChannel')
FileLock = java_lazy('java.nio.channels.FileLock')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbFileOutputStream = java_lazy('org.allbinary.logic.io.AbFileOutputStream')
StreamUtil = java_lazy('org.allbinary.logic.io.StreamUtil')
AbFile = java_lazy('org.allbinary.logic.io.file.AbFile')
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
FileLockUtil.__index = FileLockUtil
FileLockUtil.className = 'FileLockUtil'
FileLockUtil.javaClassName = 'org.allbinary.logic.io.file.FileLockUtil'
FileLockUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
FileLockUtil.getInstance = ->
  return FileLockUtil.instance_f
FileLockUtil._jinit = (self) ->
  FileLockUtil._init_fields(self)
  return self
FileLockUtil.new = (...) ->
  self = setmetatable({}, FileLockUtil)
  FileLockUtil._jinit(self, ...)
  return self
FileLockUtil.getAll = (vector, isReturnOnFailure) =>
  fileLockVector = BasicArrayListD.new()
  size = vector\size()
  for index = 0, size - 1
    file = vector\get(index)
    fileLock = self\getLock(file)
    if not rawequal(fileLock, nil)
      self.logUtil\putF(require('allbinary_java').to_string('File Lock Obtained: ') .. require('allbinary_java').to_string(file\getAbsolutePath()), self, 'getAll')
      fileLockVector\add(fileLock)
    elseif isReturnOnFailure
      self.logUtil\putF(require('allbinary_java').to_string('Total Locks Obtained: ') .. require('allbinary_java').to_string(fileLockVector\size()), self, 'getAll')
      return fileLockVector
  self.logUtil\putF(require('allbinary_java').to_string('Total Locks Obtained: ') .. require('allbinary_java').to_string(fileLockVector\size()), self, 'getAll')
  return fileLockVector
FileLockUtil.getAllPossible = (vector) =>
  return self\getAll(vector, false)
FileLockUtil.getAllOrNone = (vector) =>
  fileLockVector = self\getAll(vector, true)
  if not rawequal(vector\size(), fileLockVector\size())
    return BasicArrayListD.new()
  else
    return fileLockVector
  return
FileLockUtil.getLock_j1_1 = (file) =>
  jm_fn_3 = ->
    do
      return '__jreturn', self\getLock(AbFileOutputStream.createFromAbFileAppend(file, true))
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put('Exception returns null', self, 'getLock', e)
    return nil
  do
    nil
  if try_ok and try_error == '__jreturn'
    return try_value
  return
FileLockUtil.getLock_j1_2 = (fileOutputStream) =>
  jm_fn_4 = ->
    fileLock = self\getLock(fileOutputStream\getChannel())
    do
      return '__jreturn', fileLock
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put('Exception returns null', self, 'getLock', e)
    return nil
  do
    self.logUtil\putF('Finally - Closing FileOutputStream', self, 'getLock')
    StreamUtil.getInstance()\close(fileOutputStream)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
FileLockUtil.getLock_j1_3 = (fileChannel) =>
  jm_fn_5 = ->
    fileLock = fileChannel\tryLock()
    do
      return '__jreturn', fileLock
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put('Exception returns null', self, 'getLock', e)
    return nil
  do
    self.logUtil\putF('Finally - Closing FileChannel', self, 'getLock')
    fileChannel\close()
  if try_ok and try_error == '__jreturn'
    return try_value
  return
FileLockUtil.getLock = (...) =>
  count = select('#', ...)
  if count == 1
    return self\getLock_j1(...)
  error('No method getLock takes ' .. count .. ' arguments')
  return
FileLockUtil.getLock__jdispatcher = FileLockUtil.getLock
FileLockUtil.getLock_j1 = (...) =>
  java_a1 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'AbFile'))
    return FileLockUtil.getLock_j1_1(self, ...)
  if true and (java_a1 == nil or java_is(java_a1, 'AbFileOutputStream'))
    return FileLockUtil.getLock_j1_2(self, ...)
  return FileLockUtil.getLock_j1_3(self, ...)
FileLockUtil.instance_f = FileLockUtil.new()
return FileLockUtil

