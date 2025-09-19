#let nomenclature(body) = {
  // Create a custom nomenclature section
  heading("Nomenclature", numbering: none)
  
  // Extract header for later
  let header = table.header(
    [#underline[Symbol]],
    [#underline[Unit]],
    [#underline[Description]]
  )
  
  // Group input arguments into rows (3 elements per row)
  let rows = ()
  let current_row = ()
  let count = 0
  
  for item in body {
    current_row.push(item)
    count += 1
    
    if count == 3 {
      rows.push(current_row)
      current_row = ()
      count = 0
    }
  }
  
  // Helper function to extract sortable text from any content
  let extract_sort_text(content) = {
    if content == none { return "" }
    
    // Convert to string safely for sorting
    let result = ""
    if type(content) == str {
      result = content
    } else if type(content) == type([a]) {
      // Try to safely convert content to string
      result = repr(content)
    } else {
      result = str(content)
    }
    
    return lower(result)
  }
  
  // Sort rows based on description (third element)
  let sorted_rows = rows.sorted(key: row => {
    if row.len() >= 3 {
      extract_sort_text(row.at(2))
    } else {
      ""
    }
  })
  
  // Flatten the sorted rows back into a single array
  let sorted_body = ()
  for row in sorted_rows {
    sorted_body += row
  }
  
  // Create the table with sorted entries
  table(
    columns: (auto, auto, 1fr),
    align: left,
    stroke: none,
    header,
    ..sorted_body
  )
}

#let LaTeX = {
  let A = (
    offset: (
      x: -0.33em,
      y: -0.3em,
    ),
    size: 0.7em,
  )
  let T = (
    x_offset: -0.12em    
  )
  let E = (
    x_offset: -0.2em,
    y_offset: 0.23em,
    size: 1em
  )
  let X = (
    x_offset: -0.1em
  )
  [L#h(A.offset.x)#text(size: A.size, baseline: A.offset.y)[A]#h(T.x_offset)T#h(E.x_offset)#text(size: E.size, baseline: E.y_offset)[E]#h(X.x_offset)X]
}