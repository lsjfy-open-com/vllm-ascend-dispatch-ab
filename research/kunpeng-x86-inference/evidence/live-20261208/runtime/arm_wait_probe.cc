#ifndef __aarch64__
#error AArch64 experiment only
#endif
// Isolate publication of producer/consumer indices. No device, allocator or eventfd.
#include <atomic>
#include <chrono>
#include <cstdio>
#include <cstdlib>
#include <thread>
#include <sched.h>
#include <array>
static void pin(int cpu) {
    cpu_set_t set; CPU_ZERO(&set); CPU_SET(cpu,&set);
    if(sched_setaffinity(0,sizeof(set),&set)) std::abort();
}
template<size_t Alignment> struct alignas(Alignment) Index {std::atomic<unsigned> value{0};};
template<size_t Alignment, bool Hint=false> static void measure(int owner, int consumer, int rep) {
    struct alignas(64) Indices {Index<Alignment> read,write;} indices;
    alignas(64) std::array<unsigned,256> data{};
    std::atomic<bool> ready{false},go{false};
    constexpr unsigned n=2000000;
    std::thread t([&]{
        pin(consumer); ready.store(true);
        while(!go.load()) {}
        for(unsigned i=0;i<n;++i){
            while(indices.write.value.load(std::memory_order_acquire)==i) { if constexpr (Hint) asm volatile("yield"); }
            if(data[i%256]!=i) std::abort();
            indices.read.value.store(i+1,std::memory_order_release);
        }
    });
    while(!ready.load()) {}
    auto start=std::chrono::steady_clock::now(); go.store(true);
    for(unsigned i=0;i<n;++i){
        while(i-indices.read.value.load(std::memory_order_acquire)>=256) { if constexpr (Hint) asm volatile("yield"); }
        data[i%256]=i;
        indices.write.value.store(i+1,std::memory_order_release);
    }
    t.join();
    double ns=std::chrono::duration<double,std::nano>(std::chrono::steady_clock::now()-start).count()/n;
    std::printf("%d,%zu,%.3f\n",rep,size_t(Hint),ns);
}
int main(int argc,char** argv){
    if(argc!=3) return 2;
    int a=std::atoi(argv[1]),b=std::atoi(argv[2]); pin(a);
    for(int rep=0;rep<=8;++rep){
        if(rep%2){measure<64,true>(a,b,rep); measure<64>(a,b,rep);}
        else {measure<64>(a,b,rep); measure<64,true>(a,b,rep);}
    }
}
