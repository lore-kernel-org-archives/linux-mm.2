Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0B6E8606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 13:13:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CSDDYHaG
Received: by kanga.kvack.org (Postfix)
	id 985856B05B9; Tue,  1 Dec 2026 08:13:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 95D5A6B05BA; Tue,  1 Dec 2026 08:13:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 872DA6B05BB; Tue,  1 Dec 2026 08:13:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 601536B05B9
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 08:13:29 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 80E60140E72
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 13:13:28 +0000 (UTC)
X-FDA: 85495455696.20.BF2ABE3
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	by imf24.hostedemail.com (Postfix) with ESMTP id 8EE9C180004
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 13:13:26 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=CSDDYHaG;
	spf=pass (imf24.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.214.180 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796130806;
	b=yCZeUwc1yHga0jwbi1yoV2/AFS9KvaHu4lt1HYiQ8TCUkDgx7If7JyeHhqTTntF3oV8MZV
	SX2zH8oVip9OYOxJIOZJ1T6D3vRNlhio/Ga7M+Qg3d6VwvEfXykTlSa05oxlIC6fA08OH5
	DDJqjRz1l31LCsukOHXY76jtW59xBsc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796130806;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IVKyLrZI6JMQt8oGa13vFgNeGdWjtvavpSlL0LSUrV4=;
	b=YlMkYlsbnqu6ilXPtryOZvEY7pEBlgjcrXkfBVG6Jy/5N4IY/mdRqLmnGb5QRxZLbJwkLp
	Ng1ee3tavfrlLCpM8rtD0WCApBLje2bcJX1ee47OEIBaAqUEfdBln/qRerpya9DyXUwRv3
	kfpiObQbDUGSFysH2IRYeyYznROPG0c=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=CSDDYHaG;
	spf=pass (imf24.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.214.180 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f11b4d6484so5453285ad.3
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 05:13:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796130805; x=1796735605; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IVKyLrZI6JMQt8oGa13vFgNeGdWjtvavpSlL0LSUrV4=;
        b=CSDDYHaGeFLZ1E7AU4DQLNETHfAVyhVUZLC45BqFzZKE+jMLU7zVUC7rgshz5eDh81
         3oRYVQ3wZqgxs9oFkr6zQHMdy2f3eTSKcw93smkm9rpxPg6bM53N6ZBAIBZq7pb0+LUK
         KHYfBwB/yaILVOpYM100lPRta6IlQ1biwY7bHWxNS9lQ2Bs3IFYDcS9w3ttuOe6+3zv5
         rk9KtoqkfkBq5J3JoJCCk0OAriOYBDHjEuz4sGkSYDBw/t71Apd+Ng55rRantlLZUSLP
         49VYnZ07RHS7JrvCJRTv1xzGbxwd+s2YdsevlBJBE2Kc632Ef/d8Uw4JjhH8vJWh2+v1
         /30g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796130805; x=1796735605;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IVKyLrZI6JMQt8oGa13vFgNeGdWjtvavpSlL0LSUrV4=;
        b=QWoT6XVbPzjWf/rQCsLhekUrKrTs/GJzpww2j/l9SA8YsvHd83FPqmQwfKs8KxiX1W
         O4X+VbTiDQkEx+6zdMgiKmmWuhTRrkm2ub8xIiSRRh7QxK+8evhozQ4ZFhC54I/RTPCU
         S7fS4OBnTElFTTbQtKtHKVJGGtEyMezCtvWjxhNgdgsXU/PCDbC2x4Ay9ZiB4awn+a7w
         FnVYYtiS6Dbh0J6ShNoiJMQwgKrcFwVty00wrxmZSSstKZOiq0mSF3cQeb4XVozIw3ID
         r4b3MeRyOW9qgIuFclv4AZd9OUcB8+O5n4o1LctqDsmgEr7b2Ca9LMnt9YcEyYItpnDh
         dqXg==
X-Forwarded-Encrypted: i=1; AL+hErEd2fsZDDMKGLWzucjtu0GF5HHxCT+igvsu1nvscHlkRPcltFtfJ+DAleyG12zZB83IzCuQEmBXmA==@kvack.org
X-Gm-Message-State: APuU4Z+zt83Qfl/oDLNGWx/8CYgOUnftMc79N2Yj1jWy2zLczM7jzx9y
	UUTEeE2V6zYbwTuzxLnTpR48Nek2++QFHYlEaUBtUYAT4CwfPaPeFPpv
X-Gm-Gg: AZFdTZcsYSTgRcyDdZn8zz6r7Cf6wY9dqCxOS1OGVahmYMLvNksKvbpliK6ROB6RgDn
	aIxzrdufYNlU7w74pjWtzRhGuuHBOhj1cS0KCTkCYWMPH4GMM3c1XqbDYqDk5dBkpJd5SplnAnc
	WrU44+hrsp9OVtD/wK/1FQKMo57IJcILTcXPAxlpZkHcfPf+Ha9eseR+SjxoXG9vp1a5ZHVL3YN
	6SP+0sgWqU7WWr4m0BmUXuLG/bntM0inkVKw9f8JC3HIDHUbWbEKtNt2OI35f+TGLWwH0nGXrCX
	b3JLGyEMosl8J1vLKOQFNfbs3ARIP3Ici5zh67882nZ+y8C7bRbCeITzI1D0eevnVB/ckevpzGI
	OhGjXudyP7EOiLGALKePueBeb8MK4QYaeJpTbl2KjUwtddmKrklMoFPMayVqGMARLxhtQAVS05Y
	RKEQdztXRzPm2TNXsVz0cg7uz/rU3Mujoz0RpLizeZ51DySRsXNjSbBpPdxrmXuVL9SHokj0rz4
	awO91VEAMb5Md8pH1fD0IkGac+zNxpfuaOwsHRJV3vRURa4wJHreabX8QBvWgGEPqawPYkBkacB
	bupJalQYMAEOhEAPGqP2CJ2VOgSQNz9s3ZcQyN3ubAjkLS0=
X-Received: by 2002:a17:902:ef45:b0:2ef:d8ce:83e6 with SMTP id d9443c01a7336-2f03edf6f5cmr584101895ad.0.1796130805288;
        Tue, 01 Dec 2026 05:13:25 -0800 (PST)
Received: from localhost.localdomain ([129.126.148.243])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0fe7f9d1asm84313995ad.54.2026.12.01.05.13.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:13:24 -0800 (PST)
From: Chuanhua Han <hanchuanhua802@gmail.com>
X-Google-Original-From: Chuanhua Han <hanchuanhua@xiaomi.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org
Cc: Kairui Song <kasong@tencent.com>,
	Barry Song <baohua@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Pedro Falcato <pfalcato@suse.de>,
	Jann Horn <jannh@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org,
	Michal Hocko <mhocko@kernel.org>,
	Matthew Wilcox <willy@infradead.org>,
	Yu Zhao <yuzhao@google.com>,
	Kalesh Singh <kaleshsingh@google.com>,
	Hugh Dickins <hughd@google.com>,
	Ridong Chen <ridong.chen@linux.dev>,
	linux-kernel@vger.kernel.org,
	Chuanhua Han <hanchuanhua802@gmail.com>,
	Chuanhua Han <hanchuanhua@xiaomi.com>
Subject: [RFC PATCH 4/5] mm/mglru: hand off VMA locks without dropping the PTE lock
Date: Tue,  1 Dec 2026 21:11:34 +0800
Message-Id: <20261201131135.2914944-5-hanchuanhua@xiaomi.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201131135.2914944-1-hanchuanhua@xiaomi.com>
References: <20261201131135.2914944-1-hanchuanhua@xiaomi.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 8EE9C180004
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: 1pazesj8uocrd8o1idjxjwm3fyi6z4pq
X-HE-Tag: 1796130806-846557
X-HE-Meta: U2FsdGVkX1+ckhHbJ6xZqX9j1V2tiQwQ6CFhODNYTovAceeQHH/JSuBCIrmvaqKaQWsO7x0B/uSVH0m+pcgSNwfH64hM6j6QMhMehm0aiJro4kWrERmxP6bAhf6iPj7+63r7FzL6FAAWMFRBb9fhZzs2/A7NHDlul9x8wwLE06p9p/nOxfogP3DzQWcJH33maYhk1kK+eof/Zv9tBDHsihib4JTUucqAkwbzvHtaigAyf//MqeEOBaaVqXyrFTilsg0MnGybO6KK9ZLAsH2EfKlB64ZCJa3FlAppoh7p727k4EvHlNi2dxTVoJewOH0fen68YcwxHLPR1hyjRgjF8nZF6Wd1Uyro2p1EKAqIYzUME0XECI/zloG8aa7gj7+aMwIrgj7uE2D7yNL5lJ8KXC/YliDqsUcrXKHPhHAJuOsTLGURQGWd+TV+wl5NKcvmU1vbBCt0j64ATsFZAG+yen8z5x2/YPNVimWpMwQwlq7uqDlCrticPOiPgWROZ+dIW/VDf2cgjLwpNp3u1Y+cKKg6XfWpkGSwtcbUL+M3ZgVnDH8+fcy03OlG2LZcyUdgfYgN80cAEIYSckmWwAsTLvf6Wkkq3RLFoqdg4MY4oyVV4+URe1rXJvkWVjuNKgswIiH+5L01HR1oFRnZTee+FEI/7DWkpFQ18I4W5U72q5a3l6+xI3yfUkBqlBuef3I72cQmOLrR1hXXiAeqoCtnYq8cIoJfY8A1KqJ1AeqWM66p3YLNlK1TzD+6R4yhPmriUfI8S6P+/85oqOL6FordBmebbd00EGY/nFz04nqkquHiSYh0URZSdOOqPc18OTVW+tRA5YyR2DrqyBUYsoxHbmRLgAoyhD3NZwQtuluvBjJ4e8YQLmE8c7EE0pTs0eeP7WdDaDWcyQlKjieewz2WNnHkdjYYYaSN73/tqksRQZT02kbQg0b8QyMfNyiKtP9uGUGGXEo8eOt4j+O+15q
 RnOC8ERs
 /crYdsPJ8hCq+wo62EIbsBq0FGiA+y8AZhPctABMXwK3IJii7tv2ENHtxx3f9mDsUxoTVNnAWwueQHtmm5rUyQwkmOjyn/cTwlYWOTTZl3o8rey0ef8mPCzmNHRvKp984KukaElhWZ2qcrKWx+k3LTKicprM8sDLM5MpeiNpZC08py1E2jZzBxZ3hqSGae4xc3n/cojhupeXhaNCD++qUoWTfI7H0yMcnmpNXg3PasWzTDGBg9K2FaQCn+DAuZPUKlx7TLFGNBNegukZSNfYV7rh+LztDLmkAbJyQ+/+KaiNTTHsRVxpKh966AM4+cfHSnjsCUAQZFOSs7fraVKsbyMbtekxGaMLxSZ20B1StCZ8oZmo/KUim5C02xyLbHhxW5GnilkQV2mHvsk3HVPVdAlW90JoHeVwmraTijoluefYUlYKmU7/Ps+F88jDKThd+VlGwpJYWr5Xcg90B5YSPsIVqfIgyMOlMI/CY1yc0PBiKPCUqdDsCAIp+VG7bT9QqPliPPSK1y/QMey0drD2JOEK7p6et4DfQ8YeN6ze7o7qrk9QH58TUld9Z/cu5jxZad7/uVO3rq9nBJnUD8GLJZExmG0Mc4UNCZKjbUKeZuIDN1D2MkTh2jv6FPoJZ+3oKBdP3A8htT3qwX6ri054odxDofWPMknMYypLJFfLDQqGeZsqKFAoV7EEp15E3yb/6XzmtG1CPYZyGh20=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Under mmap_lock, walk_pte_range() moved on to the next VMA in the same
PTE table while holding the PTE lock. Since the previous patch, it
drops the PTE lock at each such handoff, looks the next VMA up from
the root of the VMA tree, locks it, and then maps, locks and
revalidates the table again. Userspace allocators often map many
small adjacent VMAs, for example Scudo [1], the default allocator on
Android, so one PTE table can span many VMAs, and the walk pays this
for each of them.

In the worst case, 512 one-page VMAs in one PTE table, the walk does
little but hand off. On a Pixel 6, aging this layout takes about 40%
less time with this patch, about 220 ns less per VMA boundary.

The handoff does not need to drop the PTE lock:

 - The current VMA stays locked until the next one is, and the next
   one lies in the same PTE table, so munmap() cannot free the table,
   as at the other levels.

 - khugepaged collapses an anonymous PMD range under the write lock of
   the VMA that covers it, and collapse_pte_mapped_thp(),
   retract_page_tables() and MADV_DONTNEED with CONFIG_PT_RECLAIM take
   the PTE lock to clear the PMD entry, so none of them can free the
   table while the walk holds the current VMA lock and the PTE lock.

So keep the PTE lock, continue a VMA iterator from the current VMA
within the RCU read side critical section of pte_offset_map(), and
read-lock the next walkable VMA with vma_start_read_rcu() before
releasing the current one. A VMA that should_skip_vma() rejects is
unlocked right away: the table is protected by the lock of the
current VMA, not by the skipped one.

The lock is only tried, never waited for. A writer such as mprotect()
holds the VMA write lock and then takes the PTE lock in
change_pte_range(). If the walk waited for the VMA lock while holding
the PTE lock, the two would deadlock. A VMA that cannot be locked is
skipped, as at the other levels.

If the VMA was recycled for another mm, that mm must be dropped
outside the PTE lock and RCU. Fall back to the previous path in that
case: drop the PTE lock, mmdrop(), hand off, and map the table again.

[1] https://llvm.org/docs/ScudoHardenedAllocator.html

Signed-off-by: Chuanhua Han <hanchuanhua@xiaomi.com>
---
 mm/vmscan.c | 77 +++++++++++++++++++++++++++++++++++++++++++++++++----
 1 file changed, 72 insertions(+), 5 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 9235006442b6..34ddddab9935 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -3558,6 +3558,58 @@ static bool get_next_vma(unsigned long mask, unsigned long size,
 	return true;
 }
 
+/*
+ * PTE level variant of get_next_vma() that keeps the PTE lock, so the table
+ * needs no remap. The PTE lock pins the tables, so skipped VMAs are not kept
+ * locked, and the VMA lock is only tried, so it cannot deadlock against a writer.
+ *
+ * @vmi must be at *vm_end, and is only valid within the RCU read side
+ * critical section of pte_offset_map(). On success, it is left at the end
+ * of the VMA handed off to, where the next call continues.
+ *
+ * Return false if nothing is left, or if a recycled VMA left *drop_mm, which
+ * must be mmdrop()ed after dropping the PTE lock and leaving RCU.
+ */
+static bool get_next_vma_rcu(struct mm_walk *args, struct vma_iterator *vmi,
+			     unsigned long *vm_start, unsigned long *vm_end,
+			     struct mm_struct **drop_mm)
+{
+	struct lru_gen_mm_walk *walk = args->private;
+	unsigned long start = *vm_end;
+	unsigned long end = (*vm_start | ~PMD_MASK) + 1;
+	struct vm_area_struct *vma;
+
+	VM_WARN_ON_ONCE(walk->locked_vma != args->vma);
+
+	/*
+	 * Nothing is left in this PTE table, or this is the last table in the
+	 * address space and end wrapped to 0, which means no limit below. No
+	 * user memory lies in that table.
+	 */
+	if (!end || start >= end)
+		return false;
+
+	for (;;) {
+		vma = walk_trylock_next_vma_rcu(args->mm, vmi, start, end, drop_mm);
+		if (!vma)
+			return false;
+
+		if (!should_skip_vma(vma, walk))
+			break;
+
+		vma_end_read(vma);
+	}
+
+	vma_end_read(walk->locked_vma);
+	walk->locked_vma = vma;
+	args->vma = vma;
+
+	*vm_start = max(start, vma->vm_start);
+	*vm_end = min(end - 1, vma->vm_end - 1) + 1;
+
+	return true;
+}
+
 static unsigned long get_pte_pfn(pte_t pte, struct vm_area_struct *vma, unsigned long addr,
 				 struct pglist_data *pgdat)
 {
@@ -3674,6 +3726,8 @@ static bool walk_pte_range(pmd_t *pmd, unsigned long start, unsigned long end,
 	struct pglist_data *pgdat = lruvec_pgdat(walk->lruvec);
 	unsigned int nr;
 	pmd_t pmdval;
+	struct mm_struct *drop_mm = NULL;
+	struct vma_iterator vmi;
 
 remap:
 	pte = pte_offset_map_rw_nolock(args->mm, pmd, start & PMD_MASK, &pmdval, &ptl);
@@ -3690,7 +3744,11 @@ static bool walk_pte_range(pmd_t *pmd, unsigned long start, unsigned long end,
 		return false;
 	}
 
+	/* only valid in the RCU section of pte_offset_map(): reset on remap */
+	vma_iter_init(&vmi, args->mm, end);
+
 	lazy_mmu_mode_enable();
+restart:
 	for (i = pte_index(start), addr = start; addr != end; i += nr, addr += nr * PAGE_SIZE) {
 		unsigned long pfn;
 		struct folio *folio;
@@ -3738,16 +3796,25 @@ static bool walk_pte_range(pmd_t *pmd, unsigned long start, unsigned long end,
 	walk_update_folio(walk, args->vma, walk->lruvec, last, dirty);
 	last = NULL;
 
+	if (i < PTRS_PER_PTE &&
+	    get_next_vma_rcu(args, &vmi, &start, &end, &drop_mm))
+		goto restart;
+
 	lazy_mmu_mode_disable();
 	pte_unmap_unlock(pte, ptl);
 
 	/*
-	 * Hand the VMA lock off to the next VMA in this PTE table. The table
-	 * may be retracted while the PTE lock is not held: map it again.
+	 * The handoff above stopped at a recycled VMA. Drop its mm now that
+	 * neither the PTE lock nor RCU is held, then hand off and map the
+	 * table again, which may have been retracted meanwhile.
 	 */
-	if (i < PTRS_PER_PTE &&
-	    get_next_vma(PMD_MASK, PAGE_SIZE, args, &start, &end))
-		goto remap;
+	if (unlikely(drop_mm)) {
+		mmdrop(drop_mm);
+		drop_mm = NULL;
+
+		if (get_next_vma(PMD_MASK, PAGE_SIZE, args, &start, &end))
+			goto remap;
+	}
 
 	return suitable_to_scan(total, young);
 }
-- 
2.34.1


