import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  static targets = ["dialog", "image"];

  open(e) {
    const thumbnail = e.currentTarget.querySelector("img");
    this.imageTarget.src = thumbnail.src;
    this.imageTarget.alt = thumbnail.alt;
    this.dialogTarget.showModal();
  }

  close() {
    this.dialogTarget.close();
  }
}
