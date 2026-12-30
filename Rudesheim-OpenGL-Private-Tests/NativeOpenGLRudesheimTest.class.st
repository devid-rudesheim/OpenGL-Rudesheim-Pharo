Class {
	#name : 'NativeOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
NativeOpenGLRudesheimTest >> testNamespace [
	self
		assert:	Rudesheim OpenGL Native Error
		identicalTo:	ErrorNativeOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL Native Functions
		identicalTo:	FunctionsNativeOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL Native Handle
		identicalTo:	HandleNativeOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL Native Library
		identicalTo:	LibraryNativeOpenGLRudesheim.
]
