defmodule AureonWeb.PageLive do
  use AureonWeb, :live_view

  def mount(_params, _session, socket) do
    {:ok, assign(socket, message: "مرحبًا بك في منصة AUREON التعليمية!")}
  end

  def render(assigns) do
    ~H"""
    <h1><%= @message %></h1>

    <nav>
      <ul>
        <li><a href="/exams">الامتحانات</a></li>
        <li><a href="/users">المستخدمين</a></li>
      </ul>
    </nav>

    <p>ابدأ بإنشاء الاختبارات الرقمية وواجهة الطلاب والمعلمين مباشرة!</p>
    """
  end
end
