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
HighScores = {}
package.loaded['org.allbinary.game.score.HighScores'] = HighScores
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
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
HighScoresInterface = require('org.allbinary.game.score.HighScoresInterface')
HighScore = java_lazy('org.allbinary.game.score.HighScore')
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
HighScores.__index = HighScores
HighScores.className = 'HighScores'
HighScores.javaClassName = 'org.allbinary.game.score.HighScores'
HighScores.java_implements = ' HighScoresInterface '
HighScores.java_interfaces = ->
  return {HighScoresInterface}
HighScores._init_fields = =>
  self.orderedHighScoresList = BasicArrayListD.new()
  if self.name_f == nil
    self.name_f = nil
  if self.heading == nil
    self.heading = nil
  self.columnOneHeading = 'Name'
  if self.columnTwoHeading == nil
    self.columnTwoHeading = nil
  return
HighScores._jinit = (self, name, heading, columnTwoHeading) ->
  HighScores._init_fields(self)
  self.name_f = name
  self.heading = heading
  self.columnTwoHeading = columnTwoHeading
  return self
HighScores.new = (...) ->
  self = setmetatable({}, HighScores)
  HighScores._jinit(self, ...)
  return self
HighScores.setList = (orderedHighScoresList) =>
  self.orderedHighScoresList = orderedHighScoresList
  return
HighScores.getList = =>
  return self.orderedHighScoresList
HighScores.getName = =>
  return self.name_f
HighScores.getTotal = =>
  return self\getList()\size()
HighScores.addHighScore = (newHighScore) =>
  self.orderedHighScoresList\add(newHighScore)
  return
HighScores.getHeading = =>
  return self.heading
HighScores.getColumnOneHeading = =>
  return self.columnOneHeading
HighScores.getColumnTwoHeading = =>
  return self.columnTwoHeading
HighScores.isBestScore = (newHighScore) =>
  return false
HighScores.toString = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append('HighScores: ')
  stringBuffer\append(self.heading)
  stringBuffer\append(CommonSeps.getInstance().SPACE)
  stringBuffer\append(CommonLabels.getInstance().TOTAL_LABEL)
  stringBuffer\appendint(self.orderedHighScoresList\size())
  return tostring(stringBuffer)
HighScores.__tostring = (self) ->
  return self\toString()
return HighScores

