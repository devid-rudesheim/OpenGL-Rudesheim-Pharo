Class {
	#name : 'NativeOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
NativeOpenGLRudesheimTest >> testNamespace [
	self
		assert:	Rudesheim OpenGL Native Error name
		equals:	#ErrorNativeOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL Native Functions name
		equals:	#FunctionsNativeOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL Native Handle name
		equals:	#HandleNativeOpenGLRudesheim.

	self
		assert:	Rudesheim OpenGL Native Library name
		equals:	#LibraryNativeOpenGLRudesheim.
]
