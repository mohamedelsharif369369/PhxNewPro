defmodule Aureon.Exams do
  alias Aureon.Repo
  alias Aureon.Exams.{Exam, Question, Option, Submission}
  import Ecto.Query, warn: false

  # جلب امتحان حسب ID
  def get_exam!(id), do: Repo.get!(Exam, id)

  # جلب كل الأسئلة للامتحان
  def list_questions(exam_id) do
    import Ecto.Query
    Repo.all(
      from q in Question,
      where: q.exam_id == ^exam_id,
      preload: [:options]
    )
  end
  # حساب العلامة
  def calculate_score(exam_id, answers) do
    questions = list_questions(exam_id)

    Enum.reduce(questions, 0, fn q, acc ->
      correct_option = Enum.find(q.options, & &1.is_correct)
      if Map.get(answers, Integer.to_string(q.id)) == Integer.to_string(correct_option.id),
        do: acc + 1,
        else: acc
    end)
  end

  # قائمة الامتحانات
  def list_exams(), do: Repo.all(Exam)

  alias Aureon.Exams.Exam

  @doc """
  Returns the list of exams.

  ## Examples

      iex> list_exams()
      [%Exam{}, ...]

  """
  def list_exams do
    Repo.all(Exam)
  end

  @doc """
  Gets a single exam.

  Raises `Ecto.NoResultsError` if the Exam does not exist.

  ## Examples

      iex> get_exam!(123)
      %Exam{}

      iex> get_exam!(456)
      ** (Ecto.NoResultsError)

  """
  def get_exam!(id), do: Repo.get!(Exam, id)

  @doc """
  Creates a exam.

  ## Examples

      iex> create_exam(%{field: value})
      {:ok, %Exam{}}

      iex> create_exam(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_exam(attrs) do
    %Exam{}
    |> Exam.changeset(attrs)
    |> Repo.insert()
  end

  @doc """
  Updates a exam.

  ## Examples

      iex> update_exam(exam, %{field: new_value})
      {:ok, %Exam{}}

      iex> update_exam(exam, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_exam(%Exam{} = exam, attrs) do
    exam
    |> Exam.changeset(attrs)
    |> Repo.update()
  end

  @doc """
  Deletes a exam.

  ## Examples

      iex> delete_exam(exam)
      {:ok, %Exam{}}

      iex> delete_exam(exam)
      {:error, %Ecto.Changeset{}}

  """
  def delete_exam(%Exam{} = exam) do
    Repo.delete(exam)
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking exam changes.

  ## Examples

      iex> change_exam(exam)
      %Ecto.Changeset{data: %Exam{}}

  """
  def change_exam(%Exam{} = exam, attrs \\ %{}) do
    Exam.changeset(exam, attrs)
  end
end
