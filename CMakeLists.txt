cmake_minimum_required(VERSION 3.8)

project(mocube_msgs)

find_package(ament_cmake REQUIRED)
find_package(rosidl_default_generators REQUIRED)
find_package(action_msgs REQUIRED)
find_package(geometry_msgs REQUIRED)

rosidl_generate_interfaces(${PROJECT_NAME}
  "msg/Vector2.msg"
  "msg/IrReceiver.msg"
  "msg/ServoStatus.msg"
  "msg/Module.msg"
  "msg/Modules.msg"
  "msg/ServoCommand.msg"
  "msg/ServoCommands.msg"
  "msg/GridPosition.msg"
  "msg/ModuleState.msg"
  "msg/ModuleStates.msg"
  "msg/VisionPosition.msg"
  "msg/VisionPositions.msg"
  "msg/MeasuredAxes.msg"
  "msg/MeasuredStates.msg"
  "srv/SetGridPositions.srv"
  "srv/CalibrateImu.srv"
  "action/ExecuteMove.action"
  DEPENDENCIES action_msgs geometry_msgs
)

ament_export_dependencies(rosidl_default_runtime)

ament_package()