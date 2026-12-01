-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2002 AllBinary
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
-- package org.allbinary.logic.io.file.directory
DirectoryFileVisitor = {}
package.loaded['org.allbinary.logic.io.file.directory.DirectoryFileVisitor'] = DirectoryFileVisitor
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
FileFilter = java_lazy('java.io.FileFilter')
VisitorInterface = java_lazy('org.allbinary.logic.util.visitor.VisitorInterface')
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
DirectoryFileVisitor.__index = DirectoryFileVisitor
DirectoryFileVisitor.className = 'DirectoryFileVisitor'
DirectoryFileVisitor.javaClassName = 'org.allbinary.logic.io.file.directory.DirectoryFileVisitor'
DirectoryFileVisitor.java_implements = ' VisitorInterface FileFilter '
DirectoryFileVisitor.java_interfaces = ->
  return {VisitorInterface, FileFilter}
DirectoryFileVisitor._jinit = (self) ->
  return self
DirectoryFileVisitor.new = (...) ->
  self = setmetatable({}, DirectoryFileVisitor)
  DirectoryFileVisitor._jinit(self, ...)
  return self
DirectoryFileVisitor.accept = (arg0) =>
  return (self\visit(arg0))
DirectoryFileVisitor.visit = (anyType) =>
  file = anyType
  index = 1
  aFile = file\getParentFile()
  jm_fn_3 = ->
    aFile = aFile\getParentFile()
    return aFile
  while not rawequal(((jm_fn_3)()), nil)
    index = index + 1
  if file\isDirectory() and index < 5
    return true
  return false
return DirectoryFileVisitor

