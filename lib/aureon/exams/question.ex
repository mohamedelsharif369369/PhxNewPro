defmodule Aureon.Exams.Question do
  use Ecto.Schema
  import Ecto.Changeset

  schema "questions" do
    field :exam_id, :integer
    field :question, :string
    field :type, :string
    timestamps()
  end

  def changeset(question, attrs) do
    question
    |> cast(attrs, [:exam_id, :question, :type])
    |> validate_required([:exam_id, :question, :type])
  end
end
