@Entry
@Component
struct Index {
  @State display: string = '0';
  @State acc: number | null = null;
  @State op: string = '';
  @State entering: boolean = false;

  appendDigit(d: string): void {
    if (!this.entering || this.display === '0') {
      if (d === '.') {
        this.display = '0.';
        this.entering = true;
        return;
      }
      this.display = d;
      this.entering = true;
    } else {
      if (d === '.' && this.display.indexOf('.') !== -1) return;
      this.display = this.display + d;
    }
  }

  pressOp(newOp: string): void {
    let cur = parseFloat(this.display);
    if (this.acc === null) {
      this.acc = isNaN(cur) ? 0 : cur;
    } else if (this.entering) {
      this.acc = this.calculate(this.acc, cur, this.op);
      this.display = String(this.acc);
    }
    this.op = newOp;
    this.entering = false;
  }

  calculate(a: number | null, b: number, op: string): number {
    if (a === null) a = 0;
    switch (op) {
      case '+': return a + b;
      case '-': return a - b;
      case '×': return a * b;
      case '÷': return b === 0 ? NaN : a / b;
      default: return b;
    }
  }

  pressEqual(): void {
    if (this.op === '') return;
    let cur = parseFloat(this.display);
    let result = this.calculate(this.acc, cur, this.op);
    this.display = (!isFinite(result)) ? 'Error' : String(result);
    this.acc = null;
    this.op = '';
    this.entering = false;
  }

  clearAll(): void {
    this.display = '0';
    this.acc = null;
    this.op = '';
    this.entering = false;
  }

  backspace(): void {
    if (!this.entering) return;
    if (this.display.length <= 1) {
      this.display = '0';
      this.entering = false;
    } else {
      this.display = this.display.slice(0, this.display.length - 1);
    }
  }

  build() {
    Column() {
      // 显示区
      Text(this.display)
        .fontSize(50)
        .fontWeight(FontWeight.Bold)
        .padding(20)
        .width('100%')
        .height(120)
        .textAlign(TextAlign.End)
        .backgroundColor('#eeeeee')

      // 按钮区域
      Column() {

        // 第一行
        Row() {
          Button('C')
            .width('33%')
            .height('100%')
            .onClick(() => { this.clearAll(); })

          Button('←')
            .width('33%')
            .height('100%')
            .onClick(() => { this.backspace(); })

          Button('÷')
            .width('33%')
            .height('100%')
            .onClick(() => { this.pressOp('÷'); })
        }
        .height(80)

        // 第二行
        Row() {
          Button('7').width('25%').height('100%').onClick(() => { this.appendDigit('7'); })
          Button('8').width('25%').height('100%').onClick(() => { this.appendDigit('8'); })
          Button('9').width('25%').height('100%').onClick(() => { this.appendDigit('9'); })
          Button('×').width('25%').height('100%').onClick(() => { this.pressOp('×'); })
        }
        .height(80)

        // 第三行
        Row() {
          Button('4').width('25%').height('100%').onClick(() => { this.appendDigit('4'); })
          Button('5').width('25%').height('100%').onClick(() => { this.appendDigit('5'); })
          Button('6').width('25%').height('100%').onClick(() => { this.appendDigit('6'); })
          Button('-').width('25%').height('100%').onClick(() => { this.pressOp('-'); })
        }
        .height(80)

        // 第四行
        Row() {
          Button('1').width('25%').height('100%').onClick(() => { this.appendDigit('1'); })
          Button('2').width('25%').height('100%').onClick(() => { this.appendDigit('2'); })
          Button('3').width('25%').height('100%').onClick(() => { this.appendDigit('3'); })
          Button('+').width('25%').height('100%').onClick(() => { this.pressOp('+'); })
        }
        .height(80)

        // 第五行
        Row() {
          Button('0').width('50%').height('100%').onClick(() => { this.appendDigit('0'); })
          Button('.').width('25%').height('100%').onClick(() => { this.appendDigit('.'); })
          Button('=').width('25%').height('100%').onClick(() => { this.pressEqual(); })
        }
        .height(80)

      }
      .width('100%')
      .padding(10)
    }
    .width('100%')
    .height('100%')
  }
}
