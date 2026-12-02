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
-- package org.allbinary.graphics.j2me.workarea.canvas
CanvasJPanel = {}
package.loaded['org.allbinary.graphics.j2me.workarea.canvas.CanvasJPanel'] = CanvasJPanel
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
Color = java_lazy('java.awt.Color')
Dimension = java_lazy('java.awt.Dimension')
Graphics = java_lazy('java.awt.Graphics')
HashMap = java_lazy('java.util.HashMap')
DefaultMutableTreeNode = java_lazy('javax.swing.tree.DefaultMutableTreeNode')
MutableTreeNode = java_lazy('javax.swing.tree.MutableTreeNode')
VectorExplosionGenerator = java_lazy('org.allbinary.animation.VectorExplosionGenerator')
VectorMirrorGenerator = java_lazy('org.allbinary.animation.VectorMirrorGenerator')
VectorCenterGenerator = java_lazy('org.allbinary.animation.vector.VectorCenterGenerator')
GameInputStrings = java_lazy('org.allbinary.game.input.GameInputStrings')
GPoint = java_lazy('org.allbinary.graphics.GPoint')
PointFactory = java_lazy('org.allbinary.graphics.PointFactory')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
GraphicsException = java_lazy('org.allbinary.graphics.j2me.GraphicsException')
StatusFactory = java_lazy('org.allbinary.graphics.j2me.StatusFactory')
WorkAreaJTreeJPanel = java_lazy('org.allbinary.graphics.j2me.workarea.WorkAreaJTreeJPanel')
GraphicItemFactory = java_lazy('org.allbinary.graphics.j2me.workarea.tools.GraphicItemFactory')
GraphicItemInterface = java_lazy('org.allbinary.graphics.j2me.workarea.tools.GraphicItemInterface')
LinesGraphicItem = java_lazy('org.allbinary.graphics.j2me.workarea.tools.LinesGraphicItem')
MouseStrings = java_lazy('org.allbinary.graphics.j2me.workarea.tools.MouseStrings')
Points = java_lazy('org.allbinary.graphics.j2me.workarea.tools.Points')
ToolFactory = java_lazy('org.allbinary.graphics.j2me.workarea.tools.ToolFactory')
MyGraphicItemEvent = java_lazy('org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEvent')
MyGraphicItemEventListener = java_lazy('org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEventListener')
MyGraphicItemEventService = java_lazy('org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEventService')
RandomRotationFactory = java_lazy('org.allbinary.graphics.pipeline.RandomRotationFactory')
LOGGING = java_lazy('org.allbinary.log.LOGGING')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
GuiLog = java_lazy('org.allbinary.logic.communication.log.GuiLog')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
PositionStrings = java_lazy('org.allbinary.math.PositionStrings')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
Node = java_lazy('org.w3c.dom.Node')
GridLayout = java_lazy('java.awt.GridLayout')
KeyEvent = java_lazy('java.awt.event.KeyEvent')
KeyListener = java_lazy('java.awt.event.KeyListener')
MouseEvent = java_lazy('java.awt.event.MouseEvent')
MouseListener = java_lazy('java.awt.event.MouseListener')
MouseMotionListener = java_lazy('java.awt.event.MouseMotionListener')
JPanel = java_lazy('javax.swing.JPanel')
CanvasDom = java_lazy('org.allbinary.graphics.j2me.workarea.canvas.CanvasDom')
CanvasTreeLabel = java_lazy('org.allbinary.graphics.j2me.workarea.canvas.CanvasTreeLabel')
Grid = java_lazy('org.allbinary.graphics.j2me.workarea.canvas.Grid')
IntegerDimension = java_lazy('org.allbinary.graphics.j2me.workarea.canvas.IntegerDimension')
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
local java_super
java_super = (class_jm, name, count) ->
  mangled = name .. '_j' .. count
  current = class_jm
  while type(current) == 'table'
    method = rawget(current, mangled)
    if method != nil
      return method
    method = rawget(current, name)
    if method != nil and method != rawget(current, name .. '__jdispatcher')
      return method
    parent = getmetatable(current)
    index = parent and parent.__index
    if index == current
      index = nil
    current = index
  return class_jm[name]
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
CanvasJPanel.__index = CanvasJPanel
CanvasJPanel.className = 'CanvasJPanel'
CanvasJPanel.javaClassName = 'org.allbinary.graphics.j2me.workarea.canvas.CanvasJPanel'
setmetatable(CanvasJPanel, {__index: JPanel})
CanvasJPanel.java_implements = ' MouseListener MouseMotionListener KeyListener MyGraphicItemEventListener '
CanvasJPanel.java_interfaces = ->
  return {MouseListener, MouseMotionListener, KeyListener, MyGraphicItemEventListener}
CanvasJPanel._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.guiLog = GuiLog.getInstance()
  self.gameInputStrings = GameInputStrings.getInstance()
  self.selectedTool = nil
  if self.graphicItemHashMap == nil
    self.graphicItemHashMap = nil
  if self.canvasDimension == nil
    self.canvasDimension = nil
  self.angle = 0.0
  if self.canvasTreeNode == nil
    self.canvasTreeNode = nil
  if self.frameLabel == nil
    self.frameLabel = nil
  if self.workAreaJTreeJPanel == nil
    self.workAreaJTreeJPanel = nil
  if self.grid == nil
    self.grid = nil
  return
CanvasJPanel._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 4
    return CanvasJPanel._new4(self, ...)
  elseif count == 3
    return CanvasJPanel._new3(self, ...)
  error('No constructor of CanvasJPanel takes ' .. count .. ' arguments')
  return
CanvasJPanel.new = (...) ->
  self = setmetatable({}, CanvasJPanel)
  CanvasJPanel._jinit(self, ...)
  return self
CanvasJPanel._new4 = (self, workAreaJTreeJPanel, dimension, x, y) ->
  java_super_init(JPanel, self)
  CanvasJPanel._init_fields(self)
  self.grid = Grid.new()
  jm_fn_3 = ->
    self.workAreaJTreeJPanel = workAreaJTreeJPanel
    self\initComponents()
    self\initMyComponents()
    self\setSize(dimension)
    self\setCanvasSize(x, y)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LOGGING.contains(LOGGING.GRAPHICSCREATION)
      self.guiLog\put('Constructor Error', self, 'contructor', e)
  return self
CanvasJPanel._new3 = (self, workAreaJTreeJPanel, dimension, canvasDom) ->
  java_super_init(JPanel, self)
  CanvasJPanel._init_fields(self)
  self.grid = Grid.new(canvasDom\getGrid())
  jm_fn_4 = ->
    self.workAreaJTreeJPanel = workAreaJTreeJPanel
    self\initComponents()
    self\initMyComponents()
    self\setSize(dimension)
    self\setCanvasSize(canvasDom\getDimension()\getWidth(), canvasDom\getDimension()\getHeight())
    self.graphicItemHashMap = canvasDom\getGraphicItemHashMap()
    graphicItemArray = self.graphicItemHashMap\keySet()\toArray()
    size = (graphicItemArray.n or (#graphicItemArray))
    for index = 0, size - 1
      graphicItemTreeNode = graphicItemArray[index + 1]
      self.canvasTreeNode\add(graphicItemTreeNode)
    self\repaint()
    self\setAngle(canvasDom\getAngle())
    self.workAreaJTreeJPanel\updateTree()
    self.workAreaJTreeJPanel\expand()
    self.workAreaJTreeJPanel\repaint()
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LOGGING.contains(LOGGING.GRAPHICSCREATION)
      self.guiLog\put('Constructor Error', self, 'contructor', e)
  return self
CanvasJPanel.initMyComponents = =>
  self.frameLabel = CanvasTreeLabel.new(require('allbinary_java').to_string('FrameLabel') .. require('allbinary_java').to_string(tostring(CanvasJPanel.frame)))
  self.canvasTreeNode = DefaultMutableTreeNode.new(self.frameLabel)
  CanvasJPanel.frame = CanvasJPanel.frame + 1
  self.workAreaJTreeJPanel\add(self\getTreeNode())
  self.graphicItemHashMap = StdUtil.getInstance()\createHashMap()
  self.grid.grid = PointFactory.getInstance()\createXY(0, 0)
  self\setCanvasDimension(IntegerDimension.new(0, 0))
  self.selectedTool = nil
  self\addKeyListener(self)
  self\addMouseListener(self)
  self\addMouseMotionListener(self)
  MyGraphicItemEventService.addListener(self)
  return
java_overload(CanvasJPanel, 'initMyComponents', 0)
CanvasJPanel.getTreeNode = =>
  return self.canvasTreeNode
java_overload(CanvasJPanel, 'getTreeNode', 0)
CanvasJPanel.initComponents = =>
  self\setLayout(GridLayout.new(1, 1))
  return
java_overload(CanvasJPanel, 'initComponents', 0)
CanvasJPanel.setCanvasSize = (x, y) =>
  self.grid.isGridPossible_f = true
  if x <= 0
    self.grid.isGridPossible_f = false
    error(GraphicsException.new(require('allbinary_java').to_string('X Size Error: ') .. require('allbinary_java').to_string(x), self, 'setWorkAreaSize'), 0)
  if y <= 0
    self.grid.isGridPossible_f = false
    error(GraphicsException.new(require('allbinary_java').to_string('Y Size Error: ') .. require('allbinary_java').to_string(y), self, 'setWorkAreaSize'), 0)
  if x > self\getWidth()
    self.grid.isGridPossible_f = false
  if y > self\getHeight()
    self.grid.isGridPossible_f = false
  self\setCanvasDimension(IntegerDimension.new(x, y))
  self.grid.isChanged = true
  return
do
  jm_fn_5 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(CanvasJPanel, 'setCanvasSize', 2, jm_fn_5)
CanvasJPanel.setGrid_j1 = (point) =>
  self\setGrid(point\getX(), point\getY())
  return
CanvasJPanel.setGrid_j2 = (xSize, ySize) =>
  jm_fn_6 = ->
    if xSize >= self\getCanvasDimension()\getWidth() / 2 or xSize < 1
      error(GraphicsException.new(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string('X Size Error: ') .. require('allbinary_java').to_string(xSize)) .. require('allbinary_java').to_string(' WorkArea X: ')) .. require('allbinary_java').to_string(self\getCanvasDimension()\getWidth()), self, 'setGrid'), 0)
    if ySize >= self\getCanvasDimension()\getHeight() / 2 or ySize < 1
      error(GraphicsException.new(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string('Y Size Error') .. require('allbinary_java').to_string(ySize)) .. require('allbinary_java').to_string(' WorkArea Y: ')) .. require('allbinary_java').to_string(self\getCanvasDimension()\getHeight()), self, 'setGrid'), 0)
    self.grid.grid = PointFactory.getInstance()\createXY(xSize, ySize)
    self.grid.isChanged = true
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
  return
CanvasJPanel.setGrid = (...) =>
  count = select('#', ...)
  if count == 1
    return self\setGrid_j1(...)
  if count == 2
    return self\setGrid_j2(...)
  parent = getmetatable(CanvasJPanel).__index
  if parent.setGrid
    return parent.setGrid(self, ...)
  error('No method setGrid takes ' .. count .. ' arguments')
  return
CanvasJPanel.setGrid__jdispatcher = CanvasJPanel.setGrid
CanvasJPanel.setDefaultGrid = =>
  xPixelsPerWorkAreaPixel = self\getWidth() / self\getCanvasDimension()\getWidth()
  yPixelsPerWorkAreaPixel = self\getHeight() / self\getCanvasDimension()\getHeight()
  self\setGrid(1, 1)
  self.grid.isChanged = true
  return
java_overload(CanvasJPanel, 'setDefaultGrid', 0)
CanvasJPanel.getAngle = =>
  return self.angle
java_overload(CanvasJPanel, 'getAngle', 0)
CanvasJPanel.setAngle = (angle) =>
  self.angle = angle
  return
do
  jm_fn_7 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(CanvasJPanel, 'setAngle', 1, jm_fn_7)
CanvasJPanel.addAngle = (angle) =>
  self\setAngle(self.angle + angle)
  return
do
  jm_fn_8 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(CanvasJPanel, 'addAngle', 1, jm_fn_8)
CanvasJPanel.explodeAll = =>
  newPoints = BasicArrayListD.new()
  graphicItemArray = self\getGraphicItemHashMap()\keySet()\toArray()
  size = (graphicItemArray.n or (#graphicItemArray))
  for index = 0, size - 1
    graphicItemNode = graphicItemArray[index + 1]
    graphicItem = self\getGraphicItemHashMap()\get(graphicItemNode)
    if rawequal(graphicItem\getName(), LinesGraphicItem.getStaticName())
      while graphicItem\getPointsInterface()\getSize() > 2
        newGraphicItem = GraphicItemFactory.getInstance()\getInstance(graphicItem\getName())\getInstance(self)
        pointOne = GPoint.getInstance(graphicItem\removePoint())
        pointTwo = GPoint.getInstance(graphicItem\removePoint())
        if (not rawequal(pointOne, nil)) and (not rawequal(pointTwo, nil))
          newGraphicItem\addPoint(pointOne)
          newGraphicItem\addPoint(pointTwo)
        newPoints\add(newGraphicItem)
  size2 = newPoints\size()
  for index = 0, size2 - 1
    newGraphicItem = newPoints\get(index)
    self.canvasTreeNode\add(newGraphicItem\getTreeNode())
    self\getGraphicItemHashMap()\put(newGraphicItem\getTreeNode(), newGraphicItem)
  self.workAreaJTreeJPanel\updateTree()
  self.workAreaJTreeJPanel\expand()
  self.workAreaJTreeJPanel\repaint()
  return
java_overload(CanvasJPanel, 'explodeAll', 0)
CanvasJPanel.explode = (howMuch, explosionType) =>
  graphicItemArray = self\getGraphicItemHashMap()\keySet()\toArray()
  size = (graphicItemArray.n or (#graphicItemArray))
  for index = 0, size - 1
    item = self\getGraphicItemHashMap()\get(graphicItemArray[index + 1])
    basicArrayList = VectorExplosionGenerator.getInstance()\createList(item\getPointsInterface()\getPoints(), howMuch, VectorExplosionGenerator.getInstance().RANDOM)
    newPoints = Points.new()
    newPoints\addPoints(basicArrayList)
    item\setPointsInterface(newPoints)
    angleDelta = RandomRotationFactory.getInstance()\getNextRandomAngle(howMuch)
    item\setAngle(angleDelta)
  self\repaint()
  return
do
  jm_fn_9 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(CanvasJPanel, 'explode', 2, jm_fn_9)
CanvasJPanel.mirror = =>
  width = self\getCanvasDimension()\getWidth()
  graphicItemArray = self\getGraphicItemHashMap()\keySet()\toArray()
  size = (graphicItemArray.n or (#graphicItemArray))
  for index = 0, size - 1
    item = self\getGraphicItemHashMap()\get(graphicItemArray[index + 1])
    basicArrayList = VectorMirrorGenerator.getInstance()\getInstance(item\getPointsInterface()\getPoints(), width)
    newPoints = Points.new()
    newPoints\addPoints(basicArrayList)
    item\setPointsInterface(newPoints)
  self\repaint()
  return
java_overload(CanvasJPanel, 'mirror', 0)
CanvasJPanel.center = =>
  VectorCenterGenerator.new()\transform(self\getGraphicItemHashMap())
  self\repaint()
  return
java_overload(CanvasJPanel, 'center', 0)
CanvasJPanel.setNewTool = =>
  jm_fn_10 = ->
    StatusFactory.getInstance()\setStatus('Tool Selected')
    self.selectedTool = ToolFactory.getInstance()\getSelectedToolFactory()\getInstance(self)
    newNode = self.selectedTool\getTreeNode()
    self\getGraphicItemHashMap()\put(newNode, self.selectedTool)
    self.canvasTreeNode\add(newNode)
    if rawequal(self\getSelectedTool(), nil)
      error(GraphicsException.new('No Tool Selected', self, 'setSelectedTool'), 0)
    return
  try_ok, try_error, try_value = pcall(jm_fn_10)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
  return
java_overload(CanvasJPanel, 'setNewTool', 0)
CanvasJPanel.duplicateGraphicItem = (graphicItem) =>
  graphicItemClone = graphicItem\duplicate()
  self\getGraphicItemHashMap()\put(graphicItemClone\getTreeNode(), graphicItemClone)
  self.canvasTreeNode\add(graphicItemClone\getTreeNode())
  return
do
  jm_fn_11 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GraphicItemInterface'))
  java_overload(CanvasJPanel, 'duplicateGraphicItem', 1, jm_fn_11)
CanvasJPanel.duplicateGraphicItemHashMap = (hashMap) =>
  mutableTreeNodeArray = hashMap\keySet()\toArray()
  size = (mutableTreeNodeArray.n or (#mutableTreeNodeArray))
  for index = 0, size - 1
    treeNode = mutableTreeNodeArray[index + 1]
    graphicItem = hashMap\get(treeNode)
    self\duplicateGraphicItem(graphicItem)
  return
do
  jm_fn_12 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'HashMap'))
  java_overload(CanvasJPanel, 'duplicateGraphicItemHashMap', 1, jm_fn_12)
CanvasJPanel.getGraphicItemHashMap = =>
  return self.graphicItemHashMap
java_overload(CanvasJPanel, 'getGraphicItemHashMap', 0)
CanvasJPanel.getXPixelsPerWorkAreaPixel = =>
  x = self\getGrid().grid\getX() * (self\getWidth() - 10) / self\getCanvasDimension()\getWidth()
  if rawequal(self\getGrid()\getZoom(), 1)
    return 1
  else
    return x
  return
java_overload(CanvasJPanel, 'getXPixelsPerWorkAreaPixel', 0)
CanvasJPanel.getYPixelsPerWorkAreaPixel = =>
  y = self\getGrid().grid\getY() * (self\getHeight() - 10) / self\getCanvasDimension()\getHeight()
  if rawequal(self\getGrid()\getZoom(), 1)
    return 1
  else
    return y
  return
java_overload(CanvasJPanel, 'getYPixelsPerWorkAreaPixel', 0)
CanvasJPanel.getSelectedTool = =>
  return self.selectedTool
java_overload(CanvasJPanel, 'getSelectedTool', 0)
CanvasJPanel.drawItems = (graphics) =>
  angleDouble = self.angle
  graphicItemArray = self\getGraphicItemHashMap()\keySet()\toArray()
  size = (graphicItemArray.n or (#graphicItemArray))
  for index = 0, size - 1
    item = self\getGraphicItemHashMap()\get(graphicItemArray[index + 1])
    item\paint(graphics, angleDouble, self\getCanvasDimension(), self\getXPixelsPerWorkAreaPixel(), self\getYPixelsPerWorkAreaPixel())
  return
do
  jm_fn_13 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(CanvasJPanel, 'drawItems', 1, jm_fn_13)
CanvasJPanel.drawGrid = (graphics) =>
  xAdjust = (self\getWidth() % self\getXPixelsPerWorkAreaPixel()) / 2
  yAdjust = (self\getHeight() % self\getYPixelsPerWorkAreaPixel()) / 2
  xLeft = xAdjust
  yUpper = yAdjust
  xRight = self\getWidth() - xAdjust
  yLower = self\getHeight() - yAdjust
  graphics\setColor(CanvasJPanel.gridColor)
  for value = yAdjust, self\getHeight() - yAdjust, self\getYPixelsPerWorkAreaPixel()
    graphics\drawLine(xLeft, value, xRight, value)
  for value = xAdjust, self\getWidth() - xAdjust, self\getYPixelsPerWorkAreaPixel()
    graphics\drawLine(value, yUpper, value, yLower)
  return
do
  jm_fn_14 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(CanvasJPanel, 'drawGrid', 1, jm_fn_14)
CanvasJPanel.paint = (graphics) =>
  jm_fn_15 = ->
    if self\getGrid().isChanged
      graphics\setColor(CanvasJPanel.backgroundColor)
      graphics\fillRect(0, 0, self\getWidth(), self\getHeight())
      if self\getGrid()\getZoom() > 2 and self\getGrid().isGridOn_f and self\getGrid().isGridPossible_f
        self\setDefaultGrid()
        self\drawGrid(graphics)
      self\drawItems(graphics)
      graphics\drawString(tostring(self\getAngle()), self\getWidth() - 75, self\getHeight() - 15)
      self.grid.isChanged = false
    return
  try_ok, try_error, try_value = pcall(jm_fn_15)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
  return
do
  jm_fn_16 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(CanvasJPanel, 'paint', 1, jm_fn_16)
CanvasJPanel.repaint = =>
  if not rawequal(self.grid, nil)
    self.grid.isChanged = true
  java_super(JPanel, 'repaint', 0)(self)
  return
java_overload(CanvasJPanel, 'repaint', 0)
CanvasJPanel.toDom = =>
  return CanvasDom.new(self)\toDom()
java_overload(CanvasJPanel, 'toDom', 0)
CanvasJPanel.changed = =>
  self.grid.isChanged = true
  return
java_overload(CanvasJPanel, 'changed', 0)
CanvasJPanel.mouseClicked = (mouseEvent) =>
  StatusFactory.getInstance()\setStatusNoLog(MouseStrings.getInstance().MOUSE_CLICKED_LABEL + self\logMouseEvent(mouseEvent))
  if (not rawequal(self\getSelectedTool(), nil)) and self\getSelectedTool()\isActive()
    graphicItem = self\getSelectedTool()
    graphicItem\mouseClicked(mouseEvent, self\getXPixelsPerWorkAreaPixel(), self\getYPixelsPerWorkAreaPixel())
  else
    self\setNewTool()
    graphicItem = self\getSelectedTool()
    if not rawequal(graphicItem, nil)
      graphicItem\mouseClicked(mouseEvent, self\getXPixelsPerWorkAreaPixel(), self\getYPixelsPerWorkAreaPixel())
  self.grid.isChanged = true
  self\repaint()
  self.workAreaJTreeJPanel\updateTree()
  self.workAreaJTreeJPanel\expand()
  self.workAreaJTreeJPanel\repaint()
  return
do
  jm_fn_17 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(CanvasJPanel, 'mouseClicked', 1, jm_fn_17)
CanvasJPanel.mouseEntered = (mouseEvent) =>
  StatusFactory.getInstance()\setStatusNoLog(self\logMouseEvent(mouseEvent))
  return
do
  jm_fn_18 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(CanvasJPanel, 'mouseEntered', 1, jm_fn_18)
CanvasJPanel.mouseExited = (mouseEvent) =>
  StatusFactory.getInstance()\setStatusNoLog(self\logMouseEvent(mouseEvent))
  return
do
  jm_fn_19 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(CanvasJPanel, 'mouseExited', 1, jm_fn_19)
CanvasJPanel.mousePressed = (mouseEvent) =>
  StatusFactory.getInstance()\setStatusNoLog(MouseStrings.getInstance().MOUSE_PRESSED_LABEL + self\logMouseEvent(mouseEvent))
  if not rawequal(self\getSelectedTool(), nil)
    graphicItem = self\getSelectedTool()
    graphicItem\mousePressed(mouseEvent, self\getXPixelsPerWorkAreaPixel(), self\getYPixelsPerWorkAreaPixel())
  self\requestFocus()
  self.grid.isChanged = true
  self\repaint()
  return
do
  jm_fn_20 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(CanvasJPanel, 'mousePressed', 1, jm_fn_20)
CanvasJPanel.mouseReleased = (mouseEvent) =>
  StatusFactory.getInstance()\setStatusNoLog(MouseStrings.getInstance().MOUSE_RELEASED_LABEL + self\logMouseEvent(mouseEvent))
  graphicItem = self\getSelectedTool()
  if not rawequal(graphicItem, nil)
    graphicItem\mouseReleased(mouseEvent, self\getXPixelsPerWorkAreaPixel(), self\getYPixelsPerWorkAreaPixel())
  self\requestFocus()
  self.grid.isChanged = true
  self\repaint()
  return
do
  jm_fn_21 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(CanvasJPanel, 'mouseReleased', 1, jm_fn_21)
CanvasJPanel.mouseDragged = (mouseEvent) =>
  StatusFactory.getInstance()\setStatusNoLog(MouseStrings.getInstance().MOUSE_DRAGGED_LABEL + self\logMouseEvent(mouseEvent))
  graphicItem = self\getSelectedTool()
  if not rawequal(graphicItem, nil)
    graphicItem\mouseDragged(mouseEvent, self\getXPixelsPerWorkAreaPixel(), self\getYPixelsPerWorkAreaPixel())
  self\requestFocus()
  self.grid.isChanged = true
  self\repaint()
  return
do
  jm_fn_22 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(CanvasJPanel, 'mouseDragged', 1, jm_fn_22)
CanvasJPanel.mouseMoved = (mouseEvent) =>
  StatusFactory.getInstance()\setStatusNoLog(MouseStrings.getInstance().MOUSE_MOVED_LABEL + self\logMouseEvent(mouseEvent))
  if (not rawequal(self\getSelectedTool(), nil)) and self\getSelectedTool()\isActive()
    graphicItem = self\getSelectedTool()
    graphicItem\mouseMoved(mouseEvent, self\getXPixelsPerWorkAreaPixel(), self\getYPixelsPerWorkAreaPixel())
  self\requestFocus()
  self.grid.isChanged = true
  self\repaint()
  return
do
  jm_fn_23 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(CanvasJPanel, 'mouseMoved', 1, jm_fn_23)
CanvasJPanel.logMouseEvent = (mouseEvent) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(PositionStrings.getInstance().X_LABEL)
  stringBuffer\appendint(java_int(mouseEvent\getX() / self\getXPixelsPerWorkAreaPixel()))
  stringBuffer\append(CommonSeps.getInstance().SPACE)
  stringBuffer\append(PositionStrings.getInstance().Y_LABEL)
  stringBuffer\appendint(java_int(mouseEvent\getY() / self\getYPixelsPerWorkAreaPixel()))
  return tostring(stringBuffer)
do
  jm_fn_24 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(CanvasJPanel, 'logMouseEvent', 1, jm_fn_24)
CanvasJPanel.keyPressed = (keyEvent) =>
  StatusFactory.getInstance()\setStatus('Key Pressed')
  jm_fn_25 = ->
    graphicItemArray = self.graphicItemHashMap\keySet()\toArray()
    size = (graphicItemArray.n or (#graphicItemArray))
    for index = 0, size - 1
      graphicItemInterface = self.graphicItemHashMap\get(graphicItemArray[index + 1])
      keyCode = keyEvent\getKeyCode()
      if graphicItemInterface\isActive()
        if rawequal(keyCode, keyEvent.VK_UP)
          graphicItemInterface\translate(0, -1)
        elseif rawequal(keyCode, keyEvent.VK_DOWN)
          graphicItemInterface\translate(0, 1)
        elseif rawequal(keyCode, keyEvent.VK_LEFT)
          graphicItemInterface\translate(-1, 0)
        elseif rawequal(keyCode, keyEvent.VK_RIGHT)
          graphicItemInterface\translate(1, 0)
    return
  try_ok, try_error, try_value = pcall(jm_fn_25)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonStrings = CommonStrings.getInstance()
    self.logUtil\put(commonStrings.EXCEPTION, self, self.gameInputStrings.KEY_PRESSED, e)
  if (not rawequal(self\getSelectedTool(), nil)) and self\getSelectedTool()\isActive()
    StatusFactory.getInstance()\setStatus('Key Pressed for Tool')
    graphicItem = self\getSelectedTool()
    graphicItem\keyPressed(keyEvent)
  else
    self\setNewTool()
  self.grid.isChanged = true
  self\repaint()
  return
do
  jm_fn_26 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'KeyEvent'))
  java_overload(CanvasJPanel, 'keyPressed', 1, jm_fn_26)
CanvasJPanel.keyReleased = (keyEvent) =>
  return
do
  jm_fn_27 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'KeyEvent'))
  java_overload(CanvasJPanel, 'keyReleased', 1, jm_fn_27)
CanvasJPanel.keyTyped = (keyEvent) =>
  return
do
  jm_fn_28 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'KeyEvent'))
  java_overload(CanvasJPanel, 'keyTyped', 1, jm_fn_28)
CanvasJPanel.delete = (evt) =>
  self\getGraphicItemHashMap()\remove(evt\getTreeNode())
  self.workAreaJTreeJPanel\updateTree()
  self.workAreaJTreeJPanel\expand()
  self.workAreaJTreeJPanel\repaint()
  return
do
  jm_fn_29 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MyGraphicItemEvent'))
  java_overload(CanvasJPanel, 'delete', 1, jm_fn_29)
CanvasJPanel.deselect = (evt) =>
  graphicItemInterface = self\getGraphicItemHashMap()\get(evt\getTreeNode())
  if not rawequal(graphicItemInterface, nil)
    graphicItemInterface\setColor(Color.WHITE)
    graphicItemInterface\deactivate()
    self.workAreaJTreeJPanel\repaint()
  return
do
  jm_fn_30 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MyGraphicItemEvent'))
  java_overload(CanvasJPanel, 'deselect', 1, jm_fn_30)
CanvasJPanel.highlight = (evt) =>
  graphicItemInterface = self\getGraphicItemHashMap()\get(evt\getTreeNode())
  if not rawequal(graphicItemInterface, nil)
    graphicItemInterface\setColor(Color.YELLOW)
    graphicItemInterface\activate()
    self.workAreaJTreeJPanel\repaint()
  return
do
  jm_fn_31 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MyGraphicItemEvent'))
  java_overload(CanvasJPanel, 'highlight', 1, jm_fn_31)
CanvasJPanel.duplicate_j0 = =>
  newCanvasJPanel = CanvasJPanel.new(self.workAreaJTreeJPanel, self\getSize(), self\getCanvasDimension()\getWidth(), self\getCanvasDimension()\getHeight())
  newCanvasJPanel\setGrid(self\getGrid()\getGrid())
  newCanvasJPanel\setAngle(self\getAngle())
  newCanvasJPanel\duplicateGraphicItemHashMap(self\getGraphicItemHashMap())
  self.workAreaJTreeJPanel\updateTree()
  self.workAreaJTreeJPanel\expand()
  self.workAreaJTreeJPanel\repaint()
  return newCanvasJPanel
CanvasJPanel.duplicate_j1 = (event) =>
  treeNode = event\getTreeNode()
  graphicItem = self\getGraphicItemHashMap()\get(treeNode)
  if not rawequal(graphicItem, nil)
    self\duplicateGraphicItem(graphicItem)
    self.workAreaJTreeJPanel\updateTree()
    self.workAreaJTreeJPanel\expand()
    self.workAreaJTreeJPanel\repaint()
  return
CanvasJPanel.duplicate = (...) =>
  count = select('#', ...)
  if count == 0
    return self\duplicate_j0(...)
  if count == 1
    return self\duplicate_j1(...)
  parent = getmetatable(CanvasJPanel).__index
  if parent.duplicate
    return parent.duplicate(self, ...)
  error('No method duplicate takes ' .. count .. ' arguments')
  return
CanvasJPanel.duplicate__jdispatcher = CanvasJPanel.duplicate
CanvasJPanel.rotate = (event) =>
  treeNode = event\getTreeNode()
  graphicItem = self\getGraphicItemHashMap()\get(treeNode)
  if not rawequal(graphicItem, nil)
    graphicItem\addAngle(event\getAngle())
  return
do
  jm_fn_32 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MyGraphicItemEvent'))
  java_overload(CanvasJPanel, 'rotate', 1, jm_fn_32)
CanvasJPanel.getCanvasDimension = =>
  return self.canvasDimension
java_overload(CanvasJPanel, 'getCanvasDimension', 0)
CanvasJPanel.setCanvasDimension = (canvasDimension) =>
  self.canvasDimension = canvasDimension
  return
do
  jm_fn_33 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'IntegerDimension'))
  java_overload(CanvasJPanel, 'setCanvasDimension', 1, jm_fn_33)
CanvasJPanel.getGrid = =>
  return self.grid
java_overload(CanvasJPanel, 'getGrid', 0)
CanvasJPanel.frame = 0
CanvasJPanel.gridColor = Color.new(require('allbinary_java').number_value(BasicColorFactory.getInstance().WHITE, 'intValue'))
CanvasJPanel.backgroundColor = Color.new(require('allbinary_java').number_value(BasicColorFactory.getInstance().CLEAR_COLOR, 'intValue'))
return CanvasJPanel

