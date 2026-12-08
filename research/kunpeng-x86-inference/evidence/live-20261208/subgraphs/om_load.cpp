#include <acl/acl.h>
#include <algorithm>
#include <chrono>
#include <cmath>
#include <cstdio>
#include <fstream>
#include <string>
#include <cstdlib>
#include <vector>

using Clock = std::chrono::steady_clock;
double ms(Clock::time_point start) {
    return std::chrono::duration<double,std::milli>(Clock::now()-start).count();
}
void checked(aclError result, const char* api) {
    if (result != ACL_SUCCESS) {
        std::fprintf(stderr,"%s: %d\n",api,int(result));
        std::exit(1);
    }
}
#define CHECK(call) checked((call),#call)

int run_model(const char *path, size_t tokens, bool from_memory, double init_ms) {
    size_t count=128*tokens;
    uint32_t model;
    std::vector<char> image;
    auto start=Clock::now();
    double read_ms=0;
    if (from_memory) {
        std::ifstream f(path,std::ios::binary|std::ios::ate);
        if (!f) return 2;
        image.resize(static_cast<size_t>(f.tellg()));
        f.seekg(0);
        if (!f.read(image.data(),image.size())) return 2;
        read_ms=ms(start);
        start=Clock::now();
        CHECK(aclmdlLoadFromMem(image.data(),image.size(),&model));
    } else {
        CHECK(aclmdlLoadFromFile(path,&model));
    }
    auto load_ms=ms(start);
    auto desc=aclmdlCreateDesc();
    CHECK(aclmdlGetDesc(desc,model));
    auto bytes=count*sizeof(float);
    if (aclmdlGetNumInputs(desc)!=1 || aclmdlGetNumOutputs(desc)!=1 ||
        aclmdlGetInputSizeByIndex(desc,0)!=bytes || aclmdlGetOutputSizeByIndex(desc,0)!=bytes) return 3;
    void *x,*y;
    CHECK(aclrtMalloc(&x,bytes,ACL_MEM_MALLOC_NORMAL_ONLY));
    CHECK(aclrtMalloc(&y,bytes,ACL_MEM_MALLOC_NORMAL_ONLY));
    auto in=aclmdlCreateDataset(), out=aclmdlCreateDataset();
    auto xin=aclCreateDataBuffer(x,bytes), yout=aclCreateDataBuffer(y,bytes);
    CHECK(aclmdlAddDatasetBuffer(in,xin));
    CHECK(aclmdlAddDatasetBuffer(out,yout));
    std::vector<float> host(count), result(count);
    for(size_t i=0;i<count;i++) host[i]=(int(i%97)-48)/12.f;
    CHECK(aclrtMemcpy(x,bytes,host.data(),bytes,ACL_MEMCPY_HOST_TO_DEVICE));
    std::vector<double> samples;
    for(int i=0;i<101;i++) {
        start=Clock::now();
        CHECK(aclmdlExecute(model,in,out));
        samples.push_back(ms(start));
    }
    CHECK(aclrtMemcpy(result.data(),bytes,y,bytes,ACL_MEMCPY_DEVICE_TO_HOST));
    double error=0;
    for(size_t i=0;i<count;i++) {
        double reference=host[i]/(1.+std::exp(-double(host[i])));
        if (!std::isfinite(result[i])) return 4;
        error=std::max(error,std::abs(result[i]-reference));
    }
    std::sort(samples.begin()+1,samples.end());
    std::printf("{\"tokens\":%zu,\"from_memory\":%d,\"read_ms\":%.4f,\"init_ms\":%.3f,\"load_ms\":%.3f,\"first_ms\":%.3f,\"resident_p50_ms\":%.4f,\"max_abs_error\":%.8g}\n",
                tokens,int(from_memory),read_ms,init_ms,load_ms,samples[0],(samples[50]+samples[51])/2,error);
    CHECK(aclmdlUnload(model));
    CHECK(aclDestroyDataBuffer(xin)); CHECK(aclDestroyDataBuffer(yout));
    CHECK(aclmdlDestroyDataset(in)); CHECK(aclmdlDestroyDataset(out));
    CHECK(aclmdlDestroyDesc(desc));
    CHECK(aclrtFree(x)); CHECK(aclrtFree(y));
    return error<=0.005 ? 0 : 5;
}

int main(int argc,char** argv) {
    if (argc < 3 || (argc-1)%2) return 2;
    auto start=Clock::now();
    CHECK(aclInit(nullptr));
    CHECK(aclrtSetDevice(0));
    double init_ms=ms(start);
    for (int i=1;i<argc;i+=2) {
        auto label=std::string(argv[i+1]);
        auto ret=run_model(argv[i],std::stoul(label),label.back()=='m',i==1?init_ms:0.);
        if(ret) return ret;
    }
    CHECK(aclrtResetDevice(0)); CHECK(aclFinalize());
}
