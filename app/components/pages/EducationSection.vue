<template>
  <section id="formations" class="q-py-md">
    <div class="wrapper">
      <!-- Cabeçalho -->
      <div class="q-mb-xl">
        <div class="text-overline text-primary text-weight-bold">Formação acadêmica</div>

        <div class="text-weight-bold" :class="isMobile ? 'text-h4' : 'text-h3'">
          Educação e aprendizado contínuo
        </div>

        <div class="text-body1 q-mt-md">
          Minha trajetória reúne formação acadêmica, especializações, bootcamps e cursos voltados ao
          desenvolvimento de software, arquitetura, negócios e tecnologia.
        </div>
      </div>

      <!-- Formações -->
      <div v-if="paginatedEducation.length" class="row q-col-gutter-lg">
        <q-intersection
          v-for="education in paginatedEducation"
          :key="education.id"
          transition="scale"
          class="education-intersection col-12 col-md-6 col-lg-4"
        >
          <q-card flat bordered class="education-card full-height bg-transparent backdrop-blur">
            <!-- Imagem -->
            <button
              v-if="education.imageUrl"
              type="button"
              class="education-image-button"
              :aria-label="`Visualizar certificado de ${education.course}`"
              @click="openImage(education)"
            >
              <q-img
                :src="education.imageUrl"
                :alt="`${education.course} - ${education.institution}`"
                fit="cover"
                class="education-image"
              />

              <div class="education-image-overlay">
                <q-icon name="mdi-magnify-plus-outline" size="30px" />

                <span>Visualizar</span>
              </div>
            </button>

            <div v-else class="education-image-placeholder flex flex-center">
              <q-icon name="mdi-school-outline" size="64px" color="primary" />
            </div>

            <!-- Conteúdo -->
            <q-card-section class="education-content">
              <!-- Instituição -->
              <div class="text-caption text-primary text-weight-bold">
                {{ education.institution }}
              </div>

              <!-- Curso -->
              <div class="text-h6 text-weight-bold q-mt-xs">
                {{ education.course }}
              </div>

              <!-- Metadados -->
              <div class="row items-center q-gutter-xs q-mt-md">
                <q-badge v-if="education.type" outline color="primary" :label="education.type" />

                <q-badge
                  v-if="education.category"
                  outline
                  color="primary"
                  :label="education.category"
                />
              </div>
            </q-card-section>

            <!-- Ações -->
            <q-separator />

            <q-card-actions class="justify-between q-px-md q-py-sm q-mb-md q-mt-md">
              <div class="text-caption text-grey-6">
                {{ education.type || education.category || 'Formação' }}
              </div>

              <a
                v-if="education.certificateUrl"
                :href="education.certificateUrl"
                :download="`${education.course}.pdf`"
                class="education-download"
              >
                <q-icon name="mdi-file-download-outline" size="18px" />

                <span>Certificado</span>
              </a>
            </q-card-actions>
          </q-card>
        </q-intersection>
      </div>

      <!-- Sem formações -->
      <q-card v-else flat bordered>
        <q-card-section class="text-center q-pa-xl">
          <q-icon name="mdi-school-outline" size="56px" color="grey-5" />

          <div class="text-h6 q-mt-md">Nenhuma formação cadastrada</div>
        </q-card-section>
      </q-card>

      <!-- Paginação -->
      <div v-if="totalPages > 1" class="row justify-center q-mt-xl">
        <q-pagination
          v-model="currentPage"
          :max="totalPages"
          :max-pages="7"
          boundary-numbers
          direction-links
          color="primary"
        />
      </div>
    </div>

    <!-- Preview do certificado -->
    <q-dialog v-model="previewDialog" maximized @hide="closeImage">
      <q-card class="education-preview">
        <q-bar class="education-preview-header">
          <div class="ellipsis">
            {{ previewTitle }}
          </div>

          <q-space />

          <q-btn flat round dense icon="mdi-close" aria-label="Fechar" @click="closeImage" />
        </q-bar>

        <q-card-section class="education-preview-content">
          <q-img
            v-if="previewImage"
            :src="previewImage"
            :alt="previewTitle"
            fit="contain"
            class="education-preview-image"
          />
        </q-card-section>
      </q-card>
    </q-dialog>
  </section>
</template>

<script setup lang="ts">
import { computed, ref, watch } from 'vue'
import type { PortfolioEducation } from '~/composables/usePortfolio'

const { data: portfolio } = usePortfolio()

const { pageSize, isMobile } = useMobile()

const totalPages = computed(() =>
  Math.max(1, Math.ceil(sortedEducation.value.length / pageSize.value)),
)

const paginatedEducation = computed(() => {
  const start = (currentPage.value - 1) * pageSize.value

  return sortedEducation.value.slice(start, start + pageSize.value)
})

const currentPage = ref(1)
const previewImage = ref<string | null>(null)
const previewTitle = ref('')
const previewDialog = ref(false)

const sortedEducation = computed(() => {
  return [...(portfolio.value?.education ?? [])].sort(
    (a, b) => (a.sortOrder ?? 0) - (b.sortOrder ?? 0),
  )
})

function openImage(education: PortfolioEducation) {
  const image = education.imageUrl

  if (!image) {
    return
  }

  previewImage.value = image
  previewTitle.value = education.course
  previewDialog.value = true
}

function closeImage() {
  previewDialog.value = false
  previewImage.value = null
  previewTitle.value = ''
}

watch(totalPages, (pages) => {
  if (currentPage.value > pages) {
    currentPage.value = pages
  }
})
</script>

<style scoped>
.education-card {
  overflow: hidden;
  border-radius: 16px;
  transition:
    transform 0.2s ease,
    border-color 0.2s ease,
    box-shadow 0.2s ease;
}

.education-intersection {
  min-height: 100%;
}

.education-card:hover {
  transform: translateY(-4px);
  border-color: var(--q-primary);
  box-shadow: 0 12px 30px rgba(0, 0, 0, 0.08);
}

.education-image-button {
  position: relative;
  display: block;
  width: 100%;
  height: 240px;
  padding: 0;
  border: 0;
  overflow: hidden;
  cursor: zoom-in;
  background: transparent;
}

.education-image {
  width: 100%;
  height: 100%;
}

.education-image-overlay {
  position: absolute;
  inset: 0;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  gap: 6px;
  color: white;
  background: rgba(0, 0, 0, 0.48);
  opacity: 0;
  transition: opacity 0.2s ease;
}

.education-image-button:hover .education-image-overlay {
  opacity: 1;
}

.education-image-placeholder {
  width: 100%;
  height: 240px;
  background: rgba(0, 0, 0, 0.025);
}

.education-content {
  min-height: 160px;
}

.education-description {
  line-height: 1.6;
}

.education-download {
  display: inline-flex;
  align-items: center;
  gap: 6px;
  color: var(--q-primary);
  text-decoration: none;
  font-size: 13px;
  font-weight: 500;
  transition: opacity 0.2s ease;
}

.education-download:hover {
  opacity: 0.75;
}

.education-preview {
  width: 100%;
  height: 100%;
}

.education-preview-header {
  background: transparent;
}

.education-preview-content {
  width: 100%;
  height: calc(100% - 50px);
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 24px;
}

.education-preview-image {
  width: 100%;
  height: 100%;
}

@media (max-width: 599px) {
  .education-image-button,
  .education-image-placeholder {
    height: 210px;
  }

  .education-content {
    min-height: auto;
  }
}
</style>
