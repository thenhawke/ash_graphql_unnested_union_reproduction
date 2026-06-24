# 

Sample Query: (note that there is also an issue with the single return queries that are commented out, something in ash seems to want to iterate even though the return isn't an array but that is a separate issue.)
``` json
{
  # singleNestedEmbeddedUnion {
  #   ... on EmbeddedUnionEmbedded {
  #     value {
  #      title 
  #     }
  #   }
  # }
  # singleNestedTypedStructUnion {
  #   ... on NestedUnionTypedStruct {
  #     value {
  #      title 
  #     }
  #   }
  # }
  arrayNestedEmbeddedUnion {
    ... on NestedUnionEmbedded {
      value {
        title
      }
    }
  }
  arrayNestedTypedStructUnion {
    ... on NestedUnionTypedStruct {
      value {
        title
      }
    }
  }
  arrayUnnestedEmbeddedUnion {
    ... on Embedded {
      title
    }
  }
  arrayUnnestedTypedStructUnion {
    ... on TypedStruct {
      title
    }
  }
}

```