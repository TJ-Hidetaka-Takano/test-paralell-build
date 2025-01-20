並列ビルドの調査

CMakeプロジェクトに置いて並列ビルドを行う方法には幾つかある。

1. CMakeLists.txt に CMAKE_BUILD_PARALLEL_LEVEL 変数を設定する
2. ビルド時のオプションに -j オプション等で指定する

前者は並列ビルドをほぼ強制的に実行することになり、  
後者はビルド時に指定する必要がある。

一方で、ExternalProject_Add() による外部のプロジェクトの場合、  
呼び出し元のビルド設定が無視されるため、  
CMAKE_BUILD_PARALLEL_LEVEL が設定されていない場合は、  
ExternalProject_Add()の BUILD_COMMAND にてオプション指定する必要がある。

## テスト方法

```bash
$ for i in {1..10}; do make clean > /dev/null 2>&1 ; time ( make > make-${i}.log 2>&1 ); done 2>&1 | tee time.log
```
