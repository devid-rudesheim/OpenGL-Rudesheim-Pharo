Class {
	#name : 'OSOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Unix-Private-Tests',
	#package : 'Rudesheim-OpenGL-Unix-Private-Tests'
}

{ #category : 'tests' }
OSOpenGLRudesheimTest >> testActivateWithoutContext [
	self
		should:
		[
			Rudesheim OpenGL OS
				activate:	ExternalAddress null.
		]
		raise:	Rudesheim OpenGL Native Error ContextCreationFailed.
]

{ #category : 'tests' }
OSOpenGLRudesheimTest >> testCurrentHandle [
	self
		assert:	Rudesheim OpenGL OS currentHandle
		equals:	self context handles first.
]

{ #category : 'tests' }
OSOpenGLRudesheimTest >> testDestroyOfTheCurrentContext [
	|
		handle
	|

	handle := Rudesheim OpenGL OS newOffscreenHandle.

	Rudesheim OpenGL OS
		activate:	handle.

	Rudesheim OpenGL OS
		destroy:	handle.

	self
		assert:	Rudesheim OpenGL OS currentHandle isNull.
]

{ #category : 'tests' }
OSOpenGLRudesheimTest >> testNewOffscreenHandle [
	|
		handle
	|

	handle := Rudesheim OpenGL OS newOffscreenHandle.

	self
		deny:	handle isNull.

	Rudesheim OpenGL OS
		destroy:	handle.
]
