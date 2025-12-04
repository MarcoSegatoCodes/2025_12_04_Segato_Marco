import 'package:flutter/material.dart';
import 'package:project/reviews.dart';
import 'package:reactive_forms/reactive_forms.dart';

class ReviewFormDialog extends StatefulWidget {
  final Review? ireview;
  const ReviewFormDialog({super.key, this.ireview});
  @override
  State<ReviewFormDialog> createState() => _ReviewFormDialogState();
}

class _ReviewFormDialogState extends State<ReviewFormDialog> {
  late final FormGroup _form;

  @override
  void initState() {
    super.initState();
    _form = FormGroup({
      "title": FormControl<String>(
        value: widget.ireview?.title ?? "",
        validators: [RequiredValidator(), MinLengthValidator(3)],
      ),
      "comment": FormControl<String>(
        value: widget.ireview?.comment ?? "",
        validators: [MinLengthValidator(10)],
      ),
      "rating": FormControl<int>(
        value: widget.ireview?.rating,
        validators: [Validators.required, Validators.min(1), Validators.max(5)],
      ),
    });
  }

  @override
  void dispose() {
    _form.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Dialog(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: ReactiveForm(
          formGroup: _form,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("New Review!", style: theme.textTheme.headlineSmall),
              SizedBox(height: 40),
              ReactiveTextField(
                formControlName: "title",
                decoration: InputDecoration(
                  labelText: "Title",
                  hintText: "Banana restaurant",
                ),
              ),
              ReactiveTextField(
                formControlName: "comment",
                decoration: InputDecoration(
                  labelText: "Comment (optional)",
                  hintText: "I loved their banana carbonara",
                ),
              ),
              SizedBox(height: 20),
              ReactiveTextField(
                formControlName: "rating",
                decoration: InputDecoration(
                  labelText: "Rating (1-5)",
                  hintText: "5",
                ),
              ),
              SizedBox(height: 80),
              ElevatedButton(onPressed: _submit, child: Text("Save!")),
            ],
          ),
        ),
      ),
    );
  }

  void _submit() {
    if (!_form.valid) return;

    final person = Review(
      title: _form.control("title").value,
      comment: _form.control("comment").value,
      rating: _form.control("rating").value,
    );

    Navigator.pop(context, person);
  }
}
