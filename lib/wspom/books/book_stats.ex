defmodule Wspom.BookStats do
  alias Wspom.{BookStats, Book, BookPos}

  defstruct [:days, :sessions, :per_day, :per_session, :longest]

  @doc """
  Returns: Wspom.BookStats or :empty.

  Definitions:
  * :days - number of days between the earliest record of type :read
    and the latest record NOT of type :skipped, plus 1
  * :sessions - number of reading records of type :read
  * :per_day - excludes :skipped
  * :per_session - excludes :skipped and :updated
  """
  def calculate_stats(%Book{history: []}), do: :empty
  def calculate_stats(%Book{history: history} = book) do
    history_ordered = history |> Enum.reverse

    first_day = book.started_date
    last_day = book.finished_date || Utils.date_now
    days = Date.diff(last_day, first_day) + 1

    {sessions, sessions_length, longest, _prev_pos} = history_ordered
    |> Enum.reduce({0, 0, 0, 0}, fn rec, {cnt, len, max_len, prev} ->
      pos = rec.position |> BookPos.to_comparable_int
      if rec.type == :read do
        {cnt + 1, len + pos - prev, Enum.max([max_len, pos - prev]), pos}
      else
        {cnt, len, max_len, pos}
      end
    end)

    per_session = BookPos.from_comparable_int(
      if sessions > 0 do
        div(sessions_length, sessions)
      else
        0
      end,
      book.length.type)

    {actually_read, _prev_pos} = history_ordered
    |> Enum.reduce({0, 0}, fn rec, {len, prev} ->
      pos = rec.position |> BookPos.to_comparable_int
      if rec.type != :skipped do
        {len + pos - prev, pos}
      else
        {len, pos}
      end
    end)

    red_per_day = BookPos.from_comparable_int(
      if days > 0 do
        div(actually_read, days)
      else
        0
      end,
      book.length.type)

    longest = BookPos.from_comparable_int(
      longest, book.length.type)

    %BookStats{
      days: days,
      sessions: sessions,
      per_session: per_session,
      per_day: red_per_day,
      longest: longest
    }
  end
end
