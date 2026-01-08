/**
 * LiveJoyride - Guided tour component for Phoenix LiveView
 *
 * Usage:
 *   import { Joyride } from "live_joyride"
 *
 *   let liveSocket = new LiveSocket("/live", Socket, {
 *     hooks: { Joyride, ...otherHooks }
 *   })
 */

const Joyride = {
  mounted() {
    this.currentTarget = null;
    this.scrollHandler = () => this.reportPosition();
    this.resizeHandler = () => this.reportPosition();

    this.handleEvent("joyride:goto", ({ target, scroll, offset }) => {
      this.currentTarget = target;
      this.gotoTarget(target, scroll, offset);
    });

    window.addEventListener("resize", this.resizeHandler);
    window.addEventListener("scroll", this.scrollHandler, true);
  },

  destroyed() {
    window.removeEventListener("resize", this.resizeHandler);
    window.removeEventListener("scroll", this.scrollHandler, true);
  },

  gotoTarget(targetId, shouldScroll, scrollOffset) {
    if (!targetId) return;

    const el = document.querySelector(`[data-joyride="${targetId}"]`);
    if (!el) {
      this.pushEvent("not_found", { target: targetId });
      return;
    }

    if (shouldScroll) {
      const rect = el.getBoundingClientRect();
      const isInViewport = (
        rect.top >= scrollOffset &&
        rect.bottom <= window.innerHeight - scrollOffset
      );

      if (!isInViewport) {
        el.scrollIntoView({ behavior: "smooth", block: "center" });
        // Wait for scroll to finish before reporting position
        setTimeout(() => this.reportPosition(), 400);
        return;
      }
    }

    this.reportPosition();
  },

  reportPosition() {
    const targetId = this.currentTarget;
    if (!targetId) return;

    const el = document.querySelector(`[data-joyride="${targetId}"]`);
    if (!el) return;

    const rect = el.getBoundingClientRect();
    this.pushEvent("rect", {
      rect: {
        x: rect.x,
        y: rect.y,
        width: rect.width,
        height: rect.height
      },
      window: {
        width: window.innerWidth,
        height: window.innerHeight
      }
    });
  }
};

export { Joyride };
export default Joyride;
