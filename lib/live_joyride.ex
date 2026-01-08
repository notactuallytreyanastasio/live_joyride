defmodule LiveJoyride do
  @moduledoc """
  Guided tour component for Phoenix LiveView applications.

  LiveJoyride provides an easy way to create interactive guided tours
  for your Phoenix LiveView applications with customizable styling.

  ## Installation

  Add to your dependencies:

      {:live_joyride, "~> 0.1.0"}

  Add the JavaScript hook to your app.js:

      import { Joyride } from "live_joyride"

      let liveSocket = new LiveSocket("/live", Socket, {
        hooks: { Joyride, ...otherHooks }
      })

  ## Usage

  1. Add `data-joyride="step-id"` attributes to elements you want to highlight:

      <div data-joyride="welcome">Welcome section</div>
      <button data-joyride="submit-btn">Submit</button>

  2. Use the component in your LiveView:

      <.live_component
        module={LiveJoyride.Component}
        id="tour"
        steps={[
          %{target: "welcome", title: "Welcome!", content: "This is the welcome section."},
          %{target: "submit-btn", title: "Submit", content: "Click here to submit."}
        ]}
        run={@show_tour}
      />

  3. Handle tour completion in your LiveView:

      def handle_info({:tour_complete, "tour"}, socket) do
        {:noreply, assign(socket, show_tour: false)}
      end

  ## Customization

  Pass a `classes` map to override default styles:

      <.live_component
        module={LiveJoyride.Component}
        id="tour"
        steps={@steps}
        run={@show_tour}
        classes={%{
          spotlight: "border-4 border-blue-500 rounded-lg",
          tooltip: "bg-white border border-gray-200 rounded-xl shadow-xl",
          title: "text-lg font-bold text-gray-900",
          content: "text-sm text-gray-600"
        }}
      />

  ## Available class keys

  - `overlay` - the dark backdrop
  - `spotlight` - border around highlighted element
  - `tooltip` - the tooltip container
  - `titlebar` - title bar (set to "" to hide)
  - `title` - step title text
  - `content` - step content text
  - `footer` - footer container
  - `progress` - "1 of 6" text
  - `button` - base button styles
  - `button_primary` - Next/Done button
  - `button_back` - Back button
  - `close` - close button/box
  """
end
