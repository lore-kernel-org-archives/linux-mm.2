Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B29ED606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 11:35:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RHDb+eBy
Received: by kanga.kvack.org (Postfix)
	id 6ECE56B00EF; Tue,  8 Dec 2026 06:35:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 69DA06B05B0; Tue,  8 Dec 2026 06:35:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5D9906B05B5; Tue,  8 Dec 2026 06:35:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3B6056B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:35:06 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id C162D140AF2
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 11:35:05 +0000 (UTC)
X-FDA: 85520609370.16.99716CA
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	by imf08.hostedemail.com (Postfix) with ESMTP id 5AA3E160008
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 11:35:01 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=RHDb+eBy;
	spf=pass (imf08.hostedemail.com: domain of simplemessager@163.com designates 220.197.31.4 as permitted sender) smtp.mailfrom=simplemessager@163.com;
	dmarc=pass (policy=none) header.from=163.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796729704;
	b=0QnVjYiI2VJKYJVbphUvolK2Stb48mz+nw2uRHZ/cwKlTz+p0gp5I1XI2M25Z8o9+a2/Vl
	vTgh5sMkCx7CG8AWIryqhQt4iop9EzKspflwjNGfds2jtAdbw3AVYNplk0lAxmfs5L1s4m
	HN2rHydyp+bRao9POivzB4ENL/eMdC0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796729704;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=hwxSwdkNg48/nlAu+8EJ3wWxQh7zX3kRTGGHCPBTOMU=;
	b=lGiDW1P3Uq5rCgvPq2Rpmg2klZVza3s0VzkM9m3lpXca17l3YZTDqAYt+gxMqZHENztg1f
	sz+iPuvGaQkyAAJEbyTeBUZ858w+VIrwfdRtRXhJCj631Z4tqCkB1zBcaSbSOmPs7eqT1k
	s7k1B9SLzUOroIwxB+uQHuKire5zw24=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=RHDb+eBy;
	spf=pass (imf08.hostedemail.com: domain of simplemessager@163.com designates 220.197.31.4 as permitted sender) smtp.mailfrom=simplemessager@163.com;
	dmarc=pass (policy=none) header.from=163.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=hw
	xSwdkNg48/nlAu+8EJ3wWxQh7zX3kRTGGHCPBTOMU=; b=RHDb+eByORhEKZgJQp
	g5yTqVp7hHT3qToVldn0GZKcL5b7P6bmZZiCXj49FmLNDq1Jyuo/AH2HPaMyPUh9
	domGPIarTJcocTuVpmJ42c/GjxGUH9ODuBTTrbryKhrRR7EHWIEiH32DABhDRn7+
	oroCc2UCJm2oiQ9nTXIQRySEs=
Received: from localhost (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wBnRyRY6xdrXqU+NQ--.56502S2;
	Tue, 08 Dec 2026 19:34:49 +0800 (CST)
From: simplemessager@163.com
To: Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] mm/hugetlb: restore -ENOMEM on UFFDIO_COPY allocation failure
Date: Tue,  8 Dec 2026 19:34:19 +0800
Message-ID: <20261208113446.10842-1-simplemessager@163.com>
X-Mailer: git-send-email 2.47.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wBnRyRY6xdrXqU+NQ--.56502S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uF4DXr13tw47try3JFyxKrg_yoW8tw4UpF
	Z5Cas5Krs8tr92kw1DJ34Iqas5Ka4xCFWDWryvvr12vw13Kw1UKr1Igw1Sqa1kZFZxX3yF
	vrWYvFZ09r1UAaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UNmRbUUUUU=
X-CM-SenderInfo: hvlp1z5hph22hdjh2qqrwthudrp/xtbCzRmxSWsX61mCYAAA3A
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 5AA3E160008
X-Rspam-User:
X-Stat-Signature: bdmm8cztbmk4syeg58fqdezx3qkfhdim
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796729701-804897
X-HE-Meta: U2FsdGVkX1+1M3nHeLpK9whMyNIiIEJ2SSA1HAAVGf9mRxwu06SozRigzeUKxK+7yMgIFVi7zl9afdNq/GqqJ7VZqC2PaUJp7N6Gz+hRwicIMg1SVdPaazDDsq+w8i/zWpns8RAiFYe3w8r2agl7fgj9JEvnovzDPj/Xs/26ek/V2FGQekM58Fcs309xybx3y/lCMNK068Y9BLS+iyBFtQuRz82aqYl+id1+0mfKsiTCC5Ttw2+UF4NYkzyMa2blkrjE+4CfpoTqtFBySEWH3xp/Ul+yEEwq+kE2Vfu8EJ0yGZ6WvBkttx1nSdoBVj/R0vaxMRMBsj6aTnXzMEwQT4/W5HYm4NWueGask8qJrYT3RX0EAmJUjPJQNManTrYT8QrhvJR1ES+1qjPJSoc6EEgZ33Qkinhoec4Oyix/X0n6cfn8czIVlYpEUgAgB+CfJusepDR0Q+76xbkPBI77O3O9iHAWdzBiOX5Q4CQeU9XsJr+vUYeGa3N6KJfmNShM6OfMqz9PZyTmVVRLuYGwuO5i3bAEqKlI5ThAQP6MJlHljaItTBuj6wnh5N+h3Xfmv/3boUWgTb8od1vsdGWYvnJRJyBg/S+8LM0Lqy7B8oXEDXIYDRWaZGTl9ZV18MvE82O9aSueegw7RRn7pxBnP6sE+fuNKpn0jVQAxJ+KG+a/UiAOLbm2g7z/3CzGB+WrDShCU8rH3U+ChOtyvAKTfpOcdPVNlE/wxStJHwBh1n4n7b1puRBUr41++CZYmgz70cA8CJuydzEH5WClQFW0/HZZJ/P5GycuzRLfpQKcUKD9tAfTJxBSamn3vs+gh0ZAaMjyEPq+40SRzKQ718jE6UQXVvVy2u9V+4Hlo1RRriz16GEOTERque5HUU3an2CWjU9hwnSiigVGtiD/Hw1sapMXNI0DxCMM6tQxo031PuhmjMeUtVKwG/cGwwM4AMS6Q5mMFouYrqOZwo4faq3
 Wmnn6sWr
 Qo0SLQUtHzJmr4H16wp6ji8H/1uishoTKvJN3d1FcUMRQfIdYEgAoRMF8lV+V8XXxWMm2SE7hJmggUJ6qkfltP4rxUMLm69mT4x3gqqRtMwcRcM3MUEF2Ehvfkbf9jzYc5ow21C47Zkeej9U7oCcvSIdp9vLBg1VwSuNoSb+Nck0Go6cefpPmm6mGPo8QCguUfciaQ6hu+vJBAWIw0C7FEqYhTFMMloIBVUJbYPERHGcbz3MZcqTjg6sa2hwy3T2hurnOvzWTt2hS2/np2zkIa2cvCkNZ/oMWjGfZqwmhezVE1Llfs+aF5q6hmUu4h3mjBme4ZChrBYXG5xjXlmog0A+1s96cGrUrQ2vY2pzhCvRXaOEEKKpVvWLkTNDXYWS21cU2Zsnz43+7NJ30ClUufOZdQILeudHIUVpKjcsY95SAUOY79/Z2PK47lwhwP+e71tARfQkkfum20gOwYRBkdFcNk7gpYbp4UlpExkGROGBxu6edAsfefjVIAV5QTN/6Mfl1/R3Y4U4da8b4wd+wOUBW8yJqlnei90BOr/sA6SUZICEtVe6Wj/mAtrJqXjNEFtQn15SHEqqN8x1JQT/+YVgqZGty5q5fWBVvcVHLhggI1esy3koacU019uYJYRhVCduv
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mingyu Li <limy83@chinatelecom.cn>

Commit 060b6c72ce94 ("selftests/mm/uffd-stress: make test operate on
less hugetlb memory") accidentally included a diagnostic hunk in
hugetlb_mfill_atomic_pte(). The hunk uses hugetlb_walk() to classify an
alloc_hugetlb_folio() failure as -EEXIST when it returns a non-NULL PTE
pointer.

mfill_atomic_hugetlb() calls huge_pte_alloc() before invoking
hugetlb_mfill_atomic_pte(), so the destination PMD slot already exists.
On x86 and arm64, huge_pte_offset() returns a pointer for an empty PMD
slot as well. Consequently, the diagnostic hunk reports -EEXIST for
folio allocation failures while the destination PTE remains empty,
instead of returning the allocation failure as -ENOMEM. Userspace
userfaultfd handlers can then misinterpret an out-of-memory condition
as an already populated page.

Remove the accidentally merged hunk so that allocation failures return
-ENOMEM again. Keep the uffd-stress hugepage reservation change intact;
it is the actual test-side fix for the racy allocations.

Reproduced on arm64 under QEMU with an empty hugepage pool: UFFDIO_COPY
returned -EEXIST with the destination PTE not present before this
change, and -ENOMEM with the PTE still empty after it.
uffd-stress hugetlb-private 128 32 passes before and after the change.

The analysis, reproducer, patch, and testing in this commit were
assisted by an AI coding assistant.

Fixes: 060b6c72ce94 ("selftests/mm/uffd-stress: make test operate on less hugetlb memory")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-7c419b15-b76f-4716-a7e2-14621e77e469
Cc: stable@vger.kernel.org
Signed-off-by: Mingyu Li <limy83@chinatelecom.cn>
---
 mm/hugetlb.c | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index bf1d0474034e..e374650a28e1 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -6462,11 +6462,6 @@ int hugetlb_mfill_atomic_pte(pte_t *dst_pte,
 
 		folio = alloc_hugetlb_folio(dst_vma, dst_addr, false);
 		if (IS_ERR(folio)) {
-			pte_t *actual_pte = hugetlb_walk(dst_vma, dst_addr, PMD_SIZE);
-			if (actual_pte) {
-				ret = -EEXIST;
-				goto out;
-			}
 			ret = -ENOMEM;
 			goto out;
 		}
-- 
2.47.2


