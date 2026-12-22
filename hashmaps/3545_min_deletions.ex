defmodule Solution do
  @spec min_deletion(s :: String.t, k :: integer) :: integer
  def min_deletion(s, k) do
    freqs =
      s
      |> :binary.bin_to_list()
      |> Enum.frequencies()

    distinct_count = map_size(freqs)

    if distinct_count <= k do
      0
    else
      kept =
        freqs
        |> Map.values()
        |> Enum.sort(:desc)
        |> Enum.take(k)
        |> Enum.sum()

      byte_size(s) - kept
    end
  end
end
