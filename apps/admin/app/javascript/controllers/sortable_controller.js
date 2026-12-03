import { Controller } from "@hotwired/stimulus"
import Sortable from "sortablejs"

const SAVE_TIMEOUT_MS = 10_000
const MESSAGES = {
  saved: "並び順を保存しました。",
  conflict: "ほかの画面で質問が変わったため、並び順を保存できませんでした。ページを読み込み直してください。",
  failed: "並び順を保存できませんでした。ページを読み込み直してください。"
}

export default class extends Controller {
  static targets = ["list", "item", "handle", "hint", "status"]
  static values = { url: String }

  connect() {
    this.saving = false
    for (const element of [...this.handleTargets, ...this.hintTargets]) element.hidden = false
    this.sortable = Sortable.create(this.listTarget, {
      handle: ".question__handle",
      draggable: ".question",
      animation: 150,
      // Firefox は button を起点にしたネイティブのドラッグを始められない。
      forceFallback: true,
      // onStart の時点では、ドラッグ中の複製が一覧に入っている。
      onChoose: () => { this.orderBeforeDrag = [...this.itemTargets] },
      onEnd: () => this.save(this.orderBeforeDrag)
    })
  }

  disconnect() {
    this.sortable.destroy()
  }

  moveUp(event) {
    this.moveBy(event, -1)
  }

  moveDown(event) {
    this.moveBy(event, 1)
  }

  moveBy(event, offset) {
    event.preventDefault()
    if (this.saving) return

    const before = [...this.itemTargets]
    const item = event.currentTarget.closest(".question")
    const neighbor = before[before.indexOf(item) + offset]
    if (!neighbor) return

    if (offset < 0) neighbor.before(item)
    else neighbor.after(item)
    event.currentTarget.focus()
    this.save(before)
  }

  async save(before) {
    const after = [...this.itemTargets]
    if (after.every((item, index) => item === before[index])) return

    this.setSaving(true)
    this.statusTarget.textContent = ""
    const result = await this.patchOrder(before, after)
    if (result !== "saved") this.restore(before)
    this.statusTarget.textContent = MESSAGES[result]
    this.setSaving(false)
  }

  async patchOrder(before, after) {
    try {
      const response = await fetch(this.urlValue, {
        method: "PATCH",
        headers: {
          "Content-Type": "application/json",
          "X-CSRF-Token": document.querySelector("meta[name='csrf-token']")?.content ?? ""
        },
        body: JSON.stringify({ from: this.idsOf(before), to: this.idsOf(after) }),
        // ログインが切れているとログイン画面へのリダイレクトが返る。たどると成功と区別できない。
        redirect: "manual",
        signal: AbortSignal.timeout(SAVE_TIMEOUT_MS)
      })
      if (response.status === 409) return "conflict"
      return response.status === 204 ? "saved" : "failed"
    } catch {
      return "failed"
    }
  }

  idsOf(items) {
    return items.map((item) => Number(item.dataset.questionId))
  }

  restore(order) {
    const focused = document.activeElement
    this.listTarget.append(...order)
    if (this.listTarget.contains(focused)) focused.focus()
  }

  setSaving(saving) {
    this.saving = saving
    this.sortable.option("disabled", saving)
    this.listTarget.setAttribute("aria-busy", String(saving))
  }
}
