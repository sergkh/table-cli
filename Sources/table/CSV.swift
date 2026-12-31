class Csv {
  static func parseLine(_ line: String, delimeter: String) throws -> [String] {
      var chunks = [String]()
      var curChunkBuf = ""

      // A quote can share a Character with a following combining mark.
      let scalars = line.unicodeScalars
      let separator = delimeter.first
      var quoted = false
      var idx = line.startIndex
      while idx < line.endIndex {
        if scalars[idx] == "\"" {
          scalars.formIndex(after: &idx)
          if quoted, idx < line.endIndex, scalars[idx] == "\"" {
            curChunkBuf.append("\"")
            scalars.formIndex(after: &idx)
          } else {
            quoted.toggle()
          }
        } else if quoted {
          curChunkBuf.unicodeScalars.append(scalars[idx])
          scalars.formIndex(after: &idx)
        } else {
          let char = line[idx]
          if char == separator {
            chunks.append(curChunkBuf)
            curChunkBuf = ""
          } else {
            curChunkBuf.append(char)
          }
          line.formIndex(after: &idx)
        }
      }

      chunks.append(curChunkBuf)
      return chunks
  }
}