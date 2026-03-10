defmodule Aureon.Exams.Option do
  use Ecto.Schema
  import Ecto.Changeset

  schema "options" do
    field :question_id, :integer
    field :text, :string
    field :is_correct, :boolean, default: false
    timestamps()
  end

  def changeset(option, attrs) do
    option
    |> cast(attrs, [:question_id, :text, :is_correct])
    |> validate_required([:question_id, :text])
  end
end
