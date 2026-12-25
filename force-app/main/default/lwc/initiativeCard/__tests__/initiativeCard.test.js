import { createElement } from "@lwc/engine-dom";
import InitiativeCard from "c/initiativeCard";

describe("c-initiative-card", () => {
  afterEach(() => {
    while (document.body.firstChild) {
      document.body.removeChild(document.body.firstChild);
    }
  });

  it("shows a card titled Initiative", () => {
    const element = createElement("c-initiative-card", { is: InitiativeCard });
    document.body.appendChild(element);
    const card = element.shadowRoot.querySelector("lightning-card");
    expect(card.title).toBe("Initiative");
  });

  it("shows the tagline", () => {
    const element = createElement("c-initiative-card", { is: InitiativeCard });
    document.body.appendChild(element);
    const text = element.shadowRoot.querySelector("p").textContent;
    expect(text).toBe("Plan it, start it, finish it.");
  });
});
