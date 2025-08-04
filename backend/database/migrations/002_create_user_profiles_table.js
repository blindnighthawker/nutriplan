exports.up = function(knex) {
  return knex.schema.createTable('user_profiles', (table) => {
    table.uuid('id').primary().defaultTo(knex.raw('gen_random_uuid()'));
    table.uuid('user_id').references('id').inTable('users').onDelete('CASCADE');
    table.integer('age');
    table.decimal('weight', 5, 2); // em kg
    table.decimal('height', 5, 2); // em cm
    table.string('activity_level', 50); // sedentário, leve, moderado, ativo, muito ativo
    table.string('goal', 50); // perder peso, ganhar peso, manter peso, ganhar massa muscular
    table.decimal('target_weight', 5, 2);
    table.string('gender', 20);
    table.string('activity_description', 500);
    table.timestamps(true, true);
    
    // Índices
    table.index('user_id');
    table.index('goal');
  });
};

exports.down = function(knex) {
  return knex.schema.dropTable('user_profiles');
}; 