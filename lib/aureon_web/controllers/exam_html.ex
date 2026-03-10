defmodule AureonWeb.ExamHTML do
  use AureonWeb, :html

  embed_templates "exam_html/*"

  @doc """
  Renders a exam form.

  The form is defined in the template at
  exam_html/exam_form.html.heex
  """
  attr :changeset, Ecto.Changeset, required: true
  attr :action, :string, required: true
  attr :return_to, :string, default: nil

  def exam_form(assigns)
end
