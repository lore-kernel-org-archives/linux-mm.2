Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8219F606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 12:03:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m65ErEDW
Received: by kanga.kvack.org (Postfix)
	id 94A3D6B05B5; Thu, 17 Dec 2026 07:03:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8F2566B05B6; Thu, 17 Dec 2026 07:03:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 793766B05B7; Thu, 17 Dec 2026 07:03:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4F0CA6B05B5
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:03:30 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id DDB061C3414
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:03:29 +0000 (UTC)
X-FDA: 85553340138.11.E6C6061
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	by imf02.hostedemail.com (Postfix) with ESMTP id 0B3BD80018
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:03:27 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=m65ErEDW;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf02.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.216.42 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797509008;
	b=QBmL5+WQxowFK2Bsfi742QAnAPFFoi2IGTAJ7YGBNtGfDgoBA9yH6JnVDUey5wid1pr/CY
	4JgIsxw4g0PlzltlV8jMDinIarkhLlOxC9rhkV04hunPPYh4Ob8+Bykk2UWpVeMkGCzTLW
	ztEuknJz48+c6ZdP9gkmhFWJvjkHv6o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797509008;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=S0i7J18z61CzV/pUhNaMG6sMyCcQHXu5t+EswWxLky8=;
	b=inFMIqM6Fv0nrayI6XZSpXzTT+THNjLaN4r0QPVDewPuNYmyECcoYlu/7Mjhl5f0USBr8c
	ZshBYbMPfhhhunF2VMGhb3Z89mOhKi3srtKdrWN6ahVGFp/bMZwn+Dy2HtSQcyV+GDrQMn
	k8N+EEfTUNDtTRegVROVOj7co+Il+U8=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=m65ErEDW;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf02.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.216.42 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b9538fd000so121159a91.1
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:03:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797509007; x=1798113807; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S0i7J18z61CzV/pUhNaMG6sMyCcQHXu5t+EswWxLky8=;
        b=m65ErEDWnBty7SpQQw81rBuZCBpvTb7yw9gK++GVzcnmkoN9v14cUeE01OBvnv+w3w
         JRNCpCigGKN72rE5t31a7ocCLvZ1uM/Pj5EQTJTCplBFk514nn7bM9vN78HKM2Ic+wSw
         4vBffT1OzDsuANb7rPLBlTLsVelhgnKlltrrwrCq0SHNSj7DAxWtfyH9Ra4fqNQiblxL
         F9p9hm3BxpgiUj3B3aj7jYDW/EjwkwK5GtwEDfxDPdKVBM43zQDtHUX5ACHO0pq77PIS
         zqs0IvF9ZrOh9NF9RNRstKR+tIqvGe6PUWF6VH4wCqYoFxWIcJp6ILhUxFhELdjWBKkw
         1OOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797509007; x=1798113807;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S0i7J18z61CzV/pUhNaMG6sMyCcQHXu5t+EswWxLky8=;
        b=JcBEM9cLZqF4xTe3Xyv4Hp6qCFA9p4PfbSSVx/G4DykNYSDsy0ItWD/HWyfzPvXlWI
         eZxi0fwrq5TPL6mtEboVc08sNuQJ3hbSqyjW8JgpgMmQhLgrsBdUfoEsUPQ5c1sOikWH
         gAL0sH6cow/Eg599E/OjtJj9cpd3fPy1/uz3LerBIMWnnonq9KN97C1Zxt2IXG+LVk+S
         qS8ccIVL7GZoROxqhAwR0b4khlwJSm3UfalSvE/xykNzBoxc2DIMVKdb94+fPcEHJFmX
         Cy8bL1HsIyUMKapSO6HEx7cfUif+bWO7AouM0u4cmNG5cPhX6mR/+3hpGZiy+z//XcMf
         TO9w==
X-Forwarded-Encrypted: i=1; AL+hErFN2CjfY8FbHNiNMt5RW1IRfrpxdvvYLGAFjmnsgGk/S1six1jCt7Ma3t6uSZ+/hxy46TsS49efYw==@kvack.org
X-Gm-Message-State: AB4q+uEkkJNtgDb2uyXwYC94VtCWTlx7P+v8W2DWoLrdAe1xFmOe6h5x
	g01/2f9p9QyR+lzg23mwoIzWwlGz9Igb2eGUU8FUPuSK+fRsRfmGdYUo
X-Gm-Gg: AZFdTZcGWkD2NZVm3p9L5HMWXzEBGbcbs/nzxlE6g5bwU98uYRWBtJRvFB5Q2VjBrHB
	1Ov9Yo+XYSx/wtCS8Ic5WYyXoC2AvX9QCDT0wAsYYykpdEGn8YjgXdKCCm1dRC9AU5Fg1adJUOe
	Qazd52PORKE3oh/B3aD8c6RVG1OaU2SE3yImkSmvAMS61Tm1HB3I5a57qf6Id0q8fSt7BjuYvp2
	af7L2kOpZ8TiyS8I6y7Aqm+oRwFxSm2jnQKKYMOpJpqsgvgXHe78ssh3WJkkc4bCWp4nI4cxmq6
	Sx1uo7EuFhOi7qxz0WXvupQ7gMrXv89l3IkPj2EihrIBPvSM22RBYZM/c7rVq6nwDMqnLWo3Wtm
	cM+qpuZR/A/nkev1Ya+nQpucgCF60vhV7AU4fQ3ol7PRmW9dHtJsFPAKNuOM3Cjj59WF9MPMrDi
	Gh7YXWovDUKY6oXdDPbB+EjhBEx+K3sxNX/LDD7vGCgm/42ZbL4Y/35MFRdLnNUisZomJvtrfOg
	t0ZDh2LcmaTcoBOu+xL4GZ1UZpQ4h9aEsx2V68XDnojaVFuAFwrkF5lbgpBvb80e1+j3FW+q8sl
	geY+p2nOL38pICoy1zP7mjiuhpTtiexW8HlEjkIPPIh57izyNWMVAVMFTmqDfx339RhlssclmGj
	ZsCKJF4O3
X-Received: by 2002:a17:90b:1802:b0:3b0:9a3e:bf8b with SMTP id 98e67ed59e1d1-3b97013b327mr2273638a91.6.1797509006795;
        Thu, 17 Dec 2026 04:03:26 -0800 (PST)
Received: from mi-ThinkCentre-M760t.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b9a35csm15400537a91.0.2026.12.17.04.03.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:03:26 -0800 (PST)
From: Chuanhua Han <hanchuanhua802@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org
Cc: Chuanhua Han <hanchuanhua@xiaomi.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Barry Song <baohua@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	David Hildenbrand <david@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Michal Hocko <mhocko@kernel.org>,
	Pedro Falcato <pfalcato@suse.de>,
	Jann Horn <jannh@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Matthew Wilcox <willy@infradead.org>,
	Yu Zhao <yuzhao@google.com>,
	Kalesh Singh <kaleshsingh@google.com>,
	Hugh Dickins <hughd@google.com>,
	Ridong Chen <ridong.chen@linux.dev>,
	Zicheng Wang <wangzicheng@honor.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v2 3/4] mm/mglru: hand off VMA locks without dropping the PTE lock
Date: Thu, 17 Dec 2026 20:02:20 +0800
Message-Id: <20261217120221.4124777-4-hanchuanhua802@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217120221.4124777-1-hanchuanhua802@gmail.com>
References: <20261217120221.4124777-1-hanchuanhua802@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 0B3BD80018
X-Stat-Signature: mfg8gay4tmpqac9z5q7jrqh57mfu3tms
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797509007-496268
X-HE-Meta: U2FsdGVkX1+4Hsc3EN5hEBJWbd/Y3y9Ro8z8mcnvF2T8cHwOzMlzl7f0BK8Xc53lW08FnLhj3oQ3zS3iTYlShRN3GSW951jFb0GuO9A1luaNqSRVAQc/g/ir+ybnSj9eVQss7jepE6Jo+S2KvFYUgOSxHJdhT/ZdBOS4e8+ZrRTn1wGh3Jic6Z8GUTKs9jTUAkV4BQ24EUtSOp1YFK9qleOUEagCGSYjrPZZMgljTnDkxgP25R/edU+XhQv8t0HNkLH70AmBpSQBQWu6cZxsXJCVSG3cbxAnY1WUnU9AfyRLYc8jEWCWXr6j+u2SIaBaNTvqtgZCUToiAVL3r5U+E8C++dbCSriH42kUfsEuAbpWKS4FxBq3btDyUNrfDs+Qwbw2HwqnPkPW5jyQIdwygUU5AwKnafWXp+pyYWk6bKnufrFqGWMFTjeD5ju0KJm9SNJoZi5C5SZFii0bXJ90d2k9STgCpaRf4bWs+AQWQIfbIOTbl/MGhWQ71hNhvpSRReE0wkImKNUJjuP+qXS8qf9qX6ry5+lQ58U/FcaOsN0iB3bcosx3uKQls3VB30zso4Gjc+56z4EU3vjK38sXUy01tAfkHV9Mhbn3UYTuk/tNNQ+QNc8SIxH/InRrgCSHEVsiOelkwLYRS/w+Q7v1DWshtv6BY/4cYhqnjkFqAgH/ZfL2vzncpH22snCaFGAlgiE7ckYVfR65bSIkCtBg1ijlVpvmjb3YhOjKFyF67ODdHM9FTawSvE16WqJ0qVPXjvFyVsx8LpzbqxgChG16fsEq4kbLugUVn7sUKDDOUOnOGHcBUbznN+iNRtt2VX6gLm/yadyq3B1ghu8FrPGU8c93OMA8puf6/P1/71rP2cW2XBzYcg+rtzewThuVCKt7CnQcg7WCwmv8Aqf3tp4tlyjUnRV1nc2uXUoDvTsYFrVA230FtVa3KLRAgQvTue24W1gTMd7dy9A0v6d9eoE
 iPp44Voq
 W8A0tHhNV2v+nMdoe1QuCxVjbaF6vHInEeqmQ7qB2UPWqaiPuuRqUX3xB+gvHHnOZQhk/+d0Ajj1Lg+DDFg+R4uvtrJF1Is2LH3ygJrraYsCsKJzL7mX0tBNosiu5PL7Gh7d+J2p6bZwu9zQUIbopSqbDySfhHjPXlOQvLo9Eq894uszHHdWuSfn5xuOwje6YuWlOxAY8O1onobtmItrs1AtObQRXbQZbcBLbFNdQBkXWpE4PP7+ORxQnDqQMDl+5udlb5wtSbABW383LsEY6+G2oMSnl94LOCb5slMsxzgkHmp+PhwSlDvdpJXBEJvZ3HLnD54o4YoWxpSRo81DOyClkzoMcZkFAEhkhIfGArZPBjEKpKiLg8BvFsS1GmhqPJg8s5q1a5+vWq3ZWeH1RFu6LzJGumNCMEQ6nr7vMzoK9YGpMmHhwy92Wq5wkMMqFCvkhZvYUC9TJLf09/FJuWpx4qs2DmJhen+X+iHnayLkOx7whg4C+UL9tJry7WO76H8JgYFABytr0A0Ce8nT0s5LvCQODzCkSIl0rjpn5b4frBMHdigMTD7Th0KWEpnTxs/t/sYlf1eCvUpv9Kqiun3//UlKrNtglrEVPjD5uN5u2Z7wjp9b12skvcjACmKtrBhPHZni/LO4dGiDdVb2V/DxC6ildyQNjxGUBYtzvuoR5Y5dbHCsnIBwJ6Geo1+6nrG7kwu0uMEYuiFXRW4Uh2ztiOnfeJ/+fBx7u5LFEIvPLYVI1H7vnz3icIw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chuanhua Han <hanchuanhua@xiaomi.com>

Under mmap_lock, walk_pte_range() moved on to the next VMA in the same
PTE table while holding the PTE lock. Since the previous patch, it
drops the PTE lock at each such handoff, looks the next VMA up from
the root of the VMA tree, locks it, and then maps, locks and
revalidates the table again. Userspace allocators often map many
small adjacent VMAs, for example Scudo [1], the default allocator on
Android, so one PTE table can span many VMAs, and the walk pays this
for each of them.

In the worst case, 512 one-page VMAs in one PTE table, the walk does
little but hand off. On x86_64, aging this layout takes 48 us with
this patch instead of 88 us with the previous patch alone, about
79 ns less per VMA boundary, as the handoff keeps the PTE lock and
continues the VMA iterator instead of searching the tree from the
root at each boundary. Aging 5000 VMAs of mixed sizes, as in an app,
takes about 5% less time, and the other layouts tested do not change
beyond run-to-run variation.

The handoff does not need to drop the PTE lock:

 - The current VMA stays locked until the next one is, and the next
   one lies in the same PTE table, so munmap() cannot free the table,
   as at the other levels.

 - khugepaged collapses an anonymous PMD range under the write lock of
   the VMA that covers it, and collapse_pte_mapped_thp(),
   retract_page_tables() and MADV_DONTNEED with CONFIG_PT_RECLAIM take
   the PTE lock to clear the PMD entry, so none of them can free the
   table while the walk holds the current VMA lock and the PTE lock.
   They also free it only after an RCU grace period, and the handoff
   runs in the RCU read side critical section of pte_offset_map().

So keep the PTE lock, continue a VMA iterator from the current VMA
within the RCU read side critical section of pte_offset_map(), and
read-lock the next walkable VMA with trylock_next_vma() before
releasing the current one. trylock_next_vma() keeps the RCU read
side critical section of pte_offset_map() held, along with the PTE
lock, and does not drop an mm synchronously when the VMA was recycled
for another mm, so it can be called under the PTE lock. A VMA that
should_skip_vma() rejects is unlocked right away: the table is
protected by the lock of the current VMA, not by the skipped one.

The lock is only tried, never waited for. A writer such as mprotect()
holds the VMA write lock and then takes the PTE lock in
change_pte_range(). If the walk waited for the VMA lock while holding
the PTE lock, the two would deadlock. A VMA that cannot be locked is
skipped, as at the other levels. If the address space changed under
the lookup, the handoff stops for this table instead of repeating the
lookup under the PTE lock.

[1] https://llvm.org/docs/ScudoHardenedAllocator.html

Signed-off-by: Chuanhua Han <hanchuanhua@xiaomi.com>
---
 mm/vmscan.c | 92 +++++++++++++++++++++++++++++++++++++++++++++++------
 1 file changed, 83 insertions(+), 9 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 11781fb1eb6d..5413b467b9fe 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -3850,6 +3850,80 @@ static bool get_next_vma(unsigned long mask, unsigned long size,
 	return true;
 }
 
+/*
+ * PTE level variant of get_next_vma() that keeps the PTE lock, so the table
+ * needs no remap. The PTE lock pins the tables, so skipped VMAs are not kept
+ * locked, and the VMA lock is only tried, so it cannot deadlock against a writer.
+ *
+ * trylock_next_vma() runs in the RCU read side critical section of
+ * pte_offset_map(), which stays held, along with the PTE lock.
+ *
+ * @rvmi is only valid within the RCU read side critical section of
+ * pte_offset_map(). On success, it is left at the VMA handed off to, where the
+ * next call continues.
+ *
+ * Return false if nothing is left, or if the address space changed under the
+ * lookup. In the latter case, the rest of the table is not walked this time,
+ * as for a VMA that cannot be locked.
+ */
+static bool get_next_vma_rcu(struct mm_walk *args, struct vma_rcu_iter *rvmi,
+			     unsigned long *vm_start, unsigned long *vm_end)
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
+		vma = trylock_next_vma(rvmi, start);
+		if (IS_ERR(vma)) {
+			if (PTR_ERR(vma) == -EAGAIN)
+				return false;
+
+			/* skip a VMA which cannot be locked */
+			start = vma_rcu_iter_last_end(rvmi);
+			if (start >= end)
+				return false;
+			continue;
+		}
+
+		if (!vma)
+			return false;
+
+		if (vma->vm_start >= end) {
+			vma_end_read(vma);
+			return false;
+		}
+
+		if (!should_skip_vma(vma, walk))
+			break;
+
+		start = vma->vm_end;
+		vma_end_read(vma);
+		if (start >= end)
+			return false;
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
@@ -3967,8 +4041,9 @@ static bool walk_pte_range(pmd_t *pmd, unsigned long start, unsigned long end,
 	struct pglist_data *pgdat = lruvec_pgdat(walk->lruvec);
 	unsigned int nr;
 	pmd_t pmdval;
+	struct vma_rcu_iter rvmi;
+	struct vma_iterator vmi;
 
-remap:
 	pte = pte_offset_map_rw_nolock(args->mm, pmd, start & PMD_MASK, &pmdval, &ptl);
 	if (!pte)
 		return false;
@@ -3983,7 +4058,11 @@ static bool walk_pte_range(pmd_t *pmd, unsigned long start, unsigned long end,
 		return false;
 	}
 
+	/* only valid in the RCU read side critical section of pte_offset_map() */
+	vma_rcu_iter_init(&rvmi, args->mm, &vmi, end);
+
 	lazy_mmu_mode_enable();
+restart:
 	for (i = pte_index(start), addr = start; addr != end; i += nr, addr += nr * PAGE_SIZE) {
 		unsigned long pfn;
 		struct folio *folio;
@@ -4031,17 +4110,12 @@ static bool walk_pte_range(pmd_t *pmd, unsigned long start, unsigned long end,
 	walk_update_folio(walk, args->vma, walk->lruvec, last, dirty);
 	last = NULL;
 
+	if (i < PTRS_PER_PTE && get_next_vma_rcu(args, &rvmi, &start, &end))
+		goto restart;
+
 	lazy_mmu_mode_disable();
 	pte_unmap_unlock(pte, ptl);
 
-	/*
-	 * Hand the VMA lock off to the next VMA in this PTE table. The table
-	 * may be retracted while the PTE lock is not held: map it again.
-	 */
-	if (i < PTRS_PER_PTE &&
-	    get_next_vma(PMD_MASK, PAGE_SIZE, args, &start, &end))
-		goto remap;
-
 	return suitable_to_scan(total, young);
 }
 
-- 
2.34.1


