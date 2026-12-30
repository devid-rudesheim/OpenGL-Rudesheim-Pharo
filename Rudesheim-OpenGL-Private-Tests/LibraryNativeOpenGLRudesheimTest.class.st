Class {
	#name : 'LibraryNativeOpenGLRudesheimTest',
	#superclass : 'BasicOpenGLRudesheimTest',
	#category : 'Rudesheim-OpenGL-Private-Tests',
	#package : 'Rudesheim-OpenGL-Private-Tests'
}

{ #category : 'tests' }
LibraryNativeOpenGLRudesheimTest >> testMacLibraryName [
	self
		assert:	Rudesheim OpenGL Native Library uniqueInstance macLibraryName asFileReference parent basename
		equals:	'OpenGL.framework'.
]
