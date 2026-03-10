defmodule AureonWeb.ExamLive.Solve do
  use AureonWeb, :live_view
  alias Aureon.Exams

  def mount(%{"id" => exam_id}, _session, socket) do
    exam = Exams.get_exam!(exam_id)
    questions = Exams.list_questions(exam_id)
    {:ok, assign(socket, exam: exam, questions: questions, score: 0, answers: %{}, submitted: false)}
  end

  def handle_event("answer", %{"question_id" => qid, "value" => val}, socket) do
    answers = Map.put(socket.assigns.answers, qid, val)
    {:noreply, assign(socket, answers: answers)}
  end

  def handle_event("submit", _params, socket) do
    score = Exams.calculate_score(socket.assigns.exam.id, socket.assigns.answers)
    {:noreply, assign(socket, score: score, submitted: true)}
  end
end
