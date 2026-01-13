import { Purchases } from 'capacitor-purchases';

window.testEcho = () => {
    const inputValue = document.getElementById("echoInput").value;
    Purchases.echo({ value: inputValue })
}
