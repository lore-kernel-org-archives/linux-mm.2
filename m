Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C2A5C606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 13:12:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AdCK4ERN
Received: by kanga.kvack.org (Postfix)
	id EDC3D6B05B4; Tue,  1 Dec 2026 08:12:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EB2CC6B05B5; Tue,  1 Dec 2026 08:12:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DA1D16B05B6; Tue,  1 Dec 2026 08:12:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BBAA26B05B4
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 08:12:51 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 506DC80E2E
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 13:12:51 +0000 (UTC)
X-FDA: 85495454142.20.6D321A5
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	by imf19.hostedemail.com (Postfix) with ESMTP id 510661A0010
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 13:12:49 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=AdCK4ERN;
	spf=pass (imf19.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.210.169 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796130769;
	b=DpZV1QJLnXL2FvBgMT7R2jrI9Z7Mr6vynZA6yOrkEWtdTRQFySOYLvxRss7PkM5NHr/wf9
	UuDw54mzVgRGOvqLLrZjX33fBpypClb0k3WzN0C/byf5basu3gGiN2B4BWPNp6V5CfBX0P
	uC1B421zm5K76FalM46Unlg5Zh4veaE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796130769;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lc+36bSD3STqREm468HkZT5k/sqv0j74mdRVDRSC/Bo=;
	b=Ny5uqPnjrX0lV2ea1+KJTfkCevnes7iJQnKY1GvDV550l461PhzLWqgh2keobvIC+LT7go
	i3cdu2jhZi2s6QlKKmKF90zLvtBRtVWzkQm8k/Kq5nCgB4Apgm0dKUYoa0nTqJNzxx+Cz7
	k/ob0Cag2i51BSZZ0B7EAcDRIFgURhA=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=AdCK4ERN;
	spf=pass (imf19.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.210.169 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8bed7a8c7a1so855786b3a.3
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 05:12:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796130768; x=1796735568; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lc+36bSD3STqREm468HkZT5k/sqv0j74mdRVDRSC/Bo=;
        b=AdCK4ERN6A1dUSqFGVVjDmcADY1tJuHdrRQP/JFNu7xBK2tiEYPSv5vaIpVXajW/6A
         KAhuPGNhF9q98TdCA66YYCwNtXp0eZeF713ssSOvlHQQ5px9d54umPVKcLEqLnAoUDSx
         uytcdbUlHVk73lwGI3rwQ96j5d4WsSmGzErEwqH+RpRhCqG4uFoIku+F9bmhXLBUeh7y
         OeW31D6RCjXFYNErpKpxc9kZcRE8wM9o8s8Vl+12gENi6TwyEodMUGnUiVaLGte8Fitr
         9u+NEEA77+63p1AQ+66ZTk7TZF53M3IJlG+U5fKAVz2tcC6CBVVs8/U/qOUDmNvGa1QQ
         kU4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796130768; x=1796735568;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lc+36bSD3STqREm468HkZT5k/sqv0j74mdRVDRSC/Bo=;
        b=Uznrhf7R99w3LAqf+EgzX5fmP0q90xgc7fnUPjjj9SC/ATPlwXRg27zklAoBGugtwU
         K7DfwhCjIxlPn9paQCABqa1zwDZM9T09bro9yeWp3L+iinoh+NZPYSs8AAB0VS7bSpaU
         W/x7CJQfLWGL0Kn1aX7FfyxPxBxuhK4dDTNaTyFZDAzbnupG+JPre0lTEDQ7jGkdipiC
         rbWDExhfgemoidgSYulD+vdgzHA+eGHP4ImpKgFVi/4mjDcAy+MkEJNIg0ECTUwIO5YU
         SkETfnp1cfUIJuztXNQswVbE0+WcRsrYjqzqb8+E0OKMhUFelkL4HlTHjqnECxR+b9wi
         OcGw==
X-Forwarded-Encrypted: i=1; AL+hErEJ6EnHO9cMzyu+1/KnW1s2CERMJVx/LYTcRP22kHO/NL4rfYpPjcfZ8Q2EcsTaokLG3m+ZcyAzLg==@kvack.org
X-Gm-Message-State: APuU4Z/p88+RLXFt59ZWY07irC4i/46uUCKCwgYWvrRRxOvxC4EQqVPO
	YvYJui8R671gF2Lc0FfvRc+9IhYV2G5WVSUe0qMEGyGduJcJ3oy9PKEq
X-Gm-Gg: AZFdTZcuD7rP8E1TNS002LKL9qkBYdNkRTteu7ICjSM6FRDD0/uA0juvxhU/yw6/rsL
	id6CjCe7dwoz6/btdh1BvZoyciT7b4I0lNhHQX0QFY3bdkUZZqUAYJU9xA3dUagGXHpjtDMOzGU
	kn4IGKF7H/Lj2QJepKfEEeKixsBkPHpMnzb6DCCY+qTWBV3KSAIpqRWC9rsx1xCixhqhtEmAIue
	GAc8+0h4LGgQhP/vlzwTfs85lDqrkjbwhhphiCRSuNp9VmuDFM0QT+suegEbrxA1/gHyuiUDWWW
	S4/F9q9M5Aqb65iqWyK4Id7TiUVmqi7/XEUV1Za4G2iobugCMe4YuiPu4wUoj920GN782xIpI8P
	5WriF4hUB/JFYPbXKoNp1AH3tQC2rf6nc1qD5Pp5M1+iMVfWrLy2XkgIJreDS9UQPQB+lwAxPfk
	XKuN48PEnjJroJ8m5ZWARKhOHaOlwW4yeBqyoUpRwUrhyLh6xz9nUjcJkbN+3PaT1q+tKjDDY4q
	RFchsIVXcQ4mHAdZQklVegI5+ueWAm44uoDsrL01Lt4ciULa7Up1F65JOns2cGu+m1/J+K2f0ss
	AOmvyummvesQgpeOcvdF3ZdV7GNuoxNB/RuR1R2bm2T/bRirnv8P+Zcu+b/oSeKcILJc
X-Received: by 2002:a17:903:32ca:b0:2e9:5c29:9955 with SMTP id d9443c01a7336-2f03f1e871amr610192015ad.4.1796130767727;
        Tue, 01 Dec 2026 05:12:47 -0800 (PST)
Received: from localhost.localdomain ([129.126.148.243])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0fe7f9d1asm84313995ad.54.2026.12.01.05.12.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:12:47 -0800 (PST)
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
Subject: [RFC PATCH 1/5] mm/mmap_lock: add vma_start_read_rcu() helper
Date: Tue,  1 Dec 2026 21:11:31 +0800
Message-Id: <20261201131135.2914944-2-hanchuanhua@xiaomi.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201131135.2914944-1-hanchuanhua@xiaomi.com>
References: <20261201131135.2914944-1-hanchuanhua@xiaomi.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 510661A0010
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: 6soopgeq4ueqyyw33re9866eg48bwjdx
X-HE-Tag: 1796130769-111008
X-HE-Meta: U2FsdGVkX1+ThOghAJOOz6lkRlvivZDmVWL74OtugoIgBMqQqh3SRmcH9sl5PpTYW18VSoeQLrWpJin0UjYOpZg55Ms0i+b0m8lHfbOs2V5LbmjpiU9lFE44GtEW8JZ8guFlPuDtvwH4OJFXc16bOBtr9GyYkb+VlJkE8QHEkmtwY+J4Manan9Jx5OtN4GVbJ7kY+Lnf8a+GVaOsUEjKu6xfbhzvojOtC5KEYs3UUEu25KZ6fCkeGaP7dJxdmegePHXCisbSImF3pxl5R+yLM7Z7LKCvoePEOdSQW8PbD8in31rgGA+zHxj8UiNlNF5nz7WL7c3q/3eRvtr2AsU3POPmAqPNhUZ2ECY5dpq+e9Jm4p++X4Ysx/bCNmrEm9FguMZQKJ68xLXoP0AcQwWhYWmSyTrVE1/eQ36Hrue70Np9dFx2oKB2LMitLt+EI2las5Tmxe6Spj/MaGsQ1jV6YHZxIdpYO7kFCTQokCSZslEZhsplbw57Qr6lfSIbuI3R/iIE+AKBEWBYGmh5UfDs7qfh7C3Ig7ZXwUkco2bMwYb74ctaQ+qwbNenvSq7sxDgFJdKhF7X5IScsQn/gZY+9CNioYeV1aauM1biNQZ8HALAew9A26GMRmLnsmB2fAxb88PXuXFFgJb4JN/9kILzqN77OwXTo/Zga53VprSHlHG6cZFRGZYahTIVta8kRfyMfzPxe2lvWZg8TXvHjW/jrdCx+QYIcg7V0yVNjKRcblzkACCXXzLoQju0D1UWXaZbBW+kyZbUS2jHLQv0kGg5B/ijeH2lxTPIg9NXo5CZEp9oYiTizSRUV295Ctp5eNKIxzN6gTBjUpbriPzsBrVjyXcKn8IChe43rmdegrB3fcQUjwoPYsbz45epgCvsEl2kH2xz/F+0jYkhbi7oR22Jxlt6LKDFCQXQNcMnV+3lzHuLrK21h5bLwhjODxurTlFacGKPcGv0rfQ1D7PayE4
 6elsebqF
 3uwYwCxieNSiKmqXEpDYuXLJ/wEOug3sXrBnwALrFBFvWlq9owqSTMffwOvVWp8MpWflUi+jPVmauAYSlwGvfLx8DSaEP6NU362jnh677OlBdcVZ9DhVpeaDbCXT32DokvJvxGg5drgiwxpKahFH5z18iOIuMu9WLULfJJrpPP54UQ+5OMUuDOIPChWLq5F3dQNK2Q0tOEZMshoRXken4pAICWJorPF6qhybwyDVtfpft3OGqMmv2cShrhq2tIeYNqyMYnFwWdLkp6IcUk03ftmxjwanb+u1ubKIDvAgGs/7IS7WNP4cew/85DPODw9v642Ldr4VjC8j/ZXxq0gMkSQhoW7+PCkmq8xwkHXhprfH82mNnhsqzpbGHOSdGXm3nTjzXEaC0RdSLJzsaGe+l5M28xKnHjC5wFj6jW37JWKDcQiX872keAwvjhqQUvQkqJJjHpZBl+0MSpXFEzDhKuy1nkV2kB7M4Q43X7XXyza2aAgx/EzrZ1wS28/6kQ2aj3Keebm1yziQYnQDMSiUmjRx4C1g1KDuukoWj56uXAe+ubLXhddOjuBU6KHvb4alfben0sDV0pL98voOJ9VHggpAg6ol0TQ7C4NRax57isit6AbSlNEp+F++MPCslajFKYLcIG0pDHyUoLW98rlrFgSaHuEr8vhw8wgKl
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A later patch makes the MGLRU aging walk lock VMAs one at a time instead
of holding mmap_lock for the whole mm. The walk only tries to read-lock
each VMA it finds under RCU, and skips the VMA if its lock is held for
write, rather than waiting for the writer. It does so in two places:

 - While iterating the VMA tree under RCU.

 - While holding a PTE lock, inside the RCU read side critical section
   of pte_offset_map(), to hand the VMA lock off to the next VMA in
   the same PTE table without dropping the PTE lock. Waiting there
   could deadlock: a writer such as mprotect() takes the PTE lock
   after the VMA write lock.

vma_start_read() does not fit the second place, and is awkward in the
first. When it fails, it leaves the RCU read side critical section,
which the PTE table mapped by pte_offset_map() depends on, and the
iteration has to look the next VMA up again. If the VMA has been
recycled for another mm, it also mmdrop()s that mm, and __mmdrop() is
heavy enough that vma_start_read() already defers it until after RCU;
it should not run under a PTE lock either. lock_vma_under_rcu() and
lock_next_vma() build on vma_start_read() and, on failure, retry or
fall back to mmap_lock. The walk cannot open code the locking, which
relies on helpers private to mm/mmap_lock.c.

Move the body of vma_start_read() into __vma_start_read(), which stays
in the RCU read side critical section and returns the other mm through
@drop_mm instead of dropping it, and rebuild vma_start_read() on top
of it with the same behavior.

Add vma_start_read_rcu() on top of __vma_start_read(). It returns NULL
both when the VMA cannot be locked and when it is detached, since the
walk skips it either way. The caller mmdrop()s the mm returned in
@drop_mm after dropping its spinlocks and leaving RCU, and, as with
any VMA found under RCU, checks that the locked VMA still covers the
range it expects.

No functional change.

Signed-off-by: Chuanhua Han <hanchuanhua@xiaomi.com>
---
 include/linux/mmap_lock.h |  3 ++
 mm/mmap_lock.c            | 75 ++++++++++++++++++++++++++++-----------
 2 files changed, 58 insertions(+), 20 deletions(-)

diff --git a/include/linux/mmap_lock.h b/include/linux/mmap_lock.h
index bada7a03ddf4..04bab16e3de2 100644
--- a/include/linux/mmap_lock.h
+++ b/include/linux/mmap_lock.h
@@ -536,6 +536,9 @@ static inline void vma_mark_detached(struct vm_area_struct *vma)
 
 struct vm_area_struct *lock_vma_under_rcu(struct mm_struct *mm,
 					  unsigned long address);
+struct vm_area_struct *vma_start_read_rcu(struct mm_struct *mm,
+					  struct vm_area_struct *vma,
+					  struct mm_struct **drop_mm);
 
 static inline void vma_rcu_iter_init(struct vma_rcu_iter *rvmi,
 		struct mm_struct *mm, struct vma_iterator *vmi,
diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
index 073c5125b424..028a41d6804a 100644
--- a/mm/mmap_lock.c
+++ b/mm/mmap_lock.c
@@ -220,11 +220,13 @@ static bool vma_seqcount_is_write_locked(unsigned int vma_seq, unsigned int mm_s
  * Returns the vma on success, NULL on failure to lock and EAGAIN if vma got
  * detached.
  *
- * IMPORTANT: RCU lock must be held upon entering the function, but upon error
- *            IT IS RELEASED. The caller must handle this correctly.
+ * RCU lock must be held, and is kept held. The function does not sleep. If the
+ * vma got attached to another mm, that mm is grabbed and returned in @drop_mm,
+ * and the caller must mmdrop() it, outside the RCU read side critical section.
  */
-static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
-					     struct vm_area_struct *vma)
+static struct vm_area_struct *__vma_start_read(struct mm_struct *mm,
+					       struct vm_area_struct *vma,
+					       struct mm_struct **drop_mm)
 {
 	unsigned int vma_seq;
 	unsigned int mm_seq;
@@ -232,6 +234,7 @@ static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
 	int oldcnt;
 
 	RCU_LOCKDEP_WARN(!rcu_read_lock_held(), "no rcu lock held");
+	*drop_mm = NULL;
 	/*
 	 * Check before locking. A race might cause false locked result.
 	 * We can use READ_ONCE() for the mm_lock_seq here, and don't need
@@ -241,10 +244,8 @@ static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
 	 */
 	vma_seq = READ_ONCE(vma->vm_lock_seq);
 	mm_seq = READ_ONCE(mm->mm_lock_seq.sequence);
-	if (vma_seqcount_is_write_locked(vma_seq, mm_seq)) {
-		vma = NULL;
-		goto err;
-	}
+	if (vma_seqcount_is_write_locked(vma_seq, mm_seq))
+		return NULL;
 
 	/*
 	 * If VM_REFCNT_EXCLUDE_READERS_FLAG is set,
@@ -257,8 +258,7 @@ static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
 	if (unlikely(!__refcount_inc_not_zero_limited_acquire(&vma->vm_refcnt, &oldcnt,
 							      VM_REFCNT_LIMIT))) {
 		/* return EAGAIN if vma got detached from under us */
-		vma = oldcnt ? NULL : ERR_PTR(-EAGAIN);
-		goto err;
+		return oldcnt ? NULL : ERR_PTR(-EAGAIN);
 	}
 
 	__vma_lockdep_acquire_read(vma);
@@ -288,14 +288,9 @@ static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
 	mm_seq = raw_read_seqcount(&mm->mm_lock_seq);
 	if (unlikely(vma_seqcount_is_write_locked(vma_seq, mm_seq))) {
 		vma_refcount_put(vma);
-		vma = NULL;
-		goto err;
+		return NULL;
 	}
 
-	return vma;
-err:
-	rcu_read_unlock();
-
 	return vma;
 err_unstable:
 	/*
@@ -305,16 +300,56 @@ static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
 	 * releasing vma->vm_refcnt.
 	 */
 	other_mm = vma->vm_mm; /* use a copy as vma can be freed after we drop vm_refcnt */
-
-	/* __mmdrop() is a heavy operation, do it after dropping RCU lock. */
-	rcu_read_unlock();
 	mmgrab(other_mm);
 	vma_refcount_put(vma);
-	mmdrop(other_mm);
+	/* __mmdrop() is a heavy operation, leave it to the caller. */
+	*drop_mm = other_mm;
 
 	return NULL;
 }
 
+/*
+ * As __vma_start_read(), but upon error the RCU lock IS RELEASED. The caller
+ * must handle this correctly.
+ */
+static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
+					     struct vm_area_struct *vma)
+{
+	struct mm_struct *drop_mm;
+
+	vma = __vma_start_read(mm, vma, &drop_mm);
+	if (IS_ERR_OR_NULL(vma)) {
+		rcu_read_unlock();
+		if (drop_mm)
+			mmdrop(drop_mm);
+	}
+
+	return vma;
+}
+
+/**
+ * vma_start_read_rcu() - Read-lock a VMA found under RCU, staying under RCU.
+ * @mm: the mm_struct the VMA is expected to belong to
+ * @vma: the VMA, found under the RCU lock held by the caller
+ * @drop_mm: set to an mm the caller must mmdrop() after dropping its spinlocks
+ *           and leaving the RCU read side critical section, or NULL
+ *
+ * Unlike vma_start_read(), this does not leave the RCU read side critical
+ * section on failure, nor mmdrop() a recycled VMA's mm, so it may be called
+ * with a spinlock, e.g., a page table lock, held. Failures are not retried.
+ *
+ * Return: @vma read-locked, or NULL if it could not be locked or got detached.
+ * The caller must check that the VMA still covers the range it expects.
+ */
+struct vm_area_struct *vma_start_read_rcu(struct mm_struct *mm,
+					  struct vm_area_struct *vma,
+					  struct mm_struct **drop_mm)
+{
+	vma = __vma_start_read(mm, vma, drop_mm);
+
+	return IS_ERR(vma) ? NULL : vma;
+}
+
 /*
  * Lookup and lock a VMA under RCU protection. Returned VMA is guaranteed to be
  * stable and not isolated. If the VMA is not found or is being modified the
-- 
2.34.1


