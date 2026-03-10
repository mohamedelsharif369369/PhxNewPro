defmodule AureonWeb.ExamController do
  use AureonWeb, :controller

  alias Aureon.Exams
  alias Aureon.Exams.Exam

  def index(conn, _params) do
    exams = Exams.list_exams()
    render(conn, :index, exams: exams)
  end

  def new(conn, _params) do
    changeset = Exams.change_exam(%Exam{})
    render(conn, :new, changeset: changeset)
  end

  def create(conn, %{"exam" => exam_params}) do
    case Exams.create_exam(exam_params) do
      {:ok, exam} ->
        conn
        |> put_flash(:info, "Exam created successfully.")
        |> redirect(to: ~p"/exams/#{exam}")

      {:error, %Ecto.Changeset{} = changeset} ->
        render(conn, :new, changeset: changeset)
    end
  end

  def show(conn, %{"id" => id}) do
    exam = Exams.get_exam!(id)
    render(conn, :show, exam: exam)
  end

  def edit(conn, %{"id" => id}) do
    exam = Exams.get_exam!(id)
    changeset = Exams.change_exam(exam)
    render(conn, :edit, exam: exam, changeset: changeset)
  end

  def update(conn, %{"id" => id, "exam" => exam_params}) do
    exam = Exams.get_exam!(id)

    case Exams.update_exam(exam, exam_params) do
      {:ok, exam} ->
        conn
        |> put_flash(:info, "Exam updated successfully.")
        |> redirect(to: ~p"/exams/#{exam}")

      {:error, %Ecto.Changeset{} = changeset} ->
        render(conn, :edit, exam: exam, changeset: changeset)
    end
  end

  def delete(conn, %{"id" => id}) do
    exam = Exams.get_exam!(id)
    {:ok, _exam} = Exams.delete_exam(exam)

    conn
    |> put_flash(:info, "Exam deleted successfully.")
    |> redirect(to: ~p"/exams")
  end
end
