<!--hyperfine --runs 10 --export-csv temp.csv "<Command_for_executing_program>" && node -e 'const fs = require("fs"); const lines = fs.readFileSync("temp.csv", "utf8").trim().split("\n"); const res = [lines[0], ...lines.slice(1).map(l => { const c = l.split(","); return [c[0], ...c.slice(1).map(n => (parseFloat(n) * 1000).toFixed(4))].join(","); })]; fs.writeFileSync("resultados_um.csv", res.join("\n")); fs.unlinkSync("temp.csv");'-->

# Performance Comparison of Interpreted Languages

## Introduction
In the world of programming, the choice of language can significantly impact performance. This repository aims to evaluate and compare the execution times of various interpreted languages to provide insights for developers and break language stereotypes that may exist.

## Algorithms Implemented
To evaluate the performance, two algorithms were implemented in each language:

1. **Insertion Sort**: This algorithm sorts an array of numbers in ascending order using the insertion sort method. It has a complexity of O(n²).
2. **Mode Calculation**: This algorithm calculates the mode (the most frequently occurring number) within the array. In most of the implementations here, this algorithm has a complexity of O(n).

> **Note:** Çb does not have associative array structures (such as hash tabes or dictionaries) as it is a programming language designed to be minimalistic so as not to intimidate beginners. Therefore, the implementation of the mode calculation algorithm had to be of complexity O(n²).

### Performance Evaluation Methodology:
- Each algorithm is executed 10 times via the benchmarking software [hyperfine](https://github.com/sharkdp/hyperfine) with arrays of increasing sizes: 50, 250, and 1000 numbers - each one with two decimal places.
> **Note**: The time for initializing the interpreters, reading the files and printing the output is included to represent a more realistic scenario. For Java, the source code was pre-compiled into JVM bytecode (.class) prior to measurement so that only runtime initialization and execution were timed.
- The average execution time and standard deviation are calculated for each set of runs.
- The collected data is used to generate two comparative graphs for each algorithm, visualizing performance differences across languages.

> **Note**: Some of the languages included in this comparison—such as **Java, JavaScript, and Ruby**—are not strictly tree-walk interpreters. Java compiles source code into bytecode before running on the JVM, and modern runtimes for Java, JavaScript (V8/JavaScriptCore), and Ruby (YJIT) utilize **JIT (Just-In-Time) compilation** to dynamically compile performance-intensive loops into native machine code.

<br>

### Running the Benchmarks

To make reproducing these benchmarks easier without manually installing every interpreter and tool, this repository includes a pre-configured **Dev Container** (`.devcontainer/`) with `hyperfine`, `gawk`, and recent versions of Node.js, Python, Ruby, and Java.

**How to use it:**
1. Ensure you have [Docker](https://docker.com) and [VS Code](https://visualstudio.com) with the [Dev Containers extension](https://visualstudio.com) installed.
2. Clone this repository and open the folder in VS Code.
3. Via the Command Palette (`Ctrl+Shift+P` -> **Dev Containers: Reopen in Container**), reopen the project inside the container.
4. Once the build finishes, all tools will be ready to run the benchmark commands directly from the integrated terminal.

To reproduce the measurements and automatically convert the `hyperfine` output from seconds to milliseconds:

```bash
hyperfine --runs 10 --export-csv temp.csv "<command>" && node -e '
    const fs = require("fs"); 
    const lines = fs.readFileSync("temp.csv", "utf8").trim().split("\n"); 
    
    const res = [
        lines[0], 
        ...lines.slice(1).map(l => { 
            const c = l.split(","); 
            return [
                c[0], 
                ...c.slice(1).map(n => n !== "" && !isNaN(n) ? (parseFloat(n) * 1000).toFixed(4) : n)
            ].join(","); 
        })
    ];
    fs.writeFileSync("results.csv", res.join("\n")); 
    fs.unlinkSync("temp.csv");'
```

<br>

### Smallest load

**Figure 1** - Execution time of interpreters while sorting 50 numbers.

<img src="./src/sort-50.png" alt="Sorting 50 Numbers" width="700" />

<br>

**Figure 2** - Execution time of interpreters while calculation the mode of 50 numbers.

<img src="./src/mode-50.png" alt="Mode of 50 Numbers" width="700" />

<br>

*Ruby along with Java display bigger execution times and standard deviations (respectively 9.8ms and 4,98ms). That is due to them operating with heavier virtual machines (YARV and JVM), that aren't as optimized as Node's V8. Furthermore, Bash, even when calling an external program such as AWK, is compiled directly into C for the operating system. It does not need to allocate complex memory heaps, initialize garbage collectors, or compile standard libraries into bytecode before reading the first line of code.*

<br>

### Medium load

**Figure 3** - Execution time of interpreters while sorting 250 numbers.

<img src="./src/sort-250.png" alt="Sorting 250 Numbers" width="700" />

<br>

**Figure 4** - Execution time of interpreters while calculation the mode of 250 numbers.

<img src="./src/mode-250.png" alt="Mode of 250 Numbers" width="700" />

<br>

*With 250 elements, established languages ​​maintain nearly constant execution times compared to the previous scenario, as the fixed cost of initializing their environments continues to dominate the total time, given the low volume of operations. With Çb it is a little different, with the average execution times increasing by 48.4% with the sorting and by 46.8% with the mode, showing that the cost of AST interpretation begins to manifest at higher loads.*

<br>

### Biggest load

**Figure 5** - Execution time of interpreters while sorting 1000 numbers.

<img src="./src/sort-1000.png" alt="Sorting 1000 Numbers" width="700" />

<br>

**Figure 6** - Execution time of interpreters while calculation the mode of 1000 numbers.

<img src="./src/mode-1000.png" alt="Mode of 1000 Numbers" width="700" />

<br>

*In the scenarios with 1,000 elements, the divergence between the times taken for sorting and for calculating the mode becomes notable in the established programming languages. Python, for example, records an average of 21.07ms (standard deviation of 2.02ms) for sorting, compared to 14.57ms (deviation of 1ms) for finding the mode. Çb is an exception because both algorithms implemented in it have a complexity of O(n²).*

<br>

Additionally, as a complement to our performance testing, we’ve implemented an algorithm that checks whether a given matrix is an identity matrix, which we used to compare the efficiency of different versions of our interpreter.

> **Note:** Hyperfine was omitted here because earlier Çb releases ran on different Bun versions (TypeScript runtime used to run Çb's interpreter code); Çb's internal timer was used instead to isolate interpreter performance.

<br>

**Figure 7** - Comparison of execution time between different versions of Çb when verifying the identity of a 3x3 matrix.

<img src="./src/versoes.png" alt="Speed comparison of Çb versions" width="600" />

The interpreter got a lot faster in version 0.7.8 as we made the interpreter capable of reading smaller files faster at the expense of reading multiple files or very large files less efficiently.

In 1.3.0 three main optimizations were implemented:
- Instead of creating new temporary objects for every operation, the interpreter began reusing single instances for constant values ​​(such as **null**, **true**, and **false**).
- Cloning return values (in return statements and at the end of functions) ​​only when necessary.
- Reusing the same local scope throughout loop iterations instead of creating one for each iteration and then deleating it.

<br>

## System Specifications
It is important to remember that all tests were carried out on the following system:
- **Model**: ASUSTeK COMPUTER INC. Vivobook_ASUSLaptop X1605ZA_X1605ZA
- **Processor**: Intel Core i7
- **RAM**: 8GB
- **OS**: Debian 12.7

## More about our interpreter
In case Çb caught your attention, feel free to explore our [GitHub Organization](https://github.com/cedilha-lang) and our [official website](https://cedilha-web-site-vercel.vercel.app/)!

### Academic Context
These data are part of an ongoing study on the development of Çb, as soon as the article is published, it will be available [here]().

## Contributions
Contributions and suggestions for additional languages or algorithms are welcome!
