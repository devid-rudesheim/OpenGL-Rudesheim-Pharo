Class {
	#name : 'MacOSOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
MacOSOpenGLRudesheimTest >> testCurrentHandle [
	self
		deny:	MacOSOpenGLRudesheim currentHandle isNull.
]
