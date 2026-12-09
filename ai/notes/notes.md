## How to process this file

**Notes to AI assistant:**

* When you process ideas in this file, and implement them successfully (and fully), then mark the point as Processed. If there is ambiguity/doubt, then instead of implementing it, you mark it as "more information needed", and then list your question below it.
* Always analyse, present your thoughts, and plan, and then stop.
* When updating main AGENTS.md protocol, run tests to ensure that it is not broken. Run lints, and necessary format checks. Ensure the file and directory paths links are not broken. Also update any necessary documents, and examples, etc.
* When updating any documentation, ensure that it is written in easy , common human readable plain english language. Ensure that no links are broken.

---


**Processed (2026-12-09)**: The context before and after compaction, and the post-compaction recovery. Delivered as the four-window diagram `docs/slides/diagrams/src/compaction.d2` in the slide deck, the workflow guide, and the README.


Load context and start of work:

```
------
AGENTS.md + Policies + Procedures, etc.
+
Active chat/work session
------


(large free / available memort in context window)


------
```



Just before compaction:

```
------


AGENTS.md, Policies, Procedures
+
long active chat/work session

------
(very small free / available  memory in context window)
------
```

AI triggers compaction.

After compaction (AGENTS.md + policies are gone):

```
------
(just the) Session Summary
------



(large free / available  memory in context window)



------
```


Run post-compaction recorvery procedure:

```
------
Session Summary
+
AGENTS.md + Policies + Procedures, etc.
------



(large free / available  memory in context window) - again



------
```
