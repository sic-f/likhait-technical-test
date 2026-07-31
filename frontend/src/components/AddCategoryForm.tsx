import { CategoryForm } from "./CategoryForm";
import { Modal } from "../vibes";
import { CategoryFormData } from "../types";

type Props = {
  isAddCategoryModalOpen: boolean;
  setIsAddCategoryModalOpen: React.Dispatch<React.SetStateAction<boolean>>;
  handleAddCategory: (data: CategoryFormData) => Promise<void>;
}

export default function AddCategoryForm({
  isAddCategoryModalOpen,
  setIsAddCategoryModalOpen,
  handleAddCategory,
}: Props) {
  return (
    <Modal
      isOpen={isAddCategoryModalOpen}
      onClose={() => setIsAddCategoryModalOpen(false)}
      title="Add New Category"
    >
      <CategoryForm
        onSubmit={handleAddCategory}
        onCancel={() => setIsAddCategoryModalOpen(false)} />
    </Modal>
  );
}