#time
open System
open System.IO
open System.Text.RegularExpressions
open System.Linq
open System.Collections.Generic

let day = 1

let getTestInput (day:int) =
    let filename = Path.Combine(__SOURCE_DIRECTORY__, $"Input/TestDay{day:D2}.txt")
    File.ReadAllLines(filename)

let getInput (day:int) =
    let filename = Path.Combine(__SOURCE_DIRECTORY__, $"Input/Day{day:D2}.txt")
    File.ReadAllLines(filename)

let (|Match|_|) (pat: string) (inp: string) =
    let m = Regex.Match(inp, pat)
    if m.Success then Some(List.tail [ for g in m.Groups -> g.Value ]) else None

// part 1
// getTestInput day
getInput day
|> Array.map int
|> Array.countBy id 
|> Array.sortByDescending snd
|> Array.take 3
|> Array.fold (fun mult (boxId, _) -> mult * boxId) 1

// part 2
// getTestInput day
getInput day
|> Array.map int
|> Array.countBy id 
|> Array.sortBy snd
|> Array.take 3
|> Array.fold (fun mult (boxId, _) -> mult * boxId) 1
