#ifndef SNEFRU_H
#define SNEFRU_H

/* Snefru hash function definitions */
typedef unsigned int WORD32;

/* Initialize Snefru hash function */
void SetupHash512(void);

/* Hash function: 
 * m - 32-byte message buffer (output)
 * l - 64-byte input buffer
 * level - security level (typically 3)
 * rounds - number of rounds (typically 8)
 */
void Hash512(WORD32 *m, WORD32 *l, int level, int rounds);

#endif /* SNEFRU_H */

