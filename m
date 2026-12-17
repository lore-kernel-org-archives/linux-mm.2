Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DBB2E606A321
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 04:44:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EFbhXQW9
Received: by kanga.kvack.org (Postfix)
	id BA5F36B05CB; Wed, 16 Dec 2026 23:43:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B7BF96B05CC; Wed, 16 Dec 2026 23:43:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A91E96B05CD; Wed, 16 Dec 2026 23:43:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 7FBC06B05CB
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 23:43:39 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 06DEC401DA
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:43:39 +0000 (UTC)
X-FDA: 85552231758.13.70F2CCD
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	by imf23.hostedemail.com (Postfix) with ESMTP id D188C140006
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:43:36 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=EFbhXQW9;
	spf=pass (imf23.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797482617;
	b=1XinNTfXL+5iIzymVMg8Kmb7wRBSQyuxVJzEVuUtOuIPjRbbHwynLi2vBnTao5SzUEUyy5
	3CLLpUO0ZWUbyROlC6+hsBEaNlCX5dxl2MmE0plm+ar8wQwCEjOGeg7qak72/fsxJOVb2C
	qU06Y4xI+YSqruOoTH56BV/fv7ft3as=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797482617;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=g6DsabmFyHwGGteMbXSI7vdeT9jWju8gmGL0wF/90bw=;
	b=48K7eBS4sOEb5gsM2qhWJC2XFwMbH3ASG1udgNnXot6rrdVtdQOz7s8Aq7bkDzfoHcjcrj
	inYSKZbWNyQyIKiimEZuGb9VURT/8CSRaqtmPTnFYxmPQZpFbuP2niLhvnNLX1ruF0tnGX
	WzShXarOTjWN27qCXFcw/nT5ePwzM+g=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=EFbhXQW9;
	spf=pass (imf23.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797482616;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=g6DsabmFyHwGGteMbXSI7vdeT9jWju8gmGL0wF/90bw=;
	b=EFbhXQW9DltWk9c7yIP7y5kjuyeKh+QCcx7lXYFwtcHoo2I9OKKFzqCiSvdqIUndZPn485
	VZmDzW2NNzt8BEyVJC04LHKZkoTiHePad5HjuNMxffaX6CASROa/fHSn9aeosksit6Gz50
	LXLDqWsbItdAjFevLMb8FIqYx/NBYkM=
Received: from mail-lj1-f200.google.com (mail-lj1-f200.google.com
 [209.85.208.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-644-q9Qxj7umOFG2PeMwNaUc_g-1; Thu, 17 Dec 2026 04:43:35 +0000
X-MC-Unique: q9Qxj7umOFG2PeMwNaUc_g-1
X-Mimecast-MFC-AGG-ID: q9Qxj7umOFG2PeMwNaUc_g_1797482613
Received: by mail-lj1-f200.google.com with SMTP id 38308e7fff4ca-3b03d2e44ebso1530261fa.2
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:43:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797482613; x=1798087413;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g6DsabmFyHwGGteMbXSI7vdeT9jWju8gmGL0wF/90bw=;
        b=x5Ygc9NxyjqfwRfQs60CZBq1wo3O9O8EWMGijWSQhKo0CWWlGxKK6n0whDQbv3i2br
         BNgiKIkydMgK4Pc/rIbVtW9lL5GDYkscyl7uLb6lfeI1bYLsqAsqNCPz4//W3sP3zFOL
         irrz2Bxg027FdUfyg7PHQavM+cAuMm2yEcwtuKe7l0Qnp7zBNoCzKE3QbtxZh/JJYR3H
         Df9imBqO0/vbj6rkw5e/QPUCGEkNCEwY7AmXRCW4nkKE+L/0xi1EvK7gcNWDOQZoJp1P
         BCXB0d2OvK1RNOqA/r668Ea5h9qv9qlUchYRi4tGjRZIM8KsIE4re6oKQwz0tl8eU9z3
         QE7A==
X-Gm-Message-State: AB4q+uFCsXbF2GAzBH/npMtMJrIBYLn8/PwSKOuW69YJs/y7Ln++n79U
	BNV3idd7ZCYUedSU26B8/cnEWCeyI0jhfxF4+160ibbo0N+e64He0EK9T1X4Y1yrDPQQW8lXOO4
	ULsY7/UweY7FaAuYsBD//E3Fltk19Q1ZfuvW6kaz8WscrvkmMTuzT1yJI9KGEydQPYR15KrdfMn
	OuUM5DrrbZQeuoEv5h9xetSruOos6si+fkAKnZdQ==
X-Gm-Gg: AZFdTZekZT+JNmp/YGZXDIg/q+ybVaEzI/YLolQ8MyCOO6ArNjcoZvjqjpVnNVdtXeY
	XtZTzeBRy9fETH1hx/2m2yQe8PQ9MMGbYX/6q29jFcN1KbwKs86KgD5oPtXM0ZKFdWyJD1/Ae++
	1PoMAB84Zee86V3/PPyFcUsEbKfpYgOfD83bxy0q35WGSBvAVDa4C4o4e1vyvjGHs1A/dvQjjVW
	aiHEj4UPvyuZ3jrjspKiqyU7AtngWqpcK0c1jwqDQlqF0JGHdu30f7gjbVXLEPKkMlpVsy5dNQJ
	JMniWLab3j0osOjPoeO0reu0HCKBHiPwuDmox0v3b7NTtlMeSi4zRBna6gvAtg5X9rERXYGfkkK
	PvJ/2EgWGfhGTgfFuhbwEue2SAMr6DD1c2l6qwbq1iGujwvIqs1bSqZiZ+/0Bzdw9F6EC9aLiNm
	045Fyk
X-Received: by 2002:a05:6512:b97:b0:5c3:a441:2ebc with SMTP id 2adb3069b0e04-5c55ac8495dmr169175e87.25.1797482613369;
        Wed, 16 Dec 2026 20:43:33 -0800 (PST)
X-Received: by 2002:a05:6512:b97:b0:5c3:a441:2ebc with SMTP id 2adb3069b0e04-5c55ac8495dmr169150e87.25.1797482612788;
        Wed, 16 Dec 2026 20:43:32 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm1561933e87.4.2026.12.16.20.43.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:43:31 -0800 (PST)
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
Subject: [PATCH v19 18/19] drm/nouveau/svm: skip only the migrating svmm's own MIGRATE invalidations
Date: Thu, 17 Dec 2026 06:42:07 +0200
Message-ID: <20261217044208.3464597-19-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217044208.3464597-1-mpenttil@redhat.com>
References: <20261217044208.3464597-1-mpenttil@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 5W00v-aNK229nK9PXud4WeyHwAg1ylReoAQfndFZ0wE_1797482613
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: p7xaxwgtrfmfxdgbky6fgqq6wi8msu1b
X-Rspam-User:
X-Rspamd-Queue-Id: D188C140006
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797482616-158304
X-HE-Meta: U2FsdGVkX18/mL37YILBCT0PfSNJJtFwA3/bGVjQeefAp76Xk4A2c6UZNcV22a/q49D37vwO2qjTfQ+1z0oT/ayownOLo8r8+h73JFePC7SKxxtyaFnjBpAuAejLP/6vNtPUS9liNpyD2z89aJd10JfQOAzVDi7tP63/eLN0/y9p/BnphFa98NqUDW3tjazM1OvvOCEO1pFAO7QhzFUV9PpFMtdnJwIVWsH11qwxNsk6MH0jyfepEU7SlMR4BCEGSKDHUaLHUP5tuowTA5wBq+t/9h3OkcZY0MOY2UslpbB5PR1SNwbv0JH3FYMPy9L0+DnWB5NePSzTVicmSqWEzTxaVChM7wFYJApP+ODvCefzfE+Z9lIcsSUEYXG/u6j1G3Fn3hhFfJ6eRqbTzT5vEgFe5dCFUYgikEBT5q5C/rLezmhniTRVW+77HM//JD/Sq153DCtPvtPq216p/9qPki7Q8M9XI5AlSmb68VajiigfR2lPInL93KzXioODxxfryMk19o0Czuc5PagS7Lt0WW05DUMlk01qMaw+Y5VyMQosj2iuwLhAv8tqjXyeo2ufBHGr7mDggAJwBaHjrvAG8SY5a000s9d0/6C2sR9gDL4m7oNLVf3yKYtC4Wj0ugAU768yoy4V041qTIN+Qmi582TYOVtvIEVcAUdTbTL1HT3Y8x3C8Kp134eCPwuEdkqXL1uA+b55ohjrFtRluUwOXVDeXBlQpKJJ6zEXXfik6+LSkSaD5LXS2psW2WZeMMGy8DlVYP66KPBRSD/LCXxO7iY7A1D42ecLQa/9Au6+Dn+rzifq39Ru9KX7E/JKQWCS+10tmHasXA2J9UfoaSOunROrx6zQR4vVDUBNRHwuO2GiuQJJeVfqGkvIpEomN3/PGbd2xOZ1AedWTGX3Xi7ttIDqFgHP8bbVK9kHeaPBzGt0pmwK6ACFrnaE7xmC+47ex5fw0xjBnBObYO9NaBe
 Nc1mNQBK
 XI7D70gLl4+HecnDMayU2zmHGsiy9kP0dAhi/elGFjkY/8gGPPEl8zk87lPveOmkahrnDimikJDI7ZRroQLoBJCupRFBZnP69qYloM5DgjjUNXapFCK2pX38RFyOrT/ry6PBxp7mttmuzqOm38bC32w+Wujo7weBYzrkF+l0N0nynk2JUaNOMQn9l6tiSpGS+rkMxaNzyjwzQtT6XE2wLbV093T5uE+e+0v2K3TfKjPxdwZlrgCh8R5r+3T/fD/WMxNqBQYNM5dOVBwDaGvhCUC3A9Qm3uC/4e+vcDtICRCM/NnxTqATf8MRx/3q+8D/5+5yZYS0SFXhEleMYKF46MMOmyqHJdxes9zccOHxqB7kFd1wd4DC75gTM2E45hrRdIzO3YtUbJwIHWjstLbUcXuWI3xRfugzVILHTyD8fuBZ9EZvfs/0Lcdy9yTEMWRudWPFHLRbfEMaPr2139r3R2dwl9I2rniLqUR8h8NsgtCtXLd6R5YyXEUTjUSllGfPaDWUIc2JjS1W3KcJgQARZgq2LfSZcWkMqK/dY1lGIKIU1St2NOPy56FHf2x7W+iAhyyDC
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mika Penttilä <mpenttil@redhat.com>

Every svmm of a device skips MMU_NOTIFY_MIGRATE invalidations owned by
the device, since the migrating svmm updates its GPU page table itself.
But a process that opens the device twice has two svmms on one mm, and
the one not running the migration keeps its GPU mapping of the source
page, which is freed once the page is migrated. The same goes for every
svmm when a CPU fault migrates a device private page back.

Record the task running a migration (bind, per chunk) in the svmm, and
skip only the invalidations of that migration. Every other svmm, and
every svmm for a CPU fault back, now invalidates, so migrate_to_ram() no
longer invalidates the owning svmm itself, and the svmm stored in a VRAM
page's zone_device_data for it, which went stale once the svmm was
freed, is no longer stored, nor copied to the tails on a split. No
migration holds svmm->mutex across its invalidation, so invalidating
more can't deadlock, and a concurrent migration of the same svmm
overwriting the record only costs extra invalidations; each task clears
only its own record.

Fixes: f8477ce6b592 ("nouveau/svm: use the new migration invalidation")
Signed-off-by: Mika Penttilä <mpenttil@redhat.com>
---
 drivers/gpu/drm/nouveau/nouveau_dmem.c | 21 ++++++++++-----------
 drivers/gpu/drm/nouveau/nouveau_svm.c  | 12 ++++++++----
 drivers/gpu/drm/nouveau/nouveau_svm.h  |  7 ++++++-
 3 files changed, 24 insertions(+), 16 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_dmem.c b/drivers/gpu/drm/nouveau/nouveau_dmem.c
index 218e016475f0..2b92f9f89663 100644
--- a/drivers/gpu/drm/nouveau/nouveau_dmem.c
+++ b/drivers/gpu/drm/nouveau/nouveau_dmem.c
@@ -283,7 +283,6 @@ static vm_fault_t nouveau_dmem_migrate_to_ram(struct vm_fault *vmf)
 	struct nouveau_drm *drm = page_to_drm(vmf->page);
 	struct nouveau_dmem *dmem = drm->dmem;
 	struct nouveau_fence *fence = NULL;
-	struct nouveau_svmm *svmm;
 	struct page *dpage;
 	vm_fault_t ret = 0;
 	int err, fret = 0;
@@ -367,9 +366,7 @@ static vm_fault_t nouveau_dmem_migrate_to_ram(struct vm_fault *vmf)
 		args.dst[0] |= MIGRATE_PFN_COMPOUND;
 	dfolio = page_folio(dpage);
 
-	svmm = folio_zone_device_data(sfolio);
-	mutex_lock(&svmm->mutex);
-	nouveau_svmm_invalidate(svmm, args.start, args.end);
+	/* migrate_vma_setup()'s MIGRATE invalidation unmapped it from the GPU */
 	err = nouveau_dmem_map_folio(drm, dfolio, &dma_info);
 	if (!err) {
 		/* Held across copy and fence: nothing is pushed in between */
@@ -383,7 +380,6 @@ static vm_fault_t nouveau_dmem_migrate_to_ram(struct vm_fault *vmf)
 				       dma_info.size, DMA_BIDIRECTIONAL);
 		}
 	}
-	mutex_unlock(&svmm->mutex);
 	if (err) {
 		kfree(fence);	/* not emitted */
 		/*
@@ -433,7 +429,6 @@ static void nouveau_dmem_folio_split(struct folio *head, struct folio *tail)
 		return;
 	tail->pgmap = head->pgmap;
 	tail->mapping = head->mapping;
-	folio_set_zone_device_data(tail, folio_zone_device_data(head));
 
 	/*
 	 * The split hands out a new independently-freeable folio that will
@@ -891,7 +886,7 @@ nouveau_dmem_init(struct nouveau_drm *drm)
 }
 
 static unsigned long nouveau_dmem_migrate_copy_one(struct nouveau_drm *drm,
-		struct nouveau_svmm *svmm, unsigned long src,
+		unsigned long src,
 		struct nouveau_dmem_dma_info *dma_info, u64 *pfn)
 {
 	struct device *dev = drm->dev->dev;
@@ -927,7 +922,6 @@ static unsigned long nouveau_dmem_migrate_copy_one(struct nouveau_drm *drm,
 			goto out_free_page;
 	}
 
-	dpage->zone_device_data = svmm;
 	*pfn = NVIF_VMM_PFNMAP_V0_V | NVIF_VMM_PFNMAP_V0_VRAM |
 		((paddr >> PAGE_SHIFT) << NVIF_VMM_PFNMAP_V0_ADDR_SHIFT);
 	if (src & MIGRATE_PFN_WRITE)
@@ -957,8 +951,8 @@ static void nouveau_dmem_migrate_chunk(struct nouveau_drm *drm,
 	for (i = 0; addr < args->end; ) {
 		struct folio *folio;
 
-		args->dst[i] = nouveau_dmem_migrate_copy_one(drm, svmm,
-				args->src[i], dma_info + nr_dma, pfns + i);
+		args->dst[i] = nouveau_dmem_migrate_copy_one(drm, args->src[i],
+				dma_info + nr_dma, pfns + i);
 		if (!args->dst[i]) {
 			i++;
 			addr += PAGE_SIZE;
@@ -1035,15 +1029,20 @@ nouveau_dmem_migrate_vma(struct nouveau_drm *drm,
 		else
 			args.end = args.start + (max << PAGE_SHIFT);
 
+		/* Again per chunk: a concurrent bind may have cleared it */
+		WRITE_ONCE(svmm->migrating, current);
 		ret = migrate_vma_setup(&args);
-		if (ret)
+		if (ret) {
+			cmpxchg(&svmm->migrating, current, NULL);
 			goto out_free_pfns;
+		}
 
 		if (args.cpages)
 			nouveau_dmem_migrate_chunk(drm, svmm, &args, dma_info,
 						   pfns);
 		args.start = args.end;
 	}
+	cmpxchg(&svmm->migrating, current, NULL);
 
 	ret = 0;
 out_free_pfns:
diff --git a/drivers/gpu/drm/nouveau/nouveau_svm.c b/drivers/gpu/drm/nouveau/nouveau_svm.c
index c519c28164fa..870574847ecc 100644
--- a/drivers/gpu/drm/nouveau/nouveau_svm.c
+++ b/drivers/gpu/drm/nouveau/nouveau_svm.c
@@ -236,7 +236,7 @@ nouveau_svmm_join(struct nouveau_svmm *svmm, u64 inst)
 }
 
 /* Invalidate SVMM address-range on GPU. */
-void
+static void
 nouveau_svmm_invalidate(struct nouveau_svmm *svmm, u64 start, u64 limit)
 {
 	if (limit > start) {
@@ -267,11 +267,15 @@ nouveau_svmm_invalidate_range_start(struct mmu_notifier *mn,
 		goto out;
 
 	/*
-	 * Ignore invalidation callbacks for device private pages since
-	 * the invalidation is handled as part of the migration process.
+	 * Ignore the invalidation of a migration this svmm is running itself:
+	 * its GPU page table is updated as part of that migration. Every other
+	 * svmm of the device, and every migration this svmm isn't running
+	 * (another svmm's, a CPU fault back), still invalidates, so no GPU
+	 * page table keeps a page that is migrated away and freed.
 	 */
 	if (update->event == MMU_NOTIFY_MIGRATE &&
-	    update->owner == svmm->vmm->cli->drm->dev)
+	    update->owner == svmm->vmm->cli->drm->dev &&
+	    READ_ONCE(svmm->migrating) == current)
 		goto out;
 
 	if (limit > svmm->unmanaged.start && start < svmm->unmanaged.limit) {
diff --git a/drivers/gpu/drm/nouveau/nouveau_svm.h b/drivers/gpu/drm/nouveau/nouveau_svm.h
index 3fd78662f17e..b44ab068be36 100644
--- a/drivers/gpu/drm/nouveau/nouveau_svm.h
+++ b/drivers/gpu/drm/nouveau/nouveau_svm.h
@@ -15,6 +15,12 @@ struct nouveau_svmm {
 	} unmanaged;
 
 	struct mutex mutex;
+	/*
+	 * Task running a migration for this svmm, see invalidate_range_start.
+	 * Cleared with cmpxchg(): only by the task that set it. Overwritten
+	 * by a concurrent migration, it only costs extra invalidations.
+	 */
+	struct task_struct *migrating;
 };
 
 #if IS_ENABLED(CONFIG_DRM_NOUVEAU_SVM)
@@ -29,7 +35,6 @@ int nouveau_svmm_join(struct nouveau_svmm *, u64 inst);
 void nouveau_svmm_part(struct nouveau_svmm *, u64 inst);
 int nouveau_svmm_bind(struct drm_device *, void *, struct drm_file *);
 
-void nouveau_svmm_invalidate(struct nouveau_svmm *svmm, u64 start, u64 limit);
 u64 *nouveau_pfns_alloc(unsigned long npages);
 void nouveau_pfns_free(u64 *pfns);
 void nouveau_pfns_map(struct nouveau_svmm *svmm, struct mm_struct *mm,
-- 
2.55.0


