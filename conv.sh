#!/bin/bash

# 사용법 안내 함수
usage() {
    echo "Usage:"
    echo "  ./conv utf8 [파일명]  ->  [파일명].utf8.asp 변환 (EUC-KR -> UTF-8)"
    echo "  ./conv euc  [파일명]  ->  [파일명].asp 변환 (UTF-8 -> EUC-KR)"
    exit 1
}

# 인자 개수 확인
if [ "$#" -ne 2 ]; then
    usage
fi

MODE=$1
FILENAME=$2

# 파일 존재 여부 확인
if [ ! -f "$FILENAME" ]; then
    echo "Error: File '$FILENAME' not found."
    exit 1
fi

if [ "$MODE" == "utf8" ]; then
    # 확장자 분리 (예: test.asp -> base: test, ext: asp)
    base="${FILENAME%.*}"
    ext="${FILENAME##*.}"
    TARGET="${base}.utf8.${ext}"
    
    echo "Converting: $FILENAME (EUC-KR) -> $TARGET (UTF-8)"
    iconv -f euc-kr -t utf-8 "$FILENAME" > "$TARGET"

elif [ "$MODE" == "euc" ]; then
    # .utf8 문자열 제거 (예: test.utf8.asp -> test.asp)
    TARGET="${FILENAME//.utf8/}"
    
    # 원본과 대상이 같으면 경고 (변환할 .utf8이 없는 경우 등)
    if [ "$FILENAME" == "$TARGET" ]; then
        TARGET="${FILENAME}.euc"
    fi

    echo "Converting: $FILENAME (UTF-8) -> $TARGET (EUC-KR)"
    iconv -f utf-8 -t euc-kr "$FILENAME" > "$TARGET"

else
    usage
fi

if [ $? -eq 0 ]; then
    echo "Successfully created: $TARGET"
else
    echo "Conversion failed. Please check the file encoding."
fi