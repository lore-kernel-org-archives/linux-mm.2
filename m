Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7C1DA606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 04:44:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VnHj3eRb
Received: by kanga.kvack.org (Postfix)
	id 9CFA56B05CC; Wed, 16 Dec 2026 23:43:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9A72E6B05CD; Wed, 16 Dec 2026 23:43:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7FAD56B05CE; Wed, 16 Dec 2026 23:43:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 21D126B05CC
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 23:43:44 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 84768A01BB
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:43:43 +0000 (UTC)
X-FDA: 85552231926.29.35DE48C
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	by imf02.hostedemail.com (Postfix) with ESMTP id 1C2248000F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:43:40 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=VnHj3eRb;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf02.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797482621;
	b=LXiUmO2CzZXHnRUwHFL11nDHZLYNa5SWwGuM2ntKwnQkTHFdteL8N5pe+mo+q6iK/9baGs
	CicnOYa0dnEWGvHvWm7BKEFscZ3qDFnzhO1X7TObYBwow4wdhFk1Cl1Gsw9cVnxdR9wQdZ
	khKCCQBS4qETVbt8lFbhx4ovVWB0Aks=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797482621;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fHqKqjU1Z1yWJxx7fs4wFTfTxz/G4IIsQvdeEXq5etg=;
	b=R+czMjU1GCblPRXVQno9qaVZSCkoqubJq4mZ5pe/5DcgEn3J66A+2lBnyM5jUsjSU1BEYa
	PvmLTlpqSN9nN77XDaWZCy9EhCK39gRuY907oiqs6Q+piYZN4/2dvqKLnVZP01/EcF4Py2
	PzBOII4BXx8DtSEmeIPBTlIIPlFB3Jc=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=VnHj3eRb;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf02.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797482620;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fHqKqjU1Z1yWJxx7fs4wFTfTxz/G4IIsQvdeEXq5etg=;
	b=VnHj3eRbahD26MtPCTIVnCdgEw3o0+7gQiygfQCEkac4Lr/tarnfE3JCWu5Qyw/+6fj6x7
	I9D5Zv/Ch+MaAbSua3hA08vuxopZw5T9qn/f8S+B13BxDKVBBwts77fRGRXHn8Ig+FFtzA
	voqjRV//UeCkLXzAkqzmY/OYc0ZL2aw=
Received: from mail-lj1-f200.google.com (mail-lj1-f200.google.com
 [209.85.208.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-350-QsjWN-vmPg2RFVwHoylsjg-1; Thu, 17 Dec 2026 04:43:38 +0000
X-MC-Unique: QsjWN-vmPg2RFVwHoylsjg-1
X-Mimecast-MFC-AGG-ID: QsjWN-vmPg2RFVwHoylsjg_1797482617
Received: by mail-lj1-f200.google.com with SMTP id 38308e7fff4ca-3acf056c220so1860601fa.3
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:43:38 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797482617; x=1798087417;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fHqKqjU1Z1yWJxx7fs4wFTfTxz/G4IIsQvdeEXq5etg=;
        b=bKLs1oTq4cb5YRNPIwkYQVLPK0DBia5s/Bidb0OWLVZ6aCn0HwILx0DBXOo0wO7gte
         OUMZhbHgsT7RDkAXXzGG6p+QbEsV1Gmwn4TFksDnnwV1RjB9StIx4mU9f2R/0fXh7qVh
         4kJ8y+aa8htYvsjuML0Uc0RwB+9TSD2IGBNgJMWPN2ZT2ubxkYbavfwAcTERqo8E7U5e
         yBPrqHRMFbaxfRnJaJeHPLd8MYO49GPmQroVASqNWATWz8pKsjKtN0jh17O+YJeNMHVs
         INz4tDvUx5bRSSKJZJc6g01IVPx7owPgeKGATrJSaZT0L15KZJ6PvpJg8Djg49aSrGbm
         Teew==
X-Gm-Message-State: AB4q+uGYphWq+WjZTFREtta1dVmNkHMKPSY8HBicNKArJxJUsDe+QsUm
	MwtS405Y5IiLIoChXDSxWSEAaxDIvEagsBzsfGtQgcbVHj7WsTU3p/qXdLLvSDEwy5/waeR4ybV
	VfvYAFs9Iik7zKW6XzlGchpq7OVyobSaY5uYwY8vE800YgM89RvotJXmpUXM0i9x9su7yDQ1d0a
	RaNAdqtwcF8K37LXmL/ue0E0pSFSZfL+mg4VkLhw==
X-Gm-Gg: AZFdTZc1672Tc8DR2eAWDsb2dqvW+Zh+8IW/mXEsCswNm5iljWB3HKr1v1HiPDl2ZEs
	h+Qugj85LoDm6JH+KasgIAZZ3LQQIO3LlXmuz3IvFfl/th4YiYknrneAWKrVz+BwtzOdAQev0Oe
	w9P0QJ/ccAADRJoNiIq1F69jT9RKDDqeKVKK2FuF4F8fY0jtqG2FuliQZUUnPc/8xT3wHWwxV0Q
	NWKyHZYuy8lEmTsvSkOXYBedUlcqS94v2hYDBJTwxFW5wXYswfbmz0VrPTcdvoZ6YoDUt/f1fZH
	oCOSaMJb5woqRLRi2F9UQ4d3dBK+j01K5LLNfJsJBCzpIbcParAxiNfY75a2LbZ0U1RbQ53AzU/
	eeYHJIS9CdLijKPwL6Rn1u19Ndh5WsLGax+bACZ3vPRuoiVkF+kqvYvI9ENP3SOXljJMmbVC4WY
	944aaT
X-Received: by 2002:a05:6512:6192:b0:5c3:7b2a:f83d with SMTP id 2adb3069b0e04-5c55af18ae8mr140587e87.47.1797482616418;
        Wed, 16 Dec 2026 20:43:36 -0800 (PST)
X-Received: by 2002:a05:6512:6192:b0:5c3:7b2a:f83d with SMTP id 2adb3069b0e04-5c55af18ae8mr140561e87.47.1797482615585;
        Wed, 16 Dec 2026 20:43:35 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm1561933e87.4.2026.12.16.20.43.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:43:34 -0800 (PST)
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
Subject: [PATCH v19 19/19] drm/nouveau/svm: add support for migrate on fault
Date: Thu, 17 Dec 2026 06:42:08 +0200
Message-ID: <20261217044208.3464597-20-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217044208.3464597-1-mpenttil@redhat.com>
References: <20261217044208.3464597-1-mpenttil@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: W60WjZ26F4f0dbzXmo0ATsHb3x4ay0ARqLP2Mg4U5ks_1797482617
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 1C2248000F
X-Stat-Signature: kqw495biqbabjjxfr31cpgxtzngpdi4b
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797482620-208196
X-HE-Meta: U2FsdGVkX1+6OdxX6pkRE6c2OQBC9KtRKp6R1UTQSLUTA2bc8w+oxshK9Z3AnfEGqFjTZGpnOgSL5WyMB/PpZ1NkooHvHv+oXvawyjV2Hu005BN6lnAM647f/G9+R3HWQ0ATZh6zq+fVKP0VGMSDNyW2cdke1CDiWVqdzcgfBNf+MJvJA+kApFFFRGnCK2QRvb260hB9LxvVpq8SZZqY6+HRdmbS1Vlf+459tjqeTNfDk0LWkU0Q7hnwcK/l0B5BzMEZxSPvuDneU/rLu4fT6KjSQyYzSImAbzZj2jWj7E4fkik8lTIeRwXSS68bdcwA9gx9/Fxrjtun4pWdcgX0Jz/VEMKFGlq4JZVI7T3qcIOllRh1L/dLQFuEdNHwQXvHb1gj/Cuwhkx7KQvYKeTuWHmTZhiTfNgWitDj9ElU5FkgzbKriW1T7IpbhL8O28XM4C7kXbl/xrNvi6pmMWJXakQ0X+TosKh5d2/lMBYVIYeHOOR+o4xdKhlM04EI0cNJebSx+oqS5yUGyBa4OjsidpPbWkVaSSG6NwTYq0nNxlyFzSPZAjIKNw/rvRU22Y06ihEuO8nhFR3TeoaPBn+XoRaKyHnZOksl1mNVvntFkLB1bKkZ33on7lFSa7/Tpw5wart1tOIMnq8E92ayEwzyaVv63V/t/qCnRxkJRlDnUOqxTHPoW9DbXxGqliuPchdpWYKtmydJVseDZm9JLlS9TvuiJ+atSuZpuMrmB06ld7+mWiSwzG1Glknwx6BjHYM6YRkSlQ7AOyrJfckwykER6BCSi8zXCjuBtpAJ6rPydFarjIUdbLJD2xmP5/ZPLV3G9z/04s5XIDCHWvVEuYjVC4t0DJMfV4ZJapZ6iaiKkKd374QoQgaYxiyDpjSSs3asB74cxw1yEjLPP6i/ksBF4Bpfku+SQBp9R6+gUvqCsBqMk94yMdNDWQ2sTJ91kVp/TmCAejrRM7xNay1/1Bx
 rB4pZTbo
 8D+TaUtEZqcc5+aQUc2zKKXxxkhT+Zo/kNN6QNrZu+OLvlri5I6OuZubaiPI29LYeVNZ+lCzpErOChM+WlWJ0bQnkaal4E8AdJD3f5nTPk7vyea2fRM3PE2z/tOw9BxSGe1iPWX/1MMjz+EXRXbtB7cz7MhFPr8o7i/hSJOxm/xvNCImArIYLlCY2UK7dqH6XZpAd7INqxQFT6laker/l46rWb5g5px3frzm91AElmfNbLJhhSzgjvm6gYWIqH4YphCgcllgoJkqlYQKkg1KwBdtFFhYFMgk2XurcJFq+XtoUSLtrj0a2ve73Mi+jzTdeROL0xnYiPysMKRQ48gbYCvOuFRYhJWTJgN/RZoFc+R2nF+zU+pUmmL2/t1ek6TYVngTLWDeHHq4CAoLxTTye2YssHG/4azhpacelBtt95k/Re9CZ+KimjKNRyRGCpoxUl4wDuiND3Rvi+H8H0hpsiBZH+y6DCokmZ9vYmRzGcrJmW+FbBNMJYSZg/IPQsdKJKLfIO2g5bxBtzJlhpa/3X6+nlS2hzZz8m1vNPi3x0kKXYMb39sk6o/8gBmdO0hGyfQnFdUTL9253cC//j+KVtMeSMrzewQFcf3++o/UvhFk7+vGbd0OMR4UZpA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mika Penttilä <mpenttil@redhat.com>

Add a user of HMM_PFN_REQ_MIGRATE: migrate on fault for nouveau, gated
by the svm_migrate_on_fault module parameter (default off, documented in
Documentation/gpu/nouveau.rst). When enabled the policy is fully lazy:
pages are migrated to VRAM on GPU fault, and SVM_BIND no longer migrates
up front. The parameter is latched per svmm when it is created, so one
svmm never mixes the two policies.

nouveau_dmem_migrate_fault() faults a page in and collects it for
migration in a single hmm_range_fault() walk. It reuses the copy channel
lock, the fence confirmation and the abort handling of the previous
patches. On abort the source folios and their DMA mappings are kept as
well, as the engine reads them; the destination VRAM folios kept pin
their chunk, so unbinding the device then warns and waits. After such a
failure, or on a dead or stalled copy channel, migrate on fault turns
itself off, with a one-time warning in the kernel log.

A GPU fault never waits for anything that may wait for the faulting
work: the VRAM pool is grown by a work item, and the copy channel is
only tried (a busy one is checked before the walk, so no THP is split
for nothing); otherwise the page is mapped in place, and stays there
(migrate on fault is best effort). Ring space for the copies and their
fence is reserved before queuing. The copy engine may not progress while
the fault is unreplayed, so a full ring may not drain until then: the
reservation then times out and migrate on fault turns itself off. A full
ring is rare; in testing (over 50 OpenCL runs with migrate on fault) it
never happened. The faulting channel is replayed before waiting on the
copy, once per migrated page. The replay is global, so warps still
waiting on pages of the batch fault again: in testing (64 pages), the
fault buffer got 3.6 times the entries it gets without migrate on fault,
collapsing into about the same number of handled faults.

An address space with migrate on fault maps system memory with 4 KiB
GPU pages only, as nvkm ignores an unmap smaller than the GPU mapping.
When migrate on fault can't help, the fault falls back to
nouveau_range_fault(), except after a permission error or a fatal
signal. Pool growth is disabled before the fault worker stops on
teardown and suspend.

The svmm and the fault's notifier record the walking task, so their own
MIGRATE invalidations are skipped, and migrate_to_ram() declines a fault
from that walk. The walk holds the mmap lock throughout, as migration
needs, and waiting for each copy in the fault worker serializes SVM
faults. Batching (one replay per fault batch), asynchronous completion,
faulting in whole THPs (no MIGRATE_VMA_SELECT_COMPOUND: a covering THP
is split first), growing the pool before it is empty, and a migration
policy are left for later.

Known pre-existing limits, shared with nouveau_range_fault(): mapping
over a valid host PTE doesn't release its DMA mapping, and a GPU write
fault on nouveau's own read-only device private page refaults, as
hmm_range_fault() doesn't fault the caller's own device private pages.

Signed-off-by: Mika Penttilä <mpenttil@redhat.com>
---
 Documentation/gpu/nouveau.rst          |  13 +
 drivers/gpu/drm/nouveau/nouveau_dmem.c | 564 ++++++++++++++++++++++++-
 drivers/gpu/drm/nouveau/nouveau_dmem.h |  19 +
 drivers/gpu/drm/nouveau/nouveau_drm.c  |  12 +-
 drivers/gpu/drm/nouveau/nouveau_svm.c  | 196 ++++++---
 drivers/gpu/drm/nouveau/nouveau_svm.h  |  17 +
 6 files changed, 745 insertions(+), 76 deletions(-)

diff --git a/Documentation/gpu/nouveau.rst b/Documentation/gpu/nouveau.rst
index cab2e81013bc..ed34931efea8 100644
--- a/Documentation/gpu/nouveau.rst
+++ b/Documentation/gpu/nouveau.rst
@@ -30,3 +30,16 @@ GSP Support
 
 .. kernel-doc:: drivers/gpu/drm/nouveau/include/nvkm/subdev/gsp.h
    :doc: GSP message handling policy
+
+SVM migrate on fault
+--------------------
+
+With the experimental shared virtual memory support
+(``CONFIG_DRM_NOUVEAU_SVM``), the ``nouveau.svm_migrate_on_fault`` module
+parameter (default off) selects a lazy migration policy: system memory is
+migrated to VRAM when the GPU faults on it, in the same page table walk
+that resolves the fault. ``SVM_BIND`` then doesn't migrate the bound range
+up front, and pages the GPU already maps in system memory stay there until
+they fault again. A page that can't be migrated is mapped in place. The
+parameter can be changed at runtime; each process uses the value it had
+when the process set up SVM on the device.
diff --git a/drivers/gpu/drm/nouveau/nouveau_dmem.c b/drivers/gpu/drm/nouveau/nouveau_dmem.c
index 2b92f9f89663..9f5c7f0ff06c 100644
--- a/drivers/gpu/drm/nouveau/nouveau_dmem.c
+++ b/drivers/gpu/drm/nouveau/nouveau_dmem.c
@@ -40,6 +40,8 @@
 #include <linux/hmm.h>
 #include <linux/memremap.h>
 #include <linux/migrate.h>
+#include <linux/jiffies.h>
+#include <linux/mmu_notifier.h>
 
 /*
  * FIXME: this is ugly right now we are using TTM to allocate vram and we pin
@@ -87,6 +89,19 @@ struct nouveau_dmem {
 	struct page *free_pages;
 	struct folio *free_folios;
 	spinlock_t lock;
+	/* Adds a chunk for migrate on fault, which can't wait to allocate one */
+	struct work_struct grow_work;
+	/* grow_work disabled by nouveau_dmem_stop_grow(), under grow_lock */
+	bool grow_stopped;
+	/* Stopped for teardown: never enabled again */
+	bool grow_final;
+	struct mutex grow_lock;
+	/* After a failed chunk allocation, not before this time again */
+	unsigned long grow_after;
+	/* A migrate on fault copy failed: don't migrate on fault anymore */
+	bool fault_copy_failed;
+	/* Task in the hmm_range_fault() of a migrate on fault (one at a time) */
+	struct task_struct *migrating;
 };
 
 struct nouveau_dmem_dma_info {
@@ -208,7 +223,9 @@ static int nouveau_dmem_fence_confirm(struct nouveau_fence **fence)
  * them out of dst[], so that migrate_vma_pages() doesn't migrate those entries
  * and finalize doesn't free them, and keep their allocation reference. The
  * caller skips the DMA unmap. Only the destination is written by the copy;
- * the source is restored and stays in use.
+ * the source is restored and stays in use. When the source is the DMA-mapped
+ * page (migrate on fault), the caller keeps it too, so it isn't freed while
+ * the engine may still read it.
  *
  * This is rare: the copy didn't complete within the deadline. Leaking is the
  * safe choice then: the engine may still write the destination, and no
@@ -219,6 +236,7 @@ static int nouveau_dmem_fence_confirm(struct nouveau_fence **fence)
  * leaves the copy unconfirmed too. A copy that times out, or whose fence
  * can't be emitted, can be aborted again on a later fault, each time leaking
  * its destination; a GPU in that state needs a reset anyway.
+ * Migrate on fault turns itself off after such a failure.
  *
  * The leak is just a safety net in experimental code not meant for
  * production. Even as such, with lots of testing, it has never been hit. If
@@ -299,6 +317,14 @@ static vm_fault_t nouveau_dmem_migrate_to_ram(struct vm_fault *vmf)
 	struct folio *sfolio, *dfolio;
 	struct nouveau_dmem_dma_info dma_info;
 
+	/*
+	 * A fault run by the migrate on fault walk of this task (the page moved
+	 * to VRAM meanwhile): don't migrate it, its MIGRATE invalidation would
+	 * be skipped as the walk's own. The walk then reports the page as ours.
+	 */
+	if (READ_ONCE(dmem->migrating) == current)
+		return 0;
+
 	sfolio = page_folio(vmf->page);
 	order = folio_order(sfolio);
 	nr = 1 << order;
@@ -546,8 +572,117 @@ nouveau_dmem_chunk_alloc(struct nouveau_drm *drm, struct page **ppage,
 	return ret;
 }
 
+static void nouveau_dmem_grow(struct nouveau_dmem *dmem)
+{
+	if (time_after_eq(jiffies, READ_ONCE(dmem->grow_after)))
+		schedule_work(&dmem->grow_work);
+}
+
+/*
+ * Stop growing the pool before the SVM fault worker stops (teardown,
+ * suspend): a chunk allocation can wait for GPU work that only the fault
+ * worker lets finish. The work is disabled, so it can't be queued again
+ * until nouveau_dmem_start_grow() or nouveau_dmem_resume(); with @final
+ * (teardown), not at all.
+ */
+void nouveau_dmem_stop_grow(struct nouveau_drm *drm, bool final)
+{
+	if (!drm->dmem)
+		return;
+	/* Teardown and a switcheroo suspend can race */
+	mutex_lock(&drm->dmem->grow_lock);
+	if (final)
+		drm->dmem->grow_final = true;
+	if (!drm->dmem->grow_stopped) {
+		disable_work_sync(&drm->dmem->grow_work);
+		drm->dmem->grow_stopped = true;
+	}
+	mutex_unlock(&drm->dmem->grow_lock);
+}
+
+/* Only undoes nouveau_dmem_stop_grow(): resume can come without suspend */
+void nouveau_dmem_start_grow(struct nouveau_drm *drm)
+{
+	if (!drm->dmem)
+		return;
+	mutex_lock(&drm->dmem->grow_lock);
+	if (drm->dmem->grow_stopped && !drm->dmem->grow_final) {
+		enable_work(&drm->dmem->grow_work);
+		drm->dmem->grow_stopped = false;
+	}
+	mutex_unlock(&drm->dmem->grow_lock);
+}
+
+/* Migrate on fault turned off for good */
+static bool nouveau_dmem_migrate_on_fault_off(struct nouveau_drm *drm)
+{
+	return !drm->dmem || READ_ONCE(drm->dmem->fault_copy_failed) ||
+	       atomic_read(&drm->dmem->migrate.chan->killed);
+}
+
+/*
+ * Migrate on fault can be used: not after a copy failure, not on a dead copy
+ * channel, and not with an empty pool, which is grown meanwhile (see
+ * nouveau_dmem_page_alloc_locked()). Migrate on fault is best effort: a fault
+ * mapped in system memory meanwhile, e.g. the first ones before the pool has
+ * pages, isn't migrated later, as a valid GPU mapping doesn't fault again.
+ */
+bool nouveau_dmem_migrate_on_fault(struct nouveau_drm *drm)
+{
+	struct nouveau_dmem *dmem = drm->dmem;
+	bool empty;
+
+	if (nouveau_dmem_migrate_on_fault_off(drm))
+		return false;
+	/*
+	 * The copy channel is busy (e.g. a TTM move): its trylock in
+	 * nouveau_dmem_migrate_fault() would likely fail, so don't set up a
+	 * walk, split a THP or invalidate the range for nothing.
+	 */
+	if (mutex_is_locked(&drm->ttm.chan_lock))
+		return false;
+	spin_lock(&dmem->lock);
+	empty = !dmem->free_pages;
+	spin_unlock(&dmem->lock);
+	if (empty)
+		nouveau_dmem_grow(dmem);
+	return !empty;
+}
+
+static void nouveau_dmem_grow_work(struct work_struct *work)
+{
+	struct nouveau_dmem *dmem = container_of(work, struct nouveau_dmem,
+						 grow_work);
+	struct page *page;
+	bool empty;
+
+	/* Queued again while a failing allocation ran: keep the backoff */
+	if (time_before(jiffies, READ_ONCE(dmem->grow_after)))
+		return;
+
+	/* Queued again while running: the pool may have been grown already */
+	spin_lock(&dmem->lock);
+	empty = !dmem->free_pages;
+	spin_unlock(&dmem->lock);
+	if (!empty)
+		return;
+
+	/* Put back the page nouveau_dmem_chunk_alloc() takes for its caller */
+	if (nouveau_dmem_chunk_alloc(dmem->drm, &page, false)) {
+		/* VRAM full: don't evict for it on every fault */
+		WRITE_ONCE(dmem->grow_after, jiffies + 10 * HZ);
+		return;
+	}
+	spin_lock(&dmem->lock);
+	page->zone_device_data = dmem->free_pages;
+	dmem->free_pages = page;
+	nouveau_page_to_chunk(page)->callocated--;
+	spin_unlock(&dmem->lock);
+}
+
 static struct page *
-nouveau_dmem_page_alloc_locked(struct nouveau_drm *drm, bool is_large)
+nouveau_dmem_page_alloc_locked(struct nouveau_drm *drm, bool is_large,
+			       bool may_grow)
 {
 	struct nouveau_dmem_chunk *chunk;
 	struct page *page = NULL;
@@ -573,6 +708,15 @@ nouveau_dmem_page_alloc_locked(struct nouveau_drm *drm, bool is_large)
 		folio = page_folio(page);
 	} else {
 		spin_unlock(&drm->dmem->lock);
+		/*
+		 * Allocating a chunk can wait for TTM eviction, which can wait
+		 * for the faulting GPU work: from a GPU fault, grow the pool
+		 * later instead and migrate nothing now.
+		 */
+		if (!may_grow) {
+			nouveau_dmem_grow(drm->dmem);
+			return NULL;
+		}
 		ret = nouveau_dmem_chunk_alloc(drm, &page, is_large);
 		if (ret)
 			return NULL;
@@ -601,6 +745,7 @@ nouveau_dmem_resume(struct nouveau_drm *drm)
 	if (drm->dmem == NULL)
 		return;
 
+	nouveau_dmem_start_grow(drm);
 	mutex_lock(&drm->dmem->mutex);
 	list_for_each_entry(chunk, &drm->dmem->chunks, list) {
 		ret = nouveau_bo_pin(chunk->bo, NOUVEAU_GEM_DOMAIN_VRAM, false);
@@ -618,6 +763,7 @@ nouveau_dmem_suspend(struct nouveau_drm *drm)
 	if (drm->dmem == NULL)
 		return;
 
+	cancel_work_sync(&drm->dmem->grow_work);
 	mutex_lock(&drm->dmem->mutex);
 	list_for_each_entry(chunk, &drm->dmem->chunks, list)
 		nouveau_bo_unpin(chunk->bo);
@@ -695,6 +841,7 @@ nouveau_dmem_fini(struct nouveau_drm *drm)
 	if (drm->dmem == NULL)
 		return;
 
+	cancel_work_sync(&drm->dmem->grow_work);
 	mutex_lock(&drm->dmem->mutex);
 
 	list_for_each_entry_safe(chunk, tmp, &drm->dmem->chunks, list) {
@@ -876,6 +1023,9 @@ nouveau_dmem_init(struct nouveau_drm *drm)
 	INIT_LIST_HEAD(&drm->dmem->chunks);
 	mutex_init(&drm->dmem->mutex);
 	spin_lock_init(&drm->dmem->lock);
+	INIT_WORK(&drm->dmem->grow_work, nouveau_dmem_grow_work);
+	mutex_init(&drm->dmem->grow_lock);
+	drm->dmem->grow_after = jiffies;
 
 	/* Initialize migration dma helpers before registering memory */
 	ret = nouveau_dmem_migrate_init(drm);
@@ -886,8 +1036,8 @@ nouveau_dmem_init(struct nouveau_drm *drm)
 }
 
 static unsigned long nouveau_dmem_migrate_copy_one(struct nouveau_drm *drm,
-		unsigned long src,
-		struct nouveau_dmem_dma_info *dma_info, u64 *pfn)
+		struct vm_area_struct *vma, unsigned long src,
+		struct nouveau_dmem_dma_info *dma_info, u64 *pfn, bool fault)
 {
 	struct device *dev = drm->dev->dev;
 	struct page *dpage, *spage;
@@ -900,31 +1050,35 @@ static unsigned long nouveau_dmem_migrate_copy_one(struct nouveau_drm *drm,
 		goto out;
 
 	is_large = src & MIGRATE_PFN_COMPOUND;
-	dpage = nouveau_dmem_page_alloc_locked(drm, is_large);
+	/* From a fault the caller holds ttm.chan_lock, and no chunk is added */
+	dpage = nouveau_dmem_page_alloc_locked(drm, is_large, !fault);
 	if (!dpage)
 		goto out;
 
 	paddr = nouveau_dmem_page_addr(dpage);
 	if (spage) {
+		/* The engine only reads the source */
 		dma_info->dma_addr = dma_map_page(dev, spage, 0, page_size(spage),
-					 DMA_BIDIRECTIONAL);
+					 DMA_TO_DEVICE);
 		dma_info->size = page_size(spage);
 		if (dma_mapping_error(dev, dma_info->dma_addr))
 			goto out_free_page;
-		if (nouveau_dmem_copy(drm, folio_nr_pages(page_folio(spage)),
+		if ((fault ? drm->dmem->migrate.copy_func : nouveau_dmem_copy)(
+			drm, folio_nr_pages(page_folio(spage)),
 			NOUVEAU_APER_VRAM, paddr, NOUVEAU_APER_HOST,
 			dma_info->dma_addr))
 			goto out_dma_unmap;
 	} else {
 		dma_info->dma_addr = DMA_MAPPING_ERROR;
-		if (nouveau_dmem_clear(drm, page_size(dpage),
-			NOUVEAU_APER_VRAM, paddr))
+		if ((fault ? drm->dmem->migrate.clear_func : nouveau_dmem_clear)(
+			drm, page_size(dpage), NOUVEAU_APER_VRAM, paddr))
 			goto out_free_page;
 	}
 
 	*pfn = NVIF_VMM_PFNMAP_V0_V | NVIF_VMM_PFNMAP_V0_VRAM |
 		((paddr >> PAGE_SHIFT) << NVIF_VMM_PFNMAP_V0_ADDR_SHIFT);
-	if (src & MIGRATE_PFN_WRITE)
+	/* A hole gets a writable pte in a writable vma (migrate_vma_pages()) */
+	if ((src & MIGRATE_PFN_WRITE) || (!spage && (vma->vm_flags & VM_WRITE)))
 		*pfn |= NVIF_VMM_PFNMAP_V0_W;
 	mpfn = migrate_pfn(page_to_pfn(dpage));
 	if (folio_order(page_folio(dpage)))
@@ -932,7 +1086,7 @@ static unsigned long nouveau_dmem_migrate_copy_one(struct nouveau_drm *drm,
 	return mpfn;
 
 out_dma_unmap:
-	dma_unmap_page(dev, dma_info->dma_addr, dma_info->size, DMA_BIDIRECTIONAL);
+	dma_unmap_page(dev, dma_info->dma_addr, dma_info->size, DMA_TO_DEVICE);
 out_free_page:
 	nouveau_dmem_page_free_locked(drm, dpage);
 out:
@@ -940,19 +1094,22 @@ static unsigned long nouveau_dmem_migrate_copy_one(struct nouveau_drm *drm,
 	return 0;
 }
 
-static void nouveau_dmem_migrate_chunk(struct nouveau_drm *drm,
-		struct nouveau_svmm *svmm, struct migrate_vma *args,
-		struct nouveau_dmem_dma_info *dma_info, u64 *pfns)
+static unsigned long
+nouveau_dmem_migrate_alloc_and_copy(struct nouveau_drm *drm,
+		struct migrate_vma *args,
+		struct nouveau_dmem_dma_info *dma_info, u64 *pfns,
+		unsigned long *nr_dma_out, unsigned long *order_out,
+		bool fault)
 {
-	struct nouveau_fence *fence;
 	unsigned long addr = args->start, nr_dma = 0, i;
 	unsigned long order = 0;
 
 	for (i = 0; addr < args->end; ) {
 		struct folio *folio;
 
-		args->dst[i] = nouveau_dmem_migrate_copy_one(drm, args->src[i],
-				dma_info + nr_dma, pfns + i);
+		args->dst[i] = nouveau_dmem_migrate_copy_one(drm, args->vma,
+				args->src[i], dma_info + nr_dma, pfns + i,
+				fault);
 		if (!args->dst[i]) {
 			i++;
 			addr += PAGE_SIZE;
@@ -966,6 +1123,21 @@ static void nouveau_dmem_migrate_chunk(struct nouveau_drm *drm,
 		addr += (1 << order) * PAGE_SIZE;
 	}
 
+	*nr_dma_out = nr_dma;
+	*order_out = order;
+	return i;
+}
+
+static void nouveau_dmem_migrate_chunk(struct nouveau_drm *drm,
+		struct nouveau_svmm *svmm, struct migrate_vma *args,
+		struct nouveau_dmem_dma_info *dma_info, u64 *pfns)
+{
+	struct nouveau_fence *fence;
+	unsigned long nr_dma, order, i;
+
+	i = nouveau_dmem_migrate_alloc_and_copy(drm, args, dma_info, pfns,
+						&nr_dma, &order, false);
+
 	nouveau_fence_new(&fence, drm->dmem->migrate.chan);
 	migrate_vma_pages(args);
 	nouveau_dmem_fence_done(&fence);
@@ -973,11 +1145,367 @@ static void nouveau_dmem_migrate_chunk(struct nouveau_drm *drm,
 
 	while (nr_dma--) {
 		dma_unmap_page(drm->dev->dev, dma_info[nr_dma].dma_addr,
-				dma_info[nr_dma].size, DMA_BIDIRECTIONAL);
+				dma_info[nr_dma].size, DMA_TO_DEVICE);
 	}
 	migrate_vma_finalize(args);
 }
 
+/*
+ * Encode an hmm_range_fault() pfn for @start into the nouveau PFNMAP format,
+ * shared by nouveau_hmm_convert_pfn() and the in-place map in
+ * nouveau_dmem_migrate_fault(). With @huge, a huge CPU page is mapped by one
+ * GPU mapping of its size, otherwise by its 4 KiB page at @start.
+ */
+u64 nouveau_dmem_hmm_pfn_to_map(unsigned long hmm_pfn, unsigned long start,
+				unsigned long *map_addr,
+				unsigned int *page_shift, bool huge)
+{
+	unsigned long order;
+	struct page *page;
+	u64 pfn;
+
+	*map_addr = start;
+	*page_shift = PAGE_SHIFT;
+
+	if (!(hmm_pfn & HMM_PFN_VALID))
+		return NVIF_VMM_PFNMAP_V0_NONE;
+
+	page = hmm_pfn_to_page(hmm_pfn);
+
+	order = hmm_pfn_to_map_order(hmm_pfn);
+	if (order && huge) {
+		*page_shift = order + PAGE_SHIFT;
+		*map_addr = start & ~((1UL << *page_shift) - 1);
+		page -= (start - *map_addr) >> PAGE_SHIFT;
+	}
+
+	if (is_device_private_page(page))
+		pfn = nouveau_dmem_page_addr(page) |
+			NVIF_VMM_PFNMAP_V0_V | NVIF_VMM_PFNMAP_V0_VRAM;
+	else
+		pfn = page_to_phys(page) |
+			NVIF_VMM_PFNMAP_V0_V | NVIF_VMM_PFNMAP_V0_HOST;
+	if (hmm_pfn & HMM_PFN_WRITE)
+		pfn |= NVIF_VMM_PFNMAP_V0_W;
+
+	return pfn;
+}
+
+/*
+ * Fault a range in and migrate it to VRAM.
+ * Returns 0 on success, or an error (so the caller
+ * falls back to nouveau_range_fault()) if nothing could be mapped.
+ */
+int
+nouveau_dmem_migrate_fault(struct nouveau_drm *drm, struct nouveau_svmm *svmm,
+			   struct mmu_interval_notifier *notifier,
+			   unsigned long start, unsigned long end,
+			   unsigned long hmm_flags,
+			   u64 *out_pfn0, unsigned long *out_addr,
+			   unsigned int *out_shift)
+{
+	unsigned long timeout =
+		jiffies + msecs_to_jiffies(HMM_RANGE_DEFAULT_TIMEOUT);
+	unsigned long npages = (end - start) >> PAGE_SHIFT;
+	struct mm_struct *mm = notifier->mm;
+	/* One page per fault: faulting in whole THPs is left for later */
+	struct nouveau_dmem_dma_info dma_info[1];
+	unsigned long src_pfn = 0, dst_pfn = 0;
+	DEFINE_RAW_FLEX(struct nouveau_pfnmap_args, args, p.phys, 1);
+	struct nouveau_fence *fence = NULL;
+	struct migrate_vma migrate = {
+		.start		= start,
+		.end		= end,
+		.src		= &src_pfn,
+		.dst		= &dst_pfn,
+		.pgmap_owner	= drm->dev,
+		/*
+		 * No MIGRATE_VMA_SELECT_COMPOUND: the fault range is a single
+		 * page, so a THP covering it is split before migrating, and
+		 * stays split if the migration then fails. Faulting in whole
+		 * THPs is left for later.
+		 */
+		.flags		= MIGRATE_VMA_SELECT_SYSTEM,
+	};
+	struct hmm_range range = {
+		.notifier		= notifier,
+		.start			= start,
+		.end			= end,
+		.dev_private_owner	= drm->dev,
+		.migrate		= &migrate,
+		.default_flags		= hmm_flags | HMM_PFN_REQ_MIGRATE,
+	};
+	unsigned long nr_dma, order, n, i;
+	unsigned long hmm_pfn0 = 0;
+	bool migrated, locked;
+	u64 *pfns = args->p.phys;
+	int ret, fret = 0;
+
+	if (WARN_ON_ONCE(npages != 1))
+		return -EINVAL;
+	/* As nouveau_pfns_alloc() sets up the arguments */
+	args->i.type = NVIF_IOCTL_V0_MTHD;
+	args->m.method = NVIF_VMM_V0_PFNMAP;
+	args->p.page = PAGE_SHIFT;
+
+	/* hmm_range_fault() shares the source pfn array with migrate_vma. */
+	range.hmm_pfns = migrate.src;
+
+	do {
+		range.notifier_seq = mmu_interval_read_begin(notifier);
+		mmap_read_lock(mm);
+
+		/*
+		 * With the mmap lock held throughout, as migration needs: a
+		 * stalled page, or one whose fault never resolves, blocks SVM
+		 * fault handling for the GPU, as it blocks a CPU access to it,
+		 * and as with any locked hmm_range_fault().
+		 */
+		WRITE_ONCE(drm->dmem->migrating, current);
+		ret = hmm_range_fault(&range);
+		WRITE_ONCE(drm->dmem->migrating, NULL);
+		if (ret)	/* nothing stays collected on error */
+			goto unlock;
+		/*
+		 * Snapshot the pfn before migrate_hmm_range_setup() overwrites the
+		 * shared array; used to map in place if nothing migrates.
+		 */
+		hmm_pfn0 = range.hmm_pfns[0];
+		migrate_hmm_range_setup(&range);
+		/*
+		 * An invalidation racing in after the walk would fail the
+		 * read_retry() below anyway: abort and retry before the copy.
+		 */
+		if (mmu_interval_check_retry(notifier, range.notifier_seq)) {
+			ret = -EBUSY;
+			migrate_vma_pages(&migrate);
+			migrate_vma_finalize(&migrate);
+			goto unlock;
+		}
+
+		/*
+		 * Our own MIGRATE invalidation leaves the GPU page table alone:
+		 * when something is to be copied, clear the range first, so that
+		 * the GPU can't write a source page during the copy. With
+		 * migrate on fault the GPU maps 4 KiB pages only (see
+		 * nouveau_hmm_convert_pfn()), so this clears exactly the range.
+		 */
+		if (migrate.cpages) {
+			mutex_lock(&svmm->mutex);
+			nouveau_svmm_invalidate(svmm, start, end);
+			mutex_unlock(&svmm->mutex);
+		}
+
+		/*
+		 * From a GPU fault the copy channel is only tried: TTM can hold
+		 * it while it waits for the faulting GPU work (see
+		 * nouveau_bo_move_m2mf()). The copies and their fence are issued
+		 * under it at once, the fence allocated before (mapping a source
+		 * for DMA under it doesn't enter reclaim). If it is busy,
+		 * nothing is migrated now. TTM work queued on the channel before
+		 * the copy can still wait for the faulting work: the copy then
+		 * times out and is aborted (see nouveau_dmem_fence_confirm()).
+		 */
+		locked = migrate.cpages &&
+			 !nouveau_fence_create(&fence, drm->dmem->migrate.chan);
+		if (locked && !mutex_trylock(&drm->ttm.chan_lock)) {
+			kfree(fence);	/* not emitted: not yet a dma_fence */
+			fence = NULL;
+			locked = false;
+		}
+		/*
+		 * Killed meanwhile: checked again under the lock. Then reserve
+		 * ring space for all copies and their fence at once (13 words
+		 * per copy or clear, nvc0b5_migrate_copy(), and at most 13 for
+		 * the fence, gv100_fence_emit32()), so that the fence never
+		 * waits after the copies, while the GPU fault isn't replayed.
+		 * PUSH_WAIT() returns at once when there is room; only a full
+		 * ring makes it wait, as for any user of the channel (TTM
+		 * too), bounded by the channel's own timeout. The copy engine
+		 * may not progress while the fault is unreplayed (see the
+		 * replay below), so a full ring may not drain before it: the
+		 * reservation then times out, and migrate on fault turns
+		 * itself off, with a one-time warning in the kernel log, so
+		 * the rest of the fault batch maps in place without waiting
+		 * again. A full ring is rare: in testing (over 50 OpenCL runs
+		 * with migrate on fault) it never happened. Waiting without
+		 * blocking would need support in the nvif channel layer; for
+		 * this experimental support the channel's own wait is used.
+		 */
+		if (locked &&
+		    (atomic_read(&drm->dmem->migrate.chan->killed) ||
+		     PUSH_WAIT(&drm->dmem->migrate.chan->chan.push,
+			       13 * npages + 13))) {
+			WRITE_ONCE(drm->dmem->fault_copy_failed, true);
+			NV_ERROR_ONCE(drm,
+				      "svm: copy channel stalled or dead, no more migrate on fault\n");
+			mutex_unlock(&drm->ttm.chan_lock);
+			kfree(fence);	/* not emitted */
+			fence = NULL;
+			locked = false;
+		}
+		migrated = false;
+		if (locked) {
+			n = nouveau_dmem_migrate_alloc_and_copy(drm, &migrate,
+					dma_info, pfns, &nr_dma, &order, true);
+			/* Only a migrated page has a copy to fence */
+			for (i = 0; i < npages; i++)
+				migrated |= !!migrate.dst[i];
+			if (migrated)
+				fret = nouveau_fence_emit(fence);
+			mutex_unlock(&drm->ttm.chan_lock);
+			if (!migrated) {
+				kfree(fence);	/* not emitted */
+				fence = NULL;
+			} else if (fret) {
+				nouveau_fence_unref(&fence);
+			}
+		} else {
+			for (i = 0; i < npages; i++)
+				pfns[i] = NVIF_VMM_PFNMAP_V0_NONE;
+			n = npages;
+			nr_dma = 0;
+			order = 0;
+		}
+
+		/*
+		 * The fault-in path must replay the faulting channel before waiting on
+		 * the copy fence: with the fault still unreplayed the copy does not
+		 * make progress. GPU has no mapping so it might refault, until it
+		 * gets the migrated or mirrored mapping; it is mapped only once the
+		 * copy is confirmed. In practice such a refault doesn't hold up the
+		 * copy; as a safety net, if the copy doesn't complete by the
+		 * deadline, the migration is aborted and the fault is mapped in place.
+		 * Faults are handled one page each, so this replays once per
+		 * migrated page. The replay is global: warps still waiting on
+		 * pages of the batch not mapped yet fault again, so fault
+		 * buffer entries grow with replays times waiting warps. They
+		 * collapse into the same faults when handled: in testing (64
+		 * pages), 3.6 times the entries without migrate on fault, for
+		 * about the same number of handled faults. Replaying once per
+		 * batch, after queuing all its copies, is left for later.
+		 */
+		if (drm->svm && migrated && !fret)
+			nouveau_svm_fault_replay(drm->svm);
+
+		/*
+		 * Without a fence (fret set) the copy can't be confirmed. The
+		 * wait runs in the fault worker, under the mmap read lock: it
+		 * serializes the SVM faults on the GPU. Fine for this
+		 * experimental opt-in; batching and asynchronous completion are
+		 * left for later.
+		 */
+		if (migrated && !fret)
+			fret = nouveau_dmem_fence_confirm(&fence);
+
+		/*
+		 * Once the copy is confirmed, drop its DMA mappings before a
+		 * source page can be mapped again for the GPU (if it isn't
+		 * migrated after all). After an aborted copy the engine may
+		 * still use them: they stay, read-only (DMA_TO_DEVICE), so
+		 * mapping the page in place doesn't conflict with them.
+		 */
+		while (!fret && nr_dma--) {
+			dma_unmap_page(drm->dev->dev, dma_info[nr_dma].dma_addr,
+				       dma_info[nr_dma].size, DMA_TO_DEVICE);
+		}
+
+		/*
+		 * Commit the migration only once the copy is confirmed. On abort
+		 * the DMA mappings stay, and here they map the sources: keep a
+		 * reference on each copied source folio, so a source restored by
+		 * finalize can't be freed while the engine may still read it.
+		 * The destination VRAM folios stay referenced as well, as the
+		 * engine may still write them: their chunk can't be torn down
+		 * then, so unbinding the device warns and waits. Migrate on fault
+		 * is turned off after this.
+		 */
+		if (fret) {
+			for (i = 0; i < npages; i++) {
+				struct page *spage = migrate_pfn_to_page(migrate.src[i]);
+
+				if (migrate.dst[i] && spage)
+					folio_get(page_folio(spage));
+			}
+			nouveau_dmem_migrate_abort(drm, &migrate);
+		}
+		migrate_vma_pages(&migrate);
+
+		/*
+		 * Don't map destination pages that migrate_vma_pages() didn't
+		 * migrate: finalize frees them and restores the source.
+		 */
+		for (i = 0; i < npages; i++) {
+			if (!(migrate.src[i] & MIGRATE_PFN_MIGRATE))
+				pfns[i] = NVIF_VMM_PFNMAP_V0_NONE;
+		}
+
+		mutex_lock(&svmm->mutex);
+		if (fret) {
+			/* Copy did not complete; don't map a half-copied page. */
+			ret = -EIO;
+		} else if (mmu_interval_read_retry(notifier, range.notifier_seq)) {
+			ret = -EBUSY;
+		} else {
+			unsigned long map_addr = migrate.start;
+			unsigned int page_shift = PAGE_SHIFT + order;
+
+			/*
+			 * If nothing migrated might still be able to mirror.
+			 * In that case use the snapshot hmm_pfn.
+			 * npages == 1 always today.
+			 *
+			 * A read-only device private page of ours is reported
+			 * without HMM_PFN_WRITE even for a write fault, because
+			 * hmm_range_fault() doesn't fault the caller's own device
+			 * private pages. It is then mapped read-only and the GPU
+			 * faults again, as with nouveau_range_fault(). That is
+			 * pre-existing and needs a fix in hmm_range_fault().
+			 */
+			if (npages == 1 && !(pfns[0] & NVIF_VMM_PFNMAP_V0_V))
+				pfns[0] = nouveau_dmem_hmm_pfn_to_map(hmm_pfn0,
+						start, &map_addr, &page_shift,
+						false);
+
+			/*
+			 * Nothing to map: leave the GPU mapping alone, the
+			 * caller falls back to nouveau_range_fault().
+			 */
+			if (pfns[0] & NVIF_VMM_PFNMAP_V0_V) {
+				/* On failure the caller falls back, then cancels */
+				ret = __nouveau_pfns_map_locked(svmm, map_addr,
+								pfns, n,
+								page_shift);
+				if (!ret) {
+					*out_pfn0 = pfns[0];
+					*out_addr = map_addr;
+					*out_shift = page_shift;
+				}
+			}
+		}
+		mutex_unlock(&svmm->mutex);
+
+		if (fret) {
+			WRITE_ONCE(drm->dmem->fault_copy_failed, true);
+			NV_ERROR(drm,
+				 "svm: migrate copy did not complete (%d) for %lx-%lx, no more migrate on fault\n",
+				 fret, start, end);
+		}
+
+		migrate_vma_finalize(&migrate);
+unlock:
+		mmap_read_unlock(mm);
+		/* -EBUSY may come back without sleeping */
+		cond_resched();
+	} while (ret == -EBUSY && !time_after(jiffies, timeout));
+
+	/* Nothing migrated or mappable in place, fallback to nouveau_range_fault(). */
+	if (!ret && !(pfns[0] & NVIF_VMM_PFNMAP_V0_V))
+		ret = -ENOENT;
+
+	return ret;
+}
+
 int
 nouveau_dmem_migrate_vma(struct nouveau_drm *drm,
 			 struct nouveau_svmm *svmm,
diff --git a/drivers/gpu/drm/nouveau/nouveau_dmem.h b/drivers/gpu/drm/nouveau/nouveau_dmem.h
index 64da5d3635c8..4f69d5987932 100644
--- a/drivers/gpu/drm/nouveau/nouveau_dmem.h
+++ b/drivers/gpu/drm/nouveau/nouveau_dmem.h
@@ -27,24 +27,43 @@ struct drm_file;
 struct nouveau_drm;
 struct nouveau_svmm;
 struct hmm_range;
+struct mmu_interval_notifier;
 
 #if IS_ENABLED(CONFIG_DRM_NOUVEAU_SVM)
 void nouveau_dmem_init(struct nouveau_drm *);
 void nouveau_dmem_fini(struct nouveau_drm *);
 void nouveau_dmem_suspend(struct nouveau_drm *);
 void nouveau_dmem_resume(struct nouveau_drm *);
+void nouveau_dmem_stop_grow(struct nouveau_drm *, bool final);
+void nouveau_dmem_start_grow(struct nouveau_drm *);
 
 int nouveau_dmem_migrate_vma(struct nouveau_drm *drm,
 			     struct nouveau_svmm *svmm,
 			     struct vm_area_struct *vma,
 			     unsigned long start,
 			     unsigned long end);
+bool nouveau_dmem_migrate_on_fault(struct nouveau_drm *drm);
+int nouveau_dmem_migrate_fault(struct nouveau_drm *drm,
+			       struct nouveau_svmm *svmm,
+			       struct mmu_interval_notifier *notifier,
+			       unsigned long start,
+			       unsigned long end,
+			       unsigned long hmm_flags,
+			       u64 *out_pfn0,
+			       unsigned long *out_addr,
+			       unsigned int *out_shift);
 unsigned long nouveau_dmem_page_addr(struct page *page);
+u64 nouveau_dmem_hmm_pfn_to_map(unsigned long hmm_pfn, unsigned long start,
+				unsigned long *map_addr,
+				unsigned int *page_shift, bool huge);
 
 #else /* IS_ENABLED(CONFIG_DRM_NOUVEAU_SVM) */
 static inline void nouveau_dmem_init(struct nouveau_drm *drm) {}
 static inline void nouveau_dmem_fini(struct nouveau_drm *drm) {}
 static inline void nouveau_dmem_suspend(struct nouveau_drm *drm) {}
 static inline void nouveau_dmem_resume(struct nouveau_drm *drm) {}
+static inline void nouveau_dmem_stop_grow(struct nouveau_drm *drm,
+					  bool final) {}
+static inline void nouveau_dmem_start_grow(struct nouveau_drm *drm) {}
 #endif /* IS_ENABLED(CONFIG_DRM_NOUVEAU_SVM) */
 #endif
diff --git a/drivers/gpu/drm/nouveau/nouveau_drm.c b/drivers/gpu/drm/nouveau/nouveau_drm.c
index 8d1bd95e85a1..3b098b6e2880 100644
--- a/drivers/gpu/drm/nouveau/nouveau_drm.c
+++ b/drivers/gpu/drm/nouveau/nouveau_drm.c
@@ -601,8 +601,13 @@ nouveau_drm_device_fini(struct nouveau_drm *drm)
 	}
 
 	nouveau_led_fini(dev);
-	nouveau_dmem_fini(drm);
+	/*
+	 * Stop growing device memory, then the fault worker, before the device
+	 * memory goes, as on suspend.
+	 */
+	nouveau_dmem_stop_grow(drm, true);
 	nouveau_svm_fini(drm);
+	nouveau_dmem_fini(drm);
 	nouveau_hwmon_fini(dev);
 	nouveau_debugfs_fini(drm);
 
@@ -969,6 +974,7 @@ nouveau_do_suspend(struct nouveau_drm *drm, bool runtime)
 	struct ttm_resource_manager *man;
 	int ret;
 
+	nouveau_dmem_stop_grow(drm, false);
 	nouveau_svm_suspend(drm);
 	nouveau_dmem_suspend(drm);
 	nouveau_led_suspend(dev);
@@ -977,7 +983,7 @@ nouveau_do_suspend(struct nouveau_drm *drm, bool runtime)
 		NV_DEBUG(drm, "suspending display...\n");
 		ret = nouveau_display_suspend(dev, runtime);
 		if (ret)
-			return ret;
+			goto fail_grow;
 	}
 
 	NV_DEBUG(drm, "evicting buffers...\n");
@@ -1022,6 +1028,8 @@ nouveau_do_suspend(struct nouveau_drm *drm, bool runtime)
 		NV_DEBUG(drm, "resuming display...\n");
 		nouveau_display_resume(dev, runtime);
 	}
+fail_grow:
+	nouveau_dmem_start_grow(drm);
 	return ret;
 }
 
diff --git a/drivers/gpu/drm/nouveau/nouveau_svm.c b/drivers/gpu/drm/nouveau/nouveau_svm.c
index 870574847ecc..a662ccb03abc 100644
--- a/drivers/gpu/drm/nouveau/nouveau_svm.c
+++ b/drivers/gpu/drm/nouveau/nouveau_svm.c
@@ -37,6 +37,7 @@
 #include <linux/hmm.h>
 #include <linux/memremap.h>
 #include <linux/rmap.h>
+#include <linux/moduleparam.h>
 
 struct nouveau_svm {
 	struct nouveau_drm *drm;
@@ -78,11 +79,18 @@ struct nouveau_svm {
 #define SVM_DBG(s,f,a...) NV_DEBUG((s)->drm, "svm: "f"\n", ##a)
 #define SVM_ERR(s,f,a...) NV_WARN((s)->drm, "svm: "f"\n", ##a)
 
-struct nouveau_pfnmap_args {
-	struct nvif_ioctl_v0_hdr i;
-	struct nvif_ioctl_mthd_v0_hdr m;
-	struct nvif_vmm_pfnmap_v0 p;
-};
+/*
+ * When set, migrate the faulting range to VRAM on GPU fault (default off).
+ * Documented in Documentation/gpu/nouveau.rst; it matters only with the
+ * experimental SVM support. Latched per svmm when it is created, so one
+ * svmm never mixes the policies: its binds don't migrate while its faults
+ * do. Set it before the process opens the device.
+ */
+static bool nouveau_svm_migrate_on_fault;
+module_param_named(svm_migrate_on_fault, nouveau_svm_migrate_on_fault, bool,
+		   0644);
+MODULE_PARM_DESC(svm_migrate_on_fault,
+		 "migrate system memory to VRAM on GPU fault (default off)");
 
 struct nouveau_ivmm {
 	struct nouveau_svmm *svmm;
@@ -182,9 +190,15 @@ nouveau_svmm_bind(struct drm_device *dev, void *data,
 
 		addr = max(addr, vma->vm_start);
 		next = min(vma->vm_end, end);
-		/* This is a best effort so we ignore errors */
-		nouveau_dmem_migrate_vma(cli->drm, cli->svm.svmm, vma, addr,
-					 next);
+		/*
+		 * Best effort. With svm_migrate_on_fault the policy is lazy:
+		 * pages migrate to VRAM on GPU fault, not up front here. Pages
+		 * the GPU already maps in system memory don't fault again, so
+		 * they stay there; that is part of the opt-in policy.
+		 */
+		if (!cli->svm.svmm->migrate_on_fault)
+			nouveau_dmem_migrate_vma(cli->drm, cli->svm.svmm, vma,
+						 addr, next);
 		addr = next;
 	}
 
@@ -236,7 +250,7 @@ nouveau_svmm_join(struct nouveau_svmm *svmm, u64 inst)
 }
 
 /* Invalidate SVMM address-range on GPU. */
-static void
+void
 nouveau_svmm_invalidate(struct nouveau_svmm *svmm, u64 start, u64 limit)
 {
 	if (limit > start) {
@@ -349,6 +363,8 @@ nouveau_svmm_init(struct drm_device *dev, void *data,
 	svmm->unmanaged.start = args->unmanaged_addr;
 	svmm->unmanaged.limit = args->unmanaged_addr + args->unmanaged_size;
 	mutex_init(&svmm->mutex);
+	svmm->migrate_on_fault = READ_ONCE(nouveau_svm_migrate_on_fault) &&
+				 cli->drm->dmem;
 
 	/* Check that SVM isn't already enabled for the client. */
 	mutex_lock(&cli->mutex);
@@ -394,7 +410,7 @@ nouveau_svmm_init(struct drm_device *dev, void *data,
 }
 
 /* Issue fault replay for GPU to retry accesses that faulted previously. */
-static void
+void
 nouveau_svm_fault_replay(struct nouveau_svm *svm)
 {
 	SVM_DBG(svm, "replay");
@@ -518,6 +534,8 @@ nouveau_svm_fault_cache(struct nouveau_svm *svm,
 struct svm_notifier {
 	struct mmu_interval_notifier notifier;
 	struct nouveau_svmm *svmm;
+	/* Task running this fault's migrate-on-fault walk, or NULL */
+	struct task_struct *migrating;
 };
 
 static bool nouveau_svm_range_invalidate(struct mmu_interval_notifier *mni,
@@ -531,6 +549,17 @@ static bool nouveau_svm_range_invalidate(struct mmu_interval_notifier *mni,
 	    range->owner == sn->svmm->vmm->cli->drm->dev)
 		return true;
 
+	/*
+	 * Ignore the invalidation of this fault's own migrate-on-fault walk,
+	 * which runs in the walking task; otherwise its MMU_NOTIFY_MIGRATE
+	 * bumps the seq and read_retry() spins to timeout. Other migrations
+	 * on the device (CPU faults, bind) must still invalidate.
+	 */
+	if (range->event == MMU_NOTIFY_MIGRATE &&
+	    range->owner == sn->svmm->vmm->cli->drm->dev &&
+	    READ_ONCE(sn->migrating) == current)
+		return true;
+
 	/*
 	 * serializes the update to mni->invalidate_seq done by caller and
 	 * prevents invalidation of the PTE from progressing while HW is being
@@ -551,52 +580,36 @@ static const struct mmu_interval_notifier_ops nouveau_svm_mni_ops = {
 	.invalidate = nouveau_svm_range_invalidate,
 };
 
+/*
+ * An address space with migrate on fault maps system memory with 4 KiB GPU
+ * pages only (@huge false): migrate on fault unmaps just what it migrates,
+ * and nvkm ignores an unmap smaller than the GPU mapping. This holds for the
+ * address space's lifetime, also once migrate on fault has turned itself
+ * off: nvkm can't map a huge page over 4 KiB pieces either.
+ */
 static void nouveau_hmm_convert_pfn(struct nouveau_drm *drm,
 				    struct hmm_range *range,
-				    struct nouveau_pfnmap_args *args)
+				    struct nouveau_pfnmap_args *args, bool huge)
 {
-	struct page *page;
+	unsigned long map_addr;
+	unsigned int page_shift;
 
 	/*
 	 * The address prepared here is passed through nvif_object_ioctl()
 	 * to an eventual DMA map in something like gp100_vmm_pgt_pfn()
 	 *
 	 * This is all just encoding the internal hmm representation into a
-	 * different nouveau internal representation.
-	 */
-	if (!(range->hmm_pfns[0] & HMM_PFN_VALID)) {
-		args->p.phys[0] = 0;
-		return;
-	}
-
-	page = hmm_pfn_to_page(range->hmm_pfns[0]);
-	/*
-	 * Only map compound pages to the GPU if the CPU is also mapping the
-	 * page as a compound page. Otherwise, the PTE protections might not be
-	 * consistent (e.g., CPU only maps part of a compound page).
-	 * Note that the underlying page might still be larger than the
-	 * CPU mapping (e.g., a PUD sized compound page partially mapped with
-	 * a PMD sized page table entry).
+	 * different nouveau internal representation; see the shared encoder
+	 * nouveau_dmem_hmm_pfn_to_map() (also widens to the CPU folio order).
 	 */
-	if (hmm_pfn_to_map_order(range->hmm_pfns[0])) {
-		unsigned long addr = args->p.addr;
-
-		args->p.page = hmm_pfn_to_map_order(range->hmm_pfns[0]) +
-				PAGE_SHIFT;
-		args->p.size = 1UL << args->p.page;
-		args->p.addr &= ~(args->p.size - 1);
-		page -= (addr - args->p.addr) >> PAGE_SHIFT;
+	args->p.phys[0] = nouveau_dmem_hmm_pfn_to_map(range->hmm_pfns[0],
+						      args->p.addr, &map_addr,
+						      &page_shift, huge);
+	if (page_shift != PAGE_SHIFT) {
+		args->p.addr = map_addr;
+		args->p.page = page_shift;
+		args->p.size = 1UL << page_shift;
 	}
-	if (is_device_private_page(page))
-		args->p.phys[0] = nouveau_dmem_page_addr(page) |
-				NVIF_VMM_PFNMAP_V0_V |
-				NVIF_VMM_PFNMAP_V0_VRAM;
-	else
-		args->p.phys[0] = page_to_phys(page) |
-				NVIF_VMM_PFNMAP_V0_V |
-				NVIF_VMM_PFNMAP_V0_HOST;
-	if (range->hmm_pfns[0] & HMM_PFN_WRITE)
-		args->p.phys[0] |= NVIF_VMM_PFNMAP_V0_W;
 }
 
 static int nouveau_atomic_range_fault(struct nouveau_svmm *svmm,
@@ -721,7 +734,7 @@ static int nouveau_range_fault(struct nouveau_svmm *svmm,
 		break;
 	}
 
-	nouveau_hmm_convert_pfn(drm, &range, args);
+	nouveau_hmm_convert_pfn(drm, &range, args, !svmm->migrate_on_fault);
 
 	ret = nvif_object_ioctl(&svmm->vmm->vmm.object, args, size, NULL);
 	mutex_unlock(&svmm->mutex);
@@ -732,6 +745,48 @@ static int nouveau_range_fault(struct nouveau_svmm *svmm,
 	return ret;
 }
 
+static int nouveau_range_fault_and_migrate(struct nouveau_svmm *svmm,
+					   struct nouveau_drm *drm,
+					   struct nouveau_pfnmap_args *args,
+					   unsigned long hmm_flags,
+					   struct svm_notifier *notifier)
+{
+	struct mm_struct *mm = svmm->notifier.mm;
+	unsigned long start = args->p.addr;
+	unsigned long end = start + args->p.size;
+	unsigned long map_addr;
+	unsigned int page_shift;
+	u64 pfn0;
+	int ret;
+
+	ret = mmu_interval_notifier_insert(&notifier->notifier, mm,
+					   start, args->p.size,
+					   &nouveau_svm_mni_ops);
+	if (ret)
+		return ret;
+
+	WRITE_ONCE(notifier->migrating, current);
+	WRITE_ONCE(svmm->migrating, current);
+	ret = nouveau_dmem_migrate_fault(drm, svmm, &notifier->notifier,
+					 start, end, hmm_flags,
+					 &pfn0, &map_addr, &page_shift);
+	cmpxchg(&svmm->migrating, current, NULL);
+	WRITE_ONCE(notifier->migrating, NULL);
+
+	if (!ret) {
+		args->p.phys[0] = pfn0;
+		if (page_shift != PAGE_SHIFT) {
+			args->p.addr = map_addr;
+			args->p.page = page_shift;
+			args->p.size = 1UL << page_shift;
+		}
+	}
+
+	mmu_interval_notifier_remove(&notifier->notifier);
+
+	return ret;
+}
+
 static void
 nouveau_svm_fault(struct work_struct *work)
 {
@@ -847,14 +902,35 @@ nouveau_svm_fault(struct work_struct *work)
 		}
 
 		notifier.svmm = svmm;
-		if (atomic)
+		notifier.migrating = NULL;
+		if (atomic) {
 			ret = nouveau_atomic_range_fault(svmm, svm->drm, args,
 							 __struct_size(args),
 							 &notifier);
-		else
+		} else if (svmm->migrate_on_fault &&
+			   buffer->fault[fi]->access != FAULT_ACCESS_PREFETCH &&
+			   nouveau_dmem_migrate_on_fault(svm->drm)) {
+			/*
+			 * Fault+migrate in one walk; fall back when that can
+			 * help, not after a permission error or a fatal
+			 * signal, which nouveau_range_fault() would repeat. It
+			 * can drop the mmap lock, e.g. for userfaultfd, so
+			 * -EFAULT still falls back, and -EBUSY too: a slow copy
+			 * can use up the walk's timeout, and waiting longer
+			 * beats cancelling a valid fault.
+			 */
+			ret = nouveau_range_fault_and_migrate(svmm, svm->drm,
+							      args, hmm_flags,
+							      &notifier);
+			if (ret && ret != -EPERM && ret != -EINTR)
+				ret = nouveau_range_fault(svmm, svm->drm, args,
+							  __struct_size(args),
+							  hmm_flags, &notifier);
+		} else {
 			ret = nouveau_range_fault(svmm, svm->drm, args,
 						  __struct_size(args),
 						  hmm_flags, &notifier);
+		}
 		mmput(mm);
 
 		limit = args->p.addr + args->p.size;
@@ -938,22 +1014,30 @@ nouveau_pfns_free(u64 *pfns)
 	kfree(args);
 }
 
-void
-nouveau_pfns_map(struct nouveau_svmm *svmm, struct mm_struct *mm,
-		 unsigned long addr, u64 *pfns, unsigned long npages,
-		 unsigned int page_shift)
+int
+__nouveau_pfns_map_locked(struct nouveau_svmm *svmm, unsigned long addr,
+			  u64 *pfns, unsigned long npages,
+			  unsigned int page_shift)
 {
 	struct nouveau_pfnmap_args *args = nouveau_pfns_to_args(pfns);
 
+	lockdep_assert_held(&svmm->mutex);
+
 	args->p.addr = addr;
 	args->p.size = npages << page_shift;
 	args->p.page = page_shift;
 
-	mutex_lock(&svmm->mutex);
-
-	nvif_object_ioctl(&svmm->vmm->vmm.object, args,
-			  struct_size(args, p.phys, npages), NULL);
+	return nvif_object_ioctl(&svmm->vmm->vmm.object, args,
+				 struct_size(args, p.phys, npages), NULL);
+}
 
+void
+nouveau_pfns_map(struct nouveau_svmm *svmm, struct mm_struct *mm,
+		 unsigned long addr, u64 *pfns, unsigned long npages,
+		 unsigned int page_shift)
+{
+	mutex_lock(&svmm->mutex);
+	__nouveau_pfns_map_locked(svmm, addr, pfns, npages, page_shift);
 	mutex_unlock(&svmm->mutex);
 }
 
diff --git a/drivers/gpu/drm/nouveau/nouveau_svm.h b/drivers/gpu/drm/nouveau/nouveau_svm.h
index b44ab068be36..cbd388ada93a 100644
--- a/drivers/gpu/drm/nouveau/nouveau_svm.h
+++ b/drivers/gpu/drm/nouveau/nouveau_svm.h
@@ -1,10 +1,20 @@
 #ifndef __NOUVEAU_SVM_H__
 #define __NOUVEAU_SVM_H__
 #include <nvif/os.h>
+#include <nvif/ioctl.h>
+#include <nvif/if000c.h>
 #include <linux/mmu_notifier.h>
 struct drm_device;
 struct drm_file;
 struct nouveau_drm;
+struct nouveau_svm;
+
+/* Shared with nouveau_dmem.c, which keeps one on the stack */
+struct nouveau_pfnmap_args {
+	struct nvif_ioctl_v0_hdr i;
+	struct nvif_ioctl_mthd_v0_hdr m;
+	struct nvif_vmm_pfnmap_v0 p;
+};
 
 struct nouveau_svmm {
 	struct mmu_notifier notifier;
@@ -21,6 +31,8 @@ struct nouveau_svmm {
 	 * by a concurrent migration, it only costs extra invalidations.
 	 */
 	struct task_struct *migrating;
+	/* svm_migrate_on_fault, latched when the svmm is created */
+	bool migrate_on_fault;
 };
 
 #if IS_ENABLED(CONFIG_DRM_NOUVEAU_SVM)
@@ -35,11 +47,16 @@ int nouveau_svmm_join(struct nouveau_svmm *, u64 inst);
 void nouveau_svmm_part(struct nouveau_svmm *, u64 inst);
 int nouveau_svmm_bind(struct drm_device *, void *, struct drm_file *);
 
+void nouveau_svmm_invalidate(struct nouveau_svmm *svmm, u64 start, u64 limit);
 u64 *nouveau_pfns_alloc(unsigned long npages);
 void nouveau_pfns_free(u64 *pfns);
 void nouveau_pfns_map(struct nouveau_svmm *svmm, struct mm_struct *mm,
 		      unsigned long addr, u64 *pfns, unsigned long npages,
 		      unsigned int page_shift);
+int __nouveau_pfns_map_locked(struct nouveau_svmm *svmm, unsigned long addr,
+			      u64 *pfns, unsigned long npages,
+			      unsigned int page_shift);
+void nouveau_svm_fault_replay(struct nouveau_svm *svm);
 #else /* IS_ENABLED(CONFIG_DRM_NOUVEAU_SVM) */
 static inline void nouveau_svm_init(struct nouveau_drm *drm) {}
 static inline void nouveau_svm_fini(struct nouveau_drm *drm) {}
-- 
2.55.0


