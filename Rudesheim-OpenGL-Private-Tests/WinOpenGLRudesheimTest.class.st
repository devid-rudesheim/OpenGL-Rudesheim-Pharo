Class {
	#name : 'WinOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
WinOpenGLRudesheimTest >> testActivate [
	self
		should:
		[
			WinOpenGLRudesheim
				activate:	ExternalAddress null.
		]
		raise:	NotYetImplemented.
]

{ #category : 'tests' }
WinOpenGLRudesheimTest >> testCurrentHandle [
	self
		should:
		[
			WinOpenGLRudesheim currentHandle.
		]
		raise:	NotYetImplemented.
]

{ #category : 'tests' }
WinOpenGLRudesheimTest >> testDestroy [
	self
		should:
		[
			WinOpenGLRudesheim
				destroy:	ExternalAddress null.
		]
		raise:	NotYetImplemented.
]

{ #category : 'tests' }
WinOpenGLRudesheimTest >> testNewOffscreenHandle [
	self
		should:
		[
			WinOpenGLRudesheim newOffscreenHandle.
		]
		raise:	NotYetImplemented.
]

{ #category : 'tests' }
WinOpenGLRudesheimTest >> testOpenGLOfWindows [
	self
		assert:	WinRudesheim openGL
		equals:	WinOpenGLRudesheim.
]
