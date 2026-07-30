import { ExpenseForm } from "./ExpenseForm";
import { Modal } from "../vibes";
import { ExpenseFormData } from "../types";

type Props = {
  isModalOpen: boolean;
  setIsModalOpen: React.Dispatch<React.SetStateAction<boolean>>;
  handleAddExpense: (data: ExpenseFormData) => Promise<void>;
}

export default function AddExpenseForm({ 
  isModalOpen, 
  setIsModalOpen,
  handleAddExpense,
}: Props) {
  return (
    <Modal
      isOpen={isModalOpen}
      onClose={() => setIsModalOpen(false)}
      title="Add New Expense"
    >
      <ExpenseForm
        onSubmit={handleAddExpense}
        onCancel={() => setIsModalOpen(false)} />
    </Modal>
  );
}