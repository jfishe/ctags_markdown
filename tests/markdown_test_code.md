---
title: Code Tags
tags:
  - realdoc
---

:real-first:

```yaml
---
tags:
  - false-doc
---
:false-yaml:
```

:real-after-yaml:

~~~~text
```
:false-tilde-1:
~~~
:false-tilde-2:
~~~~

:real-after-tilde:

````markdown
```markdown
:false-nested-1:
```
:false-nested-2:
````

:real-after-nested:

- List item

  ```bash
  echo :false-list:
  ```

- ```bash
  echo :false-marker:
  ```

- :real-list:

> ```text
> :false-quote:
> ```
>
> :real-quote:

Spans `:false-span-1:` and `` ` :false-span-2: `` and ```:false-span-3:``` :real-span:

Unmatched ` backtick :real-unmatched:

---

:real-after-break:

| Column |
| ------ |
| cell   |

:real-after-table:

```text
:false-unclosed:
