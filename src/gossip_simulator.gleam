import gleam/int
import gleam/io
import simple_simulator

pub fn main() -> Nil {
  // For now, use hardcoded arguments for testing
  let args = ["project2", "10", "full", "gossip"]

  case args {
    [_, num_nodes_str, topology_str, algorithm_str] -> {
      case parse_arguments(num_nodes_str, topology_str, algorithm_str) {
        Ok(#(num_nodes, topology, algorithm)) -> {
          io.println("Starting Gossip Protocol Simulation...")
          let convergence_time =
            simple_simulator.run_simulation(num_nodes, topology, algorithm)
          io.println("Simulation completed!")
          io.println(
            "Convergence time: " <> int.to_string(convergence_time) <> " rounds",
          )
        }
        Error(msg) -> {
          io.println("Error: " <> msg)
          print_usage()
        }
      }
    }
    _ -> {
      io.println("Error: Invalid number of arguments")
      print_usage()
    }
  }
}

fn parse_arguments(
  num_nodes_str: String,
  topology_str: String,
  algorithm_str: String,
) -> Result(
  #(Int, simple_simulator.Topology, simple_simulator.Algorithm),
  String,
) {
  case int.parse(num_nodes_str) {
    Ok(num_nodes) -> {
      case parse_topology(topology_str) {
        Ok(topology) -> {
          case parse_algorithm(algorithm_str) {
            Ok(algorithm) -> Ok(#(num_nodes, topology, algorithm))
            Error(msg) -> Error("Invalid algorithm: " <> msg)
          }
        }
        Error(msg) -> Error("Invalid topology: " <> msg)
      }
    }
    Error(_) -> Error("Number of nodes must be an integer")
  }
}

fn parse_topology(
  topology_str: String,
) -> Result(simple_simulator.Topology, String) {
  case topology_str {
    "full" -> Ok(simple_simulator.Full)
    "line" -> Ok(simple_simulator.Line)
    _ -> Error("Topology must be 'full' or 'line'")
  }
}

fn parse_algorithm(
  algorithm_str: String,
) -> Result(simple_simulator.Algorithm, String) {
  case algorithm_str {
    "gossip" -> Ok(simple_simulator.Gossip)
    "push-sum" -> Ok(simple_simulator.PushSum)
    _ -> Error("Algorithm must be 'gossip' or 'push-sum'")
  }
}

fn print_usage() -> Nil {
  io.println("Gossip Protocol Simulator")
  io.println("Usage: project2 <numNodes> <topology> <algorithm>")
  io.println("")
  io.println("Arguments:")
  io.println("  numNodes   - Number of actors in the simulation")
  io.println("  topology   - Network topology (full, line)")
  io.println("  algorithm  - Algorithm to run (gossip, push-sum)")
  io.println("")
  io.println("Examples:")
  io.println("  project2 100 full gossip")
  io.println("  project2 50 line push-sum")
}
