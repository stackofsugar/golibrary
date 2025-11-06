import { Controller } from '@hotwired/stimulus';

export default class extends Controller {
  static targets = ['form', 'switcher'];
  toggle() {
    let fieldState = this.formTarget.type;
    this.formTarget.type = fieldState == 'password' ? 'text' : 'password';
    this.switcherTarget.classList.remove(fieldState == 'password' ? 'swap-active' : 'swap-inactive');
    this.switcherTarget.classList.add(fieldState == 'password' ? 'swap-inactive' : 'swap-active');
  }
}
