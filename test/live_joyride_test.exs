defmodule LiveJoyrideTest do
  use ExUnit.Case
  doctest LiveJoyride

  describe "LiveJoyride.Component" do
    test "module exists" do
      assert Code.ensure_loaded?(LiveJoyride.Component)
    end
  end
end
