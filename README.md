# Example control for the Pollen Robotics "AmazingHand" (a.k.a. AH!)

## How to use:
- Install Rust: https://www.rust-lang.org/tools/install
- Install uv: https://docs.astral.sh/uv/getting-started/installation/
- Install dora-rs: https://dora-rs.ai/docs/guides/Installation/installing
  - start the daemon: `dora up`

- Clone this repository and in a console from the directory run:
- `uv venv --python 3.12`
- To run the webcam hand tracking demo in simulation only:
  - `dora build dataflow_tracking_simu.yml --uv` (needs to be done only once)
  - `dora run dataflow_tracking_simu.yml --uv`
- To run the webcam hand tracking demo with real hardware:
  - `dora build dataflow_tracking_real.yml --uv` (needs to be done only once)
  - `dora run dataflow_tracking_real.yml --uv`
- To run a simple example to control the finger angles in simulation:
  - `dora build dataflow_angle_simu.yml --uv` (needs to be done only once)
  - `dora run dataflow_angle_simu.yml --uv`


## Hand Setup

![Motors naming](docs/finger.png "Motors naming for each finger")

![Fingers naming](docs/r_hand.png "Fingers naming for each hand")

Be sure to adapt the configuration file [r_hand.toml](AHControl/config/r_hand.toml) for your particular hand.
You can use the software tools located in [AHControl](AHControl).


## Details

- [AHControl](AHControl) contains a dora-rs node to control the motors, along with some useful tools to configure them.
- [AHSimulation](AHSimulation) contains a dora-rs node to simulate the hand and get the inverse kinematics.
- [HandTracking](HandTracking) contains a dora-rs node to track hands from a webcam and use it as target to control AH!.
# 5F_AmazingHand_Demo


## 🛠️ Quick Start (팀원용 환경 구축 및 실행 방법)

이 프로젝트는 `dora-rs` 분산 노드 프레임워크와 `uv` 패키지 매니저를 사용합니다. 
Ubuntu 환경에서 아래 순서대로 실행하면 셋업이 완료됩니다.

### 1. 최초 1회 개발 환경 구축
리포지토리를 클론한 후, `Demo` 디렉토리로 이동하여 셋업 스크립트를 실행합니다.
```bash
cd 5F_AmazingHand_Demo
chmod +x install_dependencies.sh
./install_dependencies.sh

## Start
dora up
dora run dataflow_tracking_simu.yml --uv

만약 에러가 뜨면
dora stop
uv pip install dora-rs==0.5.0 --force-reinstall
dora up
dora run dataflow_tracking_simu.yml --uv