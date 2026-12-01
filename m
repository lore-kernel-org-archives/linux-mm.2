Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B1D17606A332
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 04:56:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HJ39fVZN
Received: by kanga.kvack.org (Postfix)
	id 267176B05B9; Mon, 30 Nov 2026 23:56:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1F09A6B05BA; Mon, 30 Nov 2026 23:56:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 06A906B05BB; Mon, 30 Nov 2026 23:56:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0013.hostedemail.com [216.40.44.13])
	by kanga.kvack.org (Postfix) with ESMTP id C54D26B05B9
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 23:56:15 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 3E9ADA84BE
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:56:15 +0000 (UTC)
X-FDA: 85494202710.21.2F36B11
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by imf08.hostedemail.com (Postfix) with ESMTP id E4615160010
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:56:12 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=HJ39fVZN;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf08.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796100973;
	b=tMAT7tRfIkghYyYauhAbj96869KWiWYNY7Hqz14n+hr4McABWJicqA3aNZ3HXHVxZAhPzz
	KzXXJr/JWKpvfzz5l5oNE9QuuoevvdSy2IrXXG9icSQy/KnnvKjxFmkFwj0e+cx0S2PqSQ
	FTTG2OWNVl4ziPdlD3ZyxnKe8Apycc4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796100973;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=laVt10sHTs21yBsMBCBmjRgixgW90dfnDOcOM0SYK5o=;
	b=Jt871bIiNRkpvs2HlbgxHyYXmJiegjhZOkPiy7r+U9PQnNAB+llkBwQWWU8RqlP1QbGL6m
	5hEdT1z7W12AwiU2+E2HVQWFBMZAlcZZHxZLpMZJWlfa5xsYAJOu+5awckg6SdECy4THM+
	kWOiY/VG7JHtNRObEIRDdZ/1ve+6tdY=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=HJ39fVZN;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf08.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796100972;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=laVt10sHTs21yBsMBCBmjRgixgW90dfnDOcOM0SYK5o=;
	b=HJ39fVZNGgR9cJ1Wo8ncCUApJuqmKElMlp7C56BE11SzpSzagDF26qLQuh0q3MTFzbRZhs
	klSy45lw0pB/Gyq1E/7NRvWYf98jU1Gr4tAlstTcGxfYog9zwEU3uy9AkBjbkZapOl9sbx
	eV94ufMX2wVayoL/enL5EN2OjnXTWIg=
X-MC-Rep: binary re single
Received: from mail-lj1-f199.google.com (mail-lj1-f199.google.com
 [209.85.208.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-183-_BYiJ8LfMtaMF8HU2Oozhg-1; Tue, 1 Dec 2026 04:56:10 +0000
X-MC-Unique: _BYiJ8LfMtaMF8HU2Oozhg-1
X-Mimecast-MFC-AGG-ID: _BYiJ8LfMtaMF8HU2Oozhg_1796100969
Received: by mail-lj1-f199.google.com with SMTP id 38308e7fff4ca-3ace21839cfso38401591fa.0
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 20:56:10 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100969; x=1796705769;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=laVt10sHTs21yBsMBCBmjRgixgW90dfnDOcOM0SYK5o=;
        b=iH1qdOYhqBxHvzjkEVx7d4RAIqe/zI88/fuXHws1J0f3pDk+Fvj+lhfBrG7OkG2EB5
         gv/OXvEtobbTaNCXn7GTg7TdxVYD3YeQiMo/4Pe8MA3C2aWbunARu9eoQoBo67GVNRMG
         agiowEvtMWIrBRd2Ol2g7oo66FHRPQprIQsSf0k73gewAhPoO1218cLBmVEvNBEmINeM
         6FOmf31d6/qE38GRLBDY/S68UyalkxLmxjLzzWYRoupUiuaWMKvjHIKSG+L4bZ8yCuau
         qXW6I6J+DbzUlx9AUhYBJ/TTVCVpoa4UKkcCFQatvTOT7fDh7bPbBXbIW5LGNaw3Oqe6
         u8PQ==
X-Gm-Message-State: APuU4Z+DuSfN/laEYX/pHWAtIQ/3bU8dFFLF09ewHeC7SGYHZ6C6r9Up
	F/1G9B1gtTMmtNqxWccMf3A1boxc063Ka5dXFHInfULKvp6+Z7LBhsDYTMxV6j7cjNf4BZlxXAI
	iqFKbk2Dlofk4RSWuVJxxPcJcbhBJKpy5xkLcH8+dXkiAClrqv86K76Syx78YdYDdklYZkaEyTs
	3eFscEz0KfhqNkv+7eEFm4txzUI6KfUpxDc2jf5w==
X-Gm-Gg: AZFdTZca5CMglJv2BoM0FK+KfIF88p6aD9khCdhTDMMQ/eL+CeAqe+Q2B24Mhsw00Cd
	YnXmDrAFyBaQdNY6HQeYf9urCtBJalOHstcza4kxBz+GDDhTFCmv53AUrCJephFpnGw82uGGDLy
	zb6eotILNqb0JYk1gUJSvSh5Yk348+Uvs9lzoT2R5RxMTTmGTyM461gNRvOX8e96N5nLzh9mTO7
	OuTRcaANk7yo4Mv4N3Ln1TnuOcjY4N88CxvP85JYHChwPIxcONHbIi/7Nn/LrXRsYwSd6/GMBpH
	iDC/o34czpW0jYtE6h/20XK2FaSoLkB43cOTCmCI4+/TuDxvgG8QxkO9afOTrJ84YuxveH516cm
	8UNBy5xJeWosNAujlgoO036fehRZ4xhKc24NaiFegp5fnhipW12jL15NePiH2M4OtK/tBJw==
X-Received: by 2002:a05:6512:1585:b0:5c0:4e3:a416 with SMTP id 2adb3069b0e04-5c1bc68009emr9798895e87.1.1796100968819;
        Mon, 30 Nov 2026 20:56:08 -0800 (PST)
X-Received: by 2002:a05:6512:1585:b0:5c0:4e3:a416 with SMTP id 2adb3069b0e04-5c1bc68009emr9798864e87.1.1796100968253;
        Mon, 30 Nov 2026 20:56:08 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd0563casm8668638e87.67.2026.11.30.20.56.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:56:06 -0800 (PST)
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
Subject: [PATCH v18 06/14] mm/hmm: migrate collection in HMM pagewalk - pte level
Date: Tue,  1 Dec 2026 06:55:23 +0200
Message-ID: <20261201045531.3622535-7-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201045531.3622535-1-mpenttil@redhat.com>
References: <20261201045531.3622535-1-mpenttil@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: BIKJHPdGpAp-Xg6Ohg8DfAm1AXvcbnmwUIqwN8KNbhg_1796100969
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: E4615160010
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: oxkchif3tc449dkus6s4dreq3c67bkfe
X-HE-Tag: 1796100972-788583
X-HE-Meta: U2FsdGVkX19lpwp0tWieXvkTSZMhst1QWMjOckqGSpQZmG3HOxY9CGXYOZHTtPuk7Gm/aBGtfA9zKqxhiGOZ5DcKAySQ9XIWSAsa0MgueOVu+EYeVAiQnCN39bgoRfmAo/25wwImS49+wj4RXFrRCEuUqirFQEoaXyYoQg1uMVOr53FF0FBqOUElGCNNopWZx5U7Xxq2e5YG/ZUfb7J6Dx2WYONAzOawUB80HF/I9H47fPpaMAkr0fHtRWas3OisRHsoTK1L3e7pRUoF+1inXG1VVxP8tsGWeFeDoqJRzp6PV1X3j/3miDlmhHcPWf0+VzK6L8h6N0t5iT7iq3FuhJDpku4y+gGTT+6lt5xGmTzUz1trHMfrR7GvumiYAc/sSK8TSp/6NsXR0H/NmB0Uk0thACixtFwTC9hF8n5SqEbbOqBfrTHBYzGKAxi0ZtNI4QBOvS9ZPuJqlLfzQ6CKgk+so9OXmFvZpDgxwwuJcDwf+wj+LcLphbVpOCVD8dzIcMHHfCJ7+ewfJC9oJZPz0TtCF/YECeP6DVukwPlh2q32S3+A46wuZr2McUxcwi5rGOUSxHIvMHi1PhEv7vYl4+Ucy31Bp0JBObHrKx2heEXTFTn320TG0PSwBQdBOPvDOMZllbDDOrIFst8DiiNlgB5TIpuTuuofZY4KZpLbr9ZE6zkyo/VBe9FyNXQ+pt75hAR56oCh1aIIGzlrVMsLzqkX+q7JONVzpcz0UluCgqHW9vYsXIUWMp2RryatySBVvrHiNeOoiBDCOx07+yqeEqNRjy8HGbZJWkjgjsGrae7S2vUCqqKWCFek9jqVzN6hCO+42ksTU83hv04WpcNLQPSEyZjZevdyv8KUSp4A9S3Zgzy47tzhkDdXD3j+CTlaEDATU1fFwbgBxXqcVNQzE+7S7MeZYSOMbzpIBPkvYvYnu1bykcP8BuFWxFn37HmBJFnD3WC/zLto1OWHhcy
 kZtpo/NS
 S3sgd1Gr4EIfJyhHjnhAgek3c262H3fnmj+3W6P+7WShkupz/cywQ/ThmEhCTFu73cFw4iwcBwDWGM3H3CvXm50raA+ZrZwJWN0g7HFWWjhEejC3TLyVrPegkGPVRnstRQ4dr3Cy2TT8Ue0brY60lw1KusPiIU/zZe5EY7XlNYgcpGwdBs7yOgZdaERxDmQ7dkLuesY6H8tMTTCPXoPHaYN+HcMuH9JpTVpKtZ6dW0/R/G8JkbDUtemysDSZ1WGWijHOwGxi/QX+W4e525BDqsUxOtY9ntDs0gCdUT+9BcA1MqkXWTdF0dVB9Gg9zPuEQVgflwjew0eXtIHOLgbS//0aEoMKzx0rncU/UzjO8m3UVS0jyXyOOjUowKTEZe7LkwQSmOhfK3g/yvwBQFk6ksX7+dpmvC/oF5YUfY4+Zvy4PPNFClJzF2pz6sGNmwFuT4rFfTUrx9ZILazZSYV4YEOOsy2P1NhKuebPPRxGuTDC7nej6n4PvUVa0hHsJBY3yHGychF+96mpDMXc1pkYVWRbCwu4WzCRZUvuMjSB1DDcP3v8qo9x7lQbgyHwphN5GSlDnKMJ5MTh1A/AHXQhWzg3VKC9ptJKo7gF+nZevwfOB/nuk1klySi6iM0rPKq7r4unexoEtcdznCNjDS8Zv9U0tXpoJ+PjjUlviKTkL37Qxi22l1xBBjUy158cTFYP/clg1
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mika Penttilä <mpenttil@redhat.com>

Implement the needed hmm_vma_handle_migrate_prepare() function
which is mostly carried over from migrate_device.c's
migrate_vma_collect_pmd() function.

Also implement hmm_migrate_split_folio(), for splitting pte mapped large
folios. Compared with migrate_vma_split_folio() in migrate_device.c it
takes the folio reference before dropping the page table lock, only
trylocks the folio, and splits the fault folio at the fault page with
split_huge_page(), so the caller's lock and reference stay on the folio
holding the fault page. The old migrate_vma_collect*() code is removed
once migration switches over to the HMM pagewalk, later in the series.

As in the pending "mm/migrate_device: do not migrate a uffd-protected
zero page", a zero page whose uffd state would be lost is not collected.
As in Chris Mason's pending fix for migrate_vma_collect_pmd(), a KSM
folio is not collected: KSM maps a KSM folio before rmap walks can find
the mapping, so rmap_walk_ksm() may miss the pte when restoring the
migration entry, leaving a stale one behind.

With HMM pagewalk based migration, the idea is that
hmm_vma_handle_*() are responsible for faulting,
and the pfn collecting part. hmm_vma_handle_migrate_prepare*()
do the migration decisions (with HMM_PFN_MIGRATE), possibly split
folios, and insert migration ptes/pmds.

Collected folios stay locked while hmm_range_fault() may still fault
other pages of the range. This cannot deadlock: only anonymous folios
are collected, so no page cache or invalidate_lock ordering is involved,
and when the walk faults it collects only folios mapped by this process
alone (PageAnonExclusive), besides the fault folio. A folio shared with
another process (e.g. after fork) could be reached through that mapping
by another faulting walk, which would sleep on our folio lock while we
may sleep on its, so it is left as reported. A write fault breaks the
sharing first, so only read faults leave shared folios in place; that is
the price of faulting in the same walk. An exclusive folio is reachable
only through our migration entry, and walks waiting on each other's
migration entries can't form a cycle: a walk stops when it records a
fault, so it holds only what it collected before the check that led to
the fault, and a walk that finds another walk's migration entry leaves
it without waiting, so every wait goes to a walk that checked later (see
hmm_migrate_collectable()). Only the faulting pte is faulted, never our
own entries, and when faulting a swapcache folio still referenced by
other swap entries is not collected. The walk itself only trylocks folio
locks, also before splitting a folio. Reclaim and direct compaction
under the fault only trylock folio locks too.

When the pte lock has to be dropped to split a folio, the pmd may change
under us, so the walk re-reads it and continues at the current address,
as migrate_vma_setup() has always done: a changed pmd is handled for the
whole range, and entries collected before that address stay collected
and are released by finalize if their migration ptes are gone. When
locking or splitting a folio fails, the rest of the pmd is not walked
further, also as before.

HMM pagewalk based migration is enabled in later commit, for
now hmm_select_migrate() returns MIGRATE_VMA_SELECT_NONE.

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
 mm/hmm.c | 380 ++++++++++++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 377 insertions(+), 3 deletions(-)

diff --git a/mm/hmm.c b/mm/hmm.c
index 273d0e364fd7..359ed7c16f29 100644
--- a/mm/hmm.c
+++ b/mm/hmm.c
@@ -73,6 +73,19 @@ struct hmm_vma_walk {
  */
 #define HMM_FAULT_UNLOCKED	-ENOLCK
 
+/*
+ * Internal results of hmm_vma_handle_migrate_prepare(), consumed by
+ * hmm_vma_walk_pmd() and never propagated. Both mean the pte lock was
+ * dropped: HMM_MIGRATE_REWALK after splitting a large folio, so the pmd
+ * range is walked again; HMM_MIGRATE_SKIP when a large folio can't be
+ * locked or split, so the rest of the pmd range is skipped (best effort).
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
@@ -555,6 +568,75 @@ static int hmm_vma_handle_absent_pmd(struct mm_walk *walk, unsigned long start,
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
+ * @folio: the folio to split
+ * @fault_page: struct page associated with the fault if any
+ * @hmm_vma_walk: walk in progress
+ * @ptep: pte_t * for unmap and unlock ptl
+ *
+ * Always drops the pte lock associated with @ptep.
+ *
+ * Return: 0 on success, -EBUSY if the folio is locked by someone else, or the
+ * split_huge_page() / split_folio() error.
+ */
+static int hmm_migrate_split_folio(struct folio *folio,
+				   struct page *fault_page,
+				   struct hmm_vma_walk *hmm_vma_walk,
+				   pte_t *ptep)
+{
+	struct folio *fault_folio = fault_page ? page_folio(fault_page) : NULL;
+	bool locked = true;
+
+	/*
+	 * Take the reference while still holding the PTE lock, so the folio
+	 * cannot be freed once the lock is dropped. As at collection, only
+	 * trylock: other collected folios may be held locked, so sleeping
+	 * here could deadlock. A busy folio is just not migrated. The fault
+	 * folio is already referenced and locked by do_swap_page().
+	 */
+	if (folio != fault_folio) {
+		folio_get(folio);
+		locked = folio_trylock(folio);
+	}
+
+	pte_unmap_unlock(ptep, hmm_vma_walk->ptl);
+	hmm_vma_walk->ptelocked = false;
+
+	if (!locked) {
+		folio_put(folio);
+		return -EBUSY;
+	}
+
+	return __hmm_migrate_split_folio(folio, fault_page);
+}
+
 /*
  * Due to dropping ptl locks for splitting for instance, would we
  * overwrite already collected pfns? This could happen when pmd
@@ -603,6 +685,29 @@ static void hmm_vma_handle_migrate_prepare_rollback(const struct hmm_vma_walk *h
 	}
 }
 
+/*
+ * Collected folios stay locked while hmm_range_fault() faults other pages
+ * of the range. When faulting, collect only the fault folio and folios
+ * mapped by this process alone (PageAnonExclusive): a shared folio can be
+ * reached by another faulting walk, which would sleep on our lock while we
+ * sleep on its. A write fault breaks the sharing first, so only read faults
+ * on still shared pages (after fork, or KSM) leave them in place: a rare,
+ * deliberate trade-off.
+ *
+ * An exclusive folio is reachable only through our migration entry, and
+ * waits on those can't form a cycle: a walk stops when it records a fault
+ * and leaves other walks' entries alone, so every wait goes to a walk that
+ * checked later.
+ */
+static bool hmm_migrate_collectable(const struct hmm_range *range,
+				    struct page *page,
+				    struct folio *fault_folio)
+{
+	if (!(range->default_flags & HMM_PFN_REQ_FAULT))
+		return true;
+	return page_folio(page) == fault_folio || PageAnonExclusive(page);
+}
+
 static int hmm_vma_handle_migrate_prepare_pmd(const struct mm_walk *walk,
 					      pmd_t *pmdp,
 					      unsigned long start,
@@ -613,6 +718,10 @@ static int hmm_vma_handle_migrate_prepare_pmd(const struct mm_walk *walk,
 	return 0;
 }
 
+/*
+ * Install migration entries if migration requested, either from fault
+ * or migrate paths.
+ */
 static int hmm_vma_handle_migrate_prepare(const struct mm_walk *walk,
 					  pmd_t *pmdp,
 					  pte_t *ptep,
@@ -620,8 +729,240 @@ static int hmm_vma_handle_migrate_prepare(const struct mm_walk *walk,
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
+
+	HMM_ASSERT_PTE_LOCKED(hmm_vma_walk, true);
+
+	fault_folio = migrate->fault_page ?
+		page_folio(migrate->fault_page) : NULL;
+
+	pte = ptep_get(ptep);
+
+	if (pte_none(pte)) {
+		if (vma_is_anonymous(walk->vma)) {
+			*hmm_pfn &= HMM_PFN_INOUT_FLAGS;
+			*hmm_pfn |= HMM_PFN_MIGRATE;
+			goto out;
+		}
+	}
+
+	/*
+	 * NUMA hinting (protnone) entries are not reported valid, but the
+	 * page can still be migrated as is.
+	 */
+	if (!(hmm_pfn[0] & HMM_PFN_VALID) &&
+	    !(pte_present(pte) && pte_protnone(pte)))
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
+		if (is_zero_pfn(pfn) &&
+		    (minfo & MIGRATE_VMA_SELECT_SYSTEM)) {
+			/* Like pte_none(): only anonymous memory can be populated */
+			if (!vma_is_anonymous(walk->vma))
+				goto out;
+			/* Nothing carries the uffd state of the zero page over */
+			if (userfaultfd_protected(walk->vma) && pte_uffd(pte))
+				goto out;
+			*hmm_pfn &= HMM_PFN_INOUT_FLAGS;
+			*hmm_pfn |= HMM_PFN_MIGRATE;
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
+	if (!hmm_migrate_collectable(range, page, fault_folio))
+		goto out;
+	if (folio_test_large(folio)) {
+		int ret;
+
+		ret = hmm_migrate_split_folio(folio, migrate->fault_page,
+					      hmm_vma_walk, ptep);
+		if (ret)
+			goto out_skip;
+		return HMM_MIGRATE_REWALK;
+	}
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
+	folio = page_folio(page);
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
+		 * When faulting, a swapcache folio still referenced by other
+		 * swap entries isn't collected: faulting one of those entries
+		 * later in the walk, with no retry allowed, would block on the
+		 * lock we hold. It couldn't be migrated anyway (see
+		 * __migrate_device_pages()). Without faulting the swap cache is
+		 * left alone here and freed only when the folio is migrated.
+		 */
+		if ((range->default_flags & HMM_PFN_REQ_FAULT) &&
+		    folio_test_swapcache(folio) && !folio_free_swap(folio)) {
+			if (fault_folio != folio)
+				folio_unlock(folio);
+			folio_put(folio);
+			goto out;
+		}
+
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
+		if (anon_exclusive) {
+			pte = ptep_clear_flush(walk->vma, addr, ptep);
+
+			if (folio_try_share_anon_rmap_pte(folio, page)) {
+				set_pte_at(mm, addr, ptep, pte);
+				if (fault_folio != folio)
+					folio_unlock(folio);
+				folio_put(folio);
+				goto out;
+			}
+		} else {
+			pte = ptep_get_and_clear(mm, addr, ptep);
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
+		if (writable)
+			*hmm_pfn |= HMM_PFN_WRITE;
+		if (pte_present(pte))
+			*unmapped = true;
+	} else {
+		folio_put(folio);
+	}
+out:
 	return 0;
+out_skip:
+	/* Lock or split failed: the caller skips the rest of the pmd (best effort) */
+	return HMM_MIGRATE_SKIP;
 }
 
 #else
@@ -880,6 +1221,7 @@ static int hmm_vma_walk_pmd(pmd_t *pmdp,
 	} else {
 		ptep = pte_offset_map(pmdp, addr);
 	}
+	/* The pte table is gone: re-read the pmd and continue at addr */
 	if (!ptep)
 		goto again;
 
@@ -893,8 +1235,40 @@ static int hmm_vma_walk_pmd(pmd_t *pmdp,
 			return r;
 		}
 
-		/* Collection is added by later patches: a no-op until then */
-		hmm_vma_handle_migrate_prepare(walk, pmdp, ptep, addr, hmm_pfns, &unmapped);
+		r = hmm_vma_handle_migrate_prepare(walk, pmdp, ptep, addr, hmm_pfns, &unmapped);
+		if (r == HMM_MIGRATE_REWALK) {
+			HMM_ASSERT_UNLOCKED(hmm_vma_walk);
+			if (unmapped) {
+				flush_tlb_range(walk->vma, start, addr);
+				unmapped = false;
+			}
+			/*
+			 * The pte lock was dropped and the pmd may have changed:
+			 * re-read it and continue at addr, as migrate_vma_setup()
+			 * has always done. A changed pmd is handled for the whole
+			 * range. Entries collected before addr are not revisited:
+			 * if their migration ptes are gone meanwhile, finalize
+			 * releases them (see
+			 * hmm_vma_handle_migrate_prepare_rollback()).
+			 */
+			goto again;
+		}
+		if (r == HMM_MIGRATE_SKIP) {
+			/*
+			 * Locking or splitting the folio failed, and the split
+			 * helper already dropped the PTE lock. addr keeps its
+			 * valid pfn. The rest of the pmd range is not walked
+			 * further, as migrate_vma_setup() has always done:
+			 * entries there keep what an earlier pass wrote, and
+			 * entries already collected stay collected. When
+			 * migrating, collection and faulting are best effort
+			 * (see hmm_range_fault()).
+			 */
+			HMM_ASSERT_UNLOCKED(hmm_vma_walk);
+			if (unmapped)
+				flush_tlb_range(walk->vma, start, addr);
+			return 0;
+		}
 	}
 
 	if (unmapped)
-- 
2.55.0


