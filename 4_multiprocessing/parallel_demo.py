# biotech: compute the GC content of several DNA samples in parallel.
import os, random
from multiprocessing import Process


def gc_content(dna):
    percent = (dna.count("G") + dna.count("C")) / len(dna) * 100
    print(f"process {os.getpid()}: GC = {percent:.1f}%")


if __name__ == "__main__":
    samples = ["".join(random.choices("ACGT", k=1_000_000)) for _ in range(4)]
    processes = [Process(target=gc_content, args=(dna,)) for dna in samples]
    for p in processes:
        p.start()
    for p in processes:
        p.join()
