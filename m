Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2C59F606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 04:43:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gFM8eWcr
Received: by kanga.kvack.org (Postfix)
	id 2A3E56B05BF; Wed, 16 Dec 2026 23:43:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1DE0F6B05C0; Wed, 16 Dec 2026 23:43:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0575D6B05C1; Wed, 16 Dec 2026 23:43:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B18B36B05BF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 23:43:15 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 18906160175
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:43:11 +0000 (UTC)
X-FDA: 85552230582.25.3E2E2CA
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	by imf17.hostedemail.com (Postfix) with ESMTP id CF5224000E
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:43:08 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=gFM8eWcr;
	spf=pass (imf17.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797482589;
	b=s0XO7D+rGN75EC0+X4EPt2Z5g6ZiBxwDAou1LSBIvwieicvh0YR2iJMg3GMO5ORmrwhyls
	dOC4KezP8GwrP7S/fX90uqWC26JEO5DMv5yYxlGH1V5K0IQKNBwuYW9E5wwfGmv51Ayqjr
	ekQMxyWN04P21Vnv6gzy1l6SeaZs5ik=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797482589;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=I1SbjrFh/AjLJVclcSrjDuIgHkPXNdC8ppaoE2t2aSg=;
	b=euuiu+hBByam7OEgG5HkVtcyaKjH7KX35EvIq0RmR9A3LUFzEh2gBx/Kx03XmScK1dGams
	pMy9PnqixwXFlm1klNzoKpUDY0A3DTPFZlTRkphLtFNdVCQhCjnqKOo/0SPYMv2ftb5SZy
	Ydg3a0iodK13v4wJbGom25HQD63ytAc=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=gFM8eWcr;
	spf=pass (imf17.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797482588;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=I1SbjrFh/AjLJVclcSrjDuIgHkPXNdC8ppaoE2t2aSg=;
	b=gFM8eWcrqF6gSWODzYdaricsb/BkgKsBiRcR0tNNxhGvrE/ndVzlonDaQRGxyrdZ/Ziuwf
	HUuT7OpoXQPELWVxSk47YOhZ5O0SbDr1aFhnqiMFiIaYvEf/9gU51FaoSOS/8bR27e4GDJ
	69wvMDH6D1rLtK+CUm+whSJ/w9XGjuY=
Received: from mail-lf1-f69.google.com (mail-lf1-f69.google.com
 [209.85.167.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-528-DeUObJVxOvqswkDtz3q-RA-1; Thu, 17 Dec 2026 04:43:05 +0000
X-MC-Unique: DeUObJVxOvqswkDtz3q-RA-1
X-Mimecast-MFC-AGG-ID: DeUObJVxOvqswkDtz3q-RA_1797482584
Received: by mail-lf1-f69.google.com with SMTP id 2adb3069b0e04-5c54c60d642so118774e87.3
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:43:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797482584; x=1798087384;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I1SbjrFh/AjLJVclcSrjDuIgHkPXNdC8ppaoE2t2aSg=;
        b=DFls/ISH3cWZIXTu9zhGI7vdumpq9XURpSAxhPvbXiMKPsq/A7BVmo4j2sRCKxCEFZ
         TcWl5DEoGUtHVaC+gggLQhc8rT81lkil+UiD6s3bRJTMiX8wRoeq0D9TgjQ0LZ3iWT+e
         SIVU+S/tZW8r6HRKjRzVr2RXbLm1D7iGDkHQZFCHyqevmImC1031c5yok8Zmsc9v0CGy
         DRDkaFmbVW8UywFXT7cmGTKoDr0LYAji+lze5CoOwYNdav7oetskKGs8QXZn9rOgp5kk
         al5R4zJCw4IxObHbQtNH53QkOlV56XoduXKNjGi//aSxQZmhrCf4iNyyaC+GI8oyCM10
         SFfA==
X-Gm-Message-State: AB4q+uHY5eRDjWv1gedlfFvN6hMeQCKihvb6XnQDvPvJweFM88yA9p24
	SsqXp+rF2vLJ4aGtzODZ2QNw2zVV3CECih9PUZA79c0DQxQW95OWLB2V3UNiT/Sy1BwRBniqQa4
	geOY+Ic5clSbovYxf8SpWJ17XZqLzqSsszKGadmYMg8vPU1evA/0LbjbceQ83Kd4GVoLO7kZnM9
	sapt7I+0NRodRKlIcao2GZ93Q+tnQb62A4CmXHRA==
X-Gm-Gg: AZFdTZdenCq2tZethzCi8S1syaMDAWehpyNdINnyVq1lxT4DeS3wgJk2RVG82tdUgRL
	TLoYm+f9x02j/BuxrvjYmLE5iapISaWRQR8ZTAGtNP6YIDa+A15AnJ1zhWjhPpGqjwjBd2d+qhg
	QKqjW2gbq3H2Mg/w/4o8B91rEPN77j58FT0zng7S62zg7F96IHRiFdimADHgPgT4Q6wHRZSKdgF
	5WEycHN2ErWf/DWKBQyFkGw3urjXTdXmPhdS4WwdAdyTACBTqirVWEue/cWFzPgpsKm3O/pNbOA
	qyoxT26VRpUJvkNuJk8qwacTPsMA52+wUQT9mxVdQS6ThbGW2ADq4jrmW89z9ym8I8tMOlGpxIb
	QYxvZSEit3Zf4FfXz2wNYdJnXROdbFNLv6xp3kV8iIi4LsNamNbIeqxPt7LS7jxXib8/RJeDF2b
	rfjKWy
X-Received: by 2002:a05:6512:3044:b0:5c3:a142:bab4 with SMTP id 2adb3069b0e04-5c55aefc2afmr164561e87.16.1797482584274;
        Wed, 16 Dec 2026 20:43:04 -0800 (PST)
X-Received: by 2002:a05:6512:3044:b0:5c3:a142:bab4 with SMTP id 2adb3069b0e04-5c55aefc2afmr164530e87.16.1797482583632;
        Wed, 16 Dec 2026 20:43:03 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm1561933e87.4.2026.12.16.20.43.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:43:01 -0800 (PST)
From: mpenttil@redhat.com
To: linux-mm@kvack.org
Cc: dri-devel@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Mika=20Penttil=C3=A4?= <mpenttil@redhat.com>,
	David Hildenbrand <david@kernel.org>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Leon Romanovsky <leonro@nvidia.com>,
	Alistair Popple <apopple@nvidia.com>,
	Balbir Singh <balbirs@nvidia.com>,
	Zi Yan <ziy@nvidia.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Lyude Paul <lyude@redhat.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <shuah@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>
Subject: [PATCH v19 09/19] mm: enable device page migration from HMM pagewalk
Date: Thu, 17 Dec 2026 06:41:58 +0200
Message-ID: <20261217044208.3464597-10-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217044208.3464597-1-mpenttil@redhat.com>
References: <20261217044208.3464597-1-mpenttil@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: r7oS1rHyQPt2oVdc_fk4Spwy739GY_msb3Ta-o4-Ams_1797482584
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: asmxhir7jfqpkyr9qwuy88htrsjspy4y
X-Rspam-User:
X-Rspamd-Queue-Id: CF5224000E
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797482588-282463
X-HE-Meta: U2FsdGVkX1/5+8SrJUFWsd85149lPOwmbEOhbTWMSuRBS6QPa4pbs0UNyXRwpYmSBhUQv3A9negy/qBkMF91qSV35O8Do+2OA0Nyag2skeHQmBdtA0U5ScbvoxpVVsVa1Drosk3mgw2us0T1F33OBAllUmR8eZwLzwUZ7kWcR/HYDX004ey7NSwhrdQ0m/83xbb4I0sjftada9f3BqXBWx/2HLTVGjKbbJnDQgpMfDr+Td8f9ECSQv706zOOlHuds1F/auG3xXlADovUpTxJ5kmsSZ/jXguQ3HeKEbDFPvnOQ+u+LdPb4RGdKneGTMrkjwZhsPzOmVVRzjnUi6F1OlEFP+xDY8fmg5SQgmHckjs8HXJqvFm2JEj88G6dZ1m7v+WnPN5IB077y8v5VYY2FJ9fkxOb6KtRmIYwYpOnW0ouFOTtkaSukxG9Im/t+rkFcioyYoQIEvC3abSaBUEBYku58Wo8/fI88Zp5m+I/5vCwnp0wG2eYZQeAXUMO/iK7h3N6HLsGvjIWicon896yTdTlROBwqQEuXiwY2nr4+vxiatZEi4Uc+ZYlWFsyY3zyP1trNguUjJeuJxR4GxQhaNUgNwWHllvi4i2gnHHqtuJZR/OTk35fL7A5w6PHp/iMyV6FJm2r25LcSxrEk6KJvQ9omm0UvTdmtv2eAAd3sLnUI3hrbrrDUri6nCKf/1xK+dt/pJo7cxUd5voECWtW3FkBI6uAp20Rk0+2DZaNSiQScBvo8z46Q0zzu/fHxciw1VVLIjqruD6CaE68EQBJPvSFjBTRH+0PTeWTpGNP4sf/3at9odGaazkKMSBj9IKZt7RNecP0V+jdkmSkD8bxTRaOwNs9aJ3JX8IIjh9j+LNG3Iv2TtHamxXaFmmD02Qlr6Ujv4FHcNheahS3oqVKMiSdgDbeo6iK8IeWx58sTpcDaf/omoZYJAntWM7p3I5NRhMO6njmvSyZd141lCK
 DbuUBELr
 +cJ/fhvcNKQOZ5Ua06K82pIWx2woVNnFbdN21Da526x4FTUlMy6DqklT1R5NgLG0rcga6Qp/ddojnlqMdwRxIx7uZ7CZCx/pk3Df9wuaYm4sbGlRqVp8/xNz7NB8CpGksHYfvJx92xU9FTXYZn/FP2KAN3kw3qHD3Q+8cP/YjyMNf+HWd/wnM+3Yl9vSL3tz/oWP+V+fqZy2bgZaBmA2DJAIwCfMeEL/knQmEXqf/9d/5hI4iJCTDZd8UHSZefKEVM8ZBrQCekFLGw89l5G/thjTTUFpI6QBelY2NZbVoUToJOTpYSiqZQ+xXdY9YRmEVN2ef/+IEjtZ7M/nYiBQijFrLhrAG9Ij15NkJlcA/mXDIjAWVPw9mdwVgmaat6mlrQGrwB5TLDJGOQv9pHxJXEK58eqNBxDXY3ZU5pfwr1DNa9uJGDqM8FTNX1t+FvwSnZXsDw2zOV+l/XUMmA1owkRJrVGDQ4gH2dhuZ5wn7aVPbcNWSx7RTH1f9l4BZrhJMaWvwsyzrREjz8USwczS8lWDXYaMxw19AMUqKB/PtvV7XBnh3Us18kM+gFf896yMBrrL1Qm4t3W0FeXpZ24+HwUqKeB12YSlQ8p+NCVxXaxlDZN9Jck2qxQIL6HY7Vt4nLZAsZI+izbAM/gDmbaeFxohSBFVz39pBAB3usfOh7KbpgfVkBt/0bzzBdEqnVZYvxcRM
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mika Penttilä <mpenttil@redhat.com>

Enable migration in hmm_range_fault() and switch migrate_vma_setup() to
the HMM pagewalk. migrate_vma_setup() doesn't fault: as before, pages
that aren't present (swapped out, or another device's private pages)
are skipped. Drivers that migrate on device fault call hmm_range_fault()
with HMM_PFN_REQ_MIGRATE, as the test_hmm and nouveau changes later in
this series do.

A migrating walk arms the invalidation at the start of each pass, as
migrate_vma_collect() did before its walk, in a vma where something can
be collected: the caller asks to migrate, so there normally is. A pass
that ends in a fault has collected nothing under it; with the
fault-ahead that is at most one pass per pte table.

On an error, including -EBUSY, hmm_range_fault() restores the migration
entries and releases what it collected itself, so no caller runs the
migration machinery (isolation, unmapping other mappings) just to undo
it.

Only anonymous folios are collected now. The old collector also took
file folios, which could only move to system memory; no in-tree user
migrates those. Shadow stack vmas are refused.

migrate_vma_setup() still fails only on invalid arguments or an
unsupported vma. nouveau's migrate_to_ram() leaks its src/dst arrays
when migrate_vma_setup() fails or collects nothing; that is pre-existing
(since c32287471077) and fixed by a later patch in this series.

With hmm-tests' benchmark_thp_migration, migrate_vma_setup() through
the new walk is on par with the old collector to device memory, and
1.5x faster back to system memory with THPs (same test_hmm invalidation
rules).

The migrate_vma_collect*() paths are now unused, so delete them.

Cc: David Hildenbrand <david@kernel.org>
Cc: Jason Gunthorpe <jgg@nvidia.com>
Cc: Leon Romanovsky <leonro@nvidia.com>
Cc: Alistair Popple <apopple@nvidia.com>
Cc: Balbir Singh <balbirs@nvidia.com>
Cc: Zi Yan <ziy@nvidia.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Suggested-by: Alistair Popple <apopple@nvidia.com>
Signed-off-by: Mika Penttilä <mpenttil@redhat.com>
---
 arch/powerpc/include/asm/book3s/64/pgtable.h |   2 +-
 drivers/gpu/drm/drm_pagemap.c                |   2 +-
 include/linux/migrate.h                      |  12 +-
 include/linux/mmu_notifier.h                 |   7 +-
 mm/hmm.c                                     |  59 +-
 mm/migrate_device.c                          | 549 ++-----------------
 6 files changed, 109 insertions(+), 522 deletions(-)

diff --git a/arch/powerpc/include/asm/book3s/64/pgtable.h b/arch/powerpc/include/asm/book3s/64/pgtable.h
index dff8790a047d..c821d305aefc 100644
--- a/arch/powerpc/include/asm/book3s/64/pgtable.h
+++ b/arch/powerpc/include/asm/book3s/64/pgtable.h
@@ -1334,7 +1334,7 @@ static inline pmd_t pmdp_huge_get_and_clear(struct mm_struct *mm,
 	 * entries. This can happen at 2 places:
 	 * - When the address space is being unmapped zap_huge_pmd(), and we
 	 *   encounter non-present pmds.
-	 * - migrate_vma_collect_huge_pmd() could calls this during migration
+	 * - hmm_vma_handle_migrate_prepare_pmd() could call this during migration
 	 *   of device-private pmd entries.
 	 */
 	if (!pmd_present(*pmdp)) {
diff --git a/drivers/gpu/drm/drm_pagemap.c b/drivers/gpu/drm/drm_pagemap.c
index bbef0c225b7e..1d1785f349cf 100644
--- a/drivers/gpu/drm/drm_pagemap.c
+++ b/drivers/gpu/drm/drm_pagemap.c
@@ -948,7 +948,7 @@ static int drm_pagemap_migrate_populate_ram_pfn(struct vm_area_struct *vas,
 		 * A large source folio is always collected whole, at its head
 		 * page, PMD aligned and flagged MIGRATE_PFN_COMPOUND: anything
 		 * else is split before it reaches us, either by
-		 * migrate_vma_collect_pmd() or, for the eviction path, by
+		 * the migration collection in mm/hmm.c or, for the eviction path, by
 		 * migrate_device_pfns(). Both the order-0 fallback below and
 		 * drm_pagemap_migrate_populate_src_pages() rely on that, as
 		 * they index the folio from @i.
diff --git a/include/linux/migrate.h b/include/linux/migrate.h
index 3bc7315f9eb8..c40490f07076 100644
--- a/include/linux/migrate.h
+++ b/include/linux/migrate.h
@@ -236,10 +236,18 @@ struct migrate_vma {
  * here next to struct migrate_vma, which they use, and the !CONFIG_MIGRATION
  * stubs above let mm/hmm.c build without #ifdefs.
  */
-/* Migration collection in hmm_range_fault() is enabled later in the series */
 static inline enum migrate_vma_info hmm_select_migrate(struct hmm_range *range)
 {
-	return MIGRATE_VMA_SELECT_NONE;
+	enum migrate_vma_info minfo;
+
+	/* The collection in mm/hmm.c is built with device migration only */
+	if (!IS_ENABLED(CONFIG_DEVICE_MIGRATION))
+		return MIGRATE_VMA_SELECT_NONE;
+
+	minfo = (range->default_flags & HMM_PFN_REQ_MIGRATE) ?
+		range->migrate->flags : 0;
+
+	return minfo;
 }
 
 static inline void *hmm_migrate_pgmap_owner(struct hmm_range *range)
diff --git a/include/linux/mmu_notifier.h b/include/linux/mmu_notifier.h
index 5db78e5761c5..141fe6025b75 100644
--- a/include/linux/mmu_notifier.h
+++ b/include/linux/mmu_notifier.h
@@ -39,9 +39,12 @@ struct mmu_interval_notifier;
  * @MMU_NOTIFY_RELEASE: used during mmu_interval_notifier invalidate to signal
  * that the mm refcount is zero and the range is no longer accessible.
  *
- * @MMU_NOTIFY_MIGRATE: used during migrate_vma_collect() invalidate to signal
+ * @MMU_NOTIFY_MIGRATE: used during migration collection (migrate_vma_setup(),
+ * or hmm_range_fault() with HMM_PFN_REQ_MIGRATE) invalidate to signal
  * a device driver to possibly ignore the invalidation if the
- * owner field matches the driver's device private pgmap owner.
+ * owner field matches the driver's device private pgmap owner. A driver
+ * collecting through hmm_range_fault() with its own notifier must ignore the
+ * invalidation of its own migration (see hmm_range_fault()).
  *
  * @MMU_NOTIFY_EXCLUSIVE: conversion of a page table entry to device-exclusive.
  * The owner is initialized to the value provided by the caller of
diff --git a/mm/hmm.c b/mm/hmm.c
index 6600aac21ecd..20f26ac72881 100644
--- a/mm/hmm.c
+++ b/mm/hmm.c
@@ -1863,8 +1863,10 @@ static int __hmm_vma_walk_pmd(pmd_t *pmdp,
 			return r;
 		}
 
-		r = hmm_vma_handle_migrate_prepare(walk, pmdp, ptep, addr, hmm_pfns,
-						   &hmm_vma_walk->unmapped);
+		/* Only a collecting walk prepares the entry for migration */
+		r = minfo ? hmm_vma_handle_migrate_prepare(walk, pmdp, ptep, addr,
+							   hmm_pfns,
+							   &hmm_vma_walk->unmapped) : 0;
 		if (r == HMM_MIGRATE_REWALK || r == HMM_MIGRATE_SKIP) {
 			HMM_ASSERT_UNLOCKED(hmm_vma_walk);
 			/*
@@ -2172,6 +2174,10 @@ static int hmm_range_fault_locked(struct hmm_range *range, bool *locked)
 
 	mmap_assert_locked(mm);
 
+	/* Already invalidated: nothing is walked, cleared or released */
+	if (range->notifier &&
+	    mmu_interval_check_retry(range->notifier, range->notifier_seq))
+		return -EBUSY;
 	/*
 	 * Migration takes its requests only from default_flags, so the input
 	 * pfns carry nothing. Clear them before the walk, so that collected
@@ -2311,17 +2317,56 @@ static int hmm_range_fault_locked(struct hmm_range *range, bool *locked)
  * the notifier may run meanwhile, or the migration uses a notifier of its
  * own (see Documentation/mm/hmm.rst).
  *
- * On any error, including -EBUSY, nothing stays collected, so the caller
- * doesn't call migrate_hmm_range_setup(). A migrating call clears
- * range->hmm_pfns before the walk and does not resume a previous attempt.
+ * On any error, including -EBUSY, nothing stays collected (the migration
+ * entries are restored and the folios released), so the caller doesn't
+ * call migrate_hmm_range_setup(). A migrating call clears range->hmm_pfns
+ * before the walk and does not resume a previous attempt.
  *
  * This is similar to get_user_pages(), except that it can read the page tables
  * without mutating them (ie causing faults).
  *
  * The mmap lock must be held by the caller and will remain held on return.
  * New users should prefer hmm_range_fault_unlocked_timeout() unless they
- * specifically need to keep the mmap lock held across the call. This helper
- * cannot support VMAs whose fault handlers need to drop the mmap lock.
+ * specifically need to keep the mmap lock held across the call like while
+ * migrating. This helper cannot support VMAs whose fault handlers need to
+ * drop the mmap lock.
+ *
+ * If want to do migration after faulting, call hmm_range_fault() with
+ * range.default_flags of HMM_PFN_REQ_MIGRATE, and optionally
+ * HMM_PFN_REQ_FAULT|HMM_PFN_REQ_WRITE, and initialize range->migrate field.
+ * range->migrate->vma will be populated during the call,
+ * and must be stable across the whole migrate process, which is
+ * why mmap_lock must be held around this call.
+ *
+ * When HMM_PFN_REQ_MIGRATE is set, migration collection may be partial on
+ * return and the caller takes responsibility for completing or aborting it.
+ * Collection is then best effort: a folio that can't be locked is left as
+ * reported, as is a large folio that can't be split. Entries under another
+ * migration
+ * are not waited for, as that could deadlock: they are reported as 0 (not
+ * valid) and not collected. Once folios have been collected nothing more is
+ * faulted, as a fault can run another driver's migrate_to_ram() that may
+ * wait for them: such entries are left as reported, while an entry that
+ * can't be faulted in at all still fails with -EFAULT. So before collecting
+ * anything in a pte table, the walk faults what that table needs further on
+ * first. Empty entries and the
+ * zero page of an anonymous vma are collected as holes without faulting,
+ * except in a vma registered for userfaultfd missing faults or for a write
+ * to a read-only vma. Faulting is refused (-EINVAL) when @range->migrate has
+ * a fault_page. Callers check HMM_PFN_VALID and HMM_PFN_MIGRATE per entry.
+ *
+ * Other tasks' faults on collected pages wait until the migration is
+ * finalized, so until migrate_vma_finalize() the caller must not take a lock
+ * that such a faulting task may hold.
+ *
+ * On success, the caller calls migrate_hmm_range_setup() and then either
+ * completes the migration (prepare destination pages, migrate_vma_pages(),
+ * update device mappings as needed, migrate_vma_finalize()) or aborts it
+ * (migrate_vma_pages() with no valid destination entries, then
+ * migrate_vma_finalize()).
+ *
+ * The mmap read lock must remain held until the migration has either been
+ * completed or aborted.
  */
 int hmm_range_fault(struct hmm_range *range)
 {
diff --git a/mm/migrate_device.c b/mm/migrate_device.c
index d37648813380..179a8c1e28d5 100644
--- a/mm/migrate_device.c
+++ b/mm/migrate_device.c
@@ -18,507 +18,6 @@
 #include <asm/tlbflush.h>
 #include "internal.h"
 
-static int migrate_vma_collect_skip(unsigned long start,
-				    unsigned long end,
-				    struct mm_walk *walk)
-{
-	struct migrate_vma *migrate = walk->private;
-	unsigned long addr;
-
-	for (addr = start; addr < end; addr += PAGE_SIZE) {
-		migrate->dst[migrate->npages] = 0;
-		migrate->src[migrate->npages++] = 0;
-	}
-
-	return 0;
-}
-
-static int migrate_vma_collect_hole(unsigned long start,
-				    unsigned long end,
-				    __always_unused int depth,
-				    struct mm_walk *walk)
-{
-	struct migrate_vma *migrate = walk->private;
-	unsigned long addr;
-
-	/* Only allow populating anonymous memory. */
-	if (!vma_is_anonymous(walk->vma))
-		return migrate_vma_collect_skip(start, end, walk);
-
-	if (thp_migration_supported() &&
-		(migrate->flags & MIGRATE_VMA_SELECT_COMPOUND) &&
-		(IS_ALIGNED(start, HPAGE_PMD_SIZE) &&
-		 IS_ALIGNED(end, HPAGE_PMD_SIZE))) {
-		migrate->src[migrate->npages] = MIGRATE_PFN_MIGRATE |
-						MIGRATE_PFN_COMPOUND;
-		migrate->dst[migrate->npages] = 0;
-		migrate->npages++;
-		migrate->cpages++;
-
-		/*
-		 * Collect the remaining entries as holes, in case we
-		 * need to split later
-		 */
-		return migrate_vma_collect_skip(start + PAGE_SIZE, end, walk);
-	}
-
-	for (addr = start; addr < end; addr += PAGE_SIZE) {
-		migrate->src[migrate->npages] = MIGRATE_PFN_MIGRATE;
-		migrate->dst[migrate->npages] = 0;
-		migrate->npages++;
-		migrate->cpages++;
-	}
-
-	return 0;
-}
-
-/**
- * migrate_vma_split_folio() - Helper function to split a THP folio
- * @folio: the folio to split
- * @fault_page: struct page associated with the fault if any
- *
- * If @folio is not the folio containing @fault_page, the caller must hold a
- * reference on @folio. The helper consumes that reference.
- *
- * Returns 0 on success
- */
-static int migrate_vma_split_folio(struct folio *folio,
-				   struct page *fault_page)
-{
-	int ret;
-	struct folio *fault_folio = fault_page ? page_folio(fault_page) : NULL;
-
-	/*
-	 * The lock and the reference of the fault handler stay with the
-	 * folio which holds the fault page after the split.
-	 */
-	if (folio == fault_folio)
-		return split_huge_page(fault_page);
-
-	folio_lock(folio);
-	ret = split_folio(folio);
-	folio_unlock(folio);
-	folio_put(folio);
-
-	return ret;
-}
-
-/** migrate_vma_collect_huge_pmd - collect THP pages without splitting the
- * folio for device private pages.
- * @pmdp: pointer to pmd entry
- * @start: start address of the range for migration
- * @end: end address of the range for migration
- * @walk: mm_walk callback structure
- * @fault_folio: folio associated with the fault if any
- *
- * Collect the huge pmd entry at @pmdp for migration and set the
- * MIGRATE_PFN_COMPOUND flag in the migrate src entry to indicate that
- * migration will occur at HPAGE_PMD granularity
- */
-static int migrate_vma_collect_huge_pmd(pmd_t *pmdp, unsigned long start,
-					unsigned long end, struct mm_walk *walk,
-					struct folio *fault_folio)
-{
-	struct mm_struct *mm = walk->mm;
-	struct folio *folio;
-	struct migrate_vma *migrate = walk->private;
-	spinlock_t *ptl;
-	int ret;
-	unsigned long write = 0;
-
-	ptl = pmd_lock(mm, pmdp);
-	if (pmd_none(*pmdp)) {
-		spin_unlock(ptl);
-		return migrate_vma_collect_hole(start, end, -1, walk);
-	}
-
-	if (pmd_trans_huge(*pmdp)) {
-		if (!(migrate->flags & MIGRATE_VMA_SELECT_SYSTEM)) {
-			spin_unlock(ptl);
-			return migrate_vma_collect_skip(start, end, walk);
-		}
-
-		folio = pmd_folio(*pmdp);
-		if (is_huge_zero_folio(folio)) {
-			spin_unlock(ptl);
-			return migrate_vma_collect_hole(start, end, -1, walk);
-		}
-		if (pmd_write(*pmdp))
-			write = MIGRATE_PFN_WRITE;
-	} else if (!pmd_present(*pmdp)) {
-		const softleaf_t entry = softleaf_from_pmd(*pmdp);
-
-		if (!softleaf_is_device_private(entry) ||
-		    !(migrate->flags & MIGRATE_VMA_SELECT_DEVICE_PRIVATE)) {
-			spin_unlock(ptl);
-			return migrate_vma_collect_skip(start, end, walk);
-		}
-
-		folio = softleaf_to_folio(entry);
-		if (folio->pgmap->owner != migrate->pgmap_owner) {
-			spin_unlock(ptl);
-			return migrate_vma_collect_skip(start, end, walk);
-		}
-
-		if (softleaf_is_device_private_write(entry))
-			write = MIGRATE_PFN_WRITE;
-	} else {
-		spin_unlock(ptl);
-		return -EAGAIN;
-	}
-
-	folio_get(folio);
-	if (folio != fault_folio && unlikely(!folio_trylock(folio))) {
-		spin_unlock(ptl);
-		folio_put(folio);
-		return migrate_vma_collect_skip(start, end, walk);
-	}
-
-	if (thp_migration_supported() &&
-		(migrate->flags & MIGRATE_VMA_SELECT_COMPOUND) &&
-		(IS_ALIGNED(start, HPAGE_PMD_SIZE) &&
-		 IS_ALIGNED(end, HPAGE_PMD_SIZE))) {
-
-		struct page_vma_mapped_walk pvmw = {
-			.ptl = ptl,
-			.address = start,
-			.pmd = pmdp,
-			.vma = walk->vma,
-		};
-
-		unsigned long pfn = page_to_pfn(folio_page(folio, 0));
-
-		migrate->src[migrate->npages] = migrate_pfn(pfn) | write
-						| MIGRATE_PFN_MIGRATE
-						| MIGRATE_PFN_COMPOUND;
-		migrate->dst[migrate->npages++] = 0;
-		migrate->cpages++;
-		ret = set_pmd_migration_entry(&pvmw, folio_page(folio, 0));
-		if (ret) {
-			migrate->npages--;
-			migrate->cpages--;
-			migrate->src[migrate->npages] = 0;
-			migrate->dst[migrate->npages] = 0;
-			goto fallback;
-		}
-		migrate_vma_collect_skip(start + PAGE_SIZE, end, walk);
-		spin_unlock(ptl);
-		return 0;
-	}
-
-fallback:
-	spin_unlock(ptl);
-	if (!folio_test_large(folio))
-		goto done;
-	ret = split_folio(folio);
-	if (fault_folio != folio)
-		folio_unlock(folio);
-	folio_put(folio);
-	if (ret)
-		return migrate_vma_collect_skip(start, end, walk);
-	if (pmd_none(pmdp_get_lockless(pmdp)))
-		return migrate_vma_collect_hole(start, end, -1, walk);
-
-done:
-	return -ENOENT;
-}
-
-static int migrate_vma_collect_pmd(pmd_t *pmdp,
-				   unsigned long start,
-				   unsigned long end,
-				   struct mm_walk *walk)
-{
-	struct migrate_vma *migrate = walk->private;
-	struct vm_area_struct *vma = walk->vma;
-	struct mm_struct *mm = vma->vm_mm;
-	unsigned long addr = start, unmapped = 0;
-	spinlock_t *ptl;
-	struct folio *fault_folio;
-	pte_t *ptep;
-
-again:
-	/* The fault page is in another folio once its folio has been split */
-	fault_folio = migrate->fault_page ?
-		page_folio(migrate->fault_page) : NULL;
-
-	/* [start, addr) is collected if we get here after splitting a folio */
-	if (pmd_trans_huge(*pmdp) || !pmd_present(*pmdp)) {
-		int ret = migrate_vma_collect_huge_pmd(pmdp, addr, end, walk, fault_folio);
-
-		if (ret == -EAGAIN)
-			goto again;
-		if (ret == 0) {
-			if (unmapped)
-				flush_tlb_range(walk->vma, start, end);
-			return 0;
-		}
-	}
-
-	ptep = pte_offset_map_lock(mm, pmdp, start, &ptl);
-	if (!ptep)
-		goto again;
-	lazy_mmu_mode_enable();
-	ptep += (addr - start) / PAGE_SIZE;
-
-	for (; addr < end; addr += PAGE_SIZE, ptep++) {
-		struct dev_pagemap *pgmap;
-		unsigned long mpfn = 0, pfn;
-		struct folio *folio;
-		struct page *page;
-		softleaf_t entry;
-		pte_t pte;
-
-		pte = ptep_get(ptep);
-
-		if (pte_none(pte)) {
-			if (vma_is_anonymous(vma)) {
-				mpfn = MIGRATE_PFN_MIGRATE;
-				migrate->cpages++;
-			}
-			goto next;
-		}
-
-		if (!pte_present(pte)) {
-			/*
-			 * Only care about unaddressable device page special
-			 * page table entry. Other special swap entries are not
-			 * migratable, and we ignore regular swapped page.
-			 */
-			entry = softleaf_from_pte(pte);
-			if (!softleaf_is_device_private(entry))
-				goto next;
-
-			page = softleaf_to_page(entry);
-			pgmap = page_pgmap(page);
-			if (!(migrate->flags &
-				MIGRATE_VMA_SELECT_DEVICE_PRIVATE) ||
-			    pgmap->owner != migrate->pgmap_owner)
-				goto next;
-
-			folio = page_folio(page);
-			if (folio_test_large(folio)) {
-				int ret;
-
-				/* migrate_vma_split_folio() consumes this reference */
-				if (folio != fault_folio)
-					folio_get(folio);
-				lazy_mmu_mode_disable();
-				pte_unmap_unlock(ptep, ptl);
-				ret = migrate_vma_split_folio(folio,
-							  migrate->fault_page);
-
-				if (ret) {
-					if (unmapped)
-						flush_tlb_range(walk->vma, start, end);
-
-					return migrate_vma_collect_skip(addr, end, walk);
-				}
-
-				goto again;
-			}
-
-			mpfn = migrate_pfn(page_to_pfn(page)) |
-					MIGRATE_PFN_MIGRATE;
-			if (softleaf_is_device_private_write(entry))
-				mpfn |= MIGRATE_PFN_WRITE;
-		} else {
-			pfn = pte_pfn(pte);
-			if (is_zero_pfn(pfn) &&
-			    (migrate->flags & MIGRATE_VMA_SELECT_SYSTEM)) {
-				mpfn = MIGRATE_PFN_MIGRATE;
-				migrate->cpages++;
-				goto next;
-			}
-			page = vm_normal_page(migrate->vma, addr, pte);
-			if (page && !is_zone_device_page(page) &&
-			    !(migrate->flags & MIGRATE_VMA_SELECT_SYSTEM)) {
-				goto next;
-			} else if (page && is_device_coherent_page(page)) {
-				pgmap = page_pgmap(page);
-
-				if (!(migrate->flags &
-					MIGRATE_VMA_SELECT_DEVICE_COHERENT) ||
-					pgmap->owner != migrate->pgmap_owner)
-					goto next;
-			}
-			folio = page ? page_folio(page) : NULL;
-			if (folio && folio_test_large(folio)) {
-				int ret;
-
-				/* migrate_vma_split_folio() consumes this reference */
-				if (folio != fault_folio)
-					folio_get(folio);
-				lazy_mmu_mode_disable();
-				pte_unmap_unlock(ptep, ptl);
-				ret = migrate_vma_split_folio(folio,
-							  migrate->fault_page);
-
-				if (ret) {
-					if (unmapped)
-						flush_tlb_range(walk->vma, start, end);
-
-					return migrate_vma_collect_skip(addr, end, walk);
-				}
-
-				goto again;
-			}
-			mpfn = migrate_pfn(pfn) | MIGRATE_PFN_MIGRATE;
-			mpfn |= pte_write(pte) ? MIGRATE_PFN_WRITE : 0;
-		}
-
-		if (!page || !page->mapping) {
-			mpfn = 0;
-			goto next;
-		}
-
-		/*
-		 * By getting a reference on the folio we pin it and that blocks
-		 * any kind of migration. Side effect is that it "freezes" the
-		 * pte.
-		 *
-		 * We drop this reference after isolating the folio from the lru
-		 * for non device folio (device folio are not on the lru and thus
-		 * can't be dropped from it).
-		 */
-		folio = page_folio(page);
-		folio_get(folio);
-
-		/*
-		 * We rely on folio_trylock() to avoid deadlock between
-		 * concurrent migrations where each is waiting on the others
-		 * folio lock. If we can't immediately lock the folio we fail this
-		 * migration as it is only best effort anyway.
-		 *
-		 * If we can lock the folio it's safe to set up a migration entry
-		 * now. In the common case where the folio is mapped once in a
-		 * single process setting up the migration entry now is an
-		 * optimisation to avoid walking the rmap later with
-		 * try_to_migrate().
-		 */
-		if (fault_folio == folio || folio_trylock(folio)) {
-			bool anon_exclusive;
-			pte_t swp_pte;
-
-			if (pte_present(pte))
-				flush_cache_page(vma, addr, pte_pfn(pte));
-			anon_exclusive = folio_test_anon(folio) &&
-					  PageAnonExclusive(page);
-			if (anon_exclusive) {
-				pte = ptep_clear_flush(vma, addr, ptep);
-
-				if (folio_try_share_anon_rmap_pte(folio, page)) {
-					set_pte_at(mm, addr, ptep, pte);
-					if (fault_folio != folio)
-						folio_unlock(folio);
-					folio_put(folio);
-					mpfn = 0;
-					goto next;
-				}
-			} else {
-				pte = ptep_get_and_clear(mm, addr, ptep);
-			}
-
-			migrate->cpages++;
-
-			/* Set the dirty flag on the folio now the pte is gone. */
-			if (pte_present(pte) && pte_dirty(pte))
-				folio_mark_dirty(folio);
-
-			/* Setup special migration page table entry */
-			if (mpfn & MIGRATE_PFN_WRITE)
-				entry = make_writable_migration_entry(
-							page_to_pfn(page));
-			else if (anon_exclusive)
-				entry = make_readable_exclusive_migration_entry(
-							page_to_pfn(page));
-			else
-				entry = make_readable_migration_entry(
-							page_to_pfn(page));
-			if (pte_present(pte)) {
-				if (pte_young(pte))
-					entry = make_migration_entry_young(entry);
-				if (pte_dirty(pte))
-					entry = make_migration_entry_dirty(entry);
-			}
-			swp_pte = swp_entry_to_pte(entry);
-			if (pte_present(pte)) {
-				if (pte_soft_dirty(pte))
-					swp_pte = pte_swp_mksoft_dirty(swp_pte);
-				if (pte_uffd(pte))
-					swp_pte = pte_swp_mkuffd(swp_pte);
-			} else {
-				if (pte_swp_soft_dirty(pte))
-					swp_pte = pte_swp_mksoft_dirty(swp_pte);
-				if (pte_swp_uffd(pte))
-					swp_pte = pte_swp_mkuffd(swp_pte);
-			}
-			set_pte_at(mm, addr, ptep, swp_pte);
-
-			/*
-			 * This is like regular unmap: we remove the rmap and
-			 * drop the folio refcount. The folio won't be freed, as
-			 * we took a reference just above.
-			 */
-			folio_remove_rmap_pte(folio, page, vma);
-			folio_put(folio);
-
-			if (pte_present(pte))
-				unmapped++;
-		} else {
-			folio_put(folio);
-			mpfn = 0;
-		}
-
-next:
-		migrate->dst[migrate->npages] = 0;
-		migrate->src[migrate->npages++] = mpfn;
-	}
-
-	/* Only flush the TLB if we actually modified any entries */
-	if (unmapped)
-		flush_tlb_range(walk->vma, start, end);
-
-	lazy_mmu_mode_disable();
-	pte_unmap_unlock(ptep - 1, ptl);
-
-	return 0;
-}
-
-static const struct mm_walk_ops migrate_vma_walk_ops = {
-	.pmd_entry		= migrate_vma_collect_pmd,
-	.pte_hole		= migrate_vma_collect_hole,
-	.walk_lock		= PGWALK_RDLOCK,
-};
-
-/*
- * migrate_vma_collect() - collect pages over a range of virtual addresses
- * @migrate: migrate struct containing all migration information
- *
- * This will walk the CPU page table. For each virtual address backed by a
- * valid page, it updates the src array and takes a reference on the page, in
- * order to pin the page until we lock it and unmap it.
- */
-static void migrate_vma_collect(struct migrate_vma *migrate)
-{
-	struct mmu_notifier_range range;
-
-	/*
-	 * Note that the pgmap_owner is passed to the mmu notifier callback so
-	 * that the registered device driver can skip invalidating device
-	 * private page mappings that won't be migrated.
-	 */
-	mmu_notifier_range_init_owner(&range, MMU_NOTIFY_MIGRATE, 0,
-		migrate->vma->vm_mm, migrate->start, migrate->end,
-		migrate->pgmap_owner);
-	mmu_notifier_invalidate_range_start(&range);
-
-	walk_page_range_vma(migrate->vma, migrate->start, migrate->end,
-			&migrate_vma_walk_ops, migrate);
-
-	mmu_notifier_invalidate_range_end(&range);
-	migrate->end = migrate->start + (migrate->npages << PAGE_SHIFT);
-}
-
 /*
  * migrate_vma_check_page() - check if page is pinned or not
  * @page: struct page to check
@@ -533,8 +32,8 @@ static bool migrate_vma_check_page(struct page *page, struct page *fault_page)
 
 	/*
 	 * One extra ref because caller holds an extra reference, either from
-	 * folio_isolate_lru() for a regular folio, or migrate_vma_collect() for
-	 * a device folio.
+	 * folio_isolate_lru() for a regular folio, or the migration collection
+	 * in mm/hmm.c for a device folio.
 	 */
 	int extra = 1 + (page == fault_page);
 
@@ -687,8 +186,11 @@ static void migrate_vma_unmap(struct migrate_vma *migrate)
  * migrate_vma_setup() - prepare to migrate a range of memory
  * @args: contains the vma, start, and pfns arrays for the migration
  *
- * Returns: negative errno on failures, 0 when 0 or more pages were migrated
- * without an error.
+ * Returns: -EINVAL on invalid arguments, which include a VM_PFNMAP or
+ * VM_MIXEDMAP vma (not mm backed), -EFAULT for a VM_IO vma; 0 otherwise.
+ * A 0 return does not imply anything was collected; on
+ * return @args->cpages holds the number of pages prepared for migration
+ * (possibly 0).
  *
  * Prepare to migrate a range of memory virtual address range by collecting all
  * the pages backing each virtual address in the range, saving them inside the
@@ -698,6 +200,11 @@ static void migrate_vma_unmap(struct migrate_vma *migrate)
  * corresponding src array entry.  Then restores any pages that are pinned, by
  * remapping and unlocking those pages.
  *
+ * By default migrate_vma_setup() is best-effort: virtual addresses that cannot
+ * be collected are left with an empty src[] entry and the rest of the range
+ * still proceeds. Only anonymous memory is collected. Nothing is faulted in:
+ * pages that aren't present are skipped.
+ *
  * The caller should then allocate destination memory and copy source memory to
  * it for all those entries (ie with MIGRATE_PFN_VALID and MIGRATE_PFN_MIGRATE
  * flag set).  Once these are allocated and copied, the caller must update each
@@ -751,14 +258,27 @@ int migrate_vma_setup(struct migrate_vma *args)
 {
 	const struct vm_area_struct *vma = args->vma;
 	long nr_pages = (args->end - args->start) >> PAGE_SHIFT;
+	struct hmm_range range = {
+		.notifier = NULL,
+		.hmm_pfns = args->src,
+		.dev_private_owner = args->pgmap_owner,
+		.migrate = args,
+		.default_flags = HMM_PFN_REQ_MIGRATE
+	};
+	int ret;
 
 	args->start &= PAGE_MASK;
 	args->end &= PAGE_MASK;
+	range.start = args->start;
+	range.end = args->end;
+
 	if (!vma)
 		return -EINVAL;
 	/* The migrate_vma page walk has no hugetlb support. */
 	if (!vma_is_mm_backed(vma) || vma_is_hugetlb(vma) || vma_is_dax(vma))
 		return -EINVAL;
+	if (vma_test_single_mask(vma, VMA_SHADOW_STACK))
+		return -EINVAL;
 	if (nr_pages <= 0)
 		return -EINVAL;
 	if (args->start < vma->vm_start || args->start >= vma->vm_end)
@@ -772,14 +292,25 @@ int migrate_vma_setup(struct migrate_vma *args)
 	if (args->fault_page && !PageLocked(args->fault_page))
 		return -EINVAL;
 
-	memset(args->src, 0, sizeof(*args->src) * nr_pages);
+	/*
+	 * When anything is selected, hmm_range_fault() clears args->src
+	 * itself before its walk: without a notifier, faults or a lock drop,
+	 * nothing fails before that. Otherwise clear it here: the walk may
+	 * stop early and migrate_hmm_range_setup() reads every entry.
+	 */
+	if (!args->flags)
+		memset(args->src, 0, sizeof(*args->src) * nr_pages);
 	args->cpages = 0;
 	args->npages = 0;
 
-	migrate_vma_collect(args);
+	ret = hmm_range_fault(&range);
+	if (ret) {
+		/* Nothing stays collected on error */
+		memset(args->src, 0, sizeof(*args->src) * nr_pages);
+		return ret;
+	}
 
-	if (args->cpages)
-		migrate_vma_unmap(args);
+	migrate_hmm_range_setup(&range);
 
 	/*
 	 * At this point pages are locked and unmapped, and thus they have
-- 
2.55.0


