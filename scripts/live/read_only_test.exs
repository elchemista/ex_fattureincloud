defmodule ExFattureincloud.LiveReadOnlyTest do
  use ExUnit.Case

  alias ExFattureincloud.{Error, Response, User}

  defmodule ReadOnlyAdapter do
    def run(
          %Req.Request{
            method: :get,
            url: %URI{
              scheme: "https",
              host: "api-v2.fattureincloud.it",
              port: 443,
              path: path,
              query: query,
              userinfo: nil,
              fragment: nil
            },
            body: body
          } = request
        )
        when path in ["/user/info", "/user/companies"] and query in [nil, ""] and
               body in [nil, ""],
        do: Req.Finch.run(request)

    def run(%Req.Request{}),
      do: raise(ArgumentError, "blocked HTTP request outside the live read-only test allowlist")
  end

  test "reads the current user and their companies from the Fatture in Cloud API" do
    token = System.get_env("FIC_ACCESS_TOKEN", "") |> String.trim()

    if token == "", do: flunk("Set FIC_ACCESS_TOKEN to an existing Fatture in Cloud access token")

    client =
      ExFattureincloud.new(
        token: token,
        max_retries: 0,
        req_options: [adapter: ReadOnlyAdapter, connect_options: [timeout: 5_000]]
      )

    assert_read(User.get_user_info(client), "/user/info", fn data ->
      match?(%{"id" => id} when is_integer(id) and id > 0, data)
    end)

    assert_read(User.list_user_companies(client), "/user/companies", fn data ->
      match?(%{"companies" => companies} when is_list(companies), data)
    end)
  end

  defp assert_read(result, path, valid_data?) do
    case result do
      {:ok, %Response{status: 200, data: data, body: %{"data" => data}}} ->
        assert valid_data?.(data), "GET #{path} returned an unexpected data structure"

      {:ok, %Response{status: status}} ->
        flunk(
          "GET #{path} returned HTTP #{status} with an unexpected response envelope or status"
        )

      {:error, %Error{status: nil, kind: kind}} ->
        flunk("GET #{path} failed (#{kind})")

      {:error, %Error{status: status, kind: kind}} ->
        flunk("GET #{path} failed (HTTP #{status}, #{kind})")
    end
  end
end
