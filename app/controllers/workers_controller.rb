class WorkersController < ApplicationController
  def display
    HardWorker.perform_async("Alanna", 3)
    Secretary.perform_async("Melissa", 5)
    puts "-----------"
    puts "-Success-" #this shows in rails s terminal
    puts "-----------"

    text = "HardWorker and Secretary Sidekiq Working!" #will show in HTTPie
    render json: text
  end
end
