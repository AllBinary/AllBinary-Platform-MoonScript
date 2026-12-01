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
-- package org.allbinary.business.installer
InitDb = {}
package.loaded['org.allbinary.business.installer.InitDb'] = InitDb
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
Method = java_lazy('java.lang.reflect.Method')
DbConnectionInfo = java_lazy('org.allbinary.business.init.db.DbConnectionInfo')
LicensingException = java_lazy('org.allbinary.logic.system.security.licensing.LicensingException')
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
InitDb.__index = InitDb
InitDb.className = 'InitDb'
InitDb.javaClassName = 'org.allbinary.business.installer.InitDb'
InitDb._init_fields = =>
  if self.anyType == nil
    self.anyType = nil
  self.METHOD_CALL_GET_HOST_NAME = 'getHostName'
  self.METHOD_CALL_ADD_USERS = 'addUsers'
  self.METHOD_CALL_ADD_DATABASES = 'addDatabases'
  self.METHOD_CALL_ADD_TABLES = 'addTables'
  self.METHOD_CALL_TEMP_MAIN_PATH = 'useTemporaryMainPath'
  self.METHOD_CALL_MAIN_PATH = 'useNormalMainPath'
  return
InitDb._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 0
    return InitDb._new0(self, ...)
  elseif count == 1
    return InitDb._new1(self, ...)
  error('No constructor of InitDb takes ' .. count .. ' arguments')
  return
InitDb.new = (...) ->
  self = setmetatable({}, InitDb)
  InitDb._jinit(self, ...)
  return self
InitDb._new0 = (self) ->
  InitDb._init_fields(self)
  return self
InitDb._new1 = (self, dbConnectionInfo) ->
  InitDb._init_fields(self)
  return self
InitDb.setHelper = (anyType) =>
  self.anyType = anyType
  return
InitDb.getHelper = =>
  return self.anyType
InitDb.getHostName = =>
  jm_fn_3 = ->
    dynamicClass = getmetatable(self.anyType)
    method = dynamicClass\getMethod(self.METHOD_CALL_GET_HOST_NAME, nil)
    result = method\invoke(self.anyType, nil)
    do
      return '__jreturn', result
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    return nil
  if try_ok and try_error == '__jreturn'
    return try_value
  return
InitDb.addUsers = =>
  jm_fn_4 = ->
    dynamicClass = getmetatable(self.anyType)
    method = dynamicClass\getMethod(self.METHOD_CALL_ADD_USERS, nil)
    result = method\invoke(self.anyType, nil)
    do
      return '__jreturn', result
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    return false
  if try_ok and try_error == '__jreturn'
    return try_value
  return
InitDb.addDatabases = =>
  jm_fn_5 = ->
    dynamicClass = getmetatable(self.anyType)
    method = dynamicClass\getMethod(self.METHOD_CALL_ADD_DATABASES, nil)
    result = method\invoke(self.anyType, nil)
    do
      return '__jreturn', result
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    return false
  if try_ok and try_error == '__jreturn'
    return try_value
  return
InitDb.addTables = =>
  jm_fn_6 = ->
    dynamicClass = getmetatable(self.anyType)
    method = dynamicClass\getMethod(self.METHOD_CALL_ADD_TABLES, nil)
    result = method\invoke(self.anyType, nil)
    do
      return '__jreturn', result
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    return false
  if try_ok and try_error == '__jreturn'
    return try_value
  return
InitDb.useTemporaryMainPath = =>
  jm_fn_7 = ->
    dynamicClass = getmetatable(self.anyType)
    method = dynamicClass\getMethod(self.METHOD_CALL_TEMP_MAIN_PATH, nil)
    result = method\invoke(self.anyType, nil)
    do
      return '__jreturn', result
    return
  try_ok, try_error, try_value = pcall(jm_fn_7)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    return false
  if try_ok and try_error == '__jreturn'
    return try_value
  return
InitDb.useNormalMainPath = =>
  jm_fn_8 = ->
    dynamicClass = getmetatable(self.anyType)
    method = dynamicClass\getMethod(self.METHOD_CALL_MAIN_PATH, nil)
    result = method\invoke(self.anyType, nil)
    do
      return '__jreturn', result
    return
  try_ok, try_error, try_value = pcall(jm_fn_8)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    return false
  if try_ok and try_error == '__jreturn'
    return try_value
  return
return InitDb

