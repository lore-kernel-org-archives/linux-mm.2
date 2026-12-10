Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0A7F1606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 03:25:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=j6j+HaAU
Received: by kanga.kvack.org (Postfix)
	id 722E46B06A5; Wed,  9 Dec 2026 22:25:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6FA8E6B06A7; Wed,  9 Dec 2026 22:25:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5EA086B06A8; Wed,  9 Dec 2026 22:25:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 174BE6B06A5
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:25:05 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 301F6A0655
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:25:04 +0000 (UTC)
X-FDA: 85526632128.29.4A4CD78
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com [209.85.160.72])
	by imf01.hostedemail.com (Postfix) with ESMTP id 6DF8240008
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:25:02 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=j6j+HaAU;
	spf=pass (imf01.hostedemail.com: domain of 3jRsaawoKCIwz9x4Awx943w44w1u.s421y3AD-220Bqs0.47w@flex--jthoughton.bounces.google.com designates 209.85.160.72 as permitted sender) smtp.mailfrom=3jRsaawoKCIwz9x4Awx943w44w1u.s421y3AD-220Bqs0.47w@flex--jthoughton.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796873102;
	b=71aUWjLmCf5MfoItk8zwGcCybAKvrPpIX4nDwS3SqJY4q/7lFs1NHCT0JfY3ES5HbXYNW7
	eyMzSHcNoUbXs+FLkJdHS8tE07M5V2mMAjzmrKyKhPYBtq227BoVD2JBNkj6/WCZMM/bZH
	JP1abWqdRHcdi+g46ctDpOJZc5Uqops=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796873102;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FGj2VgRB9JA+7rqRImjJNlHxDgkeJRrYgUpYHaLmi+A=;
	b=jcJCPrL8oMn68YjT1XGYx9prVhbi8C/46rtsdYLAak75NlAG/kOv210LJmviKv1c+dLFT2
	+soTtxw8kFJ1G7juiRC6nrj5y9XU1prLDO5UdaQbmyB8f4K+x5KSzQGw/g5WXCts3VOo2Y
	1SneSa6aPfwhRRmigC+m+htKkaA+Jkg=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=j6j+HaAU;
	spf=pass (imf01.hostedemail.com: domain of 3jRsaawoKCIwz9x4Awx943w44w1u.s421y3AD-220Bqs0.47w@flex--jthoughton.bounces.google.com designates 209.85.160.72 as permitted sender) smtp.mailfrom=3jRsaawoKCIwz9x4Awx943w44w1u.s421y3AD-220Bqs0.47w@flex--jthoughton.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-oa1-f72.google.com with SMTP id 586e51a60fabf-49e379ab077so1354462fac.3
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 19:25:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796873101; x=1797477901; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FGj2VgRB9JA+7rqRImjJNlHxDgkeJRrYgUpYHaLmi+A=;
        b=j6j+HaAUZc/k7egt1gb4DgXzuqYkOb5Q1rqvzW3OLDjVqfMA3LKQmjjk9ZVfA/oRs4
         zBsSad9xnoIpfwFBwSAZR1oFm20uPZO6ztkGh1jEubl1+izZgUBLbr68BjZJAoTiC2Z5
         nsZxNTVnZ/N0ydRXiIS58+aZgNe6UDZP6oA0ukQBJ5Ouo3SMv3PgZ2P9dyP4wZAzX4cZ
         E/FaLqtWu2D7sTe70kby+HUN6drCtv0dE5a+Zk4euqZqD84AtzJC9A+q53xfmTrs8Gtk
         afTsjRncMOjIKMM9bc5S5u1Af9aQ1xEOg+bqH/yIDnvoA2n2RMuoHYnnWK3npORNqUAF
         AzVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873101; x=1797477901;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FGj2VgRB9JA+7rqRImjJNlHxDgkeJRrYgUpYHaLmi+A=;
        b=n3M6Q0rl5VQjbnQwUqKOV+UlC1P2pFXQR/VET3JHY1a72Q1o18tJwrWoK4LYGFxWEi
         CbzcpZewRwDDyjEs5u0QXzZgLYXHMp4RJDZtdYE1MNfkmKjlL+sWMMVqjyjKQCcAkP9I
         h/gaEaIBTEuwkMJtrF0LQAs+4BOuhzDdCVWDCKlNrL5LV/BKUxkCYpFbBLlx2W6XgmsK
         RmiaTwjAw/WgQgvDlUB9F0rYhhzBhYt1NxvyfZWonzvPkgIOTrsMrtpzAufZw4EV11lP
         Y5JqMl5aM4vT7ZEKpGPD2nyLLPgBoR16dpNWkRbnONn9u3sUGt2TgQJHLgz2VVvH4WtW
         FRcw==
X-Forwarded-Encrypted: i=1; AL+hErEWY/zJzmqUUd9DSAeR4ZGBxzPkYa+1CifBYmfi5ZSnrR4TggmVSIKR1m4yNF2GzRmChI7ipWgSEA==@kvack.org
X-Gm-Message-State: AB4q+uGZdOJse5o/eDAFwzN/22LiiE15Emk9OE218ISlS1JL7KprCSGj
	UTApkm8g2XorSJnvGJpbaNWWIEqffEuDgsGgxJWHCaHaPeCnoHPoHAV8rT1EVwG1zGvaw5oReuU
	pv6arDXQWd5iYoEMJG/+P1g==
X-Received: from oaclc20-n2.prod.google.com ([2002:a05:687c:3394:20b0:495:bb4d:1619])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6870:3233:b0:4ad:62ef:a6b9 with SMTP id 586e51a60fabf-4f50efe1fe0mr3295144fac.6.1796873101287;
 Wed, 09 Dec 2026 19:25:01 -0800 (PST)
Date: Thu, 10 Dec 2026 03:24:23 +0000
In-Reply-To: <20261210032427.1373164-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210032427.1373164-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210032427.1373164-16-jthoughton@google.com>
Subject: [RFC PATCH v5 15/18] arm64: Implement vmemmap_update_pmd using AF trick
From: James Houghton <jthoughton@google.com>
To: Will Deacon <will@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Andrew Morton <akpm@linux-foundation.org>
Cc: Kefeng Wang <wangkefeng.wang@huawei.com>, Nikos Nikoleris <nikos.nikoleris@arm.com>, 
	Linu Cherian <linu.cherian@arm.com>, Mark Rutland <mark.rutland@arm.com>, 
	David Hildenbrand <david@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, 
	Nanyong Sun <sunnanyong@huawei.com>, Yu Zhao <yuzhao@google.com>, 
	Frank van der Linden <fvdl@google.com>, David Rientjes <rientjes@google.com>, 
	James Houghton <jthoughton@google.com>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 6DF8240008
X-Rspam-User:
X-Stat-Signature: 6x3wh4iubgiwnfjf3e7meyeyetzig98z
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796873102-360333
X-HE-Meta: U2FsdGVkX19SRxU4w7H3KIYuS2sZQ63SzHtri6hqr0X+doSzt4VFyXq4NVk4oMt768LnPcP9YfynT+UQZ+QhPKTcLRaKxoT8ax8TiFo0R3P7OGWRYr19KvSVC9xENKGT+CCr4uU9/KjFdohZ9xXrfzy9rM0nZKkejVAI8+dAaOEXt93H/hRxRjyVp6+vW2XhjIV8HJO+bMAipBpXbl6ncoPnmdC7azC17Ms/zqe3xJQKFnTFLsl0dR32clexU9604PkqVhPb5eV6IVBKgPPTpXd4uwKB5I8IkMXIKM8tZqvnebWS3NhmpCHePXJOt7q1aCCfHODgQRns7NLq6G3VrqwC7qtdFckDiVckvEsdQA3G15Zo1AKnnF2maF97fb/TkTSmFNP3nsdM643NobfZRfAHVV58HbOzsQX6EYX6K+xzB/bh+T4rVFBz5N/zvF7kcp+hQVSvZy6GejI3aAEt0ju+hEerl0b0WXNoIpRLe0SmYIbcNv1f97ZQEk8ltpzWXYlcI9C1D2TPOus55ATH/DtpOZ0GJqyXLA1bBAGfskAs2IONGWjNaD76MqI92xKJOvDfitUAtSrxZOxf25Vh0FMhj8ck8iDzn1DkkAYxrI+PhnY+w5kOQ4p/ekddgpm90+4Oqtj9j+tZl9dooAtiLhK2rGMef7sspknAZfSGW+F1MnOgCo9FwlEeYkRv/kbH6/TmcDER2QaqEbWuJ7AnWfQBT+xCB6BRyEIgcZMflwiAnFDpuOsYy2Rzgq5ypghfJ4AFJmIOGYokXfrLY29eSBxqe+BZjpo20jKUyFTF0is3AN4o/wBt8yuUiMB79Fi8orALT+XnGtSfKd9GenTiJvUbyxdV+XK0DmCMjMSQoM6C52cJtKXxt9envzKZZeyrXsmE9RtTQC7q5ofJNLRlI5Hp2hPsFcrbqhpKZ36D9P4BtfPdFLJSxLAgtEeP51VXE4oOpk/2wdQ7ONv9NFc
 xv0gGwSi
 DY7FHWhexc33U073E+S3fWQBPjkX/FdvUop3O7PXFkNC+rsYC25OA8LApbMLl86NB0lYi72GZUA0t7A2+EHq6VMMHr43BmBPMn4+nFpQC7t4falYfzMRStQoJkbfgbQSZPzR1RPKIUiPKTT/0+s3iO7qfKa9LSOhDt7SBvzqxRRVZapehR2jzYKcnb2C03A5oE43vg2MSe38WtKd+zd0a1bsgwGd1ErL9AHFYsXHqMtW+0Y1dWW0qzf3TQoZGsOrVaQnHOb4g88jfmD8kiDHzvGHfegXeLzZW2z9dYshdJjvkh6iRc+NFXPPN1Ep3N9/4/uVoDHyE8R1uyQJhdbR0xYHcBKy29zg27SwWlxBDYqCT7fwmwqDJGN1VxzGAMjoiQl/XSgXV1pnCHA9/mPiP9otujEQ/26jmQsxhsfIbRLjT7puAAyjtfPL27LBPt8Bm+VaCx0XxGvxR5BzDln1JeKd924IF4W1tqsUlTZd6HumzXXUSdz7Y9KzGd0s7JHjzHMSp9SXVlTfxrK/qW+CVzeXRi9Lq9mP+uShWIdqPT4pjiBfqAc/QfvsHnAraR8ZD6xhZDdV7VUUPFNIqlrJ6CAcgrBS+rnaLXCnCAvXFmDir5wIAmpdO7g4dtnU9c6prGrhzXuNvav27oYq1lvJi12CAwhIY1Z8Y4xgK5FEPTOlsGvAkEZL+DlIAbI0DSB5JW+j2sR59ARr4Pd647nMKc2RkrdwPGvVeUmrT0TAqVdPFxckwdNtsGFBcVy1XwkpFzBqsrS2+g3f5lRhWCXJtaSYiuylY+Pmu7Mg9ykGa3RmtajRF/GaHd94hXZ+sYQT75z67JTrXocIQhoalFuAJB/SP3OGTPN5Q194W
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This routine is to be used for updating in-use, leaf-level PMDs in the
vmemmap without introducing a window where vmemmap accesses might fault.

Implementing this on arm64 requires some care: use the same access flag
trick that is used for vmemmap PTE updates. HAFT is not needed and the
TLB flushing routine remains identical, as we are not overwriting a
non-leaf PMD.

For systems that support BBML3, there is no need to use the AF
trick.

As with vmemmap_update_pte(), the TLBI loop defeats deferred TLB
flushing in HVO and issues TLBIs per update. This has not been an issue
in practice (and each vmemmap PMD is only split once); it can be further
optimized later if needed.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 arch/arm64/include/asm/pgalloc.h | 58 ++++++++++++++++++++++++++++++--
 1 file changed, 55 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/include/asm/pgalloc.h b/arch/arm64/include/asm/pgalloc.h
index 421e07545cfd..54a68f7bdb53 100644
--- a/arch/arm64/include/asm/pgalloc.h
+++ b/arch/arm64/include/asm/pgalloc.h
@@ -125,9 +125,61 @@ pmd_populate(struct mm_struct *mm, pmd_t *pmdp, pgtable_t ptep)
 static inline int vmemmap_update_pmd(unsigned long addr, pmd_t *pmdp,
 				     pte_t *pgtable)
 {
-	/* BBLM3 is required. Its presence has been checked. */
-	pmd_populate_kernel(&init_mm, pmdp, pgtable);
-	return 0;
+	const int max_attempts = 16;
+	int attempts = 0;
+	pmd_t old_pmd, new_pmd;
+
+	if (!system_supports_bbm_through_af())
+		return -EOPNOTSUPP;
+
+	if (system_supports_bbml3()) {
+		/*
+		 * BBML3 allows block->table transitions if the PTEs underneath
+		 * do not conflict with existing, potentially cached
+		 * translations.
+		 */
+		pmd_populate_kernel(&init_mm, pmdp, pgtable);
+		return 0;
+	}
+
+	new_pmd = __pmd(__phys_to_pmd_val(__pa(pgtable)) |
+			PMD_TYPE_TABLE | PMD_TABLE_AF | PMD_TABLE_UXN);
+
+	old_pmd = pmdp_get(pmdp);
+
+	do {
+		if (WARN_ON_ONCE(!pmd_valid(old_pmd)))
+			return -EINVAL;
+
+		if (WARN_ON_ONCE(!pmd_leaf(old_pmd)))
+			return -EINVAL;
+
+		/* We should never get a contiguous PMD here. */
+		if (WARN_ON_ONCE(pmd_cont(old_pmd)))
+			return -EINVAL;
+
+		if (pmd_young(old_pmd)) {
+			/* __ptep_clear_young() returns the overwritten PTE */
+			old_pmd = pte_pmd(pte_mkold(__ptep_clear_young((pte_t *)pmdp)));
+
+			/*
+			 * A non-contiguous block entry is cached as a single
+			 * TLB entry, and invalidating any address it maps
+			 * removes it (see unmap_hotplug_pmd_range()). Flushing
+			 * the whole PMD_SIZE range is unnecessary and may
+			 * escalate to flush_tlb_all().
+			 */
+			flush_tlb_kernel_range(addr, addr + PAGE_SIZE);
+		}
+	/*
+	 * Translations without AF cannot be cached, so we can replace
+	 * them without BBM.
+	 */
+	} while (!try_cmpxchg_relaxed(&pmd_val(*pmdp), &pmd_val(old_pmd),
+				      pmd_val(new_pmd)) &&
+		 ++attempts < max_attempts);
+
+	return attempts == max_attempts ? -EAGAIN : 0;
 }
 
 #endif
-- 
2.56.1.987.g2ec0ab4260-goog


