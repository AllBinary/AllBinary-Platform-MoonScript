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
-- package org.allbinary.game.input
TestInputExample = {}
package.loaded['org.allbinary.game.input.TestInputExample'] = TestInputExample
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
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
TestInputInterface = require('org.allbinary.game.input.TestInputInterface')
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
TestInputExample.__index = TestInputExample
TestInputExample.className = 'TestInputExample'
TestInputExample.javaClassName = 'org.allbinary.game.input.TestInputExample'
TestInputExample.java_implements = ' TestInputInterface '
TestInputExample.java_interfaces = ->
  return {TestInputInterface}
TestInputExample._init_fields = =>
  if self.testValue == nil
    self.testValue = 0
  return
TestInputExample._jinit = (self) ->
  TestInputExample._init_fields(self)
  return self
TestInputExample.new = ->
  return TestInputExample._jinit(setmetatable({}, TestInputExample))
TestInputExample.up = =>
  return
TestInputExample.down = =>
  return
TestInputExample.left = =>
  self.testValue = self.testValue + 1
  return
TestInputExample.right = =>
  self.testValue = self.testValue - 1
  return
TestInputExample.strafeLeft = =>
  return
TestInputExample.strafeRight = =>
  return
TestInputExample.paint = (graphics) =>
  return
TestInputExample.paintThreed = (graphics) =>
  return
return TestInputExample

