import Nat "mo:base/Nat";
persistent actor {
  var greeting_count : Nat = 0;
  
  public func greet(name : Text) : async Text {
    greeting_count += 1;
    return "Hello, " # name # "! (Greeting #" # Nat.toText(greeting_count) # ")";
  };
}
