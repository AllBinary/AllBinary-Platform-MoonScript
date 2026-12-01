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
-- package org.allbinary.game.score
ScoreComparator = {}
package.loaded['org.allbinary.game.score.ScoreComparator'] = ScoreComparator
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
ByteArrayInputStream = java_lazy('java.io.ByteArrayInputStream')
DataInputStream = java_lazy('java.io.DataInputStream')
EOFException = java_lazy('java.io.EOFException')
IOException = java_lazy('java.io.IOException')
RecordComparator = java_lazy('javax.microedition.rms.RecordComparator')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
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
ScoreComparator.__index = ScoreComparator
ScoreComparator.className = 'ScoreComparator'
ScoreComparator.javaClassName = 'org.allbinary.game.score.ScoreComparator'
ScoreComparator.java_implements = ' RecordComparator '
ScoreComparator.java_interfaces = ->
  return {RecordComparator}
ScoreComparator._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.isHighestBest == nil
    self.isHighestBest = false
  return
ScoreComparator._jinit = (self, isHighestBest) ->
  ScoreComparator._init_fields(self)
  self.isHighestBest = isHighestBest
  return self
ScoreComparator.new = (...) ->
  self = setmetatable({}, ScoreComparator)
  ScoreComparator._jinit(self, ...)
  return self
ScoreComparator.getBestScore = =>
  jm_fn_3 = ->
    if self.isHighestBest
      return require('java.lang.Long').MAX_VALUE
    else
      return 0
    return
  return (jm_fn_3)()
ScoreComparator.compare = (recordOne, recordTwo) =>
  byteArrayInputStreamOne = ByteArrayInputStream.new(recordOne)
  inputStreamOne = DataInputStream.new(byteArrayInputStreamOne)
  byteArrayInputStreamTwo = ByteArrayInputStream.new(recordTwo)
  inputStreamTwo = DataInputStream.new(byteArrayInputStreamTwo)
  scoreOne = 0
  scoreTwo = 0
  jm_fn_4 = ->
    inputStreamOne\readUTF()
    inputStreamTwo\readUTF()
    scoreOne = inputStreamOne\readLong()
    scoreTwo = inputStreamTwo\readLong()
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonStrings = CommonStrings.getInstance()
    self.logUtil\put(commonStrings.EXCEPTION, self, 'compare', e)
  if self.isHighestBest
    return self\getHighTooLow(scoreOne, scoreTwo)
  else
    return self\getLowTooHigh(scoreOne, scoreTwo)
  return
ScoreComparator.getHighTooLow = (scoreOne, scoreTwo) =>
  if scoreOne > scoreTwo
    return RecordComparator.PRECEDES
  elseif scoreOne < scoreTwo
    return RecordComparator.FOLLOWS
  else
    return RecordComparator.EQUIVALENT
  return
ScoreComparator.getLowTooHigh = (scoreOne, scoreTwo) =>
  if scoreOne < scoreTwo
    return RecordComparator.PRECEDES
  elseif scoreOne > scoreTwo
    return RecordComparator.FOLLOWS
  else
    return RecordComparator.EQUIVALENT
  return
return ScoreComparator

