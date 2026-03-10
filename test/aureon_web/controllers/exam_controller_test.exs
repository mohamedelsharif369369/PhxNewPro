defmodule AureonWeb.ExamControllerTest do
  use AureonWeb.ConnCase

  import Aureon.ExamsFixtures

  @create_attrs %{description: "some description", title: "some title"}
  @update_attrs %{description: "some updated description", title: "some updated title"}
  @invalid_attrs %{description: nil, title: nil}

  describe "index" do
    test "lists all exams", %{conn: conn} do
      conn = get(conn, ~p"/exams")
      assert html_response(conn, 200) =~ "Listing Exams"
    end
  end

  describe "new exam" do
    test "renders form", %{conn: conn} do
      conn = get(conn, ~p"/exams/new")
      assert html_response(conn, 200) =~ "New Exam"
    end
  end

  describe "create exam" do
    test "redirects to show when data is valid", %{conn: conn} do
      conn = post(conn, ~p"/exams", exam: @create_attrs)

      assert %{id: id} = redirected_params(conn)
      assert redirected_to(conn) == ~p"/exams/#{id}"

      conn = get(conn, ~p"/exams/#{id}")
      assert html_response(conn, 200) =~ "Exam #{id}"
    end

    test "renders errors when data is invalid", %{conn: conn} do
      conn = post(conn, ~p"/exams", exam: @invalid_attrs)
      assert html_response(conn, 200) =~ "New Exam"
    end
  end

  describe "edit exam" do
    setup [:create_exam]

    test "renders form for editing chosen exam", %{conn: conn, exam: exam} do
      conn = get(conn, ~p"/exams/#{exam}/edit")
      assert html_response(conn, 200) =~ "Edit Exam"
    end
  end

  describe "update exam" do
    setup [:create_exam]

    test "redirects when data is valid", %{conn: conn, exam: exam} do
      conn = put(conn, ~p"/exams/#{exam}", exam: @update_attrs)
      assert redirected_to(conn) == ~p"/exams/#{exam}"

      conn = get(conn, ~p"/exams/#{exam}")
      assert html_response(conn, 200) =~ "some updated title"
    end

    test "renders errors when data is invalid", %{conn: conn, exam: exam} do
      conn = put(conn, ~p"/exams/#{exam}", exam: @invalid_attrs)
      assert html_response(conn, 200) =~ "Edit Exam"
    end
  end

  describe "delete exam" do
    setup [:create_exam]

    test "deletes chosen exam", %{conn: conn, exam: exam} do
      conn = delete(conn, ~p"/exams/#{exam}")
      assert redirected_to(conn) == ~p"/exams"

      assert_error_sent 404, fn ->
        get(conn, ~p"/exams/#{exam}")
      end
    end
  end

  defp create_exam(_) do
    exam = exam_fixture()

    %{exam: exam}
  end
end
