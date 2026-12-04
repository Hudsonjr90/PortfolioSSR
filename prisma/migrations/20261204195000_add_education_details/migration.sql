ALTER TABLE "Education" RENAME COLUMN "logoUrl" TO "imageUrl";

ALTER TABLE "Education"
ADD COLUMN "type" TEXT,
ADD COLUMN "category" TEXT,
ADD COLUMN "certificateUrl" TEXT;

UPDATE "Education" AS education
SET
  "imageUrl" = COALESCE(NULLIF(education."imageUrl", ''), legacy.image_url),
  "certificateUrl" = legacy.certificate_url,
  "type" = legacy.formation_type,
  "category" = legacy.category
FROM (
  VALUES
    ('Pós-graduação em Arquitetura de Software e Soluções com IA', '/images/education/arq.webp', '/images/education-pdf/pos-arquitetura-software.pdf', 'Pós-graduação', 'Acadêmico'),
    ('Mestrado em Ciência da Computação', '/images/education/harvard.webp', '/images/education-pdf/harvard.pdf', 'Mestrado', 'Acadêmico'),
    ('Pós-graduação em Engenharia de Software', '/images/education/mba.webp', '/images/education-pdf/mba.pdf', 'Pós-graduação', 'Acadêmico'),
    ('Graduação em Processos Gerenciais', '/images/education/estacio.webp', '/images/education-pdf/processos-gerenciais.pdf', 'Graduação', 'Acadêmico'),
    ('Bootcamp Desenvolvimento Frontend com Angular', '/images/education/bootcamp.webp', '/images/education-pdf/bootcamp.pdf', 'Bootcamp', 'Técnico'),
    ('AEM Front-end Developer', '/images/education/aem-front.webp', '/images/education-pdf/aem-frontend.pdf', 'Curso', 'Técnico'),
    ('AEM Sites Business Practitioner', '/images/education/aem-sbp.webp', '/images/education-pdf/aem-sbp.pdf', 'Curso', 'Técnico'),
    ('Vue.js do Básico ao Avançado', '/images/education/vuejs.webp', '/images/education-pdf/vuejs.pdf', 'Curso', 'Técnico'),
    ('JavaScript e TypeScript do Básico ao Avançado', '/images/education/udemy.webp', '/images/education-pdf/javascript-typescript.pdf', 'Curso', 'Técnico'),
    ('Trabalhando com Componentes em React', '/images/education/dio-comp.webp', '/images/education-pdf/componentes-react.pdf', 'Curso', 'Técnico'),
    ('Arquitetura de Componentes no Frontend', '/images/education/dio-arq.webp', '/images/education-pdf/arquitetura-componentes.pdf', 'Curso', 'Técnico'),
    ('Lógica de Programação Essencial', '/images/education/dio-log.webp', '/images/education-pdf/logica-programacao.pdf', 'Curso', 'Técnico'),
    ('JavaScript ES6 Essencial', '/images/education/dio-es6.webp', '/images/education-pdf/javascript-es6.pdf', 'Curso', 'Técnico'),
    ('Técnicas Avançadas em Angular 8', '/images/education/dio-ang8.webp', '/images/education-pdf/angular8.pdf', 'Curso', 'Técnico'),
    ('Testes Automatizados com Cypress', '/images/education/testes.webp', '/images/education-pdf/testes-automatizados.pdf', 'Curso', 'Técnico'),
    ('Diretivas e Propriedades de Componentes Vue.js', '/images/education/dio-vue1.webp', '/images/education-pdf/diretivas-vue.pdf', 'Curso', 'Técnico'),
    ('Componentes, Métodos e Ciclo de Vida com Vue.js', '/images/education/dio-vue2.webp', '/images/education-pdf/componentes-vue.pdf', 'Curso', 'Técnico'),
    ('Segurança Digital', '/images/education/fgv.webp', '/images/education-pdf/seguranca-digital.pdf', 'Curso', 'Técnico'),
    ('Gestão Financeira', '/images/education/sebrae-GF.webp', '/images/education-pdf/gestao-financeira.pdf', 'Curso', 'Negócio'),
    ('Customer Success', '/images/education/sebrae-CS.webp', '/images/education-pdf/customer-success.pdf', 'Curso', 'Negócio'),
    ('Marketing Digital para Empreendedores', '/images/education/sebrae-MD.webp', '/images/education-pdf/marketing-digital.pdf', 'Curso', 'Negócio'),
    ('Estratégia Financeira para Crescimento', '/images/education/sebrae-EFC.webp', '/images/education-pdf/estrategia-financeira.pdf', 'Curso', 'Negócio'),
    ('Planejamento Estratégico', '/images/education/sebrae-PE.webp', '/images/education-pdf/planejamento-estrategico.pdf', 'Curso', 'Negócio'),
    ('Educação Financeira Empresarial', '/images/education/sebrae-EF.webp', '/images/education-pdf/educacao-financeira.pdf', 'Curso', 'Negócio'),
    ('Auxiliar Administrativo', '/images/education/24h.webp', '/images/education-pdf/auxiliar-administrativo.pdf', 'Curso', 'Administração'),
    ('Arquiteto de Soluções IA Expert', '/images/education/xp.webp', '/images/education-pdf/xp.pdf', 'Curso', 'Técnico'),
    ('Especialista em Microserviços Nível 2 (Domain-Driven Design)', '/images/education/algaworks.webp', '/images/education-pdf/algaworks.pdf', 'Curso', 'Técnico'),
    ('Fundamentos de Análise de Dados', '/images/education/fad.webp', '/images/education-pdf/fad.pdf', 'Curso', 'Técnico'),
    ('Fundamentos de BI e Análise de Dados', '/images/education/biad.webp', '/images/education-pdf/biad.pdf', 'Curso', 'Técnico'),
    ('Arrays e estruturas de repetição em JavaScript', '/images/education/aerj.webp', '/images/education-pdf/arrays-e-estruturas-de-repeticao.pdf', 'Curso', 'Técnico'),
    ('Criando objetos e classes em JavaScript', '/images/education/cobj.webp', '/images/education-pdf/criando-objetos-e-classes-em-javascript.pdf', 'Curso', 'Técnico')
) AS legacy(course, image_url, certificate_url, formation_type, category)
WHERE education."course" = legacy.course;
