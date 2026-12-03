module Organizer
  class QuestionOrdersController < ApplicationController
    def update
      from, to = params.expect(from: [], to: [])
      return head :unprocessable_content unless permutation?(from, to)

      head current_user.reorder_questions(from: from, to: to) ? :no_content : :conflict
    end

    private

    def permutation?(from, to)
      (from + to).all?(Integer) && from.sort == to.sort
    end
  end
end
