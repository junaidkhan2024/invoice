class ClinicsController < ApplicationController
  def index
    @docter =  Docter.new
    @docter.patients.build
  end

  def create
    @docter = Docter.new(docter_params)
    if @docter.save
      redirect_to root_path, notice: "Docter created succesfully."
    else
      render :index, alert: "failed to create docter."
    end
  end

  private
  def docter_params
    params.require(:docter).permit(:name, :speciality, patients_attributes: [ :age, :mob_num, :name ])
  end
end
