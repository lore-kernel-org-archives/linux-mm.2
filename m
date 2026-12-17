Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8BF6B606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 04:43:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IEjeJsMI
Received: by kanga.kvack.org (Postfix)
	id BCAF36B05C4; Wed, 16 Dec 2026 23:43:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BA9B16B05C5; Wed, 16 Dec 2026 23:43:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A42B26B05C6; Wed, 16 Dec 2026 23:43:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 5C9CF6B05C4
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 23:43:24 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 16B29C01E3
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:43:02 +0000 (UTC)
X-FDA: 85552230204.14.4583956
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	by imf21.hostedemail.com (Postfix) with ESMTP id B14A01C0012
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:42:59 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=IEjeJsMI;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf21.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797482580;
	b=cDexdStx3JufF5pFYEdM7QMv47pC1Nwkl+g2kHXKpL29Ad76h6YuBiIaGjXQpji91N4etA
	0N25loEM9jsrf2y95hEPgHfp4rwtSFhJZb990brpIMgitDrnScjjWr0ZrVGSYWw+tQKgly
	iYccKOLmR8CpwySbtL+O+pjShhLbK8M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797482579;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gg6nEjw9mjA0wY1zrc/55InnZmByQsGv79cjwwAiFu8=;
	b=Uvpj3n6lIY4UKDFPWR49WYw1cYf1vIKxvxVPc0vKd4MXxJAWnx2k9NuWRUyxtjcGjTM9tU
	jCjn0tKz8JnjnrqOyvBXfYr43MPQ3WV/f9VN2AywxZkVod+eVySVpm5fWjxjhjyNibP1eL
	YL4M+WNtX7DmA5+guXmNNie4TKx/x/k=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=IEjeJsMI;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf21.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797482579;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=gg6nEjw9mjA0wY1zrc/55InnZmByQsGv79cjwwAiFu8=;
	b=IEjeJsMI3K+mB0ohAXQq0iU5uoIAzJamuKjXXra1VO7075RYxbIsbBld3+b1FnqCxFa1lb
	erHdRWEEcUeh1JcX9ErRUwhSQ8nrl5xxrW2Mcmzp8kBDb5PetRzUqb+atZpUYanz9NXbUH
	uESu4/wdwL3vlh9Y1kRI71VaSND9fbg=
Received: from mail-lj1-f200.google.com (mail-lj1-f200.google.com
 [209.85.208.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-478-zU4V0ye_MsK3PnHJ0-XM8A-1; Thu, 17 Dec 2026 04:42:57 +0000
X-MC-Unique: zU4V0ye_MsK3PnHJ0-XM8A-1
X-Mimecast-MFC-AGG-ID: zU4V0ye_MsK3PnHJ0-XM8A_1797482576
Received: by mail-lj1-f200.google.com with SMTP id 38308e7fff4ca-3ae4b12aa45so1293471fa.3
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:42:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797482576; x=1798087376;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gg6nEjw9mjA0wY1zrc/55InnZmByQsGv79cjwwAiFu8=;
        b=b3CFbfPyNZB/r+fha85I8qP5bcbCIDmd9jBybKsdVs1uGja4ASV1r9zUoGJJSZ4djA
         jwLMDwuSc/GlFqBUGliWNTswP1t0LEjZB2ZNTqtUumM9w+tfk0l2rKoYjkt6jKdML9Dz
         AEdwxBFQEtaiqaS+q5LPISteOC8vYiazsCF8lOwk7oldUrlme13Xlxw8OKEy3kGURS2y
         HtgjrgStbqoMBsGiMTURjdNr0I7ZQCkYOq+yP6M0gOUuWv/tkU9EvRwnhsaI6knM20YN
         U7vT4EyZr9SRatMS3Wx4NQ9RYnkGezRixQwRc4NQwdYdG5d3lhe4W2jdK0JLOtI9QEYU
         uySA==
X-Gm-Message-State: AB4q+uHMLmJwWXxaVKsIJC/w4NYqO2+ibagZmLxQrzgrUNkvOL6tz7Do
	bcBokB1SIeuZ0ZYRf2ozTKH4ZWbSAJKPtP7bhR3ihiRxMkcDKbS/YwmE4Onvhc7C5JrjqDZZs3i
	Vlybz1kyeMQW/1+c7iaHHUN9eZJCY5e/mIYsH6o2zNUeSV//fQOURDMY5xs0ri9kOmWYAjTabrr
	2AzPqqI7gzvJhg36S9BZjLdbb55wpD4AiKg2YENQ==
X-Gm-Gg: AZFdTZfy+SKzlmQO3bDv6lzRh82jFevaKn3L5VEr0nceOG0qnqFAyR8mcIu4rlcwioo
	EWJIfW1I5+3RI/bVesZ+C5kYFZj4pujh91ZfnjJx+nUNIGqPhxgpM9en+jZyghgWtpg7XmXiiJV
	k5F5DGd4WdCnHvi0hrhuH7l3D2ygNv7m/RZhYfvpejdkkxeG91S52mDi7abACg1CpzdezirCStm
	Ml6vhA9W7+xFruvMHWeBo9g0KhQiVrpujfMGV2zqKwuLBMZwfIt+MNTOuP5lkPw2TDqq497gheE
	9qRUetuMrwYLj4G1/GxuUF51pCnr3XmtSfeEJQR6aPappuReJlhy/Zg4cKNrHLxK8fcXmjXe5VI
	MJgRlzTNiPnC6oWYGPRJypR8+QXEXohMSB1xlOAtaWi7XnmiDNMdboQl7wE40jniJZq7D6kbpmO
	D+y0km
X-Received: by 2002:a05:6512:a8d:b0:5c5:3c5b:2a41 with SMTP id 2adb3069b0e04-5c55ac8f630mr139528e87.47.1797482575405;
        Wed, 16 Dec 2026 20:42:55 -0800 (PST)
X-Received: by 2002:a05:6512:a8d:b0:5c5:3c5b:2a41 with SMTP id 2adb3069b0e04-5c55ac8f630mr139500e87.47.1797482574682;
        Wed, 16 Dec 2026 20:42:54 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm1561933e87.4.2026.12.16.20.42.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:42:50 -0800 (PST)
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
Subject: [PATCH v19 06/19] mm/hmm: migrate collection in HMM pagewalk - pte level
Date: Thu, 17 Dec 2026 06:41:55 +0200
Message-ID: <20261217044208.3464597-7-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217044208.3464597-1-mpenttil@redhat.com>
References: <20261217044208.3464597-1-mpenttil@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 7F3wgslkt6zgQBpuo0MuZZ53Vd5leqQ9koF2ggQzTog_1797482576
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: e5b3745imgxwfbbzy5b6pqi9g6aw8hys
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: B14A01C0012
X-HE-Tag: 1797482579-91089
X-HE-Meta: U2FsdGVkX19o6ydY7WDIm0g+0M7l2RjG2RnauB0LwWrAROhMf3MO7aW4TiDwaik5nylFsSzEIegGv6oJOcH689FWzJLmK/jhRPoWyuHWB0cN29g5UvSqfN6+l/+GSyaGFuzLdy276YpaYJEGbKUVfnYvE5OXfx0SwKfQBXotzJ4Pt5mXm4p7ajkYCmy0hcx9zfSeSeL8YNs14Lf9s3JhUoxYzR4KKD7mAyG/DzUiLQTwMqNlYm2RTXL1tcWbPsD0+06BTvpC/0Aadwfapyg+006Jqz6ct/A5fuIeT2beeX4p6shn+NdkYa3vwXC0uZkl4rOrf4gmMgYxxDvPUGJ0mxx/B8kulho0Aj8Qr18cJdUWFOfW2ILN0cF8Zc8VEMjnMD1TnYHAfdUxmC7eiVSa9Mzo+kjl9EN1f+vLKn3XWIqSMzYNsokqYv1Xzz6jgd6CAHZdI9Awt/v0UF6rQmdzVG+lVb9r1GZ8iG9hvLIGcn4dGCjFQkfCV4paehMqPFyKMg7BGFypTHgjsDAYurXb7nLVvglKWhXQ1Ns94ys9cNLbbimQjzRCbSrG3Sa8TlvsUAWfgGnYll3Zc99iKuWPJRl4UdJPXUGKashgJtcnbgvNZi+d4blagQQRKSS32VSbwA3POzPlsAyN/hx0Cx3hbY0bhSXG2lzohep4fcX2n9MqK3xjceUUrbWYe0GHYE25yar12SUAbgjXKADwDrxGk2ESecZDDsdDRwHadYxlb9seggaj2ObTGEUyq4Knyxgt3iiWHZ+2lx8GuLgGzenIYFWMyqQnDIAeVDbslLURXAWPSkT0ZkFy4TpawnpqcIRKU6UcK5JM3q/X1sMcO5ZVgHhfEvymMA3PeEOyJIKeyyP8HsInkQH/VhcrqU7w0KL3NJ0f7nxGasPl8H3hfvMFfgn9KFcqlKgEkfju/+A2tJR21lKaHB1Ix7IrOotQTb5ywTlpKbdvfDNxoJ1kI17
 JQcOvffL
 IMJtjEDFG0xr4DiFsCOPEbJ270YkKiqZ8oyTeKM1OcpkbESW9MNgsl2hy4kp3aauaaROPukdcqJuecJSkdnTaSHTOs8sxRaUgHmLK/Dl7w+mI1OeJhFAYTbGOpEkEa4vpQ/OtshRZ9OLs5Q2Qy87vcAVC03QB8IOSwjjoz+zIjNnuBJgHT4Rn6BJEG+pbnrVmvC66UlEmidmW3OL4JP/+JpcHO+a73jz6C0KOZaegoJQSndmOHxcGmtEMmqCchtsdIbSlg2pxuOsxLuDNaH6WYbjuvdH5AnZk1GvpX5dsEmrkTdl89IGr09CmY36buVdtwaOz3JHCqqKh6e5DHhwPPY+QeyCnPqyyoTkE6ICahfl5qme8tzOYJshEjDC+eQaUmFmND3f7Pc/Lw/b/96z/Lsu0aen5hbqE1VV0jgaH5TWPRIZ+BmvKMLBQoyfteXqLQ8zdaeUHiSGVkhX1uAU7t7SR3doNA3S3FMMwnP+3AvRDAByrVtOv++KJ6haiLg19NpO9666c8RT67k3J1jv8WCKl+d1hpnWjVa0fpUzf+u+1PHg7HeK5Qtr9XZb2WHx7ihCF62vxx4FfjGEhdiFfvwN14Fxu95GlGzHrJeCNY2QA1NQYCN8BJfuwQnz5TfCIo87AikUFMP+iQfmXboUZ1QhOoBtx1JtYTlITaUbhsHdAjZhO2ZEuNl/h8MFAcxhvqaCX
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mika Penttilä <mpenttil@redhat.com>

Implement hmm_vma_handle_migrate_prepare(), mostly carried over from
migrate_vma_collect_pmd(), and hmm_migrate_split_folio() for pte mapped
large folios. hmm_vma_handle_*() do the faulting and pfn collection,
hmm_vma_handle_migrate_prepare*() the migration decisions
(HMM_PFN_MIGRATE): they split folios and install migration entries.

Only anonymous folios are collected, and only trylocked, since other
walks may hold collected folios. Not collected: a large device coherent
folio (split_folio() can't split it), a KSM folio (rmap_walk_ksm() may
miss the pte when the migration entry is restored), and a
uffd-protected zero page (its uffd state would be lost); one protected
after it was collected is kept by migrate_vma_insert_page(). A vma where
nothing can be collected, a shared one or a file one without an
anon_vma, is walked as without migration.

The walk faults only while it holds no collected folios, as a fault can
wait for another migration that waits for ours: once folios are
collected nothing more is faulted (best effort). So before collecting
anything in a pte table, the walk faults what the table needs, in one
pass over at most HMM_FAULT_AHEAD (512) entries, a whole table with
4 KiB pages, and walks the table again; nothing past an entry the walk
fails on is faulted. What a larger table needs past them is left to a
later call. Past collected entries (in an earlier pte table, or changed
meanwhile) a write migration leaves a page it couldn't make writable,
e.g. a copy-on-write one, to a later call. Empty ptes and the zero page
of an anonymous vma are collected as holes without faulting first.

A split drops the pte lock; the walk then continues where it was, or, if
the pte table went away, handles the pmd again and rolls back what it
had collected there. A folio that fails to split is left as reported,
and the walk goes on after it. With a notifier the split invalidates the
range: the walk still does the other splits in the same pass, faulting
and collecting nothing more, and hmm_range_fault() returns -EBUSY once,
so the retry has nothing left to split.

The TLB flush for cleared ptes is batched, from the first to the last of
them, and done before every pte lock drop, so a concurrent zap can't see
a pending flush; anon exclusive ptes are batched too, as in
try_to_migrate_one().

Lazy MMU mode and enabling the migration (hmm_select_migrate() returns
MIGRATE_VMA_SELECT_NONE for now) come later in the series.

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
 mm/hmm.c            | 862 ++++++++++++++++++++++++++++++++++++++++----
 mm/migrate_device.c |   4 +-
 2 files changed, 804 insertions(+), 62 deletions(-)

diff --git a/mm/hmm.c b/mm/hmm.c
index 0f8e1842445c..3519c969abd8 100644
--- a/mm/hmm.c
+++ b/mm/hmm.c
@@ -33,6 +33,9 @@
 
 #include "internal.h"
 
+/* Entries a migrating walk faults ahead of collecting, at most */
+#define HMM_FAULT_AHEAD		512
+
 struct hmm_vma_walk {
 	struct mmu_notifier_range	mmu_range;
 	/* Set once mmu_range is armed with mmu_notifier_invalidate_range_start() */
@@ -56,6 +59,28 @@ struct hmm_vma_walk {
 	bool				*mmlocked;
 	unsigned long			fault_end;
 	unsigned int			required_fault;
+	/* Only the entries in fault_mask, from last on (see hmm_do_fault()) */
+	bool				fault_masked;
+	DECLARE_BITMAP(fault_mask, HMM_FAULT_AHEAD);
+	/*
+	 * Ptes cleared for migration in [flush_start, flush_end) whose TLB
+	 * flush is still pending (see hmm_vma_walk_flush()).
+	 */
+	unsigned long			flush_start;
+	unsigned long			flush_end;
+	bool				unmapped;
+	/* Folios have been collected (and are locked) in this call */
+	bool				collected;
+	/* The vma may hold collectable pages (see hmm_vma_capture_migrate_range()) */
+	bool				collect;
+	/*
+	 * A large folio left as reported (busy, failed to split): not tried
+	 * again. Only compared, never dereferenced: if it is freed and the
+	 * address reused, the new folio is just left to a later call.
+	 */
+	struct folio			*skip_folio;
+	/* hmm_vma_walk_pmd() walks its range again (see the rollback) */
+	bool				revisit;
 };
 
 /*
@@ -73,6 +98,19 @@ struct hmm_vma_walk {
  */
 #define HMM_FAULT_UNLOCKED	-ENOLCK
 
+/*
+ * Internal results of hmm_vma_handle_migrate_prepare(), consumed by
+ * hmm_vma_walk_pmd() and never propagated. Both mean the pte lock was
+ * dropped: HMM_MIGRATE_REWALK after splitting a large folio, so the walk
+ * looks at the entry again; HMM_MIGRATE_SKIP when a large folio can't be
+ * split, so the walk goes on after it (best effort).
+ */
+#define HMM_MIGRATE_REWALK	1
+#define HMM_MIGRATE_SKIP	2
+
+#define HMM_ASSERT_PTE_LOCKED(hmm_vma_walk, locked)		\
+	WARN_ON_ONCE((hmm_vma_walk)->ptelocked != (locked))
+
 #define HMM_ASSERT_UNLOCKED(hmm_vma_walk)			\
 	WARN_ON_ONCE((hmm_vma_walk)->ptelocked ||		\
 		     (hmm_vma_walk)->pmdlocked)
@@ -145,6 +183,48 @@ static void hmm_vma_handle_migrate_prepare_rollback(const struct hmm_vma_walk *h
 						    unsigned long end,
 						    unsigned long *hmm_pfn);
 
+/*
+ * When migrating, empty entries and the zero page of an anonymous vma are
+ * collected as holes, to be filled with device memory, without being faulted
+ * in first. Not in a vma registered for userfaultfd missing faults, where the
+ * hole can't be filled (see migrate_vma_insert_page()), and not for a write
+ * to a read-only vma, which fails with -EPERM (a write that faults fails
+ * before the walk, see hmm_vma_capture_migrate_range()).
+ */
+static bool hmm_migrate_hole(const struct hmm_vma_walk *hmm_vma_walk)
+{
+	struct hmm_range *range = hmm_vma_walk->range;
+	struct vm_area_struct *vma = hmm_vma_walk->vma;
+
+	return hmm_select_migrate(range) && vma_is_anonymous(vma) &&
+	       !userfaultfd_missing(vma) &&
+	       (!(range->default_flags & HMM_PFN_REQ_WRITE) ||
+		(vma->vm_flags & VM_WRITE));
+}
+
+/* A migration that faults for write (and fails on a read-only vma) */
+static inline bool hmm_migrate_write_fault(const struct hmm_range *range)
+{
+	return (range->default_flags & HMM_PFN_REQ_FAULT) &&
+	       (range->default_flags & HMM_PFN_REQ_WRITE);
+}
+
+/*
+ * With a notifier, the range was invalidated during the walk, e.g. by a
+ * split while collecting: the walk ends with -EBUSY, releasing what was
+ * collected (see hmm_range_fault_locked()), so collecting more is wasted,
+ * and a fault would end the walk early. Splitting is not: the retry then has
+ * nothing left to split.
+ * The walk's own MMU_NOTIFY_MIGRATE doesn't count: the caller's
+ * invalidate callback skips it without mmu_interval_set_seq() (see
+ * hmm_range_fault()).
+ */
+static inline bool hmm_migrate_stale(const struct hmm_range *range)
+{
+	return range->notifier &&
+	       mmu_interval_check_retry(range->notifier, range->notifier_seq);
+}
+
 static int hmm_pfns_fill(unsigned long addr, unsigned long end,
 			 struct hmm_vma_walk *hmm_vma_walk, unsigned long cpu_flags)
 {
@@ -156,8 +236,7 @@ static int hmm_pfns_fill(unsigned long addr, unsigned long end,
 
 	minfo = hmm_select_migrate(range);
 	if (cpu_flags != HMM_PFN_ERROR) {
-		if (minfo && vma_is_anonymous(hmm_vma_walk->vma) &&
-		    !userfaultfd_missing(hmm_vma_walk->vma)) {
+		if (hmm_migrate_hole(hmm_vma_walk)) {
 			cpu_flags |= HMM_PFN_MIGRATE;
 			migrate = true;
 		}
@@ -215,12 +294,13 @@ static int hmm_record_fault(unsigned long addr, unsigned long end,
 	hmm_vma_walk->last = addr;
 	hmm_vma_walk->fault_end = end;
 	hmm_vma_walk->required_fault = required_fault;
+	hmm_vma_walk->fault_masked = false;
 	return HMM_FAULT_PENDING;
 }
 
-static unsigned int hmm_pte_need_fault(const struct hmm_vma_walk *hmm_vma_walk,
-				       unsigned long pfn_req_flags,
-				       unsigned long cpu_flags)
+static unsigned int __hmm_pte_need_fault(const struct hmm_vma_walk *hmm_vma_walk,
+					 unsigned long pfn_req_flags,
+					 unsigned long cpu_flags)
 {
 	struct hmm_range *range = hmm_vma_walk->range;
 
@@ -252,10 +332,35 @@ static unsigned int hmm_pte_need_fault(const struct hmm_vma_walk *hmm_vma_walk,
 	return 0;
 }
 
+/*
+ * A migrating walk faults only while it holds no collected folios: a fault
+ * can run another driver's migrate_to_ram(), or wait for its migration, and
+ * that driver may wait for our folios (e.g. in its own hmm_range_fault()).
+ * The page may change after any check, so once folios are collected nothing
+ * more is faulted, and those entries are left as reported (best effort).
+ * The walk thus never sleeps in a fault while holding folio locks. Nor does a
+ * stale migrating walk fault (see hmm_migrate_stale()): it only splits.
+ */
+static bool hmm_no_more_faults(const struct hmm_vma_walk *hmm_vma_walk)
+{
+	return hmm_vma_walk->collected ||
+	       (hmm_select_migrate(hmm_vma_walk->range) &&
+		hmm_migrate_stale(hmm_vma_walk->range));
+}
+
+static unsigned int hmm_pte_need_fault(const struct hmm_vma_walk *hmm_vma_walk,
+				       unsigned long pfn_req_flags,
+				       unsigned long cpu_flags)
+{
+	if (hmm_no_more_faults(hmm_vma_walk))
+		return 0;
+	return __hmm_pte_need_fault(hmm_vma_walk, pfn_req_flags, cpu_flags);
+}
+
 static unsigned int
-hmm_range_need_fault(const struct hmm_vma_walk *hmm_vma_walk,
-		     const unsigned long hmm_pfns[], unsigned long npages,
-		     unsigned long cpu_flags)
+__hmm_range_need_fault(const struct hmm_vma_walk *hmm_vma_walk,
+		       const unsigned long hmm_pfns[], unsigned long npages,
+		       unsigned long cpu_flags)
 {
 	struct hmm_range *range = hmm_vma_walk->range;
 	unsigned int required_fault = 0;
@@ -269,16 +374,30 @@ hmm_range_need_fault(const struct hmm_vma_walk *hmm_vma_walk,
 	if (!((range->default_flags | range->pfn_flags_mask) &
 	      HMM_PFN_REQ_FAULT))
 		return 0;
-
+	/* Without per-page requests every entry asks the same: check one */
+	if (!range->pfn_flags_mask)
+		npages = min(npages, 1UL);
 	for (i = 0; i < npages; ++i) {
-		required_fault |= hmm_pte_need_fault(hmm_vma_walk, hmm_pfns[i],
-						     cpu_flags);
+		required_fault |= __hmm_pte_need_fault(hmm_vma_walk, hmm_pfns[i],
+						       cpu_flags);
 		if (required_fault == HMM_NEED_ALL_BITS)
 			return required_fault;
 	}
 	return required_fault;
 }
 
+/* As hmm_pte_need_fault(): see hmm_no_more_faults() */
+static unsigned int
+hmm_range_need_fault(const struct hmm_vma_walk *hmm_vma_walk,
+		     const unsigned long hmm_pfns[], unsigned long npages,
+		     unsigned long cpu_flags)
+{
+	if (hmm_no_more_faults(hmm_vma_walk))
+		return 0;
+	return __hmm_range_need_fault(hmm_vma_walk, hmm_pfns, npages,
+				      cpu_flags);
+}
+
 static int hmm_vma_walk_hole(unsigned long addr, unsigned long end,
 			     __always_unused int depth, struct mm_walk *walk)
 {
@@ -291,13 +410,18 @@ static int hmm_vma_walk_hole(unsigned long addr, unsigned long end,
 	i = (addr - range->start) >> PAGE_SHIFT;
 	npages = (end - addr) >> PAGE_SHIFT;
 	hmm_pfns = &range->hmm_pfns[i];
-	required_fault =
-		hmm_range_need_fault(hmm_vma_walk, hmm_pfns, npages, 0);
 	if (!walk->vma) {
-		if (required_fault || hmm_select_migrate(range))
+		if (hmm_select_migrate(range) ||
+		    __hmm_range_need_fault(hmm_vma_walk, hmm_pfns, npages,
+					   0))
 			return -EFAULT;
 		return hmm_pfns_fill(addr, end, hmm_vma_walk, HMM_PFN_ERROR);
 	}
+	/* Collected as a hole, not faulted in first */
+	if (hmm_migrate_hole(hmm_vma_walk))
+		return hmm_pfns_fill(addr, end, hmm_vma_walk, 0);
+	required_fault =
+		hmm_range_need_fault(hmm_vma_walk, hmm_pfns, npages, 0);
 	if (required_fault)
 		return hmm_record_fault(addr, end, required_fault, walk);
 	return hmm_pfns_fill(addr, end, hmm_vma_walk, 0);
@@ -363,6 +487,134 @@ static inline unsigned long pte_to_hmm_pfn_flags(struct hmm_range *range,
 	return pte_write(pte) ? (HMM_PFN_VALID | HMM_PFN_WRITE) : HMM_PFN_VALID;
 }
 
+/*
+ * Flush the TLB for the ptes cleared since the last flush, from the first to
+ * the last of them. Called with the PTL held, before it is dropped: a
+ * concurrent zap of our migration entries can't see a pending flush (it isn't
+ * batched in the mm, see flush_tlb_batched_pending()), so it must not find
+ * them unflushed.
+ */
+static void hmm_vma_walk_flush(const struct mm_walk *walk)
+{
+	struct hmm_vma_walk *hmm_vma_walk = walk->private;
+
+	if (hmm_vma_walk->unmapped)
+		flush_tlb_range(walk->vma, hmm_vma_walk->flush_start,
+				hmm_vma_walk->flush_end);
+	hmm_vma_walk->unmapped = false;
+}
+
+/*
+ * The zero page is collected as a hole too, like an empty entry, but not
+ * when uffd protected: nothing carries its uffd state over.
+ */
+static bool hmm_migrate_zero_hole(const struct mm_walk *walk, pte_t pte)
+{
+	struct hmm_vma_walk *hmm_vma_walk = walk->private;
+
+	return is_zero_pfn(pte_pfn(pte)) && hmm_migrate_hole(hmm_vma_walk) &&
+	       (hmm_select_migrate(hmm_vma_walk->range) &
+		MIGRATE_VMA_SELECT_SYSTEM) &&
+	       !(userfaultfd_protected(walk->vma) && pte_uffd(pte));
+}
+
+/*
+ * When migrating, what a pte needs faulted: 0 if it isn't faulted (the
+ * caller's own device private pages are reported or collected, holes are
+ * collected without faulting, another migration isn't waited for), and
+ * -EFAULT for an entry that hmm_vma_handle_pte() fails on.
+ */
+static int hmm_migrate_pte_need_fault(struct mm_walk *walk, pte_t pte,
+				      unsigned long hmm_pfn)
+{
+	struct hmm_vma_walk *hmm_vma_walk = walk->private;
+	struct hmm_range *range = hmm_vma_walk->range;
+	unsigned long cpu_flags = 0;
+
+	if (pte_none(pte) || pte_is_uffd_wp_marker(pte)) {
+		if (pte_none(pte) && hmm_migrate_hole(hmm_vma_walk))
+			return 0;
+	} else if (!pte_present(pte)) {
+		const softleaf_t entry = softleaf_from_pte(pte);
+
+		/*
+		 * The caller's own entry is reported, not faulted, also with a
+		 * uffd bit, as hmm_vma_handle_pte() and migrate_vma_setup()
+		 * always did: uffd RWP tracks CPU access, and the device reaches
+		 * its own memory through its own page tables.
+		 */
+		if (softleaf_is_device_private(entry)) {
+			if (page_pgmap(softleaf_to_page(entry))->owner ==
+			    range->dev_private_owner)
+				return 0;
+		} else if (softleaf_is_migration(entry)) {
+			return 0;
+		} else if (!softleaf_is_swap(entry) &&
+			   !softleaf_is_device_exclusive(entry)) {
+			return -EFAULT;
+		}
+	} else {
+		if (hmm_migrate_zero_hole(walk, pte))
+			return 0;
+		cpu_flags = pte_to_hmm_pfn_flags(range, pte);
+	}
+	return hmm_pte_need_fault(hmm_vma_walk, hmm_pfn, cpu_flags);
+}
+
+/*
+ * When migrating, before anything is collected in a pte table: fault first
+ * what the table needs from @addr on, at most HMM_FAULT_AHEAD entries (all
+ * of it where PTRS_PER_PTE is 512), in one pass, then walk it again from
+ * @addr. Collecting stops faults (see hmm_pte_need_fault()), so faults past
+ * collected entries would otherwise be left to the caller's retry. Nothing
+ * past an entry the walk fails on is faulted. Called with the pte table
+ * locked; on HMM_FAULT_PENDING it is unlocked.
+ */
+static int hmm_migrate_fault_ahead(struct mm_walk *walk, unsigned long addr,
+				   unsigned long end, pte_t *ptep,
+				   unsigned long *hmm_pfn)
+{
+	struct hmm_vma_walk *hmm_vma_walk = walk->private;
+	unsigned int required_fault = 0;
+	unsigned long i, npages;
+	int need;
+
+	if (hmm_no_more_faults(hmm_vma_walk) ||
+	    !(hmm_vma_walk->range->default_flags & HMM_PFN_REQ_FAULT))
+		return 0;
+	npages = min((end - addr) >> PAGE_SHIFT, (unsigned long)HMM_FAULT_AHEAD);
+	bitmap_zero(hmm_vma_walk->fault_mask, HMM_FAULT_AHEAD);
+	for (i = 0; i < npages; i++) {
+		need = hmm_migrate_pte_need_fault(walk, ptep_get(ptep + i),
+						  hmm_pfn[i]);
+		if (need < 0)
+			break;
+		if (need) {
+			__set_bit(i, hmm_vma_walk->fault_mask);
+			required_fault |= need;
+		}
+	}
+	if (!required_fault)
+		return 0;
+	hmm_vma_walk_pte_unmap(hmm_vma_walk, ptep);
+	hmm_record_fault(addr, addr + (i << PAGE_SHIFT), required_fault, walk);
+	hmm_vma_walk->fault_masked = true;
+	return HMM_FAULT_PENDING;
+}
+
+/*
+ * The first entry a fault starts at: the walk resumes at
+ * hmm_vma_walk->last, but a fault ahead skips the unmarked entries.
+ */
+static unsigned long hmm_fault_first(const struct hmm_vma_walk *hmm_vma_walk)
+{
+	if (!hmm_vma_walk->fault_masked)
+		return hmm_vma_walk->last;
+	return hmm_vma_walk->last +
+	       (find_first_bit(hmm_vma_walk->fault_mask, HMM_FAULT_AHEAD) <<
+		PAGE_SHIFT);
+}
+
 static int hmm_vma_handle_pte(struct mm_walk *walk, unsigned long addr,
 			      unsigned long end, pmd_t *pmdp, pte_t *ptep,
 			      unsigned long *hmm_pfn)
@@ -381,6 +633,9 @@ static int hmm_vma_handle_pte(struct mm_walk *walk, unsigned long addr,
 	 * here.
 	 */
 	if (pte_none(pte) || pte_is_uffd_wp_marker(pte)) {
+		/* Collected as a hole, not faulted in first */
+		if (pte_none(pte) && hmm_migrate_hole(hmm_vma_walk))
+			goto out;
 		required_fault =
 			hmm_pte_need_fault(hmm_vma_walk, pfn_req_flags, 0);
 		if (required_fault)
@@ -414,27 +669,32 @@ static int hmm_vma_handle_pte(struct mm_walk *walk, unsigned long addr,
 			goto out;
 		}
 
+		/*
+		 * Whether a fault is asked for at all, also once folios are
+		 * collected: then nothing more is faulted (see
+		 * hmm_no_more_faults()), but an entry that can't be faulted in
+		 * at all is still an error.
+		 */
 		required_fault =
-			hmm_pte_need_fault(hmm_vma_walk, pfn_req_flags, 0);
+			__hmm_pte_need_fault(hmm_vma_walk, pfn_req_flags, 0);
 		if (!required_fault)
 			goto out;
 
-		if (softleaf_is_swap(entry))
-			goto fault;
-
-		if (softleaf_is_device_private(entry))
-			goto fault;
-
-		if (softleaf_is_device_exclusive(entry))
+		if (softleaf_is_swap(entry) ||
+		    softleaf_is_device_private(entry) ||
+		    softleaf_is_device_exclusive(entry)) {
+			if (hmm_no_more_faults(hmm_vma_walk))
+				goto out;
 			goto fault;
+		}
 
 		if (softleaf_is_migration(entry)) {
 			/*
-			 * Someone else's migration. When migrating, don't wait
-			 * for it: we may hold collected folios it waits for.
-			 * Leave the entry uncollected (best effort).
+			 * Someone else's migration. When collecting, don't wait
+			 * for it: we may hold collected folios it waits for, and
+			 * the pte lock. Leave the entry uncollected (best effort).
 			 */
-			if (hmm_select_migrate(range))
+			if (hmm_vma_walk->collect)
 				goto out;
 			HMM_ASSERT_UNLOCKED(hmm_vma_walk);
 			pte_unmap(ptep);
@@ -445,12 +705,18 @@ static int hmm_vma_handle_pte(struct mm_walk *walk, unsigned long addr,
 
 		/* Report error for everything else */
 
+		hmm_vma_walk_flush(walk);
 		hmm_vma_walk_pte_unmap(hmm_vma_walk, ptep);
 
 		return -EFAULT;
 	}
 
 	cpu_flags = pte_to_hmm_pfn_flags(range, pte);
+	/* The zero page is collected as a hole too: don't write fault it in */
+	if (hmm_migrate_zero_hole(walk, pte)) {
+		new_pfn_flags = pte_pfn(pte) | cpu_flags;
+		goto out;
+	}
 	required_fault =
 		hmm_pte_need_fault(hmm_vma_walk, pfn_req_flags, cpu_flags);
 	if (required_fault)
@@ -462,7 +728,8 @@ static int hmm_vma_handle_pte(struct mm_walk *walk, unsigned long addr,
 	 */
 	if (!vm_normal_page(walk->vma, addr, pte) &&
 	    !is_zero_pfn(pte_pfn(pte))) {
-		if (hmm_pte_need_fault(hmm_vma_walk, pfn_req_flags, 0)) {
+		if (__hmm_pte_need_fault(hmm_vma_walk, pfn_req_flags, 0)) {
+			hmm_vma_walk_flush(walk);
 			hmm_vma_walk_pte_unmap(hmm_vma_walk, ptep);
 
 			return -EFAULT;
@@ -477,8 +744,16 @@ static int hmm_vma_handle_pte(struct mm_walk *walk, unsigned long addr,
 	return 0;
 
 fault:
+	/* Nothing is collected when faulting: no flush is pending */
 	hmm_vma_walk_pte_unmap(hmm_vma_walk, ptep);
-	/* Fault any virtual address we were asked to fault */
+	/*
+	 * Fault any virtual address we were asked to fault. When migrating,
+	 * hmm_migrate_fault_ahead() faults what a pte table needs: only an
+	 * entry past HMM_FAULT_AHEAD ones, or one that changed since (after a
+	 * split dropped the PTL), gets here, a page at a time.
+	 */
+	if (hmm_vma_walk->collect)
+		end = addr + PAGE_SIZE;
 	return hmm_record_fault(addr, end, required_fault, walk);
 }
 
@@ -522,17 +797,34 @@ static int hmm_vma_handle_absent_pmd(struct mm_walk *walk, unsigned long start,
 		return 0;
 	}
 
-	required_fault = hmm_range_need_fault(hmm_vma_walk, hmm_pfns,
-					      npages, 0);
-	if (required_fault) {
-		if (softleaf_is_device_private(entry)) {
-			hmm_vma_walk_pmd_unlock(hmm_vma_walk);
-			return hmm_record_fault(addr, end, required_fault, walk);
-		}
-		else
-			return -EFAULT;
+	/*
+	 * As at the pte level: a device private pmd is not faulted once folios
+	 * are collected (see hmm_pte_need_fault()), but an entry that can't be
+	 * faulted in at all is still an error.
+	 */
+	required_fault = __hmm_range_need_fault(hmm_vma_walk, hmm_pfns,
+						npages, 0);
+	if (required_fault && !softleaf_is_device_private(entry))
+		return -EFAULT;
+	if (required_fault && !hmm_no_more_faults(hmm_vma_walk)) {
+		hmm_vma_walk_pmd_unlock(hmm_vma_walk);
+		return hmm_record_fault(addr, end, required_fault, walk);
 	}
 
+	/*
+	 * Not faulted: when migrating, leave the entries empty, as the pte
+	 * level does, rather than reporting an error. Not hmm_pfns_fill(),
+	 * which would mark migration holes.
+	 */
+	if (hmm_select_migrate(range)) {
+		unsigned long i;
+
+		hmm_vma_handle_migrate_prepare_rollback(hmm_vma_walk, start, end,
+							hmm_pfns);
+		for (i = 0; addr < end; addr += PAGE_SIZE, i++)
+			hmm_pfns[i] &= HMM_PFN_INOUT_FLAGS;
+		return 0;
+	}
 	return hmm_pfns_fill(start, end, hmm_vma_walk, HMM_PFN_ERROR);
 }
 #else
@@ -542,14 +834,71 @@ static int hmm_vma_handle_absent_pmd(struct mm_walk *walk, unsigned long start,
 {
 	struct hmm_vma_walk *hmm_vma_walk = walk->private;
 	unsigned long npages = (end - start) >> PAGE_SHIFT;
+	unsigned long i;
 
-	if (hmm_range_need_fault(hmm_vma_walk, hmm_pfns, npages, 0))
+	/* As above: still an error once folios are collected */
+	if (__hmm_range_need_fault(hmm_vma_walk, hmm_pfns, npages, 0))
 		return -EFAULT;
+	/* As above: when migrating, leave the entries empty */
+	if (hmm_select_migrate(hmm_vma_walk->range)) {
+		hmm_vma_handle_migrate_prepare_rollback(hmm_vma_walk, start, end,
+							hmm_pfns);
+		for (i = 0; i < npages; i++)
+			hmm_pfns[i] &= HMM_PFN_INOUT_FLAGS;
+		return 0;
+	}
 	return hmm_pfns_fill(start, end, hmm_vma_walk, HMM_PFN_ERROR);
 }
 #endif  /* CONFIG_ARCH_HAS_PMD_SOFTLEAVES */
 
 #ifdef CONFIG_DEVICE_MIGRATION
+/**
+ * __hmm_migrate_split_folio() - split a locked folio for migration
+ * @folio: the folio to split, locked and referenced by the caller
+ * @fault_page: fault page if any
+ *
+ * The fault folio is split at @fault_page, so the caller's lock and reference
+ * stay on the folio containing @fault_page. For any other folio our lock and
+ * reference are dropped, whether or not the split succeeds.
+ *
+ * Return: 0 on success, or the split_huge_page() / split_folio() error.
+ */
+static int __hmm_migrate_split_folio(struct folio *folio,
+				     struct page *fault_page)
+{
+	int ret;
+
+	if (fault_page && folio == page_folio(fault_page))
+		return split_huge_page(fault_page);
+
+	/* Found large under the page table lock and locked since: still large */
+	ret = folio_test_large(folio) ? split_folio(folio) : 0;
+	folio_unlock(folio);
+	folio_put(folio);
+	return ret;
+}
+
+/**
+ * hmm_migrate_split_folio() - drop the pte lock and split a THP folio
+ * @folio: the folio to split, locked and referenced by the caller
+ * @fault_page: struct page associated with the fault if any
+ * @hmm_vma_walk: walk in progress
+ * @ptep: pte_t * for unmap and unlock ptl
+ *
+ * Always drops the pte lock associated with @ptep.
+ *
+ * Return: 0 on success, or the split_huge_page() / split_folio() error.
+ */
+static int hmm_migrate_split_folio(struct folio *folio,
+				   struct page *fault_page,
+				   struct hmm_vma_walk *hmm_vma_walk,
+				   pte_t *ptep)
+{
+	hmm_vma_walk_pte_unmap(hmm_vma_walk, ptep);
+
+	return __hmm_migrate_split_folio(folio, fault_page);
+}
+
 /*
  * Due to dropping ptl locks for splitting for instance, would we
  * overwrite already collected pfns? This could happen when pmd
@@ -584,6 +933,15 @@ static void hmm_vma_handle_migrate_prepare_rollback(const struct hmm_vma_walk *h
 	if (!minfo)
 		return;
 
+	/*
+	 * Only entries the walk visits again can hold a collected pfn: those of
+	 * a pmd range hmm_vma_walk_pmd() walks again (after goto again), by
+	 * hmm_pfns_fill() or the migration entry branch. The walk itself is
+	 * restarted only with nothing collected.
+	 */
+	if (!hmm_vma_walk->collected || !hmm_vma_walk->revisit)
+		return;
+
 	fault_folio = migrate->fault_page ?
 		page_folio(migrate->fault_page) : NULL;
 
@@ -598,6 +956,23 @@ static void hmm_vma_handle_migrate_prepare_rollback(const struct hmm_vma_walk *h
 	}
 }
 
+/*
+ * A protnone entry is not reported valid, but migrate_vma_setup() (no
+ * notifier) migrates it as is, as it always did. For hmm_range_fault()
+ * callers only a NUMA hinting entry is collected: not in an inaccessible
+ * (PROT_NONE) vma, and not the access tracking marker of userfaultfd RWP
+ * (@uffd: the entry's uffd bit), as in gup_can_follow_protnone().
+ */
+static bool hmm_migrate_protnone(const struct mm_walk *walk, bool uffd)
+{
+	struct hmm_vma_walk *hmm_vma_walk = walk->private;
+
+	if (!hmm_vma_walk->range->notifier)
+		return true;
+	return vma_is_accessible(walk->vma) &&
+	       !(userfaultfd_rwp(walk->vma) && uffd);
+}
+
 static int hmm_vma_handle_migrate_prepare_pmd(const struct mm_walk *walk,
 					      pmd_t *pmdp,
 					      unsigned long start,
@@ -608,6 +983,10 @@ static int hmm_vma_handle_migrate_prepare_pmd(const struct mm_walk *walk,
 	return 0;
 }
 
+/*
+ * Install migration entries if migration requested, either from fault
+ * or migrate paths.
+ */
 static int hmm_vma_handle_migrate_prepare(const struct mm_walk *walk,
 					  pmd_t *pmdp,
 					  pte_t *ptep,
@@ -615,8 +994,295 @@ static int hmm_vma_handle_migrate_prepare(const struct mm_walk *walk,
 					  unsigned long *hmm_pfn,
 					  bool *unmapped)
 {
-	/* Collection is implemented by later patches */
+	struct hmm_vma_walk *hmm_vma_walk = walk->private;
+	struct hmm_range *range = hmm_vma_walk->range;
+	struct migrate_vma *migrate = range->migrate;
+	struct mm_struct *mm = walk->vma->vm_mm;
+	struct folio *fault_folio = NULL;
+	enum migrate_vma_info minfo;
+	struct dev_pagemap *pgmap;
+	bool anon_exclusive;
+	struct folio *folio;
+	unsigned long pfn;
+	struct page *page;
+	softleaf_t entry;
+	pte_t pte, swp_pte;
+	bool writable = false;
+
+	/* Do we want to migrate at all? */
+	minfo = hmm_select_migrate(range);
+	if (!minfo)
+		return 0;
+	if (!hmm_vma_walk->collect)
+		return 0;
+
+	HMM_ASSERT_PTE_LOCKED(hmm_vma_walk, true);
+
+	fault_folio = migrate->fault_page ?
+		page_folio(migrate->fault_page) : NULL;
+
+	pte = ptep_get(ptep);
+
+	if (pte_none(pte)) {
+		if (hmm_migrate_hole(hmm_vma_walk)) {
+			*hmm_pfn &= HMM_PFN_INOUT_FLAGS;
+			*hmm_pfn |= HMM_PFN_MIGRATE;
+			goto out;
+		}
+	}
+
+	/* Protnone entries, see hmm_migrate_protnone() */
+	if (!(hmm_pfn[0] & HMM_PFN_VALID) &&
+	    !(pte_present(pte) && pte_protnone(pte) &&
+	      hmm_migrate_protnone(walk, pte_uffd(pte))))
+		goto out;
+
+	if (!pte_present(pte)) {
+		/*
+		 * Only care about unaddressable device page special
+		 * page table entry. Other special swap entries are not
+		 * migratable, and we ignore regular swapped page.
+		 */
+		entry = softleaf_from_pte(pte);
+		if (!softleaf_is_device_private(entry))
+			goto out;
+
+		if (!(minfo & MIGRATE_VMA_SELECT_DEVICE_PRIVATE))
+			goto out;
+
+		page = softleaf_to_page(entry);
+		folio = page_folio(page);
+		if (folio->pgmap->owner != migrate->pgmap_owner)
+			goto out;
+
+		pfn = page_to_pfn(page);
+		if (softleaf_is_device_private_write(entry))
+			writable = true;
+	} else {
+		pfn = pte_pfn(pte);
+		/* Like pte_none(), see hmm_migrate_zero_hole() */
+		if (is_zero_pfn(pfn)) {
+			if (hmm_migrate_zero_hole(walk, pte)) {
+				*hmm_pfn &= HMM_PFN_INOUT_FLAGS;
+				*hmm_pfn |= HMM_PFN_MIGRATE;
+			}
+			goto out;
+		}
+		page = vm_normal_page(walk->vma, addr, pte);
+		if (page && !is_zone_device_page(page) &&
+		    !(minfo & MIGRATE_VMA_SELECT_SYSTEM)) {
+			goto out;
+		} else if (page && is_device_coherent_page(page)) {
+			pgmap = page_pgmap(page);
+
+			if (!(minfo &
+			      MIGRATE_VMA_SELECT_DEVICE_COHERENT) ||
+			    pgmap->owner != migrate->pgmap_owner)
+				goto out;
+		}
+
+		folio = page ? page_folio(page) : NULL;
+		/*
+		 * Only anonymous memory can be migrated to device memory.
+		 * Check before splitting.
+		 */
+		if (!folio || !folio_test_anon(folio))
+			goto out;
+
+		writable = pte_write(pte);
+	}
+
+	/*
+	 * A write that faults collects writable pages only. The walk faults a
+	 * pte table's pages before collecting in it (see
+	 * hmm_migrate_fault_ahead()), so a read-only one here is past entries
+	 * collected earlier, past HMM_FAULT_AHEAD ones, or changed since, e.g. a
+	 * page shared copy-on-write again. Collecting it would move it read-only
+	 * to device memory, for its other mappers too, and as the caller's own
+	 * device page it isn't faulted again (see hmm_vma_handle_pte()). Leave it
+	 * as reported, for a later call to fault in.
+	 */
+	if (hmm_migrate_write_fault(range) && !writable)
+		goto out;
+
+	/*
+	 * split_folio() handles a device private folio but not a device
+	 * coherent one, which isn't on the LRU (see lru_add_split_folio()):
+	 * a large device coherent folio mapped by ptes is not migrated, as at
+	 * the pmd level.
+	 */
+	if (folio_test_large(folio) && folio_is_device_coherent(folio))
+		goto out;
+
+	if (folio_test_large(folio)) {
+		int ret;
+
+		/*
+		 * Take the lock and then the reference while still holding the
+		 * PTE lock, which pins the mapped folio, so it cannot be freed
+		 * once that lock is dropped. As at collection, only trylock:
+		 * other collected folios may be held locked, so sleeping here
+		 * could deadlock. A busy folio is just not migrated, without
+		 * touching its refcount, nor tried again for its other ptes,
+		 * and the walk goes on. The fault folio is already referenced
+		 * and locked by do_swap_page().
+		 */
+		if (folio == hmm_vma_walk->skip_folio)
+			goto out;
+		if (folio != fault_folio) {
+			if (!folio_trylock(folio)) {
+				hmm_vma_walk->skip_folio = folio;
+				goto out;
+			}
+			folio_get(folio);
+		}
+		/* The split drops the PTL */
+		hmm_vma_walk_flush(walk);
+		ret = hmm_migrate_split_folio(folio, migrate->fault_page,
+					      hmm_vma_walk, ptep);
+		if (ret) {
+			hmm_vma_walk->skip_folio = folio;
+			goto out_skip;
+		}
+		return HMM_MIGRATE_REWALK;
+	}
+
+	/* Only split once the walk is bound to end with -EBUSY */
+	if (hmm_migrate_stale(range))
+		goto out;
+
+	/*
+	 * By getting a reference on the folio we pin it and that blocks
+	 * any kind of migration. Side effect is that it "freezes" the
+	 * pte.
+	 *
+	 * We drop this reference after isolating the folio from the lru
+	 * for non device folio (device folio are not on the lru and thus
+	 * can't be dropped from it).
+	 */
+	folio_get(folio);
+
+	/*
+	 * We rely on folio_trylock() to avoid deadlock between
+	 * concurrent migrations where each is waiting on the others
+	 * folio lock. If we can't immediately lock the folio we fail this
+	 * migration as it is only best effort anyway.
+	 *
+	 * If we can lock the folio it's safe to set up a migration entry
+	 * now. In the common case where the folio is mapped once in a
+	 * single process setting up the migration entry now is an
+	 * optimisation to avoid walking the rmap later with
+	 * try_to_migrate().
+	 */
+
+	if (fault_folio == folio || folio_trylock(folio)) {
+		/*
+		 * rmap_walk_ksm() may not find this pte to restore the
+		 * migration entry later.
+		 */
+		if (folio_test_ksm(folio)) {
+			if (fault_folio != folio)
+				folio_unlock(folio);
+			folio_put(folio);
+			goto out;
+		}
+
+		anon_exclusive = folio_test_anon(folio) &&
+			PageAnonExclusive(page);
+
+		if (pte_present(pte))
+			flush_cache_page(walk->vma, addr, pfn);
+
+		/*
+		 * The TLB flush is batched: hmm_vma_walk_flush() runs before the
+		 * PTL is dropped. Sharing an anon exclusive page only needs the
+		 * PTE cleared, see folio_try_share_anon_rmap_pte(), as in
+		 * try_to_migrate_one() with deferred flushing.
+		 */
+		pte = ptep_get_and_clear(mm, addr, ptep);
+		if (anon_exclusive &&
+		    folio_try_share_anon_rmap_pte(folio, page)) {
+			set_pte_at(mm, addr, ptep, pte);
+			if (fault_folio != folio)
+				folio_unlock(folio);
+			folio_put(folio);
+			goto out;
+		}
+
+		if (pte_present(pte) && pte_dirty(pte))
+			folio_mark_dirty(folio);
+
+		/* Setup special migration page table entry */
+		if (writable)
+			entry = make_writable_migration_entry(pfn);
+		else if (anon_exclusive)
+			entry = make_readable_exclusive_migration_entry(pfn);
+		else
+			entry = make_readable_migration_entry(pfn);
+
+		if (pte_present(pte)) {
+			if (pte_young(pte))
+				entry = make_migration_entry_young(entry);
+			if (pte_dirty(pte))
+				entry = make_migration_entry_dirty(entry);
+		}
+
+		swp_pte = swp_entry_to_pte(entry);
+		if (pte_present(pte)) {
+			if (pte_soft_dirty(pte))
+				swp_pte = pte_swp_mksoft_dirty(swp_pte);
+			if (pte_uffd(pte))
+				swp_pte = pte_swp_mkuffd(swp_pte);
+		} else {
+			if (pte_swp_soft_dirty(pte))
+				swp_pte = pte_swp_mksoft_dirty(swp_pte);
+			if (pte_swp_uffd(pte))
+				swp_pte = pte_swp_mkuffd(swp_pte);
+		}
+
+		set_pte_at(mm, addr, ptep, swp_pte);
+		folio_remove_rmap_pte(folio, page, walk->vma);
+		folio_put(folio);
+		*hmm_pfn |= HMM_PFN_VALID | HMM_PFN_MIGRATE;
+		hmm_vma_walk->collected = true;
+		if (writable)
+			*hmm_pfn |= HMM_PFN_WRITE;
+		if (pte_present(pte)) {
+			if (!*unmapped)
+				hmm_vma_walk->flush_start = addr;
+			hmm_vma_walk->flush_end = addr + PAGE_SIZE;
+			*unmapped = true;
+		}
+	} else {
+		folio_put(folio);
+	}
+out:
 	return 0;
+out_skip:
+	/* Split failed: the caller goes on after this entry (best effort) */
+	return HMM_MIGRATE_SKIP;
+}
+
+/* On error nothing stays collected: restore, unlock and put what was */
+static void hmm_migrate_release(struct hmm_vma_walk *hmm_vma_walk)
+{
+	struct hmm_range *range = hmm_vma_walk->range;
+	struct page *fault_page = range->migrate->fault_page;
+	unsigned long npages = (range->end - range->start) >> PAGE_SHIFT;
+	unsigned long *hmm_pfn = range->hmm_pfns;
+
+	for (; npages--; hmm_pfn++) {
+		if (hmm_pfn_collected(*hmm_pfn)) {
+			struct folio *folio;
+
+			folio = page_folio(hmm_pfn_to_page(*hmm_pfn));
+			remove_migration_ptes(folio, folio, 0);
+			if (!fault_page || folio != page_folio(fault_page))
+				folio_unlock(folio);
+			folio_put(folio);
+		}
+		*hmm_pfn = hmm_pfn_rollback_collected(*hmm_pfn);
+	}
 }
 
 #else
@@ -627,6 +1293,10 @@ static void hmm_vma_handle_migrate_prepare_rollback(const struct hmm_vma_walk *h
 {
 }
 
+static void hmm_migrate_release(struct hmm_vma_walk *hmm_vma_walk)
+{
+}
+
 static int hmm_vma_handle_migrate_prepare_pmd(const struct mm_walk *walk,
 					      pmd_t *pmdp,
 					      unsigned long start,
@@ -689,11 +1359,15 @@ static int hmm_vma_capture_migrate_range(unsigned long start,
 	}
 
 	/*
-	 * Nothing is collected in a shared vma (no anonymous folio, no hole):
-	 * no invalidation is needed. Its page tables are still walked as for
-	 * a migration.
+	 * Only anonymous folios and holes are collected: none are in a shared
+	 * vma, nor in a file vma without an anon_vma, which a COW copy sets up
+	 * first (under the mmap lock it is never cleared again). Such a vma
+	 * needs no invalidation and is walked as without migration. Checked at
+	 * each walk: a fault of this walk may have set up the anon_vma.
 	 */
-	if (vma->vm_flags & VM_SHARED)
+	hmm_vma_walk->collect = !(vma->vm_flags & VM_SHARED) &&
+				(vma_is_anonymous(vma) || READ_ONCE(vma->anon_vma));
+	if (!hmm_vma_walk->collect)
 		return 0;
 
 	/*
@@ -749,10 +1423,10 @@ static void hmm_vma_post_range_fault(struct hmm_vma_walk *hmm_vma_walk)
 	hmm_vma_migrate_disarm(hmm_vma_walk);
 }
 
-static int hmm_vma_walk_pmd(pmd_t *pmdp,
-			    unsigned long start,
-			    unsigned long end,
-			    struct mm_walk *walk)
+static int __hmm_vma_walk_pmd(pmd_t *pmdp,
+			      unsigned long start,
+			      unsigned long end,
+			      struct mm_walk *walk)
 {
 	struct hmm_vma_walk *hmm_vma_walk = walk->private;
 	struct hmm_range *range = hmm_vma_walk->range;
@@ -761,14 +1435,17 @@ static int hmm_vma_walk_pmd(pmd_t *pmdp,
 	unsigned long *hmm_pfns, *hmm_pfns_start;
 	enum migrate_vma_info minfo;
 	unsigned long addr = start;
-	bool unmapped = false;
+	bool revisit = false;
 	unsigned long i;
 	pte_t *ptep;
 	pmd_t pmd;
 	int r = 0;
 
-	minfo = hmm_select_migrate(range);
+	/* A vma where nothing is collectable is walked as without migration */
+	minfo = hmm_vma_walk->collect ? hmm_select_migrate(range) :
+					MIGRATE_VMA_SELECT_NONE;
 	hmm_pfns_start = &range->hmm_pfns[(start - range->start) >> PAGE_SHIFT];
+	hmm_vma_walk->unmapped = false;
 	/*
 	 * After goto again the pmd is read again. A pte table is walked on
 	 * from addr. Anything else is handled for the whole range from start:
@@ -779,6 +1456,8 @@ static int hmm_vma_walk_pmd(pmd_t *pmdp,
 	 * hmm_vma_handle_migrate_prepare_rollback()).
 	 */
 again:
+	hmm_vma_walk->revisit = revisit;
+	revisit = true;
 	hmm_pfns = &range->hmm_pfns[(addr - range->start) >> PAGE_SHIFT];
 	hmm_vma_walk->ptelocked = false;
 	hmm_vma_walk->pmdlocked = false;
@@ -889,42 +1568,81 @@ static int hmm_vma_walk_pmd(pmd_t *pmdp,
 	 * recover.
 	 */
 	if (pmd_bad(pmd)) {
-		if (hmm_range_need_fault(hmm_vma_walk, hmm_pfns_start, npages, 0))
+		if (__hmm_range_need_fault(hmm_vma_walk, hmm_pfns_start,
+					   npages, 0))
 			return -EFAULT;
 		return hmm_pfns_fill(start, end, hmm_vma_walk, HMM_PFN_ERROR);
 	}
 
 	if (minfo) {
 		ptep = pte_offset_map_lock(mm, pmdp, addr, &hmm_vma_walk->ptl);
-		if (ptep)
+		if (ptep) {
 			hmm_vma_walk->ptelocked = true;
+			r = hmm_migrate_fault_ahead(walk, addr, end, ptep,
+						    hmm_pfns);
+			if (r)
+				return r;
+		}
 	} else {
 		ptep = pte_offset_map(pmdp, addr);
 	}
+	/* The pte table is gone: re-read the pmd and continue at addr */
 	if (!ptep)
 		goto again;
 
 	for (; addr < end; addr += PAGE_SIZE, ptep++, hmm_pfns++) {
-
+retry:
 		r = hmm_vma_handle_pte(walk, addr, end, pmdp, ptep, hmm_pfns);
 		if (r) {
-			/* hmm_vma_handle_pte() did pte_unmap() / pte_unmap_unlock */
+			/* hmm_vma_handle_pte() dropped the lock, flushing first */
 			return r;
 		}
 
-		/*
-		 * Collection is added by later patches: a no-op until then,
-		 * which leaves unmapped false. The TLB flush that unmapping
-		 * needs, before each drop of the pte lock, comes with it.
-		 */
-		hmm_vma_handle_migrate_prepare(walk, pmdp, ptep, addr, hmm_pfns, &unmapped);
+		r = hmm_vma_handle_migrate_prepare(walk, pmdp, ptep, addr, hmm_pfns,
+						   &hmm_vma_walk->unmapped);
+		if (r == HMM_MIGRATE_REWALK || r == HMM_MIGRATE_SKIP) {
+			HMM_ASSERT_UNLOCKED(hmm_vma_walk);
+			/*
+			 * The pte lock was dropped for a split. If the pte table
+			 * is still there (pte_offset_map_lock() rechecks the
+			 * pmd), take it again: after a split, look at addr again,
+			 * where the folio is small now; after a failed split, go
+			 * on after it (best effort; the folio's other ptes aren't
+			 * tried again). Entries collected before addr are not
+			 * revisited: if their migration ptes go away meanwhile,
+			 * finalize releases them. Otherwise the pmd changed:
+			 * handle it again (goto again), rolling back what was
+			 * collected before addr. With a notifier, a split makes
+			 * the walk stale (see hmm_migrate_stale()).
+			 */
+			ptep = pte_offset_map_lock(mm, pmdp, addr,
+						   &hmm_vma_walk->ptl);
+			if (!ptep)
+				goto again;
+			hmm_vma_walk->ptelocked = true;
+			if (r == HMM_MIGRATE_REWALK)
+				goto retry;
+		}
 	}
 
+	hmm_vma_walk_flush(walk);
+
 	hmm_vma_walk_pte_unmap(hmm_vma_walk, ptep - 1);
 
 	return 0;
 }
 
+static int hmm_vma_walk_pmd(pmd_t *pmdp, unsigned long start,
+			    unsigned long end, struct mm_walk *walk)
+{
+	struct hmm_vma_walk *hmm_vma_walk = walk->private;
+	int r = __hmm_vma_walk_pmd(pmdp, start, end, walk);
+
+	/* A revisit is scoped to this pmd, not the holes walked after it */
+	hmm_vma_walk->revisit = false;
+	return r;
+}
+
 #if defined(CONFIG_HAVE_ARCH_TRANSPARENT_HUGEPAGE_PUD)
 static inline unsigned long pud_to_hmm_pfn_flags(struct hmm_range *range,
 						 pud_t pud)
@@ -1124,6 +1842,10 @@ static int hmm_do_fault(struct mm_struct *mm,
 	for (; addr < end; addr += PAGE_SIZE) {
 		vm_fault_t ret;
 
+		if (hmm_vma_walk->fault_masked &&
+		    !test_bit((addr - hmm_vma_walk->last) >> PAGE_SHIFT,
+			      hmm_vma_walk->fault_mask))
+			continue;
 		ret = handle_mm_fault(vma, addr, fault_flags, NULL);
 
 		if (ret & (VM_FAULT_COMPLETED | VM_FAULT_RETRY)) {
@@ -1230,11 +1952,12 @@ static int hmm_range_fault_locked(struct hmm_range *range, bool *locked)
 			 */
 			if (hmm_select_migrate(range)) {
 				if (prev_fault != ULONG_MAX &&
-				    hmm_vma_walk.last <= prev_fault) {
+				    hmm_fault_first(&hmm_vma_walk) <=
+				    prev_fault) {
 					ret = -EBUSY;
 					break;
 				}
-				prev_fault = hmm_vma_walk.last;
+				prev_fault = hmm_fault_first(&hmm_vma_walk);
 			}
 			hmm_vma_migrate_disarm(&hmm_vma_walk);
 			ret = hmm_do_fault(mm, &hmm_vma_walk);
@@ -1262,7 +1985,24 @@ static int hmm_range_fault_locked(struct hmm_range *range, bool *locked)
 		 */
 	} while (ret == -EBUSY);
 
+	/*
+	 * When migrating with a notifier, a split while collecting invalidates
+	 * the range, and the walk goes on only to do any other splits in the
+	 * same pass (see hmm_migrate_stale()). Report that once here rather
+	 * than a stale success: what was collected is released, and the
+	 * caller's retry finds nothing left to split.
+	 */
+	if (!ret && hmm_select_migrate(range) && hmm_migrate_stale(range))
+		ret = -EBUSY;
+
+	/*
+	 * The invalidation is closed first: restoring the migration entries
+	 * doesn't need it, as after migrate_vma_pages(). Only a walk that
+	 * collected folios has anything to release.
+	 */
 	hmm_vma_post_range_fault(&hmm_vma_walk);
+	if (ret && hmm_select_migrate(range) && hmm_vma_walk.collected)
+		hmm_migrate_release(&hmm_vma_walk);
 	return ret;
 }
 
diff --git a/mm/migrate_device.c b/mm/migrate_device.c
index 1afd146b71ce..be176412a2ac 100644
--- a/mm/migrate_device.c
+++ b/mm/migrate_device.c
@@ -1089,7 +1089,9 @@ static void migrate_vma_insert_page(struct migrate_vma *migrate,
 	if (pte_present(orig_pte)) {
 		unsigned long pfn = pte_pfn(orig_pte);
 
-		if (!is_zero_pfn(pfn))
+		/* A zero page may have become uffd protected meanwhile */
+		if (!is_zero_pfn(pfn) ||
+		    (userfaultfd_protected(vma) && pte_uffd(orig_pte)))
 			goto unlock_abort;
 		flush = true;
 	} else if (!pte_none(orig_pte))
-- 
2.55.0


