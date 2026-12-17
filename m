Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CEDBE606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 12:03:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pi8SJGP4
Received: by kanga.kvack.org (Postfix)
	id C9DBB6B05B2; Thu, 17 Dec 2026 07:03:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C4D666B05B3; Thu, 17 Dec 2026 07:03:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B15D46B05B4; Thu, 17 Dec 2026 07:03:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7EEAD6B05B2
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:03:11 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id D49B6A799B
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:03:10 +0000 (UTC)
X-FDA: 85553339340.27.B1C80CF
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	by imf13.hostedemail.com (Postfix) with ESMTP id 0864920015
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:03:08 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=pi8SJGP4;
	spf=pass (imf13.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.216.45 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797508989;
	b=aaZWi6G+JZEU0rsq1EZOnRAVm2o68Mo1QfDB5vYtR+zvu3u69HGlXmknyHRr697Nufki5C
	c2nlW9aQdFRGNvkcc3+TIGQG5evBHt89bnAAM98udsfuwwP0T8Ns7XhDP3I63F5I755GQj
	0gxPr2yb5v/3ObJp3qjauxYU8/lxXVE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797508989;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sOwEFXcnz5rY+pzWcF+Xe+xXHHhKYzVpjDdpRvf4m/s=;
	b=hKgQkCSIrYg4vyfAOerHvgbIoc1hNtG3Lup5TotipQ+2nBqAOCAkLLLZfgGLy/B7iUSWK9
	hMtbUzOvSSrKzJat4H8ZyAA+8ATpSnLMCPGskFjuBGu1CgcYlAtT0CkMXDwb+6kJEgfQ8M
	oE9JBTQjlCbebcVRzUoobs6oW7j79lw=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=pi8SJGP4;
	spf=pass (imf13.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.216.45 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b4ab53a966so75491a91.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:03:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797508988; x=1798113788; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sOwEFXcnz5rY+pzWcF+Xe+xXHHhKYzVpjDdpRvf4m/s=;
        b=pi8SJGP4fwtim0tLG0LXQmYQ/aIONJygaoSTeQyQzGbnqP6+IW9GSOFFisSGlzccEs
         YIx+eXfZ8Rd8bvAn6hyn7y1z93rzLy+8LZd8M7dEyIlhvEO/1MVUMFp0Z85YCp713WZw
         KGvAGUsxrMSSUqWNT3VCXTU7KMukweBBpFpwc7gtq2lUIARBQp8QD2X6rdDp4qumlGzR
         6Q4bpNNfpMM3kbVXH2vLjziWlzCyPYtJEHBTLM+NmzBKIVEDtO+FHsE/6MJF2hQsSbkk
         B2qTQj3VsiNggaCyAXUSgnSsNbOnrOrD+kpQO3AJTHEqj7qql3Z6bzOYsqUdOFLkEkBa
         lZHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797508988; x=1798113788;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sOwEFXcnz5rY+pzWcF+Xe+xXHHhKYzVpjDdpRvf4m/s=;
        b=dwEwz7fkuY8RgTKutPBkhnYfDqolkNUF67it8ZVtrelxgypRzrWllJXBd8qWC1iQOw
         OyI2yHVWZF4qZMcBPNSIW9RQF/hxLYWgpgumeAfR/bPpdIqmhpQbn1FoHdDdxRCJi6Ge
         sGQdQZKLO4vkpp3IBGDCZJcdxyscZDDIEoR7502Q6DJ5G2GJkkacE3LlvrA1VSQ7uwnN
         TkoOg9q6RsF7gYnPcAurfOpPbvGx83emsg3ZLcmMInjZYYbZZGhIMRa1lnighJ3yGrB1
         Y+jq7NTBJw4KiLykrY+c3qZYVOFyl2wgEYBmxgBZ2CJIarC/xlvQgXKf+V8QbxsA/jR7
         54rA==
X-Forwarded-Encrypted: i=1; AL+hErEcsgfGqxrVH4vAXiIIG5FLZBfz+/VHIo6Zg9G12PySi+SqYOoutcv3214uOmK6zp+8K5A7CvIh/A==@kvack.org
X-Gm-Message-State: AB4q+uGhKhu2sxl2PAtX63jp5Ttm4LIUBqhIA9701TKXTaohj/sR0pAu
	Y8AKp6t+dJLtXbsuXkW9b1JwSWjk88eytpYOuH+tJlfS2olEjqe4IAjm
X-Gm-Gg: AZFdTZdArbjhrvT+X5jR590V0Q6S3+dOQV0oa5rCiPGs/MBXdy+UlNJQqPl/pkELksR
	EGiLQYW7vnGD8n+VYNlsKPxcU0kgHBcVrlW5WPl0zajVVDyCEGlMedF1oKgKfxPVTe8JAMfaSW+
	zUL0xJFyQrxkAyD+DPiMgzVqvFWs/8gGSfjuHmK/uHfjD/2MZ6yPkFSEiUfrV39xX8eqwfoI/Mb
	5hSrw9oJRIOE3TQ6rjS9p3Wyi+iKussMtAAoThZCvduGlkCMnMx/xPyk55cWs/fjrg5PQje2UEQ
	g9gMb1ciSjJ64JMNcfEx/KjEaszBZYIPkfIwIGwshzPObIZI3SQ7w4SXzKTYxdNkZiKHiQxVgNC
	iUz8+MIgktTEZPXIOZTuDL06QqdOfaPuoRu0qiUQd7PbsgAmxWQZyOTJ66HpALGWfPFITQlqAiH
	EkxRfuOJ1JIMorcbwSn/p0K7KLWUg84GG5JveUoVWY7EkpFDcvUYif2N9ReIR77xURcmiuP6H96
	WXtkNAljAXsttUTsYjNsY9VuUtJ7vUDQdpxGTF5bXPRKlfR9o4BgQLsnX4C1evZmf/bDrfalxI8
	ZMgIdLmpMc7FaaXXAmPsNmMR7Rgx3eCJW6zmvmI5YgQsB8l+DlKSHXMbksEWve/83m6XbJxsU/4
	0FMl5ldkV
X-Received: by 2002:a17:90b:35c7:b0:3b5:29e:11bc with SMTP id 98e67ed59e1d1-3b970027898mr1999335a91.6.1797508987717;
        Thu, 17 Dec 2026 04:03:07 -0800 (PST)
Received: from mi-ThinkCentre-M760t.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b9a35csm15400537a91.0.2026.12.17.04.02.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:03:07 -0800 (PST)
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
Subject: [RFC PATCH v2 1/4] mm/mglru: make should_skip_vma() take the VMA and the walk
Date: Thu, 17 Dec 2026 20:02:18 +0800
Message-Id: <20261217120221.4124777-2-hanchuanhua802@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217120221.4124777-1-hanchuanhua802@gmail.com>
References: <20261217120221.4124777-1-hanchuanhua802@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 0864920015
X-Stat-Signature: 1pifrr64uom6g3ysxnatesyngfguorqa
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797508988-930883
X-HE-Meta: U2FsdGVkX18Z7sHPR7Bqs8MtdYzc8TwZG6gCU6iT8zMlwM5CKW5wzx+unRXRBjclfQP/t0IVCFLYBRNpnzRwRg8r4TI4tMENvCbEAZIL463UsqdOsEVvYK7b0CXylEpbTi2aHTh4npH9vg40BO2F4L1hJq4m+spjGrea6ZNR0JgSGiFdDRMDSYHiLDxbxestK6t1mZKT7eKcUednIh8YwyD2RTk3E0qvK6XWMvpgGzy38o71CTrpLR70EU691oNof1F+UPIQVhF7j7wVRhj3fY2ODd4H7KV4Zq8MFnvteoofvfq4Bz0fNDJzA6YBbWa7rkHz86zSRBFpbBnmP0lbiVvMNGjQwR8BZtV1DFFIKoJ4TE44Uzk3p2pfRduwEJIA81o+SG1HuBhztqO+KITRNRivmT1PUSC2OR6l/jeH94UnrWiL0nZrY1ufRqY77miDWXH6HgT1ggqdquo/EqP0OcL5/BfCuGTUz2e4djkJ7mjYZ0d71aKYbiQOubSMnF2o+OE4RKNcgFTbUI4ybB0bp+8bIiS3RCwLRHb+nQDdXdSPdQLzqALiozxgXpSfIIxtBSWQdYd2s5tv0LiB42c+XVHE84HfR8NHVbTbr8m07eKFUq7PuEqKEJi2QrXgU0HXM6+qmVcqflXz1cPErVASjkVKMWWMIMz5fWdV+aydLqbwk2kkBdBXcCliNP4Llmr3M6ZqoBfssajCNoAb5KOfXSiJA63w35T0Sdmr9Pzh4tpRPP9EA56R+L2bgzhzlKiz+CBLuGtaBV6RrR/6eAOr6i+aT8I3CqnuKMfnKPMl945I2SC/nYKpxkDOzgLsDQSgQAQz+fvMpZ0yWtucr/HE7nwiPv+8J4UedR6JNks/8HAmKW6/QQRx6Jh9GmH0sNs//3o/YE+SpNMr6edWCF0wqxzTd7ZWRlq78uYCJFndY4HmfLD7xc8U1IeF+rrdLajOa1N73d4e7bggFJsFpMc
 CZmGxfV3
 28aUslgCeYCMEkOyNmpsu9p3Q/iElh0rY7puep3kPcp03C+Yt8csy5JUXZQsk3p1PEvzZ9FmKn2QVyTQz4MLwX36B5+v0TKjBn4BNdeWJ0kAhymeq8SB8I18AbHoQ5uLsUd+kYgfL7rcN7KIgMDgzAXmGsP2EWrgOFEH7Q9RwMjKfRB68AyBQqvP+AZ0yIg7M2Klebe8SmPAFIerPx0tVb8Bxh5vFSH66mI6lpBqaMEdyV+x8hhvSxzCN4X3h2NZaogZjFFmJbXb5O/Uq+n6iyay/LD/CE3KpRFUTIkESbkvTz6220CakV8zV6n6Gdr0BfbPC/ThNSKTkbIEI5o6t663FNULEj5OtMPvDfP5cHa3D/eM5+O7+qF2V6csqfcdAnSI4IEhLXZcyjcNxo9JPYyhhWcI5J0kGZSDIhtpJvEmxrOHrlAu56JwFbyVZ2+j1ACYvspNflQq+IbeeOjJzvgtnm/qpfJb/GGiOEyKY4RpEoX1LjvfhXgkQDNKGUPfMAkZf/I8FuR88azEEZyEdaWTixZ1xkjerlRVnDu04hUFh19pO8TcQPHdWyjL2TBMhOP+1ne+/nSqlzgf5c4Sz5XOAau5Z2k/trzQrF+t5iXs7j/QQ9aBbbQoVrSXocH8VHSstgnNOu7x3mc6seJWxgy1SW1NXkdLKn0+W2qvfislup3Nrqv1i3y+y3UX/utzE2qJ6/qFhAIxm1xU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chuanhua Han <hanchuanhua@xiaomi.com>

In preparation for walking each mm under per-VMA locks, change
should_skip_vma() to take the VMA and the walk, instead of the (start,
end, mm_walk) arguments of a test_walk callback, so that the new walk
can call it directly on each VMA it locks. Add test_walk_skip_vma() as
the test_walk callback of the existing walk, which the next patch
removes.

No functional change.

Signed-off-by: Chuanhua Han <hanchuanhua@xiaomi.com>
---
 mm/vmscan.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 3db55735b862..fbd087f664e6 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -3677,11 +3677,10 @@ static void reset_batch_size(struct lru_gen_mm_walk *walk)
 	lruvec_unlock_irq(lruvec);
 }
 
-static int should_skip_vma(unsigned long start, unsigned long end, struct mm_walk *args)
+static bool should_skip_vma(struct vm_area_struct *vma,
+			    struct lru_gen_mm_walk *walk)
 {
 	struct address_space *mapping;
-	struct vm_area_struct *vma = args->vma;
-	struct lru_gen_mm_walk *walk = args->private;
 
 	if (!vma_is_accessible(vma))
 		return true;
@@ -3718,6 +3717,12 @@ static int should_skip_vma(unsigned long start, unsigned long end, struct mm_wal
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
@@ -3737,7 +3742,7 @@ static bool get_next_vma(unsigned long mask, unsigned long size, struct mm_walk
 		if (end && end <= args->vma->vm_start)
 			return false;
 
-		if (should_skip_vma(args->vma->vm_start, args->vma->vm_end, args))
+		if (should_skip_vma(args->vma, args->private))
 			continue;
 
 		*vm_start = max(start, args->vma->vm_start);
@@ -4143,7 +4148,7 @@ static int walk_pud_range(p4d_t *p4d, unsigned long start, unsigned long end,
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


