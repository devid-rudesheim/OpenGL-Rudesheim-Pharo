Class {
	#name : 'UsageOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
UsageOpenGLRudesheimTest >> testCodes [
	self
		assert:	Rudesheim OpenGL Usage StaticDraw code
		equals:	35044.

	self
		assert:	Rudesheim OpenGL Usage DynamicDraw code
		equals:	35048.
]
