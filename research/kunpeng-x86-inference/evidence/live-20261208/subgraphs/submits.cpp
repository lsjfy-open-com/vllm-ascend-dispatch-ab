#include <acl/acl.h>
extern "C" int submit_many(unsigned model, const aclmdlDataset *input,
                           aclmdlDataset *output, aclrtStream stream, unsigned n) {
    for (unsigned i=0; i<n; ++i) {
        aclError ret=aclmdlExecuteAsync(model,input,output,stream);
        if(ret!=ACL_SUCCESS) return ret;
    }
    return ACL_SUCCESS;
}
