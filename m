Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 25911606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 04:57:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SIACtzPY
Received: by kanga.kvack.org (Postfix)
	id AA4EB6B05C2; Mon, 30 Nov 2026 23:56:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A2E896B05C3; Mon, 30 Nov 2026 23:56:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8F6126B05C4; Mon, 30 Nov 2026 23:56:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 6B1736B05C2
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 23:56:33 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id DB12DC0D93
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:56:32 +0000 (UTC)
X-FDA: 85494203424.22.0D4A6CD
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	by imf22.hostedemail.com (Postfix) with ESMTP id A0A2FC0007
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:56:30 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=SIACtzPY;
	spf=pass (imf22.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796100990;
	b=xQnfGxx+L8qsuD4J9e4ch9YTj5i9FoAILYKUIebp+xDR5ppFbf/HRbgp/iCAfNVD39WPjP
	6aHmvsw6E4GTETll8k98p9Yit+UEYZLS9YGzkBKMuFgbg8P0mOJGe6VSwyx0myPeo0QzyH
	T1nlgCAL5LGMBHc58KvNqDbn+rL09Uc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796100990;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NJ2/Cu5GCvUZgPHrvRiDUgRSF2HPXptkSiqEP7Q/uN8=;
	b=HxJ6OdocKvwLR6LgCDY48EZ9Yrjjo3guoiGT9i57X9UsqcZgjgCYJ2xwaKd1JpAkDr6J7h
	OzNyeTLwDLZWGal+IkfCIjJvEm/2egPW04dTEBESIatvEdO9zCX5DiE+Q1f0HpPrgqDsDt
	xK7gVlCCQk3fyjz4oLfJ1fHjMTWakVg=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=SIACtzPY;
	spf=pass (imf22.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796100990;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=NJ2/Cu5GCvUZgPHrvRiDUgRSF2HPXptkSiqEP7Q/uN8=;
	b=SIACtzPYEdPi1L8DvEAD8Hj38kn7qBkuzCmRZBdDW8Yekt3K9hf9bQYnHGLmQsMvM9XAcc
	uncz8sM4C7EUAex8DaD13BqmtveegEp0X3VBAtoLi0jIZZn1TGpQYpEdj+HCGMlHXUmQdQ
	gNLqingxnwbECGFjWyTnt866HcYFFLw=
X-MC-Rep: binary re single
Received: from mail-lf1-f69.google.com (mail-lf1-f69.google.com
 [209.85.167.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-176-wMlr9-jwOuqR2f01UyFLJA-1; Tue, 1 Dec 2026 04:56:28 +0000
X-MC-Unique: wMlr9-jwOuqR2f01UyFLJA-1
X-Mimecast-MFC-AGG-ID: wMlr9-jwOuqR2f01UyFLJA_1796100987
Received: by mail-lf1-f69.google.com with SMTP id 2adb3069b0e04-5c159755becso679768e87.3
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 20:56:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100986; x=1796705786;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NJ2/Cu5GCvUZgPHrvRiDUgRSF2HPXptkSiqEP7Q/uN8=;
        b=QHygiJBtFEnexgPe7KhvYLXaxD6AnzWYK/e8ivl3heTBeTVtXN6Nk3eHUYixnSOzw1
         lG/uXoRPxwhWrSCx4Kvpq4RShiEEcD/lZUPzSbHAmip0J7CjnS6G+e9tsl0whZ7uuytw
         fIIs4tNah0+brVYZbf9ptlATAMyv72fb0D4MUh8laeecbV4Ny+AjsWplre/s4lIkoldz
         QYcdf8slx7JPB+qw+ToobgQDcfJNqTTp6viNNjtVI593ai2EkmZ8jMoY6pU6Guy2gBQj
         xf9iR5+jz/Z6F4gAOf13mXi8jmd/k1k6bj6h7lOIE0U/WSPT/xl879UZWqtL92PHfWRD
         3plA==
X-Gm-Message-State: APuU4Z84eCLM5zC5lDJsiMECPAvw39klUtYJ9P0icF2LyW7VrvM7oJxG
	Us9WKW+2N/LbQM3MLd2+K1AzHiM1TUa6eNq7KpxOK9Pajvip4VBB6Lj1xSFx+RGlwWeWDKrCjUC
	RaCRZuRe72XI3cpJf0Lcql9ew3JpWHqyuowqyWLWEdHhHnUXiRiOO6iQF/nJObN8osA/Pbydns/
	gSgV/XcdASKee/rYB2/4QjDGcsczDI6OW3Pb/TNg==
X-Gm-Gg: AZFdTZcnIJh35XK1AIK7wK69U+la/Xutw13wSyHk1XT+Xyc7ANLzU1aAkroFvtjuGnK
	4qY1iHiXmwtGGcIfrVVEboEhXDwB73sSFaE65YWfSrWZd3qSP44CFpmjXwe7Sw8MNinI9iVFMC9
	HTqPndV0Ca3WsKxGNPJKYh7IkOvjt/DJ8nbUv2tEKHTIisUQrazFqfcXYuwbsX2DmORId6bToDW
	+RlSdPWLLlxykffT4DupGHE63qD2tJ+rbHmfs5So6Pxc5VSXpPqr3xDfSIGRfityQrlgnjatu9o
	nAopOutQBGWu+HajaY5uE9mFimvM/qxDHyRtHcPQE19L2NtXu326VGQBZtEoW1lDrNXaNoIQaUK
	jaPfvTi/EQSo17Tjatdla+kHkmBILFUEHIymGzncxleNt29YnNkZIFpj7q9kk6R8axsiFwQ==
X-Received: by 2002:a05:6512:401b:b0:5c3:384d:e2c4 with SMTP id 2adb3069b0e04-5c3384de3cfmr4734375e87.61.1796100986449;
        Mon, 30 Nov 2026 20:56:26 -0800 (PST)
X-Received: by 2002:a05:6512:401b:b0:5c3:384d:e2c4 with SMTP id 2adb3069b0e04-5c3384de3cfmr4734349e87.61.1796100985869;
        Mon, 30 Nov 2026 20:56:25 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd0563casm8668638e87.67.2026.11.30.20.56.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:56:25 -0800 (PST)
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
Subject: [PATCH v18 12/14] drm/nouveau/dmem: serialize the copy channel users
Date: Tue,  1 Dec 2026 06:55:29 +0200
Message-ID: <20261201045531.3622535-13-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201045531.3622535-1-mpenttil@redhat.com>
References: <20261201045531.3622535-1-mpenttil@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: lYqp3WABAW3ub0ZuccrOvuarB_tW6Q_RpJeFfo3fV1Q_1796100987
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: A0A2FC0007
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 5faa7sct4sxo545h818g7pi9nn8we1td
X-HE-Tag: 1796100990-868052
X-HE-Meta: U2FsdGVkX18wtYlZd8BIG/0emEdWTpZnpw3BQ0AwBpIh27V3qNlUCQ2FkEG0QyJNDQlMnb6Wn/Oo5tzqmdmSIVvST7DcxzmQkwX0dH+hev01WUBRnGmGN6hTYhey9BbQBaE16dcjHXYAyMKr2N/unxlS6TTrUxKhwnZ7XKF6vqi8OyckMPp9cHB3e/UuSBKm0t/fhSP6BEysJj7YFYgyVkVXkjIzgftd0+z2/q0f5MuczD7K5aj738dB7lp/6c8Fdv/gpkaQ5TJeOjxqPYJQTq9P4gZ5HksUFP0QAjqEKSK799Afgl0IMcOsNSoK8WmRkYdXr6GWosnFmNAqtEnkoN+i9rZIM32SXZpeRkay3HtyMESVTNDw8Hzqtcgqym6GSK0oBszi6MN6/iHx/Yir7TpJOdy4SvRREYOKtozPimmzGxeedbyI4pCgJ5SPbLBG8inohscnFoJkDKUXJm06qY/lmle51iEJ1tKM8YI+StV8RRJ5kXQeag4s+Awg4YMQ1bl4e8lCifZgEBADCRTT3D6tB+s8koryioy3H53oejZ/eSr/mUIQd5Exyv/NmYOB8cg71JkATpoF2xGKJPUBKGFtgWea1TmFBbikLJIJnTxlmPjo4KgErV5ywVgmxbF/koI9XLZr8AuT7J/O8yXpMvm6FyfmDMmY+5rx+GXcLsRAPq6WkYiEeYS54QPAT1ES672OE1I9zLxEA2VlkNg4psLoCZw76+g60tiYHh8QtkYfxyyU3MkhCt8OyElcxul+eK+w9iGvsZP1qutGqduVjMerl5Lo9EeyWE7wTzA7n/U93gmfkJG8/LHktTOAMulbmy6PEWA4Pk0irGv+esIqp+zl6+rTutgh5LGH3fPVG8/akqtRhgTY9mSmal0xvjNH9uCGT9OzUoknTqpKMojPh6mK80TFZguk26lIpuRaqhw+rAs1P9j4wFv64r04C7yCahvUnenVxn1bvB0kxON
 6W3ljjgt
 Kcjlfse6m63QbTtKfKoTp/a8ZcQnsh+q02fzT61xRGg4msc2n6hOiOJfoypWC58u8qtTFYQUflmHsJZT26+NMvTpOXWaKDk3qzvkQDaXy87A191GLoItTieNETG3YeNLmppIb8Xjao6ZPJCFEqV/bWAej07JX6cJUrcoqTNTR+DNoJgHVyBng+UXvpTsbGiLPkLOj8vmbbTuYOyvANjyw101TuNd4bOSswQER6O6dqk1oprtoyYA0oAB5OhxRs1p+sWHM+FuHsNOJ9foRrfG21vWGXeJguqZ6uLYJAVz5ZhsO7dYpmeMzvX/Jio0SgaFTOxxQsohoKy31+3btoNiOUk0X1mtVR0CQSKFTW6MPUBIWQfS/6mhaj6YdJQsVDGfmFHClxy0o5kgYkTurO2dreGEgQ2rWXfNqAP6DfV8svNnQf3QSajy6JOGfaB1h2L5Q+kxIn8A/W/1HA0ZOy2WuSO5jgUOz/Ewj9dW/Q+1s0MRjUc9eGTaoX94kLlOAC6UHBKp/pUtBmRhnQJ/SGq+705B0gwxrZesmWbSwRfATJVYnMow7UZcfPzAEsBqCDZTmxkdK
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mika Penttilä <mpenttil@redhat.com>

The dmem users of the migration copy channel (CPU faults in
migrate_to_ram(), bulk migration and chunk eviction) write copy and
clear commands to its push buffer and emit fences without any
serialization, so concurrent users can interleave their pushes.

Add drm->dmem->migrate.lock and the wrappers nouveau_dmem_copy(),
nouveau_dmem_clear() and nouveau_dmem_fence_new(), which take it only
around the pushes and the fence emit. It is never held across memory
allocation: migrate_to_ram() copies under svmm->mutex, and reclaim can
take svmm->mutex through the mmu notifier, so the fence is allocated
before taking the lock.

The channel is shared with TTM, which serializes its own use with
cli->mutex. dmem and TTM stay unserialized against each other, as
before: dmem can't take cli->mutex, since TTM allocates memory under it.

Fixes: 5be73b690875 ("drm/nouveau/dmem: device memory helpers for SVM")
Signed-off-by: Mika Penttilä <mpenttil@redhat.com>
---
 drivers/gpu/drm/nouveau/nouveau_dmem.c | 81 ++++++++++++++++++++++----
 1 file changed, 71 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_dmem.c b/drivers/gpu/drm/nouveau/nouveau_dmem.c
index eacac8055834..6824f5401d00 100644
--- a/drivers/gpu/drm/nouveau/nouveau_dmem.c
+++ b/drivers/gpu/drm/nouveau/nouveau_dmem.c
@@ -76,6 +76,22 @@ struct nouveau_dmem_migrate {
 	nouveau_migrate_copy_t copy_func;
 	nouveau_clear_page_t clear_func;
 	struct nouveau_channel *chan;
+	/*
+	 * Serializes the dmem users of chan (CPU faults in migrate_to_ram(),
+	 * bulk migration, eviction): the copy and clear
+	 * commands they write to its push buffer and the fences they emit.
+	 * Held only around those writes, never across memory allocation
+	 * (fences are allocated before taking it).
+	 *
+	 * chan is shared with TTM (drm->ttm.chan), which serializes its own
+	 * use with cli->mutex instead. dmem and TTM are therefore not
+	 * serialized against each other, as before this lock was added.
+	 * dmem can't take cli->mutex: dmem copies run under svmm->mutex,
+	 * while TTM may allocate memory under cli->mutex, and an allocation
+	 * can enter reclaim, whose mmu notifier invalidation takes
+	 * svmm->mutex.
+	 */
+	struct mutex lock;
 };
 
 struct nouveau_dmem {
@@ -93,6 +109,51 @@ struct nouveau_dmem_dma_info {
 	size_t size;
 };
 
+static int nouveau_dmem_copy(struct nouveau_drm *drm, u64 npages,
+			     enum nouveau_aper dst_aper, u64 dst_addr,
+			     enum nouveau_aper src_aper, u64 src_addr)
+{
+	int ret;
+
+	mutex_lock(&drm->dmem->migrate.lock);
+	ret = drm->dmem->migrate.copy_func(drm, npages, dst_aper, dst_addr,
+					   src_aper, src_addr);
+	mutex_unlock(&drm->dmem->migrate.lock);
+	return ret;
+}
+
+static int nouveau_dmem_clear(struct nouveau_drm *drm, u32 length,
+			      enum nouveau_aper dst_aper, u64 dst_addr)
+{
+	int ret;
+
+	mutex_lock(&drm->dmem->migrate.lock);
+	ret = drm->dmem->migrate.clear_func(drm, length, dst_aper, dst_addr);
+	mutex_unlock(&drm->dmem->migrate.lock);
+	return ret;
+}
+
+static int nouveau_dmem_fence_new(struct nouveau_drm *drm,
+				  struct nouveau_fence **fence)
+{
+	int ret;
+
+	/*
+	 * nouveau_fence_new() without the allocation under migrate.lock:
+	 * the fence is allocated first, the lock only covers the emit.
+	 */
+	ret = nouveau_fence_create(fence, drm->dmem->migrate.chan);
+	if (ret)
+		return ret;
+
+	mutex_lock(&drm->dmem->migrate.lock);
+	ret = nouveau_fence_emit(*fence);
+	mutex_unlock(&drm->dmem->migrate.lock);
+	if (ret)
+		nouveau_fence_unref(fence);
+	return ret;
+}
+
 static struct nouveau_dmem_chunk *nouveau_page_to_chunk(struct page *page)
 {
 	return container_of(page_pgmap(page), struct nouveau_dmem_chunk,
@@ -168,10 +229,10 @@ static int nouveau_dmem_copy_folio(struct nouveau_drm *drm,
 	if (dma_mapping_error(dev, dma_info->dma_addr))
 		return -EIO;
 
-	if (drm->dmem->migrate.copy_func(drm, folio_nr_pages(sfolio),
-					 NOUVEAU_APER_HOST, dma_info->dma_addr,
-					 NOUVEAU_APER_VRAM,
-					 nouveau_dmem_page_addr(spage))) {
+	if (nouveau_dmem_copy(drm, folio_nr_pages(sfolio),
+			      NOUVEAU_APER_HOST, dma_info->dma_addr,
+			      NOUVEAU_APER_VRAM,
+			      nouveau_dmem_page_addr(spage))) {
 		dma_unmap_page(dev, dma_info->dma_addr, page_size(dpage),
 					DMA_BIDIRECTIONAL);
 		return -EIO;
@@ -183,7 +244,6 @@ static int nouveau_dmem_copy_folio(struct nouveau_drm *drm,
 static vm_fault_t nouveau_dmem_migrate_to_ram(struct vm_fault *vmf)
 {
 	struct nouveau_drm *drm = page_to_drm(vmf->page);
-	struct nouveau_dmem *dmem = drm->dmem;
 	struct nouveau_fence *fence;
 	struct nouveau_svmm *svmm;
 	struct page *dpage;
@@ -264,7 +324,7 @@ static vm_fault_t nouveau_dmem_migrate_to_ram(struct vm_fault *vmf)
 		goto done;
 	}
 
-	nouveau_fence_new(&fence, dmem->migrate.chan);
+	nouveau_dmem_fence_new(drm, &fence);
 	migrate_vma_pages(&args);
 	nouveau_dmem_fence_done(&fence);
 	dma_unmap_page(drm->dev->dev, dma_info.dma_addr, dma_info.size,
@@ -528,7 +588,7 @@ nouveau_dmem_evict_chunk(struct nouveau_dmem_chunk *chunk)
 		}
 	}
 
-	nouveau_fence_new(&fence, chunk->drm->dmem->migrate.chan);
+	nouveau_dmem_fence_new(chunk->drm, &fence);
 	migrate_device_pages(src_pfns, dst_pfns, npages);
 	nouveau_dmem_fence_done(&fence);
 	migrate_device_finalize(src_pfns, dst_pfns, npages);
@@ -729,6 +789,7 @@ nouveau_dmem_init(struct nouveau_drm *drm)
 	INIT_LIST_HEAD(&drm->dmem->chunks);
 	mutex_init(&drm->dmem->mutex);
 	spin_lock_init(&drm->dmem->lock);
+	mutex_init(&drm->dmem->migrate.lock);
 
 	/* Initialize migration dma helpers before registering memory */
 	ret = nouveau_dmem_migrate_init(drm);
@@ -764,13 +825,13 @@ static unsigned long nouveau_dmem_migrate_copy_one(struct nouveau_drm *drm,
 		dma_info->size = page_size(spage);
 		if (dma_mapping_error(dev, dma_info->dma_addr))
 			goto out_free_page;
-		if (drm->dmem->migrate.copy_func(drm, folio_nr_pages(page_folio(spage)),
+		if (nouveau_dmem_copy(drm, folio_nr_pages(page_folio(spage)),
 			NOUVEAU_APER_VRAM, paddr, NOUVEAU_APER_HOST,
 			dma_info->dma_addr))
 			goto out_dma_unmap;
 	} else {
 		dma_info->dma_addr = DMA_MAPPING_ERROR;
-		if (drm->dmem->migrate.clear_func(drm, page_size(dpage),
+		if (nouveau_dmem_clear(drm, page_size(dpage),
 			NOUVEAU_APER_VRAM, paddr))
 			goto out_free_page;
 	}
@@ -820,7 +881,7 @@ static void nouveau_dmem_migrate_chunk(struct nouveau_drm *drm,
 		addr += (1 << order) * PAGE_SIZE;
 	}
 
-	nouveau_fence_new(&fence, drm->dmem->migrate.chan);
+	nouveau_dmem_fence_new(drm, &fence);
 	migrate_vma_pages(args);
 	nouveau_dmem_fence_done(&fence);
 	nouveau_pfns_map(svmm, args->vma->vm_mm, args->start, pfns, i, order);
-- 
2.55.0


