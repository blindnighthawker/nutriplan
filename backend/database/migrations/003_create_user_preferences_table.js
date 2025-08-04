exports.up = function(knex) {
  return knex.schema.createTable('user_preferences', (table) => {
    table.uuid('id').primary().defaultTo(knex.raw('gen_random_uuid()'));
    table.uuid('user_id').references('id').inTable('users').onDelete('CASCADE');
    table.jsonb('dietary_restrictions'); // [vegetariano, vegano, sem glúten, etc.]
    table.jsonb('allergies'); // [amendoim, lactose, etc.]
    table.jsonb('disliked_foods'); // [salada, peixe, etc.]
    table.jsonb('preferred_cuisines'); // [brasileira, italiana, japonesa, etc.]
    table.string('cooking_skill_level', 50); // iniciante, intermediário, avançado
    table.integer('max_cooking_time'); // em minutos
    table.string('budget_range', 50); // baixo, médio, alto
    table.integer('daily_calorie_target');
    table.decimal('protein_target', 5, 2); // em gramas
    table.decimal('carbs_target', 5, 2); // em gramas
    table.decimal('fat_target', 5, 2); // em gramas
    table.boolean('prefers_organic').defaultTo(false);
    table.boolean('prefers_local_products').defaultTo(false);
    table.timestamps(true, true);
    
    // Índices
    table.index('user_id');
    table.index('cooking_skill_level');
    table.index('budget_range');
  });
};

exports.down = function(knex) {
  return knex.schema.dropTable('user_preferences');
}; 