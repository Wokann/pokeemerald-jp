union IeeeDoubleBits
{
    double value;
    unsigned int words[2];
};

int isnan(double x)
{
    union IeeeDoubleBits bits;
    unsigned int high;
    unsigned int low;

    bits.value = x;
    high = bits.words[0] & 0x7FFFFFFF;
    low = bits.words[1];
    low = -low | low;
    high |= low >> 31;
    high = 0x7FF00000 - high;
    return high >> 31;
}
