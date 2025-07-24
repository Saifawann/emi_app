class InstallmentPlansController < ApplicationController
  before_action :set_installment_plan, only: %i[ show edit update destroy ]

  # GET /installment_plans or /installment_plans.json
  def index
    @installment_plans = InstallmentPlan.all
  end

  # GET /installment_plans/1 or /installment_plans/1.json
  def show
  end

  # GET /installment_plans/new
  def new
    @installment_plan = InstallmentPlan.new

    @products = Product.all
  end

  # GET /installment_plans/1/edit
  def edit
  end

  # POST /installment_plans or /installment_plans.json
  def create
    @installment_plan = InstallmentPlan.new(installment_plan_params)

    respond_to do |format|
      if @installment_plan.save
        product_ids = params[:installment_plan][:product_ids].reject(&:blank?)
        product_ids.each do |product_id|
          @installment_plan.product_installment_plans.create(product_id: product_id)
        end
        format.html { redirect_to @installment_plan, notice: "Installment plan was successfully created." }
        format.json { render :show, status: :created, location: @installment_plan }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @installment_plan.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /installment_plans/1 or /installment_plans/1.json
  def update
    respond_to do |format|
      if @installment_plan.update(installment_plan_params)
        format.html { redirect_to @installment_plan, notice: "Installment plan was successfully updated." }
        format.json { render :show, status: :ok, location: @installment_plan }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @installment_plan.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /installment_plans/1 or /installment_plans/1.json
  def destroy
    @installment_plan.destroy!

    respond_to do |format|
      format.html { redirect_to installment_plans_path, status: :see_other, notice: "Installment plan was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_installment_plan
      @installment_plan = InstallmentPlan.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def installment_plan_params
      params.expect(installment_plan: [ :data, :duration, :monthly_installment, :customer_id ])
    end
end
