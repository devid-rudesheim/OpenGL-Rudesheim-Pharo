Class {
	#name : 'Matrix4x4ElementTypeOpenGLRudesheim',
	#superclass : 'Object',
	#traits : 'TShaderTypeOpenGLRudesheim',
	#classTraits : 'TShaderTypeOpenGLRudesheim classTrait',
	#category : 'Rudesheim-OpenGL-Private-ShaderType',
	#package : 'Rudesheim-OpenGL-Private',
	#tag : 'ShaderType'
}

{ #category : 'accessing' }
Matrix4x4ElementTypeOpenGLRudesheim class >> glslName [
	^ 'mat4'.
]

{ #category : 'accessing' }
Matrix4x4ElementTypeOpenGLRudesheim class >> shaderComponentCount [
	^ 16.
]

{ #category : 'accessing' }
Matrix4x4ElementTypeOpenGLRudesheim class >> uniformSelector [
	^ #uniformMatrices:count:values:.
]
