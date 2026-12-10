Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 027B3606A33F
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 02:28:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=qx9Vc1om
Received: by kanga.kvack.org (Postfix)
	id 5BBF36B0627; Wed,  9 Dec 2026 21:28:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 594076B0629; Wed,  9 Dec 2026 21:28:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 45B7E6B062A; Wed,  9 Dec 2026 21:28:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0F2626B0627
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:28:17 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 951CD1405DE
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:28:16 +0000 (UTC)
X-FDA: 85526488992.02.049138C
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	by imf01.hostedemail.com (Postfix) with ESMTP id BD48B40003
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:28:14 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=qx9Vc1om;
	spf=pass (imf01.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.177 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796869694;
	b=zVqkUzkDLZyFFmIZVJU6RlabOPliFktuCBxiwmZtiHD+UPGoQafdz+J3UA+YBUaaCmr2Ci
	rQVPZoSYnxvYKiy6Msby00HeJtnHjcWddOKNmrCVjwCbfKKbegcDVAr3ZzV9jtk1nnPMJw
	tjJMGb29NVbvkj+dpTGRxqwY3P+4r6U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796869694;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HElf6uaHt6iTjYRjOHm5nueQULEPM8t+lb9VCpb9LDs=;
	b=SIg/v0mnHJ9sT+fD8VmrP98EOdB70yvhbmygqLI4Jjf1IRYoddIbXu+a21tyc0jyJ39WoB
	96vHjqtNPY8IjvPMM0QmZnWpYNCOzOrjEJYojqfwyTv81fyTrWwVQP9ihNxaUKSWQCBCiS
	fRzvGFosIVzyWCn22R2ODp9k6KXEuwY=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=qx9Vc1om;
	spf=pass (imf01.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.177 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-55e31e33b00so15094191cf.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 18:28:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796869694; x=1797474494; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HElf6uaHt6iTjYRjOHm5nueQULEPM8t+lb9VCpb9LDs=;
        b=qx9Vc1omizg4a4T0Y7T1pCulhRqAyHQzi2FBBdCzBCadl8O00IfXWD61LtQOBmjqLw
         Wm/3b3bst4lRpUbEgIHl0ZAAW0pEATmRNsjja+jY4aqmlfFlvxcmaGQuZ6+zgPXjTcpr
         HljcvXaLsRj85GSLMYGo9szWt/SPh7yxP3qCKCTbO3FnVbslmdr1uWR9Cda9d78lRs4A
         8ec6e42tFxBLz/p0As+TScjZKuDZZfIo0JSahZKz1IV6vHOTw5s0KfJTRN/OhRE2Tx4r
         e/8gjsN3QM0R8RfCqfJVTemcONKkLivMmolIAWsVOdu1EnYnd5ue+Ed6rGa1Cn9McLyK
         XTIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869694; x=1797474494;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HElf6uaHt6iTjYRjOHm5nueQULEPM8t+lb9VCpb9LDs=;
        b=11QDW7s0dels+XOwZAc2l+VMACNQYEW6Kv73RShRG2T4KllmG7fhA3rxzO3vmPrQMp
         5B+Q1KRNPtBuyEL2THdNEp7cLxWXQrOgXAkUGGR5lj+YdSFM6f2PuxslH0ssyLSVGOgM
         AOEE9aUQqa0zfPRull3vMm2TexGF1Aq9h5vCS77Utc+olgi2JpNrpXaUZb1Tm0eV49sy
         DIuRb8Z+9uWPmV6hzehVDEuAlZ3lNS+dXSf0oclKLbXNmMxKZqOG1SiTkX9TVZlQN5/9
         ofSzKtMBkwRl/fQVJhhz9z+gfwOgGSWlpOoTKRK5AdZ4wSdqAmgdPWfMUJiqNbo7f/FS
         WezQ==
X-Gm-Message-State: APuU4Z8P1C0V2Uk9ox2yelCozFRUAL/3sDux5qOiWnAn/ZN6/SjjIa2f
	hDKRe65phZhEC7LkNY0INyVmjtN9A4kJHDgqVFR8aPq46o6+uR+YdjQlDLYDLR7xE9fbPGV7DS2
	qbhBB
X-Gm-Gg: AZFdTZck0etqqd0KyGzo0TBjeIu3rFZ5rx9N+c4ypmxCjKsxV7rdSQ7zG/hiEXA+R2G
	TEABt05HW75G1elwV0YIPY+S0HEEi1T4rO4ilpwCcloDPCaFiF8yLMBpq1ShXkIYkUYn1TqyG5X
	+km8BAeZFtYtlMJ1FSXIaZ7CzcrahqdxTHiLqo5GV/wsDyElC4PkWeF6xlA3Xz0fFGwzPLsgtD3
	CnXwWLd43meJdJB99xuy2Lli33YAAokzUZTdQHYGVdN2seN25+9DqmZGMMIHcTYnp8EYc7nzgAQ
	cTVr9O9kXjKTPGHavakIxOM1k5k0KuHgCsjbtuQSJZFQIAKoZo1E+6ADGPHJWVJ1yu4sIsDuwZ3
	bvCO2g27wGzVCgSFERTjc+KllidiiXX/O3dK8X22yiqtWctCVxpec+Y7FU1uOewIkABGu8rPurv
	I0TiZK9nFucr7aBJqiLK6pw+94oyzYFy8RzNb0REnWJ/FC3MN6EtH3vOMrEsVZ50Xn6qVOqhGPT
	66ydiLijKRXOPnNbUMGTPjetsxaURxboZJeAtb8r6oJoQ4qRi6r4JK+of1hAznYxnZ0FDMcn8Mq
	td95uDG3UlYvxoG1c+UTNa3MuW8m09ZKC34Aq6E/qCQn3Ir9aSpA4OT8YW8RVkTAAOp5FhyHg8B
	q3mL9Wz9qgeiRXX3wgOeJH0lYNeDj
X-Received: by 2002:a05:622a:c14:b0:536:6902:daea with SMTP id d75a77b69052e-55e7da4300emr73691721cf.23.1796869693617;
        Wed, 09 Dec 2026 18:28:13 -0800 (PST)
Received: from gourry-fedora-PF4VCD3F.home.arpa (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c3126023sm31384066d6.12.2026.12.09.18.28.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:28:13 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org,
	kernel-team@meta.com,
	david@kernel.org,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	mingo@redhat.com,
	peterz@infradead.org,
	juri.lelli@redhat.com,
	vincent.guittot@linaro.org,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	ziy@nvidia.com,
	baolin.wang@linux.alibaba.com,
	nico.pache@linux.dev,
	ryan.roberts@arm.com,
	dev.jain@arm.com,
	baohua@kernel.org,
	lance.yang@linux.dev,
	usama.arif@linux.dev,
	kas@kernel.org,
	akpm@linux-foundation.org,
	gourry@gourry.net,
	joshua.hahnjy@gmail.com,
	rakie.kim@sk.com,
	ying.huang@linux.alibaba.com,
	matthew.brost@intel.com,
	byungchul@sk.com,
	apopple@nvidia.com,
	ljs@kernel.org,
	surenb@google.com,
	shakeel.butt@linux.dev,
	pfalcato@suse.de,
	jannh@google.com,
	shy828301@gmail.com,
	hannes@cmpxchg.org,
	yu.c.chen@intel.com,
	yujie.liu@intel.com,
	raghavendra.kt@amd.com,
	stable@vger.kernel.org
Subject: [PATCH v6 1/8] mm: support promotion-only NUMA hinting scans
Date: Wed,  9 Dec 2026 21:27:58 -0500
Message-ID: <20261210022805.3519876-2-gourry@gourry.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210022805.3519876-1-gourry@gourry.net>
References: <20261210022805.3519876-1-gourry@gourry.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: j4zgptr9czwquhiiqymqh1f1psmc4utg
X-Rspam-User:
X-Rspamd-Queue-Id: BD48B40003
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796869694-859135
X-HE-Meta: U2FsdGVkX1/GALiCK2uGQ6oMkYQq+DZOaSpijt2PSzpDFvDQbIMeL0P3ZLYR87c/TMCn/73Q3wVunKTIamF6AWtBpGjsCneewQeSYHX+YHSWCnFiAdYFY8+2vt3N8CoFHzLCrHHk5rhFiDlMnZ9v8sNGsdJ4k3tsyP3eewF4k8fVwXV+J4llvlGb4tdZ6FCnPL9756cPEnjrGij4cnM+2kaj2vYuBBFnlLdsfbtOuALkqdpznjKwaAXZSHOYdbZ+0bWFX5V4vKn1ynnVnGcYfpaB5obeMV/5EGLm0iJX7r6X8eirYQErXklmRJhVuc8RCNZtURoHtIKMTHTTvA/QfAAw907cpakt6L1d+7+8AQlhVihxxfB4RcPp1z7t6CPXTp1hS8oUf1B/TDemZBMQJw3agzYET5ATbYgFTScAEgNAMaC2ilaOchk9lv6yS+YV9BQSI/93o4K7xk0dSF78QlXOKhHofE8N0WWpoiaRGaODm9Prd2oX8nKTihs5axED/1uLJkZp+bvLF2Ao8M2BGEAm50aJ9TgWDOK7KU6I66M7zwnBLYEGV/uWwWf7Fj6/a0/cQWahU05lKvh0Nq+nv1n76dOUyhpFaTbv1QJcw3NceBkyyxIRArVAyjxX74swopzyS0tZ18B95YS16JT47ac68xL25z4sU9TZuS+1KhXMYPwL/gRWQYYN2tIa9gb4dorUoaeB+vnoOic7xEvJ+Kytw5OMBVx1UXR6bYOQXfc7azlNTVOkG0cug3h2nh+g0FSTzuD8BAzKHHw6L7WWnaH5OrrfCcsey6XEhLaBoBqaNinFcwx/3hLLw2u8G8JGWekEjtsUdPI6QHkvqtR4o58UI+CLzuPGJlLonfT6Ro9cvdz9uvxH0eJfpBRF0gEC0erwD5BeMiSBMdnr4oIqpMs2Y2PxXDug3r/YX/gwkh9pGE8bT6aIXejldNl6caspHBOkhs1MMM5hbK+JFI/
 ptklivJV
 5W75HulYr8NCglCayUOdewF0I7Ys6qA0TEuYfTIqCd1cvBs99FK2ASLY4T17bHZMBLxl5kqjNWarE6xcsZT0uA7eosKOPdZtvkVWtSxnw1rnZswss7nhhKHvwxvZwRkoa8GmpPdpAvZRxO4/vHrAWAfvV42PdVBAgBmfzM+D7BFrcCANPi3NQK4AdOMN9xnyBr0QQCnBSq95Gq7sNF0zX0ixiP4JFqKWA4Xa5JOHvxZ/UPb7tjeX3ZP1s8DEcFuL6TrJnqUO8KxnKcqJuUdKi4tOBBk2prXhcZ/6tsRZZHHKYKnH51gzehJTXicU2MI5jgORIka8dSAvd1ihmoWuOhoZqLPGcrS1IppLaLiRSn5YBVQLSBHEHs4XQoZzgVkoOKWxcqfXZwoIbZUNYC6bKxSvJxhO7VDP4oXYGo/U0I66Ubw4uxZYyU2snW+ogdlJutNL2HBxI/JhtdNYH1beGlw1CRFC7rlKNhbv0I9YjFh7ydx6Flk6rfJZOpJNNWdytx2apaETjtgCanO/BUVwxtVQTaMdHI/PaBf0vcqDtLF/Oh9GpWlZh5jRtsvn9WSThIYCEYn7ULpMQWRI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

folio_can_map_prot_numa() derives folio eligibility from the global
balancing mode. The mode (normal, tiering, or combined) describes
which balancing mechanisms are enabled (placement vs promotion).

The global setting itself cannot describe the intent of an individual
protection walk because normal-mode tempers its scanning activity based
on a number of heuristics (read-only VMAs, activeness of VMA, etc).

In tiering or combined mode, applying these normal-mode optimizations
to an entire VMA is incorrect and breaks tiering.

 - Opting VMAs out of scanning because they became inactive obviously
   breaks tiering - because the intent is to identify when a VMA
   becomes active. Applying it in tiering modes causes VMAs to become
   permanently stranded on lower tiers.

 - Opting Read-only file VMAs out of scanning is just incorrect for
   tiering modes because its intent is to prevent bouncing between
   sockets (east-west), while tiering controls tier migration
   (north-south).  The result is hot read-only files can overload
   lower tier bandwidth.

Add MM_CP_PROT_NUMA_PROMO_ONLY and let task_numa_work() select the type
of walk from a single read of the balancing mode. Build the
change-protection flags there and pass them unchanged through
change_prot_numa() so its PTE/PMD paths use the same decision.

Have folio_can_map_prot_numa() derive the single-threaded private state at
the point of use instead of adding another precomputed boolean to the
protection-walk interface. This keeps the interface focused on scan intent
and avoids plumbing VMA-derived state beside cp_flags.

The tradeoff for the cleaner interface is an atomic mm_users read for each
folio, rather than once per PTE range. Check the promotion-only top-tier
exclusion bit first as a mild optimization.

The scan-intent interface is required by the following memory-tiering
fixes and must accompany them when backported.

Fixes: c574bbe91703 ("NUMA balancing: optimize page placement for memory tiering system")
Cc: stable@vger.kernel.org
Suggested-by: David Hildenbrand <david@kernel.org>
Link: https://lore.kernel.org/r/4d2853c9-edf4-4685-b186-7214ed6abd84@kernel.org
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 include/linux/mm.h  |  6 ++++--
 kernel/sched/fair.c |  9 ++++++++-
 mm/huge_memory.c    |  3 +--
 mm/internal.h       |  4 ++--
 mm/mempolicy.c      | 26 ++++++++++++--------------
 mm/mprotect.c       |  7 +------
 6 files changed, 28 insertions(+), 27 deletions(-)

diff --git a/include/linux/mm.h b/include/linux/mm.h
index 94fe03e968d6..c0cc78a24a13 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -3685,6 +3685,8 @@ int get_cmdline(struct task_struct *task, char *buffer, int buflen);
 #define  MM_CP_UFFD_RWP_RESOLVE            (1UL << 5) /* resolve rwp */
 #define  MM_CP_UFFD_RWP_ALL                (MM_CP_UFFD_RWP | \
 					    MM_CP_UFFD_RWP_RESOLVE)
+/* Whether a MM_CP_PROT_NUMA change is for promotion only */
+#define  MM_CP_PROT_NUMA_PROMO_ONLY        (1UL << 6)
 
 bool can_change_pte_writable(struct vm_area_struct *vma, unsigned long addr,
 			     pte_t pte);
@@ -5060,8 +5062,8 @@ static inline void vma_set_page_prot(struct vm_area_struct *vma)
 void vma_set_file(struct vm_area_struct *vma, struct file *file);
 
 #ifdef CONFIG_NUMA_BALANCING
-unsigned long change_prot_numa(struct vm_area_struct *vma,
-			unsigned long start, unsigned long end);
+unsigned long change_prot_numa(struct vm_area_struct *vma, unsigned long start,
+		unsigned long end, unsigned long cp_flags);
 #endif
 
 struct vm_area_struct *find_extend_vma_locked(struct mm_struct *,
diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 8a55571b9719..a980bf796481 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -4279,11 +4279,14 @@ static bool vma_is_accessed(struct mm_struct *mm, struct vm_area_struct *vma)
  */
 static void task_numa_work(struct callback_head *work)
 {
+	const unsigned int numab_mode = READ_ONCE(sysctl_numa_balancing_mode);
+	const bool balancing = numab_mode & NUMA_BALANCING_NORMAL;
 	unsigned long migrate, next_scan, now = jiffies;
 	struct task_struct *p = current;
 	struct mm_struct *mm = p->mm;
 	u64 runtime = p->se.sum_exec_runtime;
 	struct vm_area_struct *vma;
+	unsigned long cp_flags = MM_CP_PROT_NUMA;
 	unsigned long start, end;
 	unsigned long nr_pte_updates = 0;
 	long pages, virtpages;
@@ -4291,6 +4294,9 @@ static void task_numa_work(struct callback_head *work)
 	bool vma_pids_skipped;
 	bool vma_pids_forced = false;
 
+	if (!balancing)
+		cp_flags |= MM_CP_PROT_NUMA_PROMO_ONLY;
+
 	WARN_ON_ONCE(p != container_of(work, struct task_struct, numa_work));
 
 	work->next = work;
@@ -4467,7 +4473,8 @@ static void task_numa_work(struct callback_head *work)
 			start = max(start, vma->vm_start);
 			end = ALIGN(start + (pages << PAGE_SHIFT), HPAGE_SIZE);
 			end = min(end, vma->vm_end);
-			nr_pte_updates = change_prot_numa(vma, start, end);
+			nr_pte_updates = change_prot_numa(vma, start, end,
+							  cp_flags);
 
 			/*
 			 * Try to scan sysctl_numa_balancing_size worth of
diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 15acb509d3e4..4cf4a7bd2bbb 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -2781,8 +2781,7 @@ int change_huge_pmd(struct mmu_gather *tlb, struct vm_area_struct *vma,
 		if (is_huge_zero_pmd(*pmd))
 			goto unlock;
 
-		if (!folio_can_map_prot_numa(pmd_folio(*pmd), vma,
-					     vma_is_single_threaded_private(vma)))
+		if (!folio_can_map_prot_numa(pmd_folio(*pmd), vma, cp_flags))
 			goto unlock;
 	}
 	/*
diff --git a/mm/internal.h b/mm/internal.h
index 8942e57744a9..41623ddca0db 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -1271,11 +1271,11 @@ static inline bool vma_is_single_threaded_private(struct vm_area_struct *vma)
 
 #ifdef CONFIG_NUMA_BALANCING
 bool folio_can_map_prot_numa(struct folio *folio, struct vm_area_struct *vma,
-		bool is_private_single_threaded);
+		unsigned long cp_flags);
 
 #else
 static inline bool folio_can_map_prot_numa(struct folio *folio,
-		struct vm_area_struct *vma, bool is_private_single_threaded)
+		struct vm_area_struct *vma, unsigned long cp_flags)
 {
 	return false;
 }
diff --git a/mm/mempolicy.c b/mm/mempolicy.c
index 03974f08d3ae..0f1e49c6c1cd 100644
--- a/mm/mempolicy.c
+++ b/mm/mempolicy.c
@@ -849,7 +849,7 @@ static int queue_folios_hugetlb(pte_t *pte, unsigned long hmask,
  * folio_can_map_prot_numa() - check whether the folio can map prot numa
  * @folio: The folio whose mapping considered for being made NUMA hintable
  * @vma: The VMA that the folio belongs to.
- * @is_private_single_threaded: Is this a single-threaded private VMA or not
+ * @cp_flags: Flags describing the protection change
  *
  * This function checks to see if the folio actually indicates that
  * we need to make the mapping one which causes a NUMA hinting fault,
@@ -859,7 +859,7 @@ static int queue_folios_hugetlb(pte_t *pte, unsigned long hmask,
  * Return: True if the mapping of the folio needs to be changed, false otherwise.
  */
 bool folio_can_map_prot_numa(struct folio *folio, struct vm_area_struct *vma,
-		bool is_private_single_threaded)
+		unsigned long cp_flags)
 {
 	int nid;
 
@@ -882,20 +882,16 @@ bool folio_can_map_prot_numa(struct folio *folio, struct vm_area_struct *vma,
 	if (folio_is_file_lru(folio) && folio_test_dirty(folio))
 		return false;
 
-	/*
-	 * Don't mess with PTEs if folio is already on the node
-	 * a single-threaded process is running on.
-	 */
 	nid = folio_nid(folio);
-	if (is_private_single_threaded && (nid == numa_node_id()))
+	/* Promotion-only scans do not mark top-tier folios. */
+	if ((cp_flags & MM_CP_PROT_NUMA_PROMO_ONLY) && node_is_toptier(nid))
 		return false;
 
 	/*
-	 * Skip scanning top tier node if normal numa
-	 * balancing is disabled
+	 * Don't mess with PTEs if folio is already on the node
+	 * a single-threaded process is running on.
 	 */
-	if (!(sysctl_numa_balancing_mode & NUMA_BALANCING_NORMAL) &&
-	    node_is_toptier(nid))
+	if (vma_is_single_threaded_private(vma) && nid == numa_node_id())
 		return false;
 
 	if (folio_use_access_time(folio))
@@ -909,19 +905,21 @@ bool folio_can_map_prot_numa(struct folio *folio, struct vm_area_struct *vma,
  * These are later cleared by a NUMA hinting fault. Depending on these
  * faults, pages may be migrated for better NUMA placement.
  *
+ * @cp_flags carries the NUMA scan policy through the protection walk.
+ *
  * This is assuming that NUMA faults are handled using PROT_NONE. If
  * an architecture makes a different choice, it will need further
  * changes to the core.
  */
-unsigned long change_prot_numa(struct vm_area_struct *vma,
-			unsigned long addr, unsigned long end)
+unsigned long change_prot_numa(struct vm_area_struct *vma, unsigned long addr,
+		unsigned long end, unsigned long cp_flags)
 {
 	struct mmu_gather tlb;
 	long nr_updated;
 
 	tlb_gather_mmu(&tlb, vma->vm_mm);
 
-	nr_updated = change_protection(&tlb, vma, addr, end, MM_CP_PROT_NUMA);
+	nr_updated = change_protection(&tlb, vma, addr, end, cp_flags);
 	if (nr_updated > 0) {
 		count_vm_numa_events(NUMA_PTE_UPDATES, nr_updated);
 		count_memcg_events_mm(vma->vm_mm, NUMA_PTE_UPDATES, nr_updated);
diff --git a/mm/mprotect.c b/mm/mprotect.c
index 0c25c15aabb3..2bc2f5608114 100644
--- a/mm/mprotect.c
+++ b/mm/mprotect.c
@@ -330,7 +330,6 @@ static long change_pte_range(struct mmu_gather *tlb,
 	pte_t *pte, oldpte;
 	spinlock_t *ptl;
 	long pages = 0;
-	bool is_private_single_threaded;
 	bool prot_numa = cp_flags & MM_CP_PROT_NUMA;
 	bool uffd_rwp = cp_flags & MM_CP_UFFD_RWP;
 	bool uffd_wp = cp_flags & MM_CP_UFFD_WP;
@@ -341,9 +340,6 @@ static long change_pte_range(struct mmu_gather *tlb,
 	if (!pte)
 		return -EAGAIN;
 
-	if (prot_numa)
-		is_private_single_threaded = vma_is_single_threaded_private(vma);
-
 	flush_tlb_batched_pending(vma->vm_mm);
 	lazy_mmu_mode_enable();
 	do {
@@ -378,8 +374,7 @@ static long change_pte_range(struct mmu_gather *tlb,
 			 * must set protnone regardless of NUMA placement.
 			 */
 			if (prot_numa &&
-			    !folio_can_map_prot_numa(folio, vma,
-						is_private_single_threaded)) {
+			    !folio_can_map_prot_numa(folio, vma, cp_flags)) {
 
 				/* determine batch to skip */
 				nr_ptes = mprotect_folio_pte_batch(folio,
-- 
2.56.1


