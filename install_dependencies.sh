#!/bin/bash
# 에러 발생 시 스크립트 중단
set -e

echo "🚀 [1/4] 시스템 의존성 및 기본 빌드 툴킷 설치 중..."
sudo apt update && sudo apt upgrade -y
sudo apt install git build-essential curl -y

echo "🦀 [2/4] Rust 컴파일러 설치 중..."
if ! command -v cargo &> /dev/null; then
    curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y
    source "$HOME/.cargo/env"
else
    echo "Rust가 이미 설치되어 있습니다."
fi

echo "⚡ [3/4] 패키지 매니저 uv 및 dora-cli 설치 중..."
if ! command -v uv &> /dev/null; then
    curl -LsSf https://astral.sh/uv/install.sh | sh
    source "$HOME/.local/bin/env"
fi

if ! command -v dora &> /dev/null; then
    curl --proto '=https' --tlsv1.2 -sSf https://raw.githubusercontent.com/dora-rs/dora/main/install.sh | bash
fi

echo "🛠️ [4/4] 파이썬 3.12 가상환경 생성 및 노드 패키지 빌드 중..."
# 혹시 남아있을지 모를 충돌 폴더 사전 제거
rm -rf AHSimulation/out

# 가상환경 생성 및 패키지 링크
uv venv --python 3.12
uv pip install dora-rs==0.5.0 --force-reinstall
uv pip install -e HandTracking
uv pip install -e AHSimulation

# dora 데이터플로우 빌드
dora build dataflow_tracking_simu.yml --uv

echo "✅ 모든 개발 환경 세팅이 완료되었습니다!"
echo "💡 실행 방법:"
echo "   1. dora up (다른 터미널 혹은 백그라운드)"
echo "   2. dora run dataflow_tracking_simu.yml --uv"
