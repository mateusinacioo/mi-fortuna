// Utilitários para formatação de moeda brasileira (BRL)

/**
 * Formata um número para o formato de moeda brasileira
 * @param {number|string} value - Valor numérico
 * @returns {string} Valor formatado (ex: "1.500,00")
 */
export function formatBRL(value) {
  const num = parseFloat(value) || 0
  return num.toLocaleString("pt-BR", {
    minimumFractionDigits: 2,
    maximumFractionDigits: 2
  })
}

/**
 * Converte valor formatado em BRL para número
 * @param {string} formatted - Valor formatado (ex: "1.500,00" ou "R$ 1.500,00")
 * @returns {number} Valor numérico (ex: 1500.00)
 */
export function parseBRL(formatted) {
  if (!formatted) return 0
  // Remove "R$", espaços, pontos de milhar e troca vírgula por ponto
  const cleaned = String(formatted)
    .replace(/R\$\s?/g, "")
    .replace(/\./g, "")
    .replace(",", ".")
    .trim()
  return parseFloat(cleaned) || 0
}

/**
 * Aplica máscara de moeda enquanto o usuário digita
 * @param {string} value - Valor digitado
 * @returns {string} Valor com máscara aplicada
 */
export function maskCurrency(value) {
  // Remove tudo que não é número
  const numbers = value.replace(/\D/g, "")

  // Converte para centavos e formata
  const cents = parseInt(numbers) || 0
  return formatBRL(cents / 100)
}
