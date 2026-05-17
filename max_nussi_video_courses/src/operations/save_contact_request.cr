class SaveContactRequest < ContactRequest::SaveOperation
  permit_columns name, email, subject, message
  attribute accept_privacy : Bool

  before_save do
    validate_required name, email, subject, message
    validate_format_of email, with: /^[A-Z0-9._%+-]+@[A-Z0-9.-]+\.[A-Z]{2,4}$/i
    
    if accept_privacy.value != true
      accept_privacy.add_error "must be accepted"
    end
  end
end
