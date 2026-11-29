class ClasslistsController < ApplicationController
  before_action :set_classlist, only: %i[ show edit update destroy ]
  before_action :require_teacher_or_admin!, only: %i[ edit update ]
  before_action :require_admin!, only: %i[ destroy ]

  # GET /classlists or /classlists.json
  def index
    @q = Classlist.ransack(params[:q])

    respond_to do |format|
      format.html do
        @pagy, @classlists = pagy(:offset, @q.result.includes(:student, section: :subject).order(:id), limit: 10)
      end
      format.xlsx do
        @classlists = @q.result.includes(:student, section: :subject).order(:id)
        render xlsx: "index", filename: "#{controller_name.titleize}_List.xlsx"
      end
    end
  end

  # GET /classlists/1 or /classlists/1.json
  def show
    @classlist = Classlist.find(params[:id])
    @sections = Section.includes(classlists: :student)
  end

  # GET /classlists/new
  def new
    @classlist = Classlist.new
  end

  # GET /classlists/1/edit
  def edit
  end

  # POST /classlists or /classlists.json
  def create
    @classlist = Classlist.new(classlist_params)
    if current_user&.student? && current_user.respond_to?(:student) && current_user.student.present?
      @classlist.student = current_user.student
    end

    student = Student.find_by(id: params[:from_student]) || @classlist.student

    respond_to do |format|
      if @classlist.save
        format.html { redirect_to student || @classlist, notice: "Classlist was successfully created." }
        format.json { render :show, status: :created, location: @classlist }
      else
        format.html do
          if params[:from_student].present? && student
            redirect_to student, alert: @classlist.errors.full_messages.to_sentence, status: :see_other
          else
            render :new, status: :unprocessable_entity
          end
        end
        format.json { render json: @classlist.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /classlists/1 or /classlists/1.json
  def update
    respond_to do |format|
      if @classlist.update(classlist_params)
        format.html { redirect_to @classlist, notice: "Classlist was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @classlist }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @classlist.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /classlists/1 or /classlists/1.json
  def destroy
    redirect_target = params[:from_student].present? ? Student.find_by(id: params[:from_student]) : classlists_path

    @classlist.destroy!

    respond_to do |format|
      format.html { redirect_to redirect_target, status: :see_other, notice: "Classlist was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private

  def set_classlist
    @classlist = Classlist.find(params[:id])
  end

  def classlist_params
    params.require(:classlist).permit(:student_id, :section_id)
  end
end