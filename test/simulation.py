import carla
import time

def main():
    print("Connecting to CARLA server...")

    client = carla.Client('localhost', 2000)
    client.set_timeout(10.0)

    world = client.get_world()
    settings = world.get_settings()
    
    settings.synchronous_mode = True
    settings.fixed_delta_seconds = 0.1
    world.apply_settings(settings)
    
    print(f"Successfully connected to Map: {world.get_map().name}")
    print("Synchronous mode enabled at 10Hz.")

    try:
        for i in range(10):
            world.tick()
            print(f"Tick {i+1} complete.")
            time.sleep(0.1)
            
    finally:
        settings.synchronous_mode = False
        world.apply_settings(settings)
        print("Simulation ended. Settings reverted.")

if __name__ == '__main__':
    main()