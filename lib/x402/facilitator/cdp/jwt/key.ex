defmodule X402.Facilitator.CDP.JWT.Key do
  @moduledoc """
  A parsed CDP API key. The private key lives only inside `:sign`, a closure,
  so it cannot be printed; `inspect/1` shows the algorithm alone.

  The closure still holds the key in its environment, which
  `:erlang.fun_info/2` and `:erlang.term_to_binary/1` expose. So build a `Key`
  for one call and let it go: never cache one in ETS or `:persistent_term`,
  and never send one to another node.
  """

  @enforce_keys [:key_id, :alg, :sign]
  defstruct [:key_id, :alg, :sign]

  @type t :: %__MODULE__{key_id: String.t(), alg: String.t(), sign: (binary() -> binary())}

  defimpl Inspect do
    def inspect(%{alg: alg}, _opts), do: "#X402.Facilitator.CDP.JWT.Key<alg: #{alg}, redacted>"
  end
end
