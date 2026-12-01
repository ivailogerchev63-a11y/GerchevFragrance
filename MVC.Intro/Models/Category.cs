using System.ComponentModel.DataAnnotations;

namespace MVC.Intro.Models
{
    /// <summary>
    /// Managed category name. Products reference categories by the Category
    /// string on Product, so renaming a category also updates product rows.
    /// </summary>
    public class Category
    {
        public Guid Id { get; set; } = Guid.NewGuid();

        [Required]
        [StringLength(50)]
        public string Name { get; set; } = string.Empty;
    }
}
