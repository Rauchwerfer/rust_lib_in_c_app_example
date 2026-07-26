#ifndef RUST_LIBS_H
#define RUST_LIBS_H

#ifdef __cplusplus
extern "C" {
#endif

int rust_static_add(int a, int b);
int rust_shared_add(int a, int b);

#ifdef __cplusplus
}
#endif

#endif