Extension { #name : 'FFIExternalResourceManager' }

{ #category : '*Rudesheim-OpenGL-Private' }
FFIExternalResourceManager >> removeResourceOpenGLRudesheim: anObject [
	"the own selector does not collide with the extensions of other libraries"
	registry
		remove:	anObject
		ifAbsent:
		[
		].
]
