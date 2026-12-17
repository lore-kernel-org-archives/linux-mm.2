Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A7F4B606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 04:44:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BMv3lgu9
Received: by kanga.kvack.org (Postfix)
	id 42A006B05C9; Wed, 16 Dec 2026 23:43:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3DAB26B05CB; Wed, 16 Dec 2026 23:43:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2C6CC6B05C9; Wed, 16 Dec 2026 23:43:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E83FA6B05C9
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 23:43:36 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 76B38A76A3
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:43:36 +0000 (UTC)
X-FDA: 85552231632.10.5559972
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by imf16.hostedemail.com (Postfix) with ESMTP id 4758D180006
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:43:34 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=BMv3lgu9;
	spf=pass (imf16.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797482614;
	b=RZ2lvJHwh9rJQPDiomyM7AWGgK8fjCr6rQ1hvlD4ZAhUSDnE9F1zQPtEgcwumZrMHUd2mG
	rPQul1x8e4DhDWB/Oiq1kitYfaaNT9yV28d+pKiUr1I6IggTdH7PVLAKN21MNEXKSu/u75
	b6iI+4eeGSC7E1OlTyaFrv40ZTHbnN4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797482614;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EW/9q2wW2rdoHLhO9tqED6JZGNpSnOiM+dz02yroTsU=;
	b=K+U2yOc/Lbolrx8kg5L6/LiXxLJYIff+Bo2avNucExnG6SbsulCngbc/H8/jJ0wyGfwgDX
	KsXt+Zjp2C+HxFCF2shCik42dUybaibSO+pJZkRS4XBHmgA5JnzK4v5+ntoW8ev7IKNFpa
	0LWx3lVO7eyzYnC8wzlUyBiWHlbP+t0=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=BMv3lgu9;
	spf=pass (imf16.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797482613;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EW/9q2wW2rdoHLhO9tqED6JZGNpSnOiM+dz02yroTsU=;
	b=BMv3lgu9aLB3s582pFSgOKRldxClGaN5O9+mExYrDr7i4G2C9hqKsPgsN0vQofi+1mom7U
	RWpxPPEGFtMfPRhU1FtEmMJ+cFLS5763HZjBF7K3CLgNZTGdSpp0XH8HHIAqlIKRrUmOfO
	Cwrc/YNow3Aw46izeUquJN7LWbM8RP4=
Received: from mail-lf1-f70.google.com (mail-lf1-f70.google.com
 [209.85.167.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-435-QsE4EUFpPdiy7QyGOnVkhg-1; Thu, 17 Dec 2026 04:43:31 +0000
X-MC-Unique: QsE4EUFpPdiy7QyGOnVkhg-1
X-Mimecast-MFC-AGG-ID: QsE4EUFpPdiy7QyGOnVkhg_1797482610
Received: by mail-lf1-f70.google.com with SMTP id 2adb3069b0e04-5c51a191402so94136e87.1
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:43:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797482610; x=1798087410;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EW/9q2wW2rdoHLhO9tqED6JZGNpSnOiM+dz02yroTsU=;
        b=PRmynGv46qMgcPAJABXfaomds4xG3serj9d6leoP7fijgS/wR1eKcuK9MnBteiTAvT
         ZYiU6lPhV/yZxFC/Kkbsl8eLGdY9ZW5FDxjgBV8st0ZBMyt+Cf4M2o0hOnAujGbcdTWf
         GP8waswCOWReQZa9bJlROrC9DxXohTNeSxwQp6xzWyMc+pjO0ErMAGs1L3BlcbzGjS+5
         vObwLnHufzej8maeTVbNws/MpqYF+C06E/lQpj5H/ahXKSTKCmT76ylsU3wLKeZu5Atk
         v7ZNQLukSh8FGQQXN+Yt452eeqEoTouReZcFEjlG1VA5hQShUUI8xQRpYgeCqoM2R8NX
         kdgA==
X-Gm-Message-State: AB4q+uELeQkKfkmWoLy0WhlFyRllP9dF6CIOS/6YImdWOaq4C+df5aWL
	MDm3mG2R38NWSLUpcLNLny2YyjoAGHSuUIoqNbNMzHV14Rk16e0nf2K2o+Hqq6xNJ4WOZXq+25c
	6jYsqN7iAKh6vijbdV//5mKDGXfwF00G885JuCdtcT3M8K05UWLEwr+x4WbHsK45t2klAGWASiG
	0qVzprXnkP3m1/h693wIligb6xdYMoVp25d4FVZQ==
X-Gm-Gg: AZFdTZeq20M02wwgvMXiuyH5WARlHag3dWQJKybAbIbFSB0lzYlrSVXPG0JHTnV68/6
	BHW9SrUMS34Zs18lDLAAm3bEHUMKtKxBQoNtmMUY2311S9QxTGz1P2r6MAjUrKQDIKAhc80S4Tz
	mmnxqEDm4KYKgI8RqVr9mvMUmDd5cj7FkZVbvwvdaxgmBGBH84H1oLjG9MK0HKgpFZi/TuVPtXU
	qgGEthVcuBH+p8lkNwMk0LLkXIpPI79dPqDNMQnpk3KV0+RzZ+W9RGD4zm9L1i3w3IAvY44Vogt
	PDokdnCREoWaysybZD6Y19ljgkivLTH6o6sGMWqNy/rX0O46ahA06EuK54/fOPnHERWj++TMRwv
	udYizJYBii5Stvz0kv8U4Rp+WWrNad+h3IqQOGadzDqvDnwQefxMgLX7dtu+RjuayOIhtkJ/abN
	uwpfAr
X-Received: by 2002:a05:6512:2513:b0:5c5:4dd7:9433 with SMTP id 2adb3069b0e04-5c55af2da6emr149268e87.59.1797482610047;
        Wed, 16 Dec 2026 20:43:30 -0800 (PST)
X-Received: by 2002:a05:6512:2513:b0:5c5:4dd7:9433 with SMTP id 2adb3069b0e04-5c55af2da6emr149236e87.59.1797482609414;
        Wed, 16 Dec 2026 20:43:29 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm1561933e87.4.2026.12.16.20.43.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:43:28 -0800 (PST)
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
Subject: [PATCH v19 17/19] drm/nouveau/dmem: commit migrate_to_ram() only after the copy is confirmed
Date: Thu, 17 Dec 2026 06:42:06 +0200
Message-ID: <20261217044208.3464597-18-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217044208.3464597-1-mpenttil@redhat.com>
References: <20261217044208.3464597-1-mpenttil@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: f-AaXMcbcK80rgdywSyAxHjTuAwPqks0QWdu6SIYjzY_1797482610
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 4758D180006
X-Rspamd-Server: rspam03
X-Stat-Signature: m7xofqzs97r399scdo8n5gnpaxaks3uw
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797482614-515051
X-HE-Meta: U2FsdGVkX1+210RBfvJn8X4GXcgahzixAzpzD/dkZq5ipi48JSevPpGjzhrrtH8MOc0yRgetEFx5PV9Ou99PMUZwXA5G3/HFxbWN+x0Rhq1WbkEwLkx4kB94DxlKDgir96gmsVvOuTfSH4eZBf94mVHjKpH5+QXRMENOEW3RLdHTYkid2/lkuVMKm7gIc6NWIDumkaytVx+dV2VH1r07Au1t+/PKVUTH4oEzdhRVWB/Iyji+PK62ZHWE1061F9ryczXdVukqjFjeTxKe1vCOYIengmvUSVXDbL4idNbeg21BlzvOeQsgDiULMcZJOaWKFF6UndvAJmbwmH5pfNUIzTHfnNsFEJflXTh28WWg0paqAuKMoE6ISc5dCRusOO+Hn36Ql39Ge81OeIG97oF0SRrof+2CYV/chHji2iD5wwqM5sX3/THscnZQYSpymqqrjutIinh7MAebnbI9+YTvkX3UV0Uylk9lraF3zLERsrcGB/FhAOfLbFhweMNc6x4YvBZdWOW65JWh0XFtOrq5ZgyY3O99e+ToUbD3Ht/N5EGc9F67D28Cf5/xWPv4CwoaQMtYKvcfXjwgG5ik4OhFmBU25g4kjwvTUl5MPkbgmPhPvEoNK5KRtu1E9rAOkEHiGpxeItp3HPDrl3gl1rN71CkgQniVaQbZR1l4wc46hmCjGYziM3g8lTBKqhnGfIsJQAO8GPxjco9ggSfccoFxK8QlvY731GD4e/YauDUTtnzfpfSRKeKUtEwd+c8sSKBqHrkVnkC/bKhfO35f4EXLLR9YayGlQbewW2m44n36+4VN08Ok9E9WEZqoC9B5pyk/vrTd1nM4EPCyWRjqWw8wDzBpptmk2VY/Dh4Mq/At109uR3vXfRUve4N6E6W7bBpJv5WD0r4kIx5H8AsoxtarDVxXt0t66kynO9SKp9wT0tLht6o4GE63ki6NDLgHrZgsPqhsU1zBcVYP6c6NwUF
 fuBUB/iM
 9qGVA52KCia1yERca07piIGebt8YmqNBml5jTlJ9OrRqS7icszsyH3+/zOdA22gF3dxPoo+E+aiFka1NEeJw6EDwk0O5eCTqhGvFbq4GgXfoE4Q14agaax7kg1i1Ac/CDwYXvC5zMLhJElCM5rlSZk8drxz4hwV3cdwTi3lA75swmR627Gc+uJRBwKfSu7trSlLonAYrOiMh9YMb6d5mXUgTlgKhyuuzWI8+UwJn7zzIfHEAd1bxspZ+W7MRiqrTF/BbJQuZ5hCLHuNTTVhkWqxJm9t6wCyIy6jYJg7aaDbd+rnk7NAh0LoAqw31n5MYWU1L+yj2sp4JFE7wBESbhpqDu8RLxi7mvjbuKSjUEJziWB2LMfG2Xd+ZMRUzKFkkADnyVUfspoUO5zZlJPW99WJcgSZryjXRCSr5HOdE35V4Asb8KLZXHRYtTBZNDcgsNqOLaPPdSAqfwRpGilHGNjVV+kPqViOXOcxbrRtED/dmS3HLQUmVDhW1+BcZdNyMbcH83kov/B0JCTXLSuN+GD/ETqr1kULD3r3e0cFSOv3J0g/2++UyX90iTXh2JqsEI1VALVA92pEIdFr8ZywhfTpSyFZ9PD78RxYAOC4tfrzZGMZaffWtDcZeV8g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mika Penttilä <mpenttil@redhat.com>

nouveau_dmem_migrate_to_ram() ignores the nouveau_fence_new() result,
commits the migration with migrate_vma_pages() before the copy has
completed, and then waits for the fence, ignoring a timeout. A failed
fence allocation leaves the fence uninitialized, and a copy that doesn't
complete in time leaves the process with a page that wasn't fully
copied. And when the copy can't be queued, finalize maps the unwritten
destination in place of the device private page, losing its data.

Allocate the fence before queuing the copy, so that no allocation can
fail once it runs, and don't queue a copy on a dead channel. If the copy
can't be queued, free the destination, so that finalize restores the
device private pte. Wait for the fence, up to its own timeout, and
commit the migration only once the copy is confirmed: a fence signaled
with an error, as a channel kill does, doesn't count. Otherwise abort
it: finalize restores the device private pte with the data intact, and
the fault returns SIGBUS. The destination page and its DMA mapping may
still be in use by the copy engine, so they are leaked rather than
freed: no completion signal can be relied on to free them, as a channel
teardown signals pending fences without an error. The copy and its fence
are queued under one hold of the channel lock, as TTM does, so nothing
is pushed in between, and a killed channel is checked again under it;
the destination is locked and DMA-mapped before. A fence that can't be
emitted (a killed channel, or no ring space for a second) leaves the
copy unconfirmed too. A copy that times out can be aborted again on a
later fault, each time leaking its page; a GPU in that state needs a
reset anyway. The early returns after allocating the src/dst arrays now
free them too.

In testing on a GTX 1080 Ti (over 50 OpenCL runs with migrate on fault,
and runs without), every copy completed within the wait; the abort path
was never taken.

The leak is just a safety net in experimental code not meant for
production. Even as such, with lots of testing, it has never been hit.
If it ever becomes a problem, a later fix will be made, if feasible on
this hardware.

Fixes: c32287471077 ("gpu/drm/nouveau: enable THP support for GPU memory migration")
Fixes: bfe69ef94aee ("nouveau: simplify nouveau_dmem_migrate_to_ram")
Fixes: d9b719394a11 ("nouveau/dmem: refactor nouveau_dmem_fault_copy_one()")
Signed-off-by: Mika Penttilä <mpenttil@redhat.com>
---
 drivers/gpu/drm/nouveau/nouveau_dmem.c | 175 +++++++++++++++++++++----
 1 file changed, 149 insertions(+), 26 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_dmem.c b/drivers/gpu/drm/nouveau/nouveau_dmem.c
index ec6332d7d5b3..218e016475f0 100644
--- a/drivers/gpu/drm/nouveau/nouveau_dmem.c
+++ b/drivers/gpu/drm/nouveau/nouveau_dmem.c
@@ -95,8 +95,8 @@ struct nouveau_dmem_dma_info {
 };
 
 /*
- * The fence for the copy is emitted after the lock is dropped, by
- * nouveau_fence_new(): a TTM move queued in between only delays it.
+ * Queues a copy under the lock. migrate_to_ram() holds the lock across its
+ * copy and the fence emit instead, as TTM does (nouveau_dmem_copy_folio()).
  */
 static int nouveau_dmem_copy(struct nouveau_drm *drm, u64 npages,
 			     enum nouveau_aper dst_aper, u64 dst_addr,
@@ -181,13 +181,73 @@ static void nouveau_dmem_fence_done(struct nouveau_fence **fence)
 	}
 }
 
-static int nouveau_dmem_copy_folio(struct nouveau_drm *drm,
-				   struct folio *sfolio, struct folio *dfolio,
-				   struct nouveau_dmem_dma_info *dma_info)
+/*
+ * Wait for the copy fence, interrupt driven, up to the fence's own timeout,
+ * and confirm the copy: a fence signaled with an error, as a channel kill
+ * does to its pending fences, doesn't confirm it.
+ *
+ * Returns 0 on completion, -EBUSY on timeout, -EIO if the fence signaled
+ * with an error. Consumes the fence reference.
+ */
+static int nouveau_dmem_fence_confirm(struct nouveau_fence **fence)
+{
+	int ret = nouveau_fence_wait(*fence, true, false);
+
+	if (!ret && dma_fence_get_status(&(*fence)->base) < 0)
+		ret = -EIO;
+	nouveau_fence_unref(fence);
+
+	return ret;
+}
+
+/*
+ * The copy could not be confirmed (no fence, timeout, or a fence signaled with
+ * an error): don't migrate, so finalize restores the original ptes and the
+ * source stays valid. The copy engine may still be writing the destination,
+ * and there is no telling when it stops, so keep the destination folios: take
+ * them out of dst[], so that migrate_vma_pages() doesn't migrate those entries
+ * and finalize doesn't free them, and keep their allocation reference. The
+ * caller skips the DMA unmap. Only the destination is written by the copy;
+ * the source is restored and stays in use.
+ *
+ * This is rare: the copy didn't complete within the deadline. Leaking is the
+ * safe choice then: the engine may still write the destination, and no
+ * completion signal can be relied on to free it (a channel teardown signals
+ * pending fences without an error, so a fence callback can't tell a completed
+ * copy). The leaked destination stays allocated with its DMA mapping. A fence
+ * that can't be emitted (a killed channel, or no ring space for a second)
+ * leaves the copy unconfirmed too. A copy that times out, or whose fence
+ * can't be emitted, can be aborted again on a later fault, each time leaking
+ * its destination; a GPU in that state needs a reset anyway.
+ *
+ * The leak is just a safety net in experimental code not meant for
+ * production. Even as such, with lots of testing, it has never been hit. If
+ * it ever becomes a problem, a later fix will be made, if feasible on this
+ * hardware.
+ */
+static void nouveau_dmem_migrate_abort(struct nouveau_drm *drm,
+				       struct migrate_vma *args)
+{
+	unsigned long i;
+
+	for (i = 0; i < args->npages; i++) {
+		struct page *dpage = migrate_pfn_to_page(args->dst[i]);
+
+		if (dpage) {
+			folio_unlock(page_folio(dpage));
+			args->dst[i] = 0;
+		}
+	}
+	NV_ERROR_ONCE(drm, "svm: copy not confirmed, migration aborted\n");
+}
+
+
+/* Locks the destination and maps it for the copy, before the copy lock */
+static int nouveau_dmem_map_folio(struct nouveau_drm *drm, struct folio *dfolio,
+				  struct nouveau_dmem_dma_info *dma_info)
 {
 	struct device *dev = drm->dev->dev;
 	struct page *dpage = folio_page(dfolio, 0);
-	struct page *spage = folio_page(sfolio, 0);
 
 	folio_lock(dfolio);
 
@@ -196,28 +256,37 @@ static int nouveau_dmem_copy_folio(struct nouveau_drm *drm,
 	dma_info->size = page_size(dpage);
 	if (dma_mapping_error(dev, dma_info->dma_addr))
 		return -EIO;
+	return 0;
+}
 
-	if (nouveau_dmem_copy(drm, folio_nr_pages(sfolio),
-			      NOUVEAU_APER_HOST, dma_info->dma_addr,
-			      NOUVEAU_APER_VRAM,
-			      nouveau_dmem_page_addr(spage))) {
-		dma_unmap_page(dev, dma_info->dma_addr, page_size(dpage),
-					DMA_BIDIRECTIONAL);
-		return -EIO;
-	}
+/*
+ * Queues the copy into a destination mapped by nouveau_dmem_map_folio(), with
+ * drm->ttm.chan_lock held. migrate_to_ram() keeps the lock across the copy and
+ * its fence, and unmaps the destination if this fails; teardown eviction
+ * emits its fence later, as before.
+ */
+static int nouveau_dmem_copy_folio(struct nouveau_drm *drm,
+				   struct folio *sfolio,
+				   struct nouveau_dmem_dma_info *dma_info)
+{
+	struct page *spage = folio_page(sfolio, 0);
 
-	return 0;
+	return drm->dmem->migrate.copy_func(drm, folio_nr_pages(sfolio),
+					    NOUVEAU_APER_HOST,
+					    dma_info->dma_addr,
+					    NOUVEAU_APER_VRAM,
+					    nouveau_dmem_page_addr(spage));
 }
 
 static vm_fault_t nouveau_dmem_migrate_to_ram(struct vm_fault *vmf)
 {
 	struct nouveau_drm *drm = page_to_drm(vmf->page);
 	struct nouveau_dmem *dmem = drm->dmem;
-	struct nouveau_fence *fence;
+	struct nouveau_fence *fence = NULL;
 	struct nouveau_svmm *svmm;
 	struct page *dpage;
 	vm_fault_t ret = 0;
-	int err;
+	int err, fret = 0;
 	struct migrate_vma args = {
 		.vma		= vmf->vma,
 		.pgmap_owner	= drm->dev,
@@ -262,10 +331,24 @@ static vm_fault_t nouveau_dmem_migrate_to_ram(struct vm_fault *vmf)
 	 * than just one page on CPU fault. When such fault happens it is very
 	 * likely that more surrounding page will CPU fault too.
 	 */
-	if (migrate_vma_setup(&args) < 0)
-		return VM_FAULT_SIGBUS;
+	if (migrate_vma_setup(&args) < 0) {
+		ret = VM_FAULT_SIGBUS;
+		goto err;
+	}
 	if (!args.cpages)
-		return 0;
+		goto done;
+
+	/* Don't queue a copy on a dead channel: it could only be aborted */
+	if (atomic_read(&dmem->migrate.chan->killed)) {
+		ret = VM_FAULT_SIGBUS;
+		goto done;
+	}
+
+	/* Allocated before the copy is queued: no allocation can fail after */
+	if (nouveau_fence_create(&fence, dmem->migrate.chan)) {
+		ret = VM_FAULT_OOM;
+		goto done;
+	}
 
 	if (order)
 		dpage = folio_page(vma_alloc_folio(GFP_HIGHUSER | __GFP_ZERO,
@@ -274,6 +357,7 @@ static vm_fault_t nouveau_dmem_migrate_to_ram(struct vm_fault *vmf)
 		dpage = alloc_page_vma(GFP_HIGHUSER | __GFP_ZERO, vmf->vma,
 					vmf->address);
 	if (!dpage) {
+		kfree(fence);	/* not emitted: not yet a dma_fence */
 		ret = VM_FAULT_OOM;
 		goto done;
 	}
@@ -286,18 +370,52 @@ static vm_fault_t nouveau_dmem_migrate_to_ram(struct vm_fault *vmf)
 	svmm = folio_zone_device_data(sfolio);
 	mutex_lock(&svmm->mutex);
 	nouveau_svmm_invalidate(svmm, args.start, args.end);
-	err = nouveau_dmem_copy_folio(drm, sfolio, dfolio, &dma_info);
+	err = nouveau_dmem_map_folio(drm, dfolio, &dma_info);
+	if (!err) {
+		/* Held across copy and fence: nothing is pushed in between */
+		mutex_lock(&drm->ttm.chan_lock);
+		/* Killed meanwhile: checked again under the lock */
+		err = atomic_read(&dmem->migrate.chan->killed) ? -EIO :
+		      nouveau_dmem_copy_folio(drm, sfolio, &dma_info);
+		if (err) {
+			mutex_unlock(&drm->ttm.chan_lock);
+			dma_unmap_page(drm->dev->dev, dma_info.dma_addr,
+				       dma_info.size, DMA_BIDIRECTIONAL);
+		}
+	}
 	mutex_unlock(&svmm->mutex);
 	if (err) {
+		kfree(fence);	/* not emitted */
+		/*
+		 * Nothing was copied: free the destination, so that finalize
+		 * restores the device private pte instead of mapping it.
+		 */
+		folio_unlock(dfolio);
+		args.dst[0] = 0;
+		folio_put(dfolio);
 		ret = VM_FAULT_SIGBUS;
 		goto done;
 	}
 
-	nouveau_fence_new(&fence, dmem->migrate.chan);
+	/*
+	 * Commit the migration only once the copy is confirmed. Without a
+	 * fence the copy can't be confirmed: treat it as failed.
+	 */
+	fret = nouveau_fence_emit(fence);
+	mutex_unlock(&drm->ttm.chan_lock);
+	if (fret)
+		nouveau_fence_unref(&fence);
+	if (!fret)
+		fret = nouveau_dmem_fence_confirm(&fence);
+	if (fret) {
+		/* finalize restores the device private pte, data intact */
+		nouveau_dmem_migrate_abort(drm, &args);
+		ret = VM_FAULT_SIGBUS;
+	} else {
+		dma_unmap_page(drm->dev->dev, dma_info.dma_addr, dma_info.size,
+			       DMA_BIDIRECTIONAL);
+	}
 	migrate_vma_pages(&args);
-	nouveau_dmem_fence_done(&fence);
-	dma_unmap_page(drm->dev->dev, dma_info.dma_addr, dma_info.size,
-				DMA_BIDIRECTIONAL);
 done:
 	migrate_vma_finalize(&args);
 err:
@@ -550,10 +668,15 @@ nouveau_dmem_evict_chunk(struct nouveau_dmem_chunk *chunk)
 			}
 
 			dst_pfns[i] = migrate_pfn(page_to_pfn(dpage));
+			if (nouveau_dmem_map_folio(chunk->drm,
+						   page_folio(dpage),
+						   &dma_info[i]))
+				continue;
+			mutex_lock(&chunk->drm->ttm.chan_lock);
 			nouveau_dmem_copy_folio(chunk->drm,
 				page_folio(migrate_pfn_to_page(src_pfns[i])),
-				page_folio(dpage),
 				&dma_info[i]);
+			mutex_unlock(&chunk->drm->ttm.chan_lock);
 		}
 	}
 
-- 
2.55.0


