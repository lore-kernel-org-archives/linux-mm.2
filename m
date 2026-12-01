Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EA5E3606A325
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 13:13:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZJ59IQGP
Received: by kanga.kvack.org (Postfix)
	id 196046B05B6; Tue,  1 Dec 2026 08:13:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 16DA96B05B7; Tue,  1 Dec 2026 08:13:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 082C86B05B8; Tue,  1 Dec 2026 08:13:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id CC5A66B05B6
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 08:13:03 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 68F8D1A0D5F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 13:13:03 +0000 (UTC)
X-FDA: 85495454646.20.877E438
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	by imf03.hostedemail.com (Postfix) with ESMTP id 7DA282000C
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 13:13:01 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ZJ59IQGP;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf03.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.214.180 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796130781;
	b=NGaNFCbYekt46XIH4KEyqxGeCtqCmwETIgg4OiZDCiEyRxYqB1gSy/WMd8SYj1XRNxn/Ln
	oncNnuCFTSMa2Sb7MbSXtqhD4nYkLcdZRsrCYj0HK46Z9aHq/kEZbHruLb8biCTpyIa3wZ
	WeiWKvF/ZJpGeLZaFfeS4WtTh/kiwAQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796130781;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GJlFoRhGh2Z2PomAq5aFne2UojXY8arsgJwsheP/ALY=;
	b=go242/LoKWmyuJi+3zwIBD+t0oSWT8/QQn09QNytUYNAdK65Ryp9gB+JfSBRKK6dX3ym6V
	gZ6TaisEuECacaTiiNCJ5r1AE8zBiR2WmmzxscQc24eBBm8IMMNFTXAsxM2YAjbKPsenHg
	+snOXOakC2eIGqJ2NBIjEL4QbnKAuPo=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ZJ59IQGP;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf03.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.214.180 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f0b8a221acso9080925ad.2
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 05:13:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796130780; x=1796735580; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GJlFoRhGh2Z2PomAq5aFne2UojXY8arsgJwsheP/ALY=;
        b=ZJ59IQGPBPjjJZuo+SFhi/r2qqmb8IxeYLoXzFNUovgTI4cdRz2qH1KRWcfx37EILh
         nWgTE84NQ28QR93kmZ+zYHMSDgTWYDApQa+8B2XMY5I3Qx68BVcoYdhrGtXZNvSqOXtS
         NGxljlVFmeZWwIQADAZEarmo/ZiKA0LkvnAj2I6HToEasJuKGEN9q+i+f+ub5aM6YkGi
         3pPB5r4JWw88TSxNZFch+DyCejy7RfMky6NcEn7y5h5zOTXxuaIOhReyBKELsoXRRNxX
         gUOx9t9PXwX1MYxWTANLUWVKp9i2EGefo8vwMfGKVAAHhdDY4dnk750jAFVH6U+vdb3J
         fvug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796130780; x=1796735580;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GJlFoRhGh2Z2PomAq5aFne2UojXY8arsgJwsheP/ALY=;
        b=XSeqiqWmQJlkXBcVAE1bUBIpA/x/YyCkybCd6BO/SWLt85CqPSno9PZ5KE+6J2uCt9
         pe/CJbYXQao8f0c9ThX6IgsHevOXUmPGLomf/BbGOI5+i/9aLXaTwyNTDou7ptltkGjr
         QJPHvOQHyb8nQyqk1NA14hpdoeg73uCcUMMROBnXQP8lZn549J4pc35rQAiYbCe5iu3N
         wbrZpsr935RwWXSfeozFLKipIP1rg0M0RJKFKfYYisz7Ve2fS2m1y67ce9I7ifuTFzsd
         FHeam+oQKoXGnmhtTBnKZ2BjwxaXTpMVRa4/oQvqJL3OEyRhUeogghZuVqHhrDohYz5J
         7EmQ==
X-Forwarded-Encrypted: i=1; AL+hErG/d3jtVU0yScz8jElB2WOS5AbJuxY/X8A5V0WeGM8ViGGUuBXl70jcLjwLFaUGfkq3+MLHVoSPVg==@kvack.org
X-Gm-Message-State: APuU4Z/fckIQ2li+3V6EjTKr+ARDlEWrI2MUARhyV5uqdXrLylchmCX+
	q0sle4PDdYcIF5VBAGNS3B4vM9RBn31mkCGcGsrXzIDM96x8/SZIWgX+aneOkQyy
X-Gm-Gg: AZFdTZdf2kjfqAfyebXjbRNyagaG1h5z4XHqoEpoSumTOvLYmhSzM+CmG5Zdl4aBGow
	WyKv8vPrt9IxrfoUKW/8f6QpehwTSdhi7iL8WZi39WZvrlnIj28RLDojHh4YAhBpaV9jPT8bNg5
	ypglYkZ0rWyaPazalwqzTRSxmUIiPskEEQSc5P+M0hmUepWZgCGO9Z9ziSznSJbBm2s3RhIr30N
	h1o0ea8g4PSH2YPvo/4N0StCdCxmk9oThBnRJKLxQCnIOXazAUuHGwRZ3U1FE8t8lcRX7ReyDFM
	xZ9BDwUohvE1OKIIERm5Is+mnXJMEngOPODFTPIsK/KZDIKIjm9d6PkrrLjgXTpuPgQXfeWhLLk
	qyFvIAw7sfABV+16b9SBhL7xTX0m5mWmdJp6yrtUVubWvzk8D+AimBa52yWIEeo9O/3jU9zvtk0
	j0g1WIRheMKQQJzN0jRst59Isx/YasCJlaSPiUCMfLT8bMxV91ZRyP1OWoBYIiffJXATGSZROaX
	YiV5kfUt/5DQ3Hi5z67CZ9V7YL8ykXKi9Dh4fkm7gw0kd2ZqvXCqWOPPllhfEQx4CnL8bBW4djh
	EGzNVWcOWr6i6tRiuYbzXUig69OWWCVcWZKssXGdEHO9zOygANeMnLG16x1Ehb49WLSS
X-Received: by 2002:a17:902:f70f:b0:2f0:3956:3a67 with SMTP id d9443c01a7336-2f03f113631mr613118325ad.1.1796130780194;
        Tue, 01 Dec 2026 05:13:00 -0800 (PST)
Received: from localhost.localdomain ([129.126.148.243])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0fe7f9d1asm84313995ad.54.2026.12.01.05.12.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:12:59 -0800 (PST)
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
Subject: [RFC PATCH 2/5] mm/mglru: split the VMA flag checks out of should_skip_vma()
Date: Tue,  1 Dec 2026 21:11:32 +0800
Message-Id: <20261201131135.2914944-3-hanchuanhua@xiaomi.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201131135.2914944-1-hanchuanhua@xiaomi.com>
References: <20261201131135.2914944-1-hanchuanhua@xiaomi.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 5d67b57np7z8qbpuqt96qzbhi1tycn37
X-Rspamd-Queue-Id: 7DA282000C
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796130781-663239
X-HE-Meta: U2FsdGVkX1987jb2w3DcmVDkcumItRXR0ZUFnmhMYCvWNrrVaN9ZxBPuXjAPaFZxDD8NyVdtsWTe2pHzl+jV2B6rfX9yYqHeSYTSBuVIxe5p5NHRTtoAsiDd5k9XDD+afkJrfg1608ABPSyV5xNdJWMamyy+VZcTsGLtEQz5wZdgyxs9XlzTqU2QEwwtaFlOSMGUYMV5vG0LWkUs5ulXEfmpn6YwZmfrqJPYWoucsQiQRJj2ME62rE+wL8FAzcNMZClO+AucKnoeFS7ByFYukTZWTNChsDRpS6m4zozciNc0ssjmGjEeOgR415t14m47lXLgxw17zjVSW1ySgaivLwO4rxYFRlBXjoT2YvYYZFFGqZAlMv9SybBnFKD++qOaTMDNTmzYzVrEqjM7NslI2DBzWNnpseWr8kbpZu0dBCGFVvyrzseEH+CQbyBAHzw59m4OR65J9XWF2XSEFXyfSQ395A2mEUmUuK/TbjyB2HC8hUCRHbjGSqm/brzafS9PpGYbb75C2Q58i6/n5XaD38vgOQYNArr3xO7V4iaofs6Ces6pRXo6OrDOG00nedmgM/PumvIYIpfQHTuqhZgVrlCUyMGFCaMmkTJeW1FrEQ3yEa8O/Gcm/NXCBqB2kTd9bwD6SYG0C9Z8N7e44blDmwiJ7PVfcSNIM4LImRqfoENrGEhpJZh5IrgAPytw7OLI54icomZRn6utHHV4GDT/7//PV4TT6FKXLP0W0QqoThVoRatJu6se+jQzip43b3aMoUdN6G4auOUbBj+PLmFkzGK89DJsTYsdpcHI0XMvQiQjj2ekoRsyD2xr8bqFgCunfxtjEWd8Yq8WrK1NrOlUFdOeF0sfTR9n7sFZ4Qee6dqmGpIe1EHQcLkt3u3r2+yXGb5wuCGymKvntGCqAxG0iSLB23zRB859xSMPnBXaI3u/Rh7bgcxCnDaOe+4BEjXfjlQGkM2fPpSaVbEssEK
 sshQzrsI
 s/McDmPB6BDThfzZYpOkH9I7rA1xFq5rOMG+IgZX9giP52JZBlo/71ks/lmQziIqqq7jipwVyYDkHc9+GSivYvrfKUpoob/wzRvk43FYXNlnmUtXMdrYFjKI+6ORqwdksWXAU9/ML02l3d7SEOCfFNYwPqkphhM7ikBoXcZoPIvlyY7Ahkx3W0wj0f0NxrADClEHx1/uYOeenBbwIb3FrFN3hDbzDvI6w+F2za+kBXS/kaIrkZPaQcYXeu2CVnH1gmeJBUkiaqhK/emDuYi7xQh7nFqD1Qxa1fvUsht5JEZaB7ZECTHCNktFZgWkW45ZwwcX052Rh2Na182q7yn04sTsXcynlD28yh8OxKAlLAl1Z7rz+eBO5C1PwIdi2wI0pJfqk5nkJsHWrfMfmwADAZHO6wO91/NjG4QdnXtMU+/l0RdoSuskCg3JpzbIN/y8T3SyHZnsEMx+NRGpK0mA6ZCD+T1DdWzT7evcICBlF32kNl+10IzrPtreYQOrr72d/n2JHCanujyYYR64g9lSGcEJt4hvGka/JN6Kww2BJK+z7bJA1DEJ3nr8PpnGD1O6B5sWIbMyO2yxP6/BsX1E7kgPQqM7w58utGuu0SEJXwnFvc81oy7+AZnaFcz9bVzGipy1SDGQbCVeU+ZLpbLN08tI6XBNFE8qckbpB
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In preparation for walking each mm under per-VMA locks, move the checks
that depend only on the VMA flags into should_skip_vma_flags(), so that
the walk can skip a VMA before trying to lock it, instead of locking and
unlocking VMAs it skips anyway.

Before the VMA is locked, its flags are the only field that is safe to
read. vm_area_cachep is SLAB_TYPESAFE_BY_RCU, so as long as the walk
stays in the RCU read side critical section in which it found the VMA,
the memory stays a vm_area_struct and the flags word can be read, though
the value may be stale. The checks that follow pointers, such as vm_file
and its mapping, need the VMA lock. A stale flags value only makes the
walk skip a VMA it could have walked, or try to lock one it will skip,
and should_skip_vma() checks the VMA again once it is locked.

vma_has_recency() tests both the flags and vm_file, and is also used by
the rmap path, so open code its two halves here instead of splitting the
shared helper.

Change should_skip_vma() to take the VMA and the walk, instead of the
(start, end, mm_walk) arguments of a test_walk callback, so that the
new walk can call it directly. Add test_walk_skip_vma() as the
test_walk callback of the existing walk, which the next patch removes.

No functional change.

Signed-off-by: Chuanhua Han <hanchuanhua@xiaomi.com>
---
 mm/vmscan.c | 37 +++++++++++++++++++++++++++----------
 1 file changed, 27 insertions(+), 10 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index bc7579d47f9b..5820d6fdb452 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -3361,22 +3361,33 @@ static void reset_batch_size(struct lru_gen_mm_walk *walk)
 	lruvec_unlock_irq(lruvec);
 }
 
-static int should_skip_vma(unsigned long start, unsigned long end, struct mm_walk *args)
+/* The checks of should_skip_vma() that only need the VMA flags. */
+static inline bool should_skip_vma_flags(const vma_flags_t *flags)
 {
-	struct address_space *mapping;
-	struct vm_area_struct *vma = args->vma;
-	struct lru_gen_mm_walk *walk = args->private;
+	if (!vma_flags_test_any_mask(flags, VMA_ACCESS_FLAGS))
+		return true;
 
-	if (!vma_is_accessible(vma))
+	if (vma_flags_is_hugetlb(flags))
 		return true;
 
-	if (vma_is_hugetlb(vma))
+	/* the flags half of vma_has_recency() */
+	if (vma_flags_test_any(flags, VMA_SEQ_READ_BIT, VMA_RAND_READ_BIT))
 		return true;
 
-	if (!vma_has_recency(vma))
+	return vma_flags_test(flags, VMA_LOCKED_BIT) ||
+	       !vma_flags_is_mm_backed(flags);
+}
+
+static inline bool should_skip_vma(struct vm_area_struct *vma,
+				   struct lru_gen_mm_walk *walk)
+{
+	struct address_space *mapping;
+
+	if (should_skip_vma_flags(&vma->flags))
 		return true;
 
-	if (vma_test(vma, VMA_LOCKED_BIT) || !vma_is_mm_backed(vma))
+	/* the vm_file half of vma_has_recency() */
+	if (vma->vm_file && (vma->vm_file->f_mode & FMODE_NOREUSE))
 		return true;
 
 	if (vma == get_gate_vma(vma->vm_mm))
@@ -3402,6 +3413,12 @@ static int should_skip_vma(unsigned long start, unsigned long end, struct mm_wal
 	return !mapping->a_ops->read_folio;
 }
 
+static int test_walk_skip_vma(unsigned long start, unsigned long end,
+			      struct mm_walk *args)
+{
+	return should_skip_vma(args->vma, args->private);
+}
+
 /*
  * Some userspace memory allocators map many single-page VMAs. Instead of
  * returning back to the PGD table for each of such VMAs, finish an entire PMD
@@ -3421,7 +3438,7 @@ static bool get_next_vma(unsigned long mask, unsigned long size, struct mm_walk
 		if (end && end <= args->vma->vm_start)
 			return false;
 
-		if (should_skip_vma(args->vma->vm_start, args->vma->vm_end, args))
+		if (should_skip_vma(args->vma, args->private))
 			continue;
 
 		*vm_start = max(start, args->vma->vm_start);
@@ -3826,7 +3843,7 @@ static int walk_pud_range(p4d_t *p4d, unsigned long start, unsigned long end,
 static void walk_mm(struct mm_struct *mm, struct lru_gen_mm_walk *walk)
 {
 	static const struct mm_walk_ops mm_walk_ops = {
-		.test_walk = should_skip_vma,
+		.test_walk = test_walk_skip_vma,
 		.p4d_entry = walk_pud_range,
 		.walk_lock = PGWALK_RDLOCK,
 	};
-- 
2.34.1


