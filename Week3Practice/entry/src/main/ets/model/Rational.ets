const ZERO = BigInt(0);
const SCALE = BigInt('1000000000000');

export class Rational {
  readonly n: bigint;
  readonly d: bigint;

  private constructor(n: bigint, d: bigint) {
    this.n = n;
    this.d = d;
  }

  static of(n: bigint, d: bigint): Rational {
    if (d === ZERO) {
      throw new Error('分母不能为 0');
    }
    let a = n < ZERO ? -n : n;
    let b = d < ZERO ? -d : d;
    while (b !== ZERO) {
      const remainder = a % b;
      a = b;
      b = remainder;
    }
    const divisor = d < ZERO ? -a : a;
    return new Rational(n / divisor, d / divisor);
  }

  static parse(input: string): Rational {
    const parts = input.split('.');
    const decimals = parts.length === 2 ? parts[1] : '';
    return Rational.of(BigInt(parts[0] + decimals), BigInt('1' + '0'.repeat(decimals.length)));
  }

  add(other: Rational): Rational {
    return Rational.of(this.n * other.d + other.n * this.d, this.d * other.d);
  }

  isZero(): boolean {
    return this.n === ZERO;
  }

  negate(): Rational {
    return Rational.of(-this.n, this.d);
  }

  sub(other: Rational): Rational {
    return Rational.of(this.n * other.d - other.n * this.d, this.d * other.d);
  }

  mul(other: Rational): Rational {
    return Rational.of(this.n * other.n, this.d * other.d);
  }

  div(other: Rational): Rational {
    return Rational.of(this.n * other.d, this.d * other.n);
  }

  display(): string {
    /*
     * 显示时才把精确有理数四舍五入到最多 12 位小数并去掉尾零；
     * 先对绝对值做整数舍入，避免小数进位和负零的特殊处理。
     */
    const magnitude = this.n < ZERO ? -this.n : this.n;
    const rounded = (magnitude * SCALE + this.d / BigInt(2)) / this.d;
    const sign = this.n < ZERO && rounded !== ZERO ? '-' : '';
    const whole = (rounded / SCALE).toString();
    const fraction = (rounded % SCALE).toString().padStart(12, '0').replace(/0+$/, '');
    return sign + whole + (fraction.length > 0 ? '.' + fraction : '');
  }
}
