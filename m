Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 889DE606A32C
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 01:53:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K2uMv6Hz
Received: by kanga.kvack.org (Postfix)
	id 247976B05B4; Mon, 30 Nov 2026 20:52:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1D0AC6B05B5; Mon, 30 Nov 2026 20:52:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 071FE6B05B6; Mon, 30 Nov 2026 20:52:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id CE2996B05B4
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 20:52:56 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 4616DC04E3
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 01:52:56 +0000 (UTC)
X-FDA: 85493740752.21.A47C733
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	by imf24.hostedemail.com (Postfix) with ESMTP id 7AAAF180003
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 01:52:54 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=K2uMv6Hz;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf24.hostedemail.com: domain of ericcurtin17@gmail.com designates 209.85.128.53 as permitted sender) smtp.mailfrom=ericcurtin17@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796089974;
	b=29PCMQt8yO1IU/+hN2vac9IsAUpDtzC2w/T4mx5VqdrKpGg+LMsWr+CPn5abOdnVuWoS8W
	nV2uvlUSX/bl8UqMneEWfAPNZXQH6rHWNtTKWLfFNNDpdLuSa5jA1pFDha/Dqn17U7m/Qe
	adKGU1bG2Sz32tlx4nFCduCCiA9DCh8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796089974;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JFSJmlXeq4fxEfPXCfDnDBhQ3CS7u6SEMxRzKRC9znU=;
	b=PVP2gYwWAc3/Goibi+xBsI9IpqoTgr0uv94X1z09gHReLFiD9iAgE7YLRUHqRNLAIKyV4Y
	ffrEhQZpS4x7UD6JXRG6aZOXKC61YK5Aw0uN/DMpeUWPBbk4y2XF4kTOCmlwXdnWipSaf4
	JocxLCQHi+dCifcA6R7vx1lWurDo1MQ=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=K2uMv6Hz;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf24.hostedemail.com: domain of ericcurtin17@gmail.com designates 209.85.128.53 as permitted sender) smtp.mailfrom=ericcurtin17@gmail.com
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so92728355e9.1
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:52:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796089973; x=1796694773; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JFSJmlXeq4fxEfPXCfDnDBhQ3CS7u6SEMxRzKRC9znU=;
        b=K2uMv6HzzXaUzgCGh2/0NIWtRGrOzq66pz6SlMeN62QaUniiK/oObGlmM9F4hxz4UA
         R4Zh1hNnfdDjQsTC3L74ek6wkj/pE+pM/j9TnrmzTJBUal/7mBHRmo9cB868v9m5KRKx
         G8SQSgqlyB8AVlCvNxinjZTeUiMQweM0xoa1udeHWtw1ojpINh7lJLdYJLgE1KgeJ2xn
         8LynTsaWpK1PM52VM9wa83y8YgPu03ClzuvpAP1jtoXd9UdOSnS1/A5zLyhZVuTIB0ZO
         nV394aXTq/IDUnaJ3xn37U/8McHHxBYOJO5KFdotDx3MUQ7P8Eg3TnigOg1FEWPKQb+Q
         ersw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796089973; x=1796694773;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JFSJmlXeq4fxEfPXCfDnDBhQ3CS7u6SEMxRzKRC9znU=;
        b=Yj2CSrEicrfxkPKr1P9b5i+VD2P1EC3+WpKtWb52eVnhBHTt5makjEGB40XzG1jYS3
         lSa5szGnp1lV93/9Ln51nyfTrbriQwGbw8OwLYfSmr6aqDnHlfzD7lZom/Dmb9Efhrh2
         QPih7oEwHri/QiVdgOX9k9LrtIFE5Fyu09q9FJQyqrnloMNvOa/C8AH4dNzBoXiL8Cn9
         P+gOPDcXKMP74z+bvkbb6zPYI+a4NE6Hhq4KKHXltm55/sU6wvKTgBjiuLJvHnV+otVd
         8mW6lb+cgNhJ/zCTIxXD3t2hiN2BXztD/VSivKfKuXtslXpmFkfkwaupREOzgPKSUyqE
         V4sQ==
X-Forwarded-Encrypted: i=1; AL+hErFnbC00GSvkVcPfgnPby+VMJq+N3dcxtJ2s8+uQG7qapARzdtNs2tZ7xgHM+sQVl/vT+BRFhV4YDg==@kvack.org
X-Gm-Message-State: APuU4Z/uT6j1qmiuMJ9RJiABY6XDq9h50533YpDdPihWuGjvsRiLyUX4
	co+HjnFsKQcXpcd72l5nKUISsCMDaxZGbAwOUrMIGSccHAyTSePetitP
X-Gm-Gg: AZFdTZdt6OF7+yt8eo3T5S+4mUCKb4lwCWel7jIC4VVp1fLX7E/6g+gOhHtrXRkWOaf
	PELKP5iDqRYiio7sHn5KCoKJViErqfG7BcD7Me/TJSYlaRSkjhSjolCqtu5ym6vHNRm1bVb3mOL
	NiCP/OzGwIDiUCOxVrFkRwXVWB5T5B0EXMSu4XDB7lfI23QwVEru5VPJXobVGzYtL9AGUY7ZPPl
	qXc5lD/aIM2tfCST28cBjWYJPcIMCyEVkzV7h4qV7Jc7wU+TMaB1U7t3t37+nNOgYChwcN3rdSf
	J2543K7q20VYk4uPEcx5OrbP9nlAC0XyLVC08cDrOGceaAAcXmr2FwEKtSC7LNPY8SsZalJCkOp
	XO7e+QtKZs0IXIJ6Cj+EK64wFJrjOwJKeOORpgauwK6/UOmBWf4VWGkST0VJ8JfBdL/QieQOqxU
	jrOFEhUaOWqZbzxAilk7U++jtl0sUSqUS79G2hA5QbSzvGEvaDmfh7OXVJTHFlNnQjIHjJoQzKa
	lp+WLmHV31CMQIDYgkF9iA8tDsXBlmDuLPuB/XSkqBfbFarPnk3CT5ufvvotcDPL9bArNGvEe2g
	ew0Pg4wDMKCrvvpLdYciot+uZ6C2Uq3fG/NPxA==
X-Received: by 2002:a05:600c:3b1a:b0:4a7:8fe8:130c with SMTP id 5b1f17b1804b1-4bb8881d4damr752090335e9.28.1796089973099;
        Mon, 30 Nov 2026 17:52:53 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.52.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:52:52 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Kees Cook <kees@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v2 05/43] mm: Avoid split pmd ptl if pmd level is run-time folded
Date: Tue,  1 Dec 2026 01:51:37 +0000
Message-ID: <20261201015240.1017259-6-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 7AAAF180003
X-Stat-Signature: 6x3pagn17zhsxigawrwphxibawk5hqwd
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796089974-786439
X-HE-Meta: U2FsdGVkX192K/zErbrzXjLU91wUhuAs7Bc13R15zXvgi4ACt3Oe2qsLElz4GOFxYsF0eCb6Gzvh0SOj0tz6tMrJonEfyR4apoLvCtFdcMYwjzcoG4ER6eWDjMkDGqnbQcNxaEzCxCbw5QmDshP6hicKn0Rky3j4AG3x4czGi51D1tYeM9qWCkiNOUK3d35zvDaBkk5I7r27WT55dcipmdWiiw08g00MnEVm9oJAxwsDNplM2K9cuYpqGu3zzZIaD6ykqDVsHxbpoWs2NqWOhamGtHTuTcq9HGi8OLMBg/Afref8Vm4azPnHuElSBGX0o7LkFxcCkc/aDCzhnnoJhtrVi94O1f5Zs5AScnD++Qd4BGZDAtaGYCm2EACOrDB+wb+XXTMnsJ98m6ldRFTxc9mzbadAZ6kQRfqPwH2+KzrhOO1SIEdr/xkV54nJy8M9hxcHkBj9jWCowv9nMZG20WaQnP717bF7ci82f6I3zBFslAlrOUujU8z/GGxb5cad4yZ1SpmEoYrgUvlgaMlS8QXIze7B1/QYchwuD0Eq+jRvBuVZL957+RNUBzJrF4TqUI/+YOO9hR1MgT/iKIVowmxF6KPgWJqowxXEJP7kRjapwdYQ0lJnzDMXiTpafD7ggAD0wn5HeEy5q051+zz9OaUtErHTetf9raxWXhEM5N78mfkzwAuEkEJWAPgYIzZNDpFK66tikjm/DzRtyLOiZe180zGrOI4sJfmrE8wcb0HoowKydwqKhm2KpX3bszm/ryxF2PbgLXoPxFQfaCkdPMzq6J1G3cFw1vXhzafIkDB+m/CqTRyPe4qiFzEVxtBa1Vzrp17iUl3FplUUhQw9OErZ7Vknq7GpMf0Geg9itYyD83yP1VZLZRQc88XTtJJNQGQVQpqo4erXdGbVkeiMiuZrXmgg28j21QVFN7M0DFwVLqYOj6pd4wQhsMbMTa3a6+u8M4n9AtrSfFlbx6i
 ArcnQiWU
 GKkD/2XkrZam8f9UWYOAwsHC3n/BJ0zSSimUjsKxifCIu+oIJoA8yuVdBBFp4OJLreOu8XHJ5ivq3BOR7qEsvx0LCSkKIEzrcVfUnZnn+uMd51wlbYvyDml+WI1MuQ+GykE8rf5g6xkU4eaJpVXl/qXt5BNY7mw9nfvjCSk/C5kErCST9ltTCpuvR3jKCpG6wdE+FdhhgVc30nX4znlbYSqHYCgpUalk4KwL3pkaVVFB4Ro89Z0kgWujINZYmbkoQ1HHG49MHCxwo70e+X4R82OsZ9VN/DyDnSZIDG0k/7uSdrOkKtZNzodiD4lTbQzLQg7OaT1TpxuCSeKbUAc7j9v86zYgA16UR1JRlBnPrCLRkZIKRjkElwJS/yYeiVAt4prdMWZM0tYu6wlF9Ex/q1WtOs9rhnHmP8J5hxKpklFNqEa8+lVgDF2v0kgWkKudy4kndEsMAYeSBdOGnofmYB0LTSiuqYbQbyspgWH3qrLtqsagkEjNw7EO+dui5o59kL+m+0n63uP6tedbRzuFrbbFwdKDVVyI9v/xx2C9OpS5La9LsKBbcB6vYeWFLKLs/cQqX+phzh8eJLUVdnOZgTF6l0HEFoNur21zGNUZygtxUsRobrRGRasVFjoaZo8oVt89LqcpU1mCQsNGrD6pB9B9Myk2UERczo6sW1tREylT2I5O/lUQJrwBLcJo2296gpxKQPoyoa0yx0vcBwotxUxqiJWd35b0CU4MhBziOrh8VC0E=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ryan Roberts <ryan.roberts@arm.com>

If there are only two levels of translation, the first level (pgd) may
not be an entire page and so may not have a ptdesc backing it (this can
be the case on arm64, depending on VA size and page size). Even if it
does have a ptdesc, pagetable_pmd_ctor() is not called for it, since it
is a pgd and not a pmd table, so the per-ptdesc ptl fields are not
initialised.

So far this has been fine: the arch knows at compile time whether the
pmd level is folded and, if so, does not select
CONFIG_ARCH_ENABLE_SPLIT_PMD_PTLOCK. With boot-time page size selection
the number of levels is not known at compile time, so the choice has to
be made at boot.

When CONFIG_ARCH_ENABLE_SPLIT_PMD_PTLOCK is selected, make
pmd_lockptr() return mm->page_table_lock if mm_pmd_folded() is true, and
have pmd_huge_pte() use mm->pmd_huge_pte in that case. Add
CONFIG_ARCH_RUNTIME_PMD_FOLD for arches that fold at run time, and
CONFIG_MM_PMD_HUGE_PTE to describe when mm_struct needs the pmd_huge_pte
member (THP without split pmd ptlocks, or with run-time pmd folding).

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit 78715f47a6259f419370cf8089bd79361516be26)
---
 include/linux/mm.h       | 17 ++++++++++++++++-
 include/linux/mm_types.h |  2 +-
 kernel/fork.c            |  4 ++--
 mm/Kconfig               |  8 ++++++++
 4 files changed, 27 insertions(+), 4 deletions(-)

diff --git a/include/linux/mm.h b/include/linux/mm.h
index 040cff64381b..14a35440c806 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -4208,6 +4208,8 @@ static inline struct ptdesc *pmd_ptdesc(pmd_t *pmd)
 
 static inline spinlock_t *pmd_lockptr(struct mm_struct *mm, pmd_t *pmd)
 {
+	if (mm_pmd_folded(mm))
+		return &mm->page_table_lock;
 	return ptlock_ptr(pmd_ptdesc(pmd));
 }
 
@@ -4219,7 +4221,20 @@ static inline bool pmd_ptlock_init(struct ptdesc *ptdesc)
 	return ptlock_init(ptdesc);
 }
 
-#define pmd_huge_pte(mm, pmd) (pmd_ptdesc(pmd)->pmd_huge_pte)
+static inline pgtable_t *__pmd_huge_pte(struct mm_struct *mm, pmd_t *pmd)
+{
+#ifdef CONFIG_TRANSPARENT_HUGEPAGE
+#ifdef CONFIG_ARCH_RUNTIME_PMD_FOLD
+	if (mm_pmd_folded(mm))
+		return &mm->pmd_huge_pte;
+#endif
+	return &pmd_ptdesc(pmd)->pmd_huge_pte;
+#else
+	return NULL;
+#endif
+}
+
+#define pmd_huge_pte(mm, pmd) (*__pmd_huge_pte(mm, pmd))
 
 #else
 
diff --git a/include/linux/mm_types.h b/include/linux/mm_types.h
index 1ed35d258d2e..ed9277798631 100644
--- a/include/linux/mm_types.h
+++ b/include/linux/mm_types.h
@@ -1382,7 +1382,7 @@ struct mm_struct {
 #ifdef CONFIG_MMU_NOTIFIER
 		struct mmu_notifier_subscriptions *notifier_subscriptions;
 #endif
-#if defined(CONFIG_TRANSPARENT_HUGEPAGE) && !defined(CONFIG_SPLIT_PMD_PTLOCKS)
+#ifdef CONFIG_MM_PMD_HUGE_PTE
 		pgtable_t pmd_huge_pte; /* protected by page_table_lock */
 #endif
 #ifdef CONFIG_NUMA_BALANCING
diff --git a/kernel/fork.c b/kernel/fork.c
index d55a7d21a8fb..5a0db5a89615 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -647,7 +647,7 @@ static void check_mm(struct mm_struct *mm)
 		pr_alert("BUG: non-zero pgtables_bytes on freeing mm: %ld\n",
 				mm_pgtables_bytes(mm));
 
-#if defined(CONFIG_TRANSPARENT_HUGEPAGE) && !defined(CONFIG_SPLIT_PMD_PTLOCKS)
+#ifdef CONFIG_MM_PMD_HUGE_PTE
 	VM_BUG_ON_MM(mm->pmd_huge_pte, mm);
 #endif
 }
@@ -1110,7 +1110,7 @@ static struct mm_struct *mm_init(struct mm_struct *mm, struct task_struct *p)
 	RCU_INIT_POINTER(mm->exe_file, NULL);
 	mmu_notifier_subscriptions_init(mm);
 	init_tlb_flush_pending(mm);
-#if defined(CONFIG_TRANSPARENT_HUGEPAGE) && !defined(CONFIG_SPLIT_PMD_PTLOCKS)
+#ifdef CONFIG_MM_PMD_HUGE_PTE
 	mm->pmd_huge_pte = NULL;
 #endif
 	mm_init_uprobes_state(mm);
diff --git a/mm/Kconfig b/mm/Kconfig
index afff1b25b543..f0868970b367 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -611,10 +611,18 @@ config SPLIT_PTE_PTLOCKS
 config ARCH_ENABLE_SPLIT_PMD_PTLOCK
 	bool
 
+config ARCH_RUNTIME_PMD_FOLD
+	bool
+
 config SPLIT_PMD_PTLOCKS
 	def_bool y
 	depends on SPLIT_PTE_PTLOCKS && ARCH_ENABLE_SPLIT_PMD_PTLOCK
 
+config MM_PMD_HUGE_PTE
+	def_bool y
+	depends on TRANSPARENT_HUGEPAGE
+	depends on !SPLIT_PMD_PTLOCKS || ARCH_RUNTIME_PMD_FOLD
+
 #
 # support for memory balloon
 config BALLOON

