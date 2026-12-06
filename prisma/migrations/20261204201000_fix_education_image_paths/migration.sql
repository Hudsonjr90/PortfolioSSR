UPDATE "Education"
SET "imageUrl" = regexp_replace("imageUrl", '^/imgs/imgEducation/', '/images/education/')
WHERE "imageUrl" LIKE '/imgs/imgEducation/%';
