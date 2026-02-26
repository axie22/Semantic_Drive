echo "Installing system dependencies and Vulkan..."
apt-get update -y
apt-get install -y software-properties-common libomp5 xdg-user-dirs libvulkan1 vulkan-tools libegl1

echo "Installing Python 3.10 repository..."
add-apt-repository -y ppa:deadsnakes/ppa
apt-get update -y
apt-get install -y python3.10 python3.10-venv python3.10-dev python3.10-distutils

echo "Configuring dummy user for Unreal Engine..."

id -u carla &>/dev/null || useradd -m carla
chmod -R 777 /workspace/carla_sim

echo "Booting the CARLA simulator in the background..."
su carla -c "nohup /workspace/carla_sim/CarlaUE4.sh -RenderOffScreen > /workspace/carla_sim/server.log 2>&1 &"

echo "========================================="
echo "Pod Initialized! Run the following to start coding:"
echo "source /workspace/carla_env/bin/activate"
echo "========================================="