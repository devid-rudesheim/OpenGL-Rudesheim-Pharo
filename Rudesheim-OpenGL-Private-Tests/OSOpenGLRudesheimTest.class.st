Class {
	#name : 'OSOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
OSOpenGLRudesheimTest >> testActivateWithoutContext [
	OSPlatform current isUnix
		ifFalse:
		[
			^ self skip.
		].

	self
		should:
		[
			OSOpenGLRudesheim
				activate:	ExternalAddress null.
		]
		raise:	Rudesheim OpenGL Native Error ContextCreationFailed.
]

{ #category : 'tests' }
OSOpenGLRudesheimTest >> testCurrentHandle [
	OSPlatform current isUnix
		ifFalse:
		[
			^ self skip.
		].

	self
		assert:	OSOpenGLRudesheim currentHandle
		equals:	self context handles first.
]

{ #category : 'tests' }
OSOpenGLRudesheimTest >> testDestroyOfTheCurrentContext [
	|
		handle
	|

	OSPlatform current isUnix
		ifFalse:
		[
			^ self skip.
		].

	handle := OSOpenGLRudesheim newOffscreenHandle.

	OSOpenGLRudesheim
		activate:	handle.

	OSOpenGLRudesheim
		destroy:	handle.

	self
		assert:	OSOpenGLRudesheim currentHandle isNull.
]

{ #category : 'tests' }
OSOpenGLRudesheimTest >> testNewOffscreenHandle [
	|
		handle
	|

	OSPlatform current isUnix
		ifFalse:
		[
			^ self skip.
		].

	handle := OSOpenGLRudesheim newOffscreenHandle.

	self
		deny:	handle isNull.

	OSOpenGLRudesheim
		destroy:	handle.
]
