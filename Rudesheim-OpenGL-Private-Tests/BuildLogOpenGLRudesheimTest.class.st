Class {
	#name : 'BuildLogOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
BuildLogOpenGLRudesheimTest >> testProgramLog [
	|
		program
	|

	program := self newProgramWithColor.

	self
		assert:
		(
			Rudesheim OpenGL BuildLog
				programNamed:	program name
		) isString.
]
