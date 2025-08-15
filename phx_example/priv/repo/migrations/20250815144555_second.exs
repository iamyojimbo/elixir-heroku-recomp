defmodule PhxExample.Repo.Migrations.Second do
  use Ecto.Migration

  def change do
    create table("second") do
      add(:city, :string, size: 40)

      timestamps()
    end
  end
end
