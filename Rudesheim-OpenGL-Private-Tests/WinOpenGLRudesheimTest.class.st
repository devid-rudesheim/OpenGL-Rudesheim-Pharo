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
			Rudesheim OpenGL OS Win
				activate:	ExternalAddress null.
		]
		raise:	NotYetImplemented.
]

{ #category : 'tests' }
WinOpenGLRudesheimTest >> testCurrentHandle [
	self
		should:
		[
			Rudesheim OpenGL OS Win currentHandle.
		]
		raise:	NotYetImplemented.
]

{ #category : 'tests' }
WinOpenGLRudesheimTest >> testDestroy [
	self
		should:
		[
			Rudesheim OpenGL OS Win
				destroy:	ExternalAddress null.
		]
		raise:	NotYetImplemented.
]

{ #category : 'tests' }
WinOpenGLRudesheimTest >> testNewOffscreenHandle [
	self
		should:
		[
			Rudesheim OpenGL OS Win newOffscreenHandle.
		]
		raise:	NotYetImplemented.
]

{ #category : 'tests' }
WinOpenGLRudesheimTest >> testOpenGLOfWindows [
	self
		assert:	Rudesheim OS Win openGL name
		equals:	#WinOpenGLRudesheim.
]
