; Sample LLVM IR for highlight preview
source_filename = "sample.c"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "arm64-apple-macosx"

%struct.Point = type { i32, i32 }

@greeting = private unnamed_addr constant [6 x i8] c"hello\00", align 1
@counter = global i32 0, align 4

define i32 @add(i32 %a, i32 %b) #0 {
entry:
  %sum = add nsw i32 %a, %b
  ret i32 %sum
}

define i32 @main() #0 {
entry:
  %p = alloca %struct.Point, align 4
  %x = getelementptr inbounds %struct.Point, ptr %p, i32 0, i32 0
  store i32 1, ptr %x, align 4
  %y = getelementptr inbounds %struct.Point, ptr %p, i32 0, i32 1
  store i32 2, ptr %y, align 4

  %xv = load i32, ptr %x, align 4
  %yv = load i32, ptr %y, align 4
  %s = call i32 @add(i32 %xv, i32 %yv)

  %cmp = icmp sgt i32 %s, 0
  br i1 %cmp, label %then, label %else

then:
  %inc = add nsw i32 %s, 1
  store i32 %inc, ptr @counter, align 4
  br label %end

else:
  store i32 0, ptr @counter, align 4
  br label %end

end:
  %result = phi i32 [ %inc, %then ], [ 0, %else ]
  %vec = insertelement <4 x float> poison, float 1.0, i32 0
  %bc = bitcast i32 %result to float
  ret i32 %result
}

attributes #0 = { nounwind ssp uwtable "frame-pointer"="non-leaf" }

!llvm.module.flags = !{!0}
!0 = !{i32 1, !"wchar_size", i32 4}
