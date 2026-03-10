defmodule Aureon.Exams.Submission do
  use Ecto.Schema
  import Ecto.Changeset

  schema "submissions" do
    field :student_id, :integer
    field :exam_id, :integer
    field :score, :integer
    timestamps()
  end

  def changeset(submission, attrs) do
    submission
    |> cast(attrs, [:student_id, :exam_id, :score])
    |> validate_required([:student_id, :exam_id])
  end
end
