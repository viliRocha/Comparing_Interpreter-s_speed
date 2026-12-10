<!--hyperfine --runs 10 --export-csv temp.csv "node ./JS-Node/Algo1.js" && node -e 'const fs = require("fs"); const lines = fs.readFileSync("temp.csv", "utf8").trim().split("\n"); const res = [lines[0], ...lines.slice(1).map(l => { const c = l.split(","); return [c[0], ...c.slice(1).map(n => (parseFloat(n) * 1000).toFixed(4))].join(","); })]; fs.writeFileSync("resultados_um.csv", res.join("\n")); fs.unlinkSync("temp.csv");'>

# Performance Comparison of Interpreted Languages

## Introduction
In the world of programming, the choice of language can significantly impact performance. This repository aims to evaluate and compare the execution times of various interpreted languages to provide insights for developers and break language stereotypes that may exist.

## Algorithms Implemented
To evaluate the performance, two algorithms were implemented in each language:

1. **Insertion Sort**: This algorithm sorts an array of numbers in ascending order using the insertion sort method. It has a complexity of O(n²).
2. **Mode Calculation**: This algorithm calculates the mode (the most frequently occurring number) within the array. In most of the implementations here, this algorithm has a complexity of O(n).

> **Note:** Çb does not have associative array structures (such as hash tabes or dictionaries) tables as it is a programming language designed to be minimalistic so as not to intimidate beginners. Therefore, the implementation of the mode calculation algorithm had to be of complexity O(n²).

### Performance Evaluation Methodology:
- Each algorithm is executed 10 times with arrays of increasing sizes: 50, 250, and 1000 numbers.
> **Note**: The time for reading the files and printing the output is included to represent a more realistic scenario
- The average execution time and standard deviation are calculated for each set of runs.
- The collected data is used to generate two comparative graphs for each algorithm, visualizing performance differences across languages.

> **Note**: Some of the languages included in this comparison—such as **Java, JavaScript, and Ruby**—are not strictly tree-walk interpreters. Java compiles source code into bytecode before running on the JVM, and modern runtimes for Java, JavaScript (V8/JavaScriptCore), and Ruby (YJIT) utilize **JIT (Just-In-Time) compilation** to dynamically compile performance-intensive loops into native machine code.

<img src="./src/sort-50.png" alt="Sorting 50 Numbers" width="700" />

*Ruby shows a significant gap between its maximum and minimum execution times, indicating variability in performance.*

<img src="./src/mode-50.png" alt="Mode of 50 Numbers" width="700" />

*All languages, except Java, take longer to calculate the mode than sorting, highlighting Java's efficiency in this task.*

<img src="./src/sort-250.png" alt="Sorting 250 Numbers" width="700" />

*Most JIT-compiled languages begin to leverage their optimization algorithms effectively at this size.*

<img src="./src/mode-250.png" alt="Mode of 250 Numbers" width="700" />

*JavaScript and Python struggle more with mode calculation compared to their sorting performance, indicating potential inefficiencies.*

<img src="./src/sort-1000.png" alt="Sorting 1000 Numbers" width="700" />

*The trends remain consistent; slower languages continue to lag, while faster ones maintain their speed, barely visible on the graph.*

<img src="./src/mode-1000.png" alt="Mode of 1000 Numbers" width="700" />

*Interpreters like Çb, Bash, and even Java exhibit nearly linear scaling in execution times, demonstrating consistent performance.*

Additionally, as a complement to our performance testing, we’ve implemented an algorithm that checks whether a given matrix is an identity matrix, which we used to compare the efficiency of different versions of our interpreter:

<img src="./src/versoes.png" alt="Speed comparison of Çb versions" width="600" />

*The interpreter got a lot faster in version 0.7.8 as we made the interpreter capable of reading smaller files faster at the expense of reading multiple files or very large files less efficiently.*

## System Specifications
It is important to remember that all tests were carried out on the following system:
- **Model**: ASUSTeK COMPUTER INC. Vivobook_ASUSLaptop X1605ZA_X1605ZA
- **OS**: Debian 12.7

## More about our interpreter
In case Çb's idea caught your attention, feel free to explore our [GitHub Organization](https://github.com/cedilha-lang) and our [official website](https://cedilha-web-site-vercel.vercel.app/)!

## Contributions
Contributions and suggestions for additional languages or algorithms are welcome!