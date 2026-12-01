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
-- package org.allbinary.logic.io.file.directory
TrackedStrings = {}
package.loaded['org.allbinary.logic.io.file.directory.TrackedStrings'] = TrackedStrings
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
TrackedStrings.__index = TrackedStrings
TrackedStrings.className = 'TrackedStrings'
TrackedStrings.javaClassName = 'org.allbinary.logic.io.file.directory.TrackedStrings'
TrackedStrings._init_fields = =>
  self.TARGET_PATH_WINDOWS = '\\target\\'
  self.TARGET_PATH_UNIX = '/target/'
  self.HTML_TEMP = 'HTMLTemp'
  self.APPLICATION = 'Application'
  self.APP = '\\app'
  self.GIT_COMMAND = 'git'
  self.CHANGE_DIRECTORY_OPTION = '-C'
  self.LIST_FILES_COMMAND = 'ls-files'
  self.ERROR_UNMATCH_OPTION = '--error-unmatch'
  self.PATHSPEC_SEPARATOR = '--'
  self.SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE = '-z'
  return
TrackedStrings._jinit = (self) ->
  TrackedStrings._init_fields(self)
  return self
TrackedStrings.new = ->
  return TrackedStrings._jinit(setmetatable({}, TrackedStrings))
TrackedStrings.getInstance = ->
  return TrackedStrings.instance_f
TrackedStrings.instance_f = TrackedStrings.new()
return TrackedStrings

