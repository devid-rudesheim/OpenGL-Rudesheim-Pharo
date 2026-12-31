Class {
	#name : 'LibraryNativeOpenGLRudesheim',
	#superclass : 'FFILibrary',
	#category : 'Rudesheim-OpenGL-Private-Native',
	#package : 'Rudesheim-OpenGL-Private',
	#tag : 'Native'
}

{ #category : 'accessing' }
LibraryNativeOpenGLRudesheim >> macLibraryName [
	^ '/System/Library/Frameworks/OpenGL.framework/OpenGL'.
]

{ #category : 'accessing' }
LibraryNativeOpenGLRudesheim >> unixLibraryName [
	^ 'libGL.so.1'.
]
