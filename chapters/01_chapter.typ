#import "../common/common.typ": mainColor
#import "../common/commonSlide.typ": hint, slide
#import "@preview/dtree:0.1.1": dtree
#import "@preview/zebra:0.1.0": qrcode

#let fillColor = green

#let memFig() = {
  figure(
    kind: image,
    caption: "Computer memory representation",
    text()[
      #v(1em)
      *High memory address*
      #grid(
        stroke: black,
        columns: 50%,
        [
          #v(1em)
          Other regions...
          #v(1em)
        ],
        [
          #v(1em)
          *Stack*
          #v(1em)
        ],
        [
          #v(3em)
        ],
        [
          #v(1em)
          *Heap*
          #v(1em)
        ],
        [
          #v(1em)
          Other regions...
          #v(1em)
        ]
      )
      *Low memory address*
    ],
  )

  place(dx: 48%, dy: -55%)[
    #text(size: 2em)[$arrow.b.filled$]
  ]

  place(dx: 48%, dy: -44%)[
    #text(size: 2em)[$arrow.t.filled$]
  ]
}

#let superblockTypesImg(display, capt) = {
  let colsize = 2em

  figure(
    kind: image,
    caption: capt,
    text()[
      #v(3em)
      *Superblock*
      #grid(
        stroke: 3pt + black,
        columns: 50%,
        grid.cell(fill: if display.at(4) == 1 { fillColor } else { none })[
          #v(colsize)
        ],
        grid.cell(fill: if display.at(3) == 1 { fillColor } else { none })[
          #v(colsize)
        ],
        grid.cell(fill: if display.at(2) == 1 { fillColor } else { none })[
          #v(colsize)
        ],
        grid.cell(fill: if display.at(1) == 1 { fillColor } else { none })[
          #v(colsize)
        ],
        grid.cell(fill: if display.at(0) == 1 { fillColor } else { none })[
          #v(colsize)
        ],
      )
    ],
  )
}

#let memAllocSeq(display, capt) = {
  figure(
    kind: image,
    caption: capt,
    text()[
      #v(3em)
      *The Heap*
      #grid(
        stroke: 3pt + black,
        columns: 50%,
        [
          #v(2em)

        ],
        [
          #v(2em)
        ],
        [
          #if (display.at(2) == 1) {
            grid(
              columns: (50%, 50%),
              [
                #move(dx: 1%)[
                  #rect(width: 99%, height: 2em, fill: fillColor)[]
                ]
              ],
              [
                #rect(width: 99%, height: 2em, fill: mainColor)[]
              ],
            )
            place(dx: 48%, dy: -1.5em)[#text(size: 2em)[*?*]]
          } else {
            rect(width: 99%, height: 2em)[]
          }
        ],
        [
          #v(0.1em)
          #if (display.at(1) == 1) {
            rect(width: 99%, height: 1.9em, fill: fillColor)[]
          } else {
            rect(width: 99%, height: 2em)[]
          }
          #v(0.1em)
        ],
        [
          #if (display.at(0) == 1) {
            rect(width: 99%, height: 2em, fill: fillColor)[]
          } else {
            rect(width: 99%, height: 2em)[]
          }
        ],
      )
    ],
  )
}

#slide("Overview")[
  #set list(
    marker: (
      [
        #v(-0.3em)
        #image("../img/part1/icon-park-outline--chip.svg", width: 1.3em)
      ],
    ),
    marker-align: left + horizon,
  )

  #set text(1.2em)
  #show link: set text(fill: mainColor)

  #align(horizon)[
    #grid(
      columns: (45%, 55%),
      align: (x, y) => {
        if (x == 0) {
          left
        } else {
          center + horizon
        }
      },
      [
        - #link(label("intro"))[Introduction]
        - #link(label("struct"))[Alghorithm structures]
        - #link(label("alloc"))[The allocation algorithm]
        - #link(label("free"))[Freeing blocks]
        - #link(label("performance"))[Performance of the new algorithm]
        - #link(label("extra"))[Additional material]
      ],
      [
        #qrcode("https://github.com/ConcLab/Docs/releases/download/v1.0/presentation.pdf", width: 6.5em)
        #text(size: 1em)[
          #show link: set text(fill: blue, weight: "bold")
          You can download a copy of this presentation at:
          #link("https://github.com/ConcLab/Docs/releases/v1.0")
        ]
      ],
    )

  ]
]

#slide([Introduction])[
  #set align(center + horizon)
  #set text(size: 1.7em)
  == Introduction <intro>
]

#slide("Introduction to memory allocation (1/8)")[
  #grid(
    columns: (50%, 50%),
    align: (x, y) => {
      if (x == 0) {
        left
      } else {
        center + horizon
      }
    },
    [
      #set text(size: 1.1em)
      - Upon variable definition, a space in memory is reserved
        - Called the *Stack* region
        - Grows from *high to lower* addresses
    ],
    [
      #v(50%)
      #memFig()
      #v(50%)
    ],
  )
]

#slide("Introduction to memory allocation (2/8)")[
  #grid(
    columns: (50%, 50%),
    align: (x, y) => {
      if (x == 0) {
        left
      } else {
        center + horizon
      }
    },
    [
      #set text(size: 1.1em)
      - Upon variable definition, a space in memory is reserved
        - Called the *Stack* region
        - Grows from *high to lower* addresses

      - *Optimal* for fixed size variables
        - *Integers*, *Booleans*, etc.

    ],
    [
      #v(50%)
      #memFig()
      #v(50%)
    ],
  )
]

#slide("Introduction to memory allocation (3/8)")[
  #grid(
    columns: (50%, 50%),
    align: (x, y) => {
      if (x == 0) {
        left
      } else {
        center + horizon
      }
    },
    [
      #set text(size: 1.1em)
      - Upon variable definition, a space in memory is reserved
        - Called the *Stack* region
        - Grows from *high to lower* addresses

      - *Optimal* for fixed size variables
        - *Integers*, *Booleans*, etc.

      - *Not usable* when size is *unknown*
        - *List*, *Sets*, etc.

    ],
    [
      #v(50%)
      #memFig()
      #v(50%)
    ],
  )
]

#slide("Introduction to memory allocation (4/8)")[
  #grid(
    columns: (50%, 50%),
    align: (x, y) => {
      if (x == 0) {
        left
      } else {
        center + horizon
      }
    },
    [
      #set text(size: 1.1em)
      - Upon variable definition, a space in memory is reserved
        - Called the *Stack* region
        - Grows from *high to lower* addresses

      - *Optimal* for fixed size variables
        - *Integers*, *Booleans*, etc.

      - *Not usable* when size is *unknown*
        - *List*, *Sets*, etc.

      - A special region of the memory is available for *arbitrary* allocations:
        - Called the *Heap* region
        - Lower to higher addresses
        - Not directly usable in every language
    ],
    [
      #v(50%)
      #memFig()
      #v(50%)
    ],
  )
]

#slide("Introduction to memory allocation (5/8)")[
  #grid(
    columns: (50%, 50%),
    align: (x, y) => {
      if (x == 0) {
        left
      } else {
        center + horizon
      }
    },
    [
      #set text(size: 1.054em)
      - For example, in C, a thread may ask for a portion of the Heap by invoking the *malloc* function

      - *Malloc* allocate the specified size block from the Heap and returns a *pointer* of the base of such region
        - A *pointer* is just a variable containing a memory address

    ],
    [
      #v(50%)
      #memAllocSeq((0, 0, 0), "Heap allocation - Empty Heap")
      #v(50%)
    ],
  )
]

#slide("Introduction to memory allocation (6/8)")[
  #grid(
    columns: (50%, 50%),
    align: (x, y) => {
      if (x == 0) {
        left
      } else {
        center + horizon
      }
    },
    [
      #set text(size: 1.054em)
      - In *C*, the *malloc* function can be used

      - *Malloc* allocate the specified size block from the Heap and returns a *pointer* of the base of such region
        - A *pointer* is just a variable containing a memory address

      - Example: thread asks a 16 bytes block, 16 bytes are allocated and, supposing it's the first malloc invocation, 0x0 is returned
        - 16 bytes from the base address are allocated
    ],
    [
      #v(50%)
      #memAllocSeq((1, 0, 0), "Heap allocation - Thread 1 allocate the first block")
      #v(50%)
    ],
  )
]

#slide("Introduction to memory allocation (7/8)")[
  #grid(
    columns: (50%, 50%),
    align: (x, y) => {
      if (x == 0) {
        left
      } else {
        center + horizon
      }
    },
    [
      #set text(size: 1.054em)
      - For example, in C, a thread may ask for a portion of the Heap by invoking the *malloc* function

      - *Malloc* allocate the specified size block from the Heap and returns a *pointer* of the base of such region
        - A *pointer* is just a variable containing a memory address

      - Example: thread asks a 16 bytes block, 16 bytes are allocated and, supposing it's the first malloc invocation, 0x0 is returned
        - 16 bytes from the base address are allocated

      - *Works* with only *one thread*
        - Heap allocated sequentially
    ],
    [
      #v(50%)
      #memAllocSeq((1, 1, 0), "Heap allocation - Thread 1 allocate the second block")
      #v(50%)
    ],
  )
]

#slide("Introduction to memory allocation (8/8)")[
  #grid(
    columns: (50%, 50%),
    align: (x, y) => {
      if (x == 0) {
        left
      } else {
        center + horizon
      }
    },
    [
      #set text(size: 1.054em)
      - For example, in C, a thread may ask for a portion of the Heap by invoking the *malloc* function

      - *Malloc* allocate the specified size block from the Heap and returns a *pointer* of the base of such region
        - A *pointer* is just a variable containing a memory address

      - Example: thread asks a 16 bytes block, 16 bytes are allocated and, supposing it's the first malloc invocation, 0x0 is returned
        - 16 bytes from the base address are allocated

      - *Works* with only *one thread*
        - Heap allocated sequentially

      - Multiple thread are running, multiple problems:
        - *Heap* becomes a *contended* region
    ],
    [
      #v(50%)
      #memAllocSeq((1, 1, 1), "Heap allocation - Threads conflict into allocating a block")
      #v(50%)
    ],
  )
]

#slide("2004 Available Solutions (1/4)")[
  #grid(
    columns: (50%, 50%),
    align: (x, y) => {
      if x == 0 {
        left + top
      } else {
        center + horizon
      }
    },
    [
      #set text(size: 1.1em)
      - The standard implementation of malloc has, in many systems, a lazy solution
        - A _beautiful_ *lock* is acquired upon malloc
          invocation
    ],
    [
      #image("../img/part1/mdi--lock.svg", width: 20%)
    ],
  )
]

#slide("2004 Available Solutions (2/4)")[
  #grid(
    columns: (50%, 50%),
    align: (x, y) => {
      if x == 0 {
        left + top
      } else {
        center + horizon
      }
    },
    [
      #set text(size: 1.1em)
      - The standard implementation of malloc has, in many systems, a lazy solution
        - A _beautiful_ *lock* is acquired upon malloc
          invocation
    ],
    [
      #image("../img/part1/mdi--lock.svg", width: 20%)
    ],
  )

  #set text(size: 1.1em)
  #align(center)[*Two alternative were available*]
  #grid(
    columns: (50%, 50%),
    align: left,
    [
      #align(center)[*Ptmalloc*]
      - Created by Wolfram Gloger, based on an allocator created by Doug Lea
      - Better solution, however:
        - Producer-consumer pattern is problematic
        - Memory always returned to the owner (*Blowup problem*)
    ],
    [

    ],
  )
]

#slide("2004 Available Solutions (3/4)")[
  #grid(
    columns: (50%, 50%),
    align: (x, y) => {
      if x == 0 {
        left + top
      } else {
        center + horizon
      }
    },
    [
      #set text(size: 1.1em)
      - The standard implementation of malloc has, in many systems, a lazy solution
        - A _beautiful_ *lock* is acquired upon malloc
          invocation
    ],
    [
      #image("../img/part1/mdi--lock.svg", width: 20%)
    ],
  )

  #set text(size: 1.1em)
  #align(center)[*Two alternative were available*]
  #grid(
    columns: (50%, 50%),
    align: left,
    [
      #align(center)[*Ptmalloc*]
      - Created by Wolfram Gloger, based on an allocator created by Doug Lea
      - Better solution, however:
        - Producer-consumer pattern is problematic
        - Memory always returned to the owner (*Blowup problem*)
    ],
    [
      #align(center)[*Hoard*]
      - Created by Emery D. Berger, Kathryn S. McKinley, Robert D. Blumofe, Paul R. Wilson
      - Tries to solve the *Blowup problem* while achieving better results
      - Still some scalability issues on producer-consumer pattern
    ],
  )

]

#slide("2004 Available Solutions (4/4)")[
  #grid(
    columns: (50%, 50%),
    align: (x, y) => {
      if x == 0 {
        left + top
      } else {
        center + horizon
      }
    },
    [
      #set text(size: 1.1em)
      - The standard implementation of malloc is, \ in many systems, *not thread-safe*
        - A _beautiful_ *lock* is acquired upon malloc \
          invocation
    ],
    [
      #image("../img/part1/mdi--lock.svg", width: 20%)
    ],
  )
  #set text(size: 1.1em)
  #align(center)[*Two alternative were available*]
  #grid(
    columns: (50%, 50%),
    align: left,
    [
      #align(center)[*Ptmalloc*]
      - Created by Wolfram Gloger, based on an allocator created by Doug Lea
      - Better solution, however:
        - Producer-consumer pattern is problematic
        - Memory always returned to the owner (*Blowup problem*)
    ],
    [
      #align(center)[*Hoard*]
      - Created by Emery D. Berger, Kathryn S. McKinley, Robert D. Blumofe, Paul R. Wilson
      - Tries to solve the *Blowup problem* while achieving better results
      - Still some scalability issues on producer-consumer pattern
    ],
  )

  #align(center)[Despite the differences, a common problem: *both still use locks!*]
]

#slide("Goals (1/3)")[
  #text(size: 1.1em)[The *algorithm* should:]
  #align(top)[
    #grid(
      columns: (40%, 60%),
      inset: 0.5em,
      align: (x, y) => {
        if x == 0 {
          left + top
        } else {
          center + horizon
        }
      },
      [
        #set text(size: 1.1em)
        - *Avoid locks*, preserving:
          - *Concurrent* access
          - No *deadlocks* and *livelocks*
      ],
      [
      ],
    )
  ]
]

#slide("Goals (2/3)")[
  #text(size: 1.1em)[The *algorithm* should:]
  #align(top)[
    #grid(
      columns: (40%, 60%),
      inset: 0.5em,
      align: (x, y) => {
        if x == 0 {
          left + top
        } else {
          center + horizon
        }
      },
      [
        #set text(size: 1.1em)
        - *Avoid locks*, preserving:
          - *Concurrent* access
          - No *deadlocks* and *livelocks*


        - Only widely available instructions
          - *CAS* or *LL/SC*
          - the _first_ can be implemented with the _second_
      ],
      [
        #hint(
          [
            *Note on LL/SC*
            #grid(
              columns: (50%, 50%),
              align: (x, y) => {
                if (y == 0) {
                  center + horizon
                } else {
                  left + top
                }
              },
              [*LL*], [*SC*],
              [
                #v(1em)
                ```
                func LL(addr) {
                  flag(addr)=thread_id
                  return mem[addr]
                }
                ```
              ],
              [
                #v(1em)
                ```
                func SC(addr,val) {
                  if(flag(addr)==thread_id) {
                    mem[addr]=val
                    flag[addr]=null
                    return true
                  }
                  return false
                }
                ```
              ],
            )
          ],
          txtSize: 1em,
        )
      ],
    )
  ]
]

#slide("Goals (3/3)")[
  #text(size: 1.1em)[The *algorithm* should:]
  #align(top)[
    #grid(
      columns: (40%, 60%),
      inset: 0.5em,
      align: (x, y) => {
        if x == 0 {
          left + top
        } else {
          center + horizon
        }
      },
      [
        #set text(size: 1.1em)
        - *Avoid locks*, preserving:
          - *Concurrent* access
          - No *deadlocks* and *livelocks*


        - Only widely available instructions
          - *CAS* or *LL/SC*
          - the _first_ can be implemented with the _second_

        - No specific assumptions
          - Works in the *general case*
      ],
      [
        #hint(
          [
            *Note on LL/SC*
            #grid(
              columns: (50%, 50%),
              align: (x, y) => {
                if (y == 0) {
                  center + horizon
                } else {
                  left + top
                }
              },
              [*LL*], [*SC*],
              [
                #v(1em)
                ```
                func LL(addr) {
                  flag(addr)=thread_id
                  return mem[addr]
                }
                ```
              ],
              [
                #v(1em)
                ```
                func SC(addr,val) {
                  if(flag(addr)==thread_id) {
                    mem[addr]=val
                    flag[addr]=null
                    return true
                  }
                  return false
                }
                ```
              ],
            )
          ],
          txtSize: 1em,
        )
      ],
    )
  ]
]

#slide([Algorithm structures])[
  #set align(center + horizon)
  #set text(size: 1.7em)
  == Algorithm structures <struct>
]

#slide("A Lock-Free Allocator - Structures (1/14)")[
  #grid(
    columns: (50%, 50%),
    align: (x, y) => {
      if (x == 0) {
        left
      } else {
        center + horizon
      }
    },
    [
      #set text(size: 1.06em)
      #set list(spacing: 0.7em)
      - Designed by *Maged M. Michael*
        - *M&S queue* co-author, with *Michael L. Scott*
        - *No locks*
        - *CAS* only
    ],
    [

    ],
  )
]

#slide("A Lock-Free Allocator - Structures (2/14)")[
  #align(center + horizon)[
    #grid(
      columns: (50%, 50%),
      align: (x, y) => {
        if (x == 0) {
          left + top
        } else {
          center + horizon
        }
      },
      [
        #set text(size: 1.06em)
        #set list(spacing: 0.7em)
        - Designed by *Maged M. Michael*
          - *M&S queue* co-author, with *Michael L. Scott*
          - *No locks*
          - *CAS* only
        - Heap divided into *superblocks*
      ],
      [
        #v(50%)
        #figure(
          caption: "Allocator structures - Superblocks",
          image("../img/part1/fig1.svg", width: 60%),
        )
        #v(50%)
      ],
    )
  ]
]

#slide("A Lock-Free Allocator - Structures (3/14)")[
  #align(center + horizon)[
    #grid(
      columns: (50%, 50%),
      align: (x, y) => {
        if (x == 0) {
          left + top
        } else {
          center + horizon
        }
      },
      [
        #set text(size: 1.06em)
        #set list(spacing: 0.7em)
        - Designed by *Maged M. Michael*
          - *M&S queue* co-author, with *Michael L. Scott*
          - *No locks*
          - *CAS* only
        - Heap divided into *superblocks*
        - Superblocks have *descriptors* and divided into *blocks*
          - Each block has the *same* size...
          - ...*Different* superblocks, *different* size
      ],
      [
        #v(50%)
        #figure(
          caption: "Allocator structures - Blocks",
          image("../img/part1/fig2.svg", width: 80%),
        )
        #v(50%)
      ],
    )
  ]
]

#slide("A Lock-Free Allocator - Structures (4/14)")[
  #align(center + horizon)[
    #grid(
      columns: (50%, 50%),
      align: (x, y) => {
        if (x == 0) {
          left + top
        } else {
          center + horizon
        }
      },
      [
        #set text(size: 1.06em)
        #set list(spacing: 0.7em)
        - Designed by *Maged M. Michael*
          - *M&S queue* co-author, with *Michael L. Scott*
          - *No locks*
          - *CAS* only
        - Heap divided into *superblocks*
        - Superblocks have *descriptors* and divided into *blocks*
          - Each block has the *same* size...
          - ...*Different* superblocks, *different* size
        - Superblocks assigned to *size classes*, based on *block size*
      ],
      [
        #v(50%)
        #figure(
          caption: "Allocator structures - Size classes",
          image("../img/part1/fig3.svg", width: 95%),
        )
        #v(50%)
      ],
    )
  ]
]

#slide("A Lock-Free Allocator - Structures (5/14)")[
  #align(center + horizon)[
    #grid(
      columns: (50%, 50%),
      align: (x, y) => {
        if (x == 0) {
          left + top
        } else {
          center + horizon
        }
      },
      [
        #set text(size: 1.06em)
        #set list(spacing: 0.7em)
        - Designed by *Maged M. Michael*
          - *M&S queue* co-author, with *Michael L. Scott*
          - *No locks*
          - *CAS* only
        - Heap divided into *superblocks*
        - Superblocks have *descriptors* and divided into *blocks*
          - Each block has the *same* size...
          - ...*Different* superblocks, *different* size
        - Superblocks assigned to *size classes*, based on *block size*
        - Size class groups *superblocks* into *processor heaps*
          - As many as the *number of processors*
      ],
      [
        #v(50%)
        #figure(
          caption: "Allocator structures - Processor Heaps",
          kind: image,

          text()[
            #dtree(
              size: 1em,
              ```
              Size Class (size 1)
                Processor Heap 0
                Processor Heap 1
              Size Class (size 2)
                Processor Heap 0
                Processor Heap 1
              ```,
            )
          ],
        )
        #v(50%)
      ],
    )
  ]
]

#slide("A Lock-Free Allocator - Structures (6/14)")[
  #align(center + horizon)[
    #grid(
      columns: (50%, 50%),
      align: (x, y) => {
        if (x == 0) {
          left + top
        } else {
          center + horizon
        }
      },
      [
        #set text(size: 1.06em)
        #set list(spacing: 0.7em)
        - Designed by *Maged M. Michael*
          - *M&S queue* co-author, with *Michael L. Scott*
          - *No locks*
          - *CAS* only
        - Heap divided into *superblocks*
        - Superblocks have *descriptors* and divided into *blocks*
          - Each block has the *same* size...
          - ...*Different* superblocks, *different* size
        - Superblocks assigned to *size classes*, based on *block size*
        - Size class groups *superblocks* into *processor heaps*
          - As many as the *number of processors*
        - Each *Processor Heap* has:
          - 0 or 1 *Active superblocks*
          - 0 or 1 *Partial superblocks*
      ],
      [
        #v(50%)
        #figure(
          caption: "Allocator structures - Processor Heaps members",
          kind: image,

          align(left)[
            #dtree(
              size: 1em,
              ```
              Size Class (size 1)
                Processor Heap 0
                  Superblock (active)
                  Superblock (partial)
                Processor Heap 1
                  Superblock (active)
                  Superblock (partial)
              Size Class (size 2)
                Processor Heap 0
                  Superblock (active)
                  Superblock (partial)
                Processor Heap 1
                  Superblock (active)
                  Superblock (partial)
              ```,
            )
          ],
        )
        #v(50%)
      ],
    )
  ]
]

#slide("A Lock-Free Allocator - Structures (7/14)")[
  #grid(
    columns: (50%, 50%),
    inset: 0.2em,
    align: (x, y) => {
      if (x == 0) {
        left + top
      } else {
        center + horizon
      }
    },
    [
      #set text(size: 1.1em)
      #set list(spacing: 0.8em)
      - As mentioned, a *superblock* may be:
        - *Full* - all blocks are allocated;
    ],
    [
      #superblockTypesImg((1, 1, 1, 1, 1), "Superblock - State Full")
    ],
  )
]

#slide("A Lock-Free Allocator - Structures (8/14)")[
  #grid(
    columns: (50%, 50%),
    inset: 0.2em,
    align: (x, y) => {
      if (x == 0) {
        left + top
      } else {
        center + horizon
      }
    },
    [
      #set text(size: 1.1em)
      #set list(spacing: 0.8em)
      - As mentioned, a *superblock* may be:
        - *Full* - all blocks are allocated;
        - *Empty* - all blocks are free;
    ],
    [
      #superblockTypesImg((0, 0, 0, 0, 0), "Superblock - State Empty")
    ],
  )
]

#slide("A Lock-Free Allocator - Structures (9/14)")[
  #grid(
    columns: (50%, 50%),
    inset: 0.2em,
    align: (x, y) => {
      if (x == 0) {
        left + top
      } else {
        center + horizon
      }
    },
    [
      #set text(size: 1.1em)
      #set list(spacing: 0.8em)
      - As mentioned, a *superblock* may be:
        - *Full* - all blocks are allocated;
        - *Empty* - all blocks are free;
        - *Active* - not Full and the last superblock used by a malloc call on that Processor Heap;
    ],
    [
      #superblockTypesImg((1, 1, 1, 1, 0), "Superblock - State Active")
    ],
  )

]

#slide("A Lock-Free Allocator - Structures (10/14)")[
  #grid(
    columns: (50%, 50%),
    inset: 0.2em,
    align: (x, y) => {
      if (x == 0) {
        left + top
      } else {
        center + horizon
      }
    },
    [
      #set text(size: 1.1em)
      #set list(spacing: 0.8em)
      - As mentioned, a *superblock* may be:
        - *Full* - all blocks are allocated;
        - *Empty* - all blocks are free;
        - *Active* - not Full and the last superblock used by a malloc call on that Processor Heap;
        - *Partial* - not Full and *not* the last superblock used by a malloc call on that Processor Heap;
    ],
    [
      #superblockTypesImg((1, 1, 0, 1, 0), "Superblock - State Partial")
    ],
  )

]

#slide("A Lock-Free Allocator - Structures (11/14)")[
  #grid(
    columns: (50%, 50%),
    inset: 0.2em,
    align: (x, y) => {
      if (x == 0) {
        left + top
      } else {
        center + horizon
      }
    },
    [
      #set text(size: 1.1em)
      #set list(spacing: 0.8em)
      - As mentioned, a *superblock* may be:
        - *Full* - all blocks are allocated;
        - *Empty* - all blocks are free;
        - *Active* - not Full and the last superblock used by a malloc call on that Processor Heap;
        - *Partial* - not Full and *not* the last superblock used by a malloc call on that Processor Heap;
      - The *Processor Heap* keeps the reference of one *Active* superblock that became *Partial*
        - All of the other are kept in a *M&S FIFO* queue located in the *Size Class*
    ],
    [
      #v(2em)
      #hint(
        [
          *Note*
          #align(left)[
            A superblock become Partial when:
            - *Thread 1* enters and books a block
            - *Thread 2* enters and tries to book a block but does not succeed
            - *Thread 2* will do the booking on another superblock and set this one as *Active*
            - *Thread 1* notices that *Thread 2* allocated from another superblock, so the superblock of *Thread 2* should be *Active*
            - *Thread 1* sets its superblock as *Partial*
          ]

        ],
        txtSize: 1em,
      )
    ],
  )
]

#slide("A Lock-Free Allocator - Structures (12/14)")[
  #align(center + horizon)[
    #grid(
      columns: (50%, 50%),
      align: (x, y) => {
        if (x == 0) {
          left + top
        } else {
          center + horizon
        }
      },
      [
        #set text(size: 1.05em)
        #set list(spacing: 0.7em)
        *Before continuing, some missing details*:
        - The *Size Class* representation is as expected
      ],
      [
        #v(50%)
        #figure(
          kind: image,
          caption: "Size Class details",
          [
            #image("../img/part1/sizeclass.svg")
          ],
        )
        #v(50%)
      ],
    )
  ]
]

#slide("A Lock-Free Allocator - Structures (13/14)")[
  #align(center + horizon)[
    #grid(
      columns: (40%, 60%),
      align: (x, y) => {
        if (x == 0) {
          left + top
        } else {
          center + horizon
        }
      },
      [
        #set text(size: 1.05em)
        #set list(spacing: 0.7em)
        *Before continuing, some missing details*:
        - The *Size Class* representation is as expected
        - *Processor Heap*, the *Active* superblock has:
          - *Pointer* to the superblock *descriptor*
          - *Credits* section for booking
            - If *n* is set, *n+1* blocks available // give example: 0 has to be valid
      ],
      [
        #v(50%)
        #figure(
          kind: image,
          caption: "Size class and Processor Heap details",
          [
            #grid(
              columns: (50%, 50%),
              [
                #image("../img/part1/sizeclass.svg")
              ],
              [
                #image("../img/part1/ProcHeap.svg", width: 110%)
              ],
            )
          ],
        )
        #v(50%)
      ],
    )
  ]
]

#slide("A Lock-Free Allocator - Structures (14/14)")[
  #align(center + horizon)[
    #grid(
      columns: (40%, 60%),
      align: (x, y) => {
        if (x == 0) {
          left + top
        } else {
          center + horizon
        }
      },
      [
        #set text(size: 1.05em)
        #set list(spacing: 0.7em)
        *Before continuing, some missing details*:
        - The *Size Class* representation is as expected
        - *Processor Heap*, the *Active* superblock has:
          - *Pointer* to the superblock *descriptor*
          - *Credits* section for booking
            - If *n* is set, *n+1* blocks available // give example: 0 has to be valid
        - Superblock *descriptor* has *Anchor*:
          - *Index* of the first available block (*avail*)
          - *Amount* of remaining free blocks (*count*)
          - *State* of the superblock (*state*)
          - *Tag* (prevents *ABA*)
        - *Descriptor* contains *block size*
      ],
      [
        #v(50%)
        #figure(
          kind: image,
          caption: [Size class, Processor Heap and Superblock Descriptor \ details],
          [
            #grid(
              columns: (50%, 50%),
              [
                #image("../img/part1/sizeclass.svg")
              ],
              [
                #image("../img/part1/ProcHeap.svg", width: 110%)
              ],
              grid.cell(colspan: 2)[
                #v(1em)
                #image("../img/part1/Descriptor.svg")
              ],
            )
          ],
        )
        #v(50%)
      ],
    )
  ]
]
