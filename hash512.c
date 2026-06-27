/* Snefru Hash512 implementation */
/* Based on Ralph Merkle's Snefru hash function */

#include "snefru.h"

extern WORD32 SBOX[16][256];

/* Forward declaration */
void SetupHash512(void);

#define ROTATE_LEFT(x, n) (((x) << (n)) | ((x) >> (32 - (n))))
#define ROTATE_RIGHT(x, n) (((x) >> (n)) | ((x) << (32 - (n))))

/* Snefru round function */
static void SnefruRound(WORD32 *block, int round)
{
    WORD32 temp;
    int i;
    
    for (i = 0; i < 16; i++) {
        temp = block[i];
        temp = ROTATE_LEFT(temp, 1);
        temp ^= SBOX[i & 15][(block[(i + 1) & 15] ^ round) & 0xFF];
        block[i] = temp;
    }
    
    /* Mix columns */
    for (i = 0; i < 4; i++) {
        WORD32 a = block[i];
        WORD32 b = block[i + 4];
        WORD32 c = block[i + 8];
        WORD32 d = block[i + 12];
        
        block[i] = a ^ b ^ c;
        block[i + 4] = b ^ c ^ d;
        block[i + 8] = c ^ d ^ a;
        block[i + 12] = d ^ a ^ b;
    }
}

void Hash512(WORD32 *m, WORD32 *l, int level, int rounds)
{
    WORD32 block[16];
    int i, j;
    
    /* Initialize block from input l (64 bytes = 16 words) */
    for (i = 0; i < 16; i++) {
        block[i] = l[i];
    }
    
    /* Apply Snefru rounds */
    for (i = 0; i < rounds; i++) {
        SnefruRound(block, i);
    }
    
    /* Output to m (32 bytes = 8 words) */
    /* Take first 8 words */
    for (i = 0; i < 8; i++) {
        m[i] = block[i] ^ block[i + 8];
    }
    
    /* Additional mixing based on level */
    for (i = 0; i < level; i++) {
        for (j = 0; j < 8; j++) {
            m[j] = ROTATE_LEFT(m[j], j + 1);
            m[j] ^= SBOX[j & 15][m[(j + 1) & 7] & 0xFF];
        }
    }
}

