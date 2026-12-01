Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 054DD606A325
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 04:56:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CEHE8XnX
Received: by kanga.kvack.org (Postfix)
	id EC2E26B05B6; Mon, 30 Nov 2026 23:56:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E73466B05B8; Mon, 30 Nov 2026 23:56:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C9FDC6B05B9; Mon, 30 Nov 2026 23:56:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 8D7C86B05B6
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 23:56:11 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id DCF291C42CB
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:56:10 +0000 (UTC)
X-FDA: 85494202500.27.323447B
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	by imf23.hostedemail.com (Postfix) with ESMTP id 9D91D140003
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:56:08 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=CEHE8XnX;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf23.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796100968;
	b=aaOQLFsxD9VnfUdMk98/MIzC3u8WaJsbA1KSc2mBBbjMdc2lfZmMXdP9mExqm8Jc9WF7Us
	f61w5DPsH6XNNdMFz/b7n4kM2gwzlpa3OQxlLGOz1U+psl7SDJLXZ8pH77BfG8rXtvoZ9Z
	BK9RrJFhgASC3bHbcSAwaeoY3Tq+vVM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796100968;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=l/pn9gwyF0LqDL7hbHtPxVtYabrMpnjNWZKnqJ9qcdY=;
	b=X853e+eMJzpEL4XkQ9VFXCJ3p4VD3wKrGIvraMPyOz9AsMfV2TlkrsLeHc52WP0e/JmNRo
	2mxVvmv0GZ40PZyv43/4kqTp96xxBtyWyDBRzgsYi5wgq/2hxsyAGveVWymwOVVgYOukpm
	HBUTANN3C+Un9HS2tKnJHEZOJFWClQI=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=CEHE8XnX;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf23.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796100968;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=l/pn9gwyF0LqDL7hbHtPxVtYabrMpnjNWZKnqJ9qcdY=;
	b=CEHE8XnXd+LoAIbW6nMQaq1FYLUYiu/qow/Z3DfSXbx1cpVYDQi0Zjkq6I7bQnXxVI8J9v
	Lv6gqikGMKFOLQTqB56ZxUrTINrYieKZkelxlkVIzR2+XCDbLwqptlUbsR/vZVNtlhD7yG
	jpGwWA91C21jIYqNjV9/yVzT5vftxGY=
X-MC-Rep: binary re single
Received: from mail-lf1-f69.google.com (mail-lf1-f69.google.com
 [209.85.167.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-138-kd6qBUGtPuSq4ZBbohYm3A-1; Tue, 1 Dec 2026 04:56:03 +0000
X-MC-Unique: kd6qBUGtPuSq4ZBbohYm3A-1
X-Mimecast-MFC-AGG-ID: kd6qBUGtPuSq4ZBbohYm3A_1796100962
Received: by mail-lf1-f69.google.com with SMTP id 2adb3069b0e04-5c14cc3cf00so4500048e87.1
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 20:56:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100962; x=1796705762;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l/pn9gwyF0LqDL7hbHtPxVtYabrMpnjNWZKnqJ9qcdY=;
        b=onb0g/jzfnEc4A+8Bba6psCaXza8Ll1w5b4fEwNiOTAb8f2blP0REJjQlZY5PsgWCF
         SgVpWSNTou+BfMnQCRnxhyF3ihKpydVK5POsZFdq6v+I6HSsp7dRQ0Yn7gIu+VWR0EZy
         c65Kuqss0apps/A9WILlcXxKlvBzI+pM+0o6VAwRIsIP+wdw2vOde3EXPJknCdYmSlHJ
         vr3jFu+ZA48G5JJtR905xN4rfLraRifwQIQQMhpr8o9chJUF3JBU5HtDxx+J9mEd2Dk+
         gLMQw+aYIX9NGI4ADZzvizu3Qlf9DGPLoO4B6Il9rshZh1BogFNZmsjM7J4ZMZcpI1v5
         eu0w==
X-Gm-Message-State: APuU4Z9jgokElzKEUxG6vE0BTJOYmYuIa+1GIC6WiwL5M6MNVEj7rqk7
	9srDl83Xrx8ZeYkhQ98cKqXpksz+x3WVlSq0aYtupy+AEgV5R/8lIfbCXGTulsYlBSot7dwCZ2b
	kHc4X06NzJEBrPUCQ7gMQcnJX8WlA0Z2Yg/T37SVTXtwD1co7/zT6vmbJueOhR8AlkO3W6J7vGF
	BBHzyv06gVERtPq+tpr92NHHmnzyJEAAraRVkKBA==
X-Gm-Gg: AZFdTZfIrbZ4rHq3k4jWGVAgHzJmElU5sahtK7FPXQBH0THyH5/kRX4Fn7aQ6Lo7h93
	sc41tdizqht9kWpKkoZTCxpcZ61aVJ0CAC8gnjHR/AFA24O4dIg9G1p28Rf81cL6p+y0lPQGrgf
	wc/0uwn+na0DvLsBqc40jTY7g0ND6iEpS4Z+1Nk4oMatJKCyIHS4dtdQjaKgOT7dI9DwYniWWAZ
	r/75jcTBnAD4xcfdJ7QIVn0k7gn6XQMa1rLd5hfpnbBaUysilrS0O/mIpTR6tfcq9YbjT71o3b+
	unRDBRln88u2qNWZ6Tw4sF67JrN6r1auqU/MuNePMN0PDlq/EcdRBDxCz+GEfgpegZmQcRAz69B
	IrupEVlkn2ibnApiCflaYblHP36yQuU8BNZEx+T9Lq5rk9g1VFDtp79V2b5HxTe2OGLClYA==
X-Received: by 2002:a05:6512:1111:b0:5bf:a172:db47 with SMTP id 2adb3069b0e04-5c1bc7fbf6emr10415724e87.16.1796100962161;
        Mon, 30 Nov 2026 20:56:02 -0800 (PST)
X-Received: by 2002:a05:6512:1111:b0:5bf:a172:db47 with SMTP id 2adb3069b0e04-5c1bc7fbf6emr10415689e87.16.1796100961543;
        Mon, 30 Nov 2026 20:56:01 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd0563casm8668638e87.67.2026.11.30.20.55.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:56:00 -0800 (PST)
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
Subject: [PATCH v18 04/14] mm/hmm: do the plumbing for HMM to participate in migration
Date: Tue,  1 Dec 2026 06:55:21 +0200
Message-ID: <20261201045531.3622535-5-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201045531.3622535-1-mpenttil@redhat.com>
References: <20261201045531.3622535-1-mpenttil@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 6ZDNATb3HjHT7hsfdnvWQjYVy0CnfypcVTu70Yw8lvI_1796100962
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 9D91D140003
X-Stat-Signature: uwtu9jo6ez8heg6tg17y8wmhk1nopwtq
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796100968-863046
X-HE-Meta: U2FsdGVkX1+hRcRAho/z5s225eZu5jBqEXAfi8baV9/RiVZKbBd++jAPzdg50n22M+IYxpHPkFekkO9NEuDtTufVZafqBycShl3pJ9Oq0aX99Gjr9t3cXM4+UmuD3MX3B9A4GHeamdS6bWWuzYSwc7Wt8vhFaifJ3+ybHxmowsrTmBbe2SZg4tvbxKjhlEk+5lGuLwrKGZRIVf5FsQCYNAgclNjLfBCgrtaHNuCNgA3j/jq5ekI1Bd+U8Z335VwORMV1ovVZFqsVNuwL/7DTqSKFQ/iA39yJuM3GJu/D5vGlP+tGxveT00MVFZABuQA7pjAzIvLBlKv4kKIE0pc9Ku1pxu+U9vZTSIrznUuO6Gm+YA+XOlSfxzlsF+3Nnbp1kK81wATtW+sZH9ids4khFuiDj+WMQVyug60bI3a42n3NVGjoSc4tFY9+LmYb0JH/EKpTABKZO0Xvu6Xz14Y/2tQ1WUijzCbuUozn/tAg/AYRgK4sudpvLTspnbHuXaIHS0OE2jW2NcJMMI//r/afHGgZtM9ZXoAgsqkBxOwsPQrbYoZVd0N9VLrujEDEjLmMrxZ4/MqxjOcCwhyouDxS+EsdhOwQs9sQ/TpK95Zm1Q8VJ++2e7XwabSLOvMaCSYMU1s6bRENcN0kR3L7f7kFnjyAcgMIhEt2QnfYyNCG27xO/vsxrFp5d4+OaDpCBSt5uvOb2Gdb/lWFP2vrcc7cxF0nzz6Mi8W8VjvVuG7zmeb7YJwymrY1CLDNFPSVwvFB9Rc0EytJrFqYQaaQvDT+8yDTCnlBQp1/MMp7QFWjr9SrTV/6EjkkI3grmLYSdynL7sN7xN9d/44GPD7nO1PnmcaFW2ULTuZgWIuSbXy2om5PCsMW55H4Y8wUSlh0vokDGuragcn6dHz7N+QKyZ4GLTAnUNWqvIyAu4oxdPK0wFxDLw0+xOAJEesix31u3IzyJcikUsjuiN3P6o/7sKh
 aUXagFwq
 6LHcJtmYU/foIIOZmpBCajc86YB4ij7HzoiNuivhKLS9TzBina2qJJzX4NMrMeUJsxaZwx32POfNtrA64z7Rninb5JKE+/xgmwWZQy2vQqX4eUXF/1hEihxSClT7+HWSoKJWY+0wC9V0+H/LN+1IH0MZtG8IkaHpH78L3Krts8lCKWrvheq1Ny7gEYV5McB/XDcJXHk0Lz1n9KexdQ+BU/3F/ih14dWmgzHvQRJi3Asn6+8euSvSlOOLXNmBuH3Z0vP+MKdVx9lVIdwWCzvtkxpyJ8GGka3bIKlQ7XiF+f3HMrEO2D5joY34JbYISN8SL817/bTxYm6m8/StFqQclJu1I3byl9Cyi6e/ZNk+gipOP1qgQ8B++10Qn4CmBgmP+9laMYy8RqP6A3iqF8uaB+9jtLQ6Jb35zCT1de9y4EFVin11RnI2A2zZ5Mc3s+N0SS4lNFUSlOt57bvZspKeXKn6mqj2jC2iUhMpPJOJiDx1IXw0KC1UbgzHyciZ0kgl2KGDqYaXSJTDUWu2Jj2gRREPO3vHgPHCQ4Fy/BuhmC6YOcPFyA0RG5ure7OUCDlR2vSxaKluJZ9D01554jdQWsWTq1NTLJOAYj2pizDVWtOWmPyNOfUSEY1aKMYau5m+PP8rkJi9SUuSc5bJeBw/xZQmQ+vPYQ3tQ/uOxRBVpmSweoIO85x75mDCRfT6Zu24NL/Ta
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mika Penttilä <mpenttil@redhat.com>

Do the preparations in hmm_range_fault() and pagewalk callbacks to
do the "collecting" part of migration, needed for migration.

These steps include locking for pmd/pte if migrating, and calling the
still dummy hmm_vma_handle_migrate_prepare_pmd() and
hmm_vma_handle_migrate_prepare()  functions in the pagewalk.

When doing migration, have to have pmd/pte table locked for the
duration of both hmm_vma_handle*() and hmm_vma_handle_migrate_prepare*()
walks, and unlock when handling the faults.

Besides the locking and the stub calls, when migrating hmm_pfns_fill()
marks holes in anonymous vmas with HMM_PFN_MIGRATE (and
HMM_PFN_COMPOUND for a pmd sized hole with MIGRATE_VMA_SELECT_COMPOUND),
as migrate_vma_collect_hole() does, and a fault is recorded by the walk
callback and handled outside the walk with the page table locks
dropped. The HMM_FAULT_UNLOCKED path now leaves the loop instead of
returning, so every exit goes through hmm_vma_post_range_fault(). It
does nothing there: that path doesn't migrate, since migration refuses
mmap lock drop.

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
 mm/hmm.c | 302 ++++++++++++++++++++++++++++++++++++++++++++++---------
 1 file changed, 255 insertions(+), 47 deletions(-)

diff --git a/mm/hmm.c b/mm/hmm.c
index 35bbae71e19c..747319b4ae81 100644
--- a/mm/hmm.c
+++ b/mm/hmm.c
@@ -29,6 +29,7 @@
 #include <linux/pci-p2pdma.h>
 #include <linux/mmu_notifier.h>
 #include <linux/memory_hotplug.h>
+#include <asm/tlbflush.h>
 
 #include "internal.h"
 
@@ -41,6 +42,16 @@ struct hmm_vma_walk {
 	/* End of the range armed for migration, set when the vma is captured */
 	unsigned long			end;
 	unsigned long			last;
+	/*
+	 * For migration we need pte/pmd locked for the handle_* and
+	 * prepare_* regions. While faulting we have to drop the locks
+	 * and start again. ptelocked and pmdlocked hold the state
+	 * and tell  if need to drop locks before faulting.
+	 * ptl is the lock held for pte or pmd.
+	 */
+	bool				ptelocked;
+	bool				pmdlocked;
+	spinlock_t			*ptl;
 	/* fault and lock drop related fields */
 	bool				*mmlocked;
 	unsigned long			fault_end;
@@ -62,6 +73,10 @@ struct hmm_vma_walk {
  */
 #define HMM_FAULT_UNLOCKED	-ENOLCK
 
+#define HMM_ASSERT_UNLOCKED(hmm_vma_walk)			\
+	WARN_ON_ONCE((hmm_vma_walk)->ptelocked ||		\
+		     (hmm_vma_walk)->pmdlocked)
+
 enum {
 	HMM_NEED_FAULT = 1 << 0,
 	HMM_NEED_WRITE_FAULT = 1 << 1,
@@ -75,14 +90,38 @@ enum {
 };
 
 static int hmm_pfns_fill(unsigned long addr, unsigned long end,
-			 struct hmm_range *range, unsigned long cpu_flags)
+			 struct hmm_vma_walk *hmm_vma_walk, unsigned long cpu_flags)
 {
+	struct hmm_range *range = hmm_vma_walk->range;
 	unsigned long i = (addr - range->start) >> PAGE_SHIFT;
+	enum migrate_vma_info minfo;
+	bool migrate = false;
+
+	minfo = hmm_select_migrate(range);
+	if (cpu_flags != HMM_PFN_ERROR) {
+		if (minfo && (vma_is_anonymous(hmm_vma_walk->vma))) {
+			cpu_flags |= HMM_PFN_MIGRATE;
+			migrate = true;
+		}
+	}
+
+	if (migrate && thp_migration_supported() &&
+	    (minfo & MIGRATE_VMA_SELECT_COMPOUND) &&
+	    IS_ALIGNED(addr, HPAGE_PMD_SIZE) &&
+	    IS_ALIGNED(end, HPAGE_PMD_SIZE) &&
+		end-addr == HPAGE_PMD_SIZE) {
+		range->hmm_pfns[i] &= HMM_PFN_INOUT_FLAGS;
+		range->hmm_pfns[i] |= cpu_flags | HMM_PFN_COMPOUND;
+		addr += PAGE_SIZE;
+		i++;
+		cpu_flags = 0;
+	}
 
 	for (; addr < end; addr += PAGE_SIZE, i++) {
 		range->hmm_pfns[i] &= HMM_PFN_INOUT_FLAGS;
 		range->hmm_pfns[i] |= cpu_flags;
 	}
+
 	return 0;
 }
 
@@ -102,6 +141,7 @@ static int hmm_record_fault(unsigned long addr, unsigned long end,
 	struct hmm_vma_walk *hmm_vma_walk = walk->private;
 
 	WARN_ON_ONCE(!required_fault);
+	HMM_ASSERT_UNLOCKED(hmm_vma_walk);
 	hmm_vma_walk->last = addr;
 	hmm_vma_walk->fault_end = end;
 	hmm_vma_walk->required_fault = required_fault;
@@ -186,11 +226,16 @@ static int hmm_vma_walk_hole(unsigned long addr, unsigned long end,
 	if (!walk->vma) {
 		if (required_fault || hmm_select_migrate(range))
 			return -EFAULT;
-		return hmm_pfns_fill(addr, end, range, HMM_PFN_ERROR);
+		return hmm_pfns_fill(addr, end, hmm_vma_walk, HMM_PFN_ERROR);
 	}
-	if (required_fault)
+	if (required_fault) {
+		if (hmm_vma_walk->pmdlocked) {
+			spin_unlock(hmm_vma_walk->ptl);
+			hmm_vma_walk->pmdlocked = false;
+		}
 		return hmm_record_fault(addr, end, required_fault, walk);
-	return hmm_pfns_fill(addr, end, range, 0);
+	}
+	return hmm_pfns_fill(addr, end, hmm_vma_walk, 0);
 }
 
 static inline unsigned long hmm_pfn_flags_order(unsigned long order)
@@ -223,8 +268,13 @@ static int hmm_vma_handle_pmd(struct mm_walk *walk, unsigned long addr,
 	cpu_flags = pmd_to_hmm_pfn_flags(range, pmd);
 	required_fault =
 		hmm_range_need_fault(hmm_vma_walk, hmm_pfns, npages, cpu_flags);
-	if (required_fault)
+	if (required_fault) {
+		if (hmm_vma_walk->pmdlocked) {
+			spin_unlock(hmm_vma_walk->ptl);
+			hmm_vma_walk->pmdlocked = false;
+		}
 		return hmm_record_fault(addr, end, required_fault, walk);
+	}
 
 	pfn = pmd_pfn(pmd) + ((addr & ~PMD_MASK) >> PAGE_SHIFT);
 	for (i = 0; addr < end; addr += PAGE_SIZE, i++, pfn++) {
@@ -311,6 +361,7 @@ static int hmm_vma_handle_pte(struct mm_walk *walk, unsigned long addr,
 			 */
 			if (hmm_select_migrate(range))
 				goto out;
+			HMM_ASSERT_UNLOCKED(hmm_vma_walk);
 			pte_unmap(ptep);
 			hmm_vma_walk->last = addr;
 			migration_entry_wait(walk->mm, pmdp, addr);
@@ -318,7 +369,14 @@ static int hmm_vma_handle_pte(struct mm_walk *walk, unsigned long addr,
 		}
 
 		/* Report error for everything else */
-		pte_unmap(ptep);
+
+		if (hmm_vma_walk->ptelocked) {
+			pte_unmap_unlock(ptep, hmm_vma_walk->ptl);
+			hmm_vma_walk->ptelocked = false;
+		} else {
+			pte_unmap(ptep);
+		}
+
 		return -EFAULT;
 	}
 
@@ -335,7 +393,13 @@ static int hmm_vma_handle_pte(struct mm_walk *walk, unsigned long addr,
 	if (!vm_normal_page(walk->vma, addr, pte) &&
 	    !is_zero_pfn(pte_pfn(pte))) {
 		if (hmm_pte_need_fault(hmm_vma_walk, pfn_req_flags, 0)) {
-			pte_unmap(ptep);
+			if (hmm_vma_walk->ptelocked) {
+				pte_unmap_unlock(ptep, hmm_vma_walk->ptl);
+				hmm_vma_walk->ptelocked = false;
+			} else {
+				pte_unmap(ptep);
+			}
+
 			return -EFAULT;
 		}
 		new_pfn_flags = HMM_PFN_ERROR;
@@ -348,7 +412,12 @@ static int hmm_vma_handle_pte(struct mm_walk *walk, unsigned long addr,
 	return 0;
 
 fault:
-	pte_unmap(ptep);
+	if (hmm_vma_walk->ptelocked) {
+		pte_unmap_unlock(ptep, hmm_vma_walk->ptl);
+		hmm_vma_walk->ptelocked = false;
+	} else {
+		pte_unmap(ptep);
+	}
 	/* Fault any virtual address we were asked to fault */
 	return hmm_record_fault(addr, end, required_fault, walk);
 }
@@ -392,13 +461,18 @@ static int hmm_vma_handle_absent_pmd(struct mm_walk *walk, unsigned long start,
 	required_fault = hmm_range_need_fault(hmm_vma_walk, hmm_pfns,
 					      npages, 0);
 	if (required_fault) {
-		if (softleaf_is_device_private(entry))
+		if (softleaf_is_device_private(entry)) {
+			if (hmm_vma_walk->pmdlocked) {
+				spin_unlock(hmm_vma_walk->ptl);
+				hmm_vma_walk->pmdlocked = false;
+			}
 			return hmm_record_fault(addr, end, required_fault, walk);
+		}
 		else
 			return -EFAULT;
 	}
 
-	return hmm_pfns_fill(start, end, range, HMM_PFN_ERROR);
+	return hmm_pfns_fill(start, end, hmm_vma_walk, HMM_PFN_ERROR);
 }
 #else
 static int hmm_vma_handle_absent_pmd(struct mm_walk *walk, unsigned long start,
@@ -406,15 +480,58 @@ static int hmm_vma_handle_absent_pmd(struct mm_walk *walk, unsigned long start,
 				     pmd_t pmd)
 {
 	struct hmm_vma_walk *hmm_vma_walk = walk->private;
-	struct hmm_range *range = hmm_vma_walk->range;
 	unsigned long npages = (end - start) >> PAGE_SHIFT;
 
 	if (hmm_range_need_fault(hmm_vma_walk, hmm_pfns, npages, 0))
 		return -EFAULT;
-	return hmm_pfns_fill(start, end, range, HMM_PFN_ERROR);
+	return hmm_pfns_fill(start, end, hmm_vma_walk, HMM_PFN_ERROR);
 }
 #endif  /* CONFIG_ARCH_HAS_PMD_SOFTLEAVES */
 
+#ifdef CONFIG_DEVICE_MIGRATION
+static int hmm_vma_handle_migrate_prepare_pmd(const struct mm_walk *walk,
+					      pmd_t *pmdp,
+					      unsigned long start,
+					      unsigned long end,
+					      unsigned long *hmm_pfn)
+{
+	/* Collection is implemented by later patches */
+	return 0;
+}
+
+static int hmm_vma_handle_migrate_prepare(const struct mm_walk *walk,
+					  pmd_t *pmdp,
+					  pte_t *ptep,
+					  unsigned long addr,
+					  unsigned long *hmm_pfn,
+					  bool *unmapped)
+{
+	/* Collection is implemented by later patches */
+	return 0;
+}
+
+#else
+static int hmm_vma_handle_migrate_prepare_pmd(const struct mm_walk *walk,
+					      pmd_t *pmdp,
+					      unsigned long start,
+					      unsigned long end,
+					      unsigned long *hmm_pfn)
+{
+	return 0;
+}
+
+static int hmm_vma_handle_migrate_prepare(const struct mm_walk *walk,
+					  pmd_t *pmdp,
+					  pte_t *ptep,
+					  unsigned long addr,
+					  unsigned long *hmm_pfn,
+					  bool *unmapped)
+{
+	return 0;
+}
+
+#endif
+
 static int hmm_vma_capture_migrate_range(unsigned long start,
 					 unsigned long end,
 					 struct mm_walk *walk)
@@ -495,48 +612,118 @@ static int hmm_vma_walk_pmd(pmd_t *pmdp,
 {
 	struct hmm_vma_walk *hmm_vma_walk = walk->private;
 	struct hmm_range *range = hmm_vma_walk->range;
-	unsigned long *hmm_pfns =
-		&range->hmm_pfns[(start - range->start) >> PAGE_SHIFT];
 	unsigned long npages = (end - start) >> PAGE_SHIFT;
+	struct mm_struct *mm = walk->vma->vm_mm;
+	unsigned long *hmm_pfns, *hmm_pfns_start;
+	enum migrate_vma_info minfo;
 	unsigned long addr = start;
+	bool unmapped = false;
+	unsigned long i;
 	pte_t *ptep;
 	pmd_t pmd;
+	int r = 0;
 
+	minfo = hmm_select_migrate(range);
+	hmm_pfns_start = &range->hmm_pfns[(start - range->start) >> PAGE_SHIFT];
 again:
-	pmd = pmdp_get_lockless(pmdp);
-	if (pmd_none(pmd))
-		return hmm_vma_walk_hole(start, end, -1, walk);
+	hmm_pfns = &range->hmm_pfns[(addr - range->start) >> PAGE_SHIFT];
+	hmm_vma_walk->ptelocked = false;
+	hmm_vma_walk->pmdlocked = false;
+
+	if (minfo) {
+		hmm_vma_walk->ptl = pmd_lock(mm, pmdp);
+		hmm_vma_walk->pmdlocked = true;
+		pmd = pmdp_get(pmdp);
+	} else
+		pmd = pmdp_get_lockless(pmdp);
+
+	if (pmd_none(pmd)) {
+		r = hmm_vma_walk_hole(start, end, -1, walk);
+
+		if (hmm_vma_walk->pmdlocked) {
+			spin_unlock(hmm_vma_walk->ptl);
+			hmm_vma_walk->pmdlocked = false;
+		}
+		return r;
+	}
 
 	if (thp_migration_supported() && pmd_is_migration_entry(pmd)) {
+		unsigned int required_fault =
+			hmm_range_need_fault(hmm_vma_walk, hmm_pfns_start, npages, 0);
+
+		if (hmm_vma_walk->pmdlocked) {
+			spin_unlock(hmm_vma_walk->ptl);
+			hmm_vma_walk->pmdlocked = false;
+		}
+
 		/* Someone else's migration: when migrating, don't wait (see pte level) */
-		if (!hmm_select_migrate(range) &&
-		    hmm_range_need_fault(hmm_vma_walk, hmm_pfns, npages, 0)) {
+		if (required_fault && !minfo) {
 			hmm_vma_walk->last = addr;
 			pmd_migration_entry_wait(walk->mm, pmdp);
 			return -EBUSY;
 		}
-		return hmm_pfns_fill(start, end, range, 0);
+		for (i = 0; start < end; start += PAGE_SIZE, i++)
+			hmm_pfns_start[i] &= HMM_PFN_INOUT_FLAGS;
+
+		return 0;
 	}
 
-	if (!pmd_present(pmd))
-		return hmm_vma_handle_absent_pmd(walk, start, end, hmm_pfns,
-						 pmd);
+	if (pmd_trans_huge(pmd) || !pmd_present(pmd)) {
+		if (!pmd_present(pmd)) {
+			r = hmm_vma_handle_absent_pmd(walk, start, end, hmm_pfns_start,
+						      pmd);
+			/* If not migrating we are done */
+			if (r || !minfo) {
+				if (hmm_vma_walk->pmdlocked) {
+					spin_unlock(hmm_vma_walk->ptl);
+					hmm_vma_walk->pmdlocked = false;
+				}
+				return r;
+			}
+		}
 
-	if (pmd_trans_huge(pmd)) {
-		/*
-		 * No need to take pmd_lock here, even if some other thread
-		 * is splitting the huge pmd we will get that event through
-		 * mmu_notifier callback.
-		 *
-		 * So just read pmd value and check again it's a transparent
-		 * huge or device mapping one and compute corresponding pfn
-		 * values.
-		 */
-		pmd = pmdp_get_lockless(pmdp);
-		if (!pmd_trans_huge(pmd))
-			goto again;
+		if (pmd_trans_huge(pmd)) {
+			/*
+			 * No need to take pmd_lock here if not migrating,
+			 * even if some other thread is splitting the huge
+			 * pmd we will get that event through mmu_notifier callback.
+			 *
+			 * So just read pmd value and check again it's a transparent
+			 * huge or device mapping one and compute corresponding pfn
+			 * values.
+			 */
+
+			if (!minfo) {
+				pmd = pmdp_get_lockless(pmdp);
+				if (!pmd_trans_huge(pmd))
+					goto again;
+			}
+
+			r = hmm_vma_handle_pmd(walk, start, end, hmm_pfns_start, pmd);
+
+			/* If not migrating we are done */
+			if (r || !minfo) {
+				if (hmm_vma_walk->pmdlocked) {
+					spin_unlock(hmm_vma_walk->ptl);
+					hmm_vma_walk->pmdlocked = false;
+				}
+				return r;
+			}
+		}
+
+		r = hmm_vma_handle_migrate_prepare_pmd(walk, pmdp, start, end, hmm_pfns_start);
 
-		return hmm_vma_handle_pmd(walk, addr, end, hmm_pfns, pmd);
+		if (hmm_vma_walk->pmdlocked) {
+			spin_unlock(hmm_vma_walk->ptl);
+			hmm_vma_walk->pmdlocked = false;
+		}
+
+		return r;
+	}
+
+	if (hmm_vma_walk->pmdlocked) {
+		spin_unlock(hmm_vma_walk->ptl);
+		hmm_vma_walk->pmdlocked = false;
 	}
 
 	/*
@@ -546,24 +733,45 @@ static int hmm_vma_walk_pmd(pmd_t *pmdp,
 	 * recover.
 	 */
 	if (pmd_bad(pmd)) {
-		if (hmm_range_need_fault(hmm_vma_walk, hmm_pfns, npages, 0))
+		if (hmm_range_need_fault(hmm_vma_walk, hmm_pfns_start, npages, 0))
 			return -EFAULT;
-		return hmm_pfns_fill(start, end, range, HMM_PFN_ERROR);
+		return hmm_pfns_fill(start, end, hmm_vma_walk, HMM_PFN_ERROR);
 	}
 
-	ptep = pte_offset_map(pmdp, addr);
+	if (minfo) {
+		ptep = pte_offset_map_lock(mm, pmdp, addr, &hmm_vma_walk->ptl);
+		if (ptep)
+			hmm_vma_walk->ptelocked = true;
+	} else {
+		ptep = pte_offset_map(pmdp, addr);
+	}
 	if (!ptep)
 		goto again;
+
 	for (; addr < end; addr += PAGE_SIZE, ptep++, hmm_pfns++) {
-		int r;
 
 		r = hmm_vma_handle_pte(walk, addr, end, pmdp, ptep, hmm_pfns);
 		if (r) {
-			/* hmm_vma_handle_pte() did pte_unmap() */
+			/* hmm_vma_handle_pte() did pte_unmap() / pte_unmap_unlock */
+			if (unmapped)
+				flush_tlb_range(walk->vma, start, addr);
 			return r;
 		}
+
+		/* Collection is added by later patches: a no-op until then */
+		hmm_vma_handle_migrate_prepare(walk, pmdp, ptep, addr, hmm_pfns, &unmapped);
 	}
-	pte_unmap(ptep - 1);
+
+	if (unmapped)
+		flush_tlb_range(walk->vma, start, addr);
+
+	if (hmm_vma_walk->ptelocked) {
+		pte_unmap_unlock(ptep - 1, hmm_vma_walk->ptl);
+		hmm_vma_walk->ptelocked = false;
+	} else {
+		pte_unmap(ptep - 1);
+	}
+
 	return 0;
 }
 
@@ -710,7 +918,7 @@ static int hmm_vma_walk_test(unsigned long start, unsigned long end,
 				 (end - start) >> PAGE_SHIFT, 0))
 		return -EFAULT;
 
-	hmm_pfns_fill(start, end, range, HMM_PFN_ERROR);
+	hmm_pfns_fill(start, end, hmm_vma_walk, HMM_PFN_ERROR);
 
 	/* Skip this vma and continue processing the next vma. */
 	return 1;
@@ -862,9 +1070,9 @@ static int hmm_range_fault_locked(struct hmm_range *range, bool *locked)
 			hmm_vma_migrate_disarm(&hmm_vma_walk);
 			ret = hmm_do_fault(mm, &hmm_vma_walk);
 			if (ret == HMM_FAULT_UNLOCKED) {
-				if (fatal_signal_pending(current))
-					return -EINTR;
-				return -EBUSY;
+				ret = fatal_signal_pending(current) ? -EINTR :
+					-EBUSY;
+				break;
 			}
 			/*
 			 * A fault can return without making the entry present
-- 
2.55.0


