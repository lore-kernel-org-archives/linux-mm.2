Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A68F8606A695
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 03:24:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DCa75cCt
Received: by kanga.kvack.org (Postfix)
	id AA4B46B0630; Wed,  9 Dec 2026 22:24:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A54776B0661; Wed,  9 Dec 2026 22:24:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 943CE6B0664; Wed,  9 Dec 2026 22:24:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 650246B0630
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:24:40 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id DAA941A03FC
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:24:39 +0000 (UTC)
X-FDA: 85526631078.11.F1ADE4B
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by imf23.hostedemail.com (Postfix) with ESMTP id 20A4A140002
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:24:37 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=DCa75cCt;
	spf=pass (imf23.hostedemail.com: domain of 3dBsaawoKCHMakYflXYkfeXffXcV.TfdcZelo-ddbmRTb.fiX@flex--jthoughton.bounces.google.com designates 209.85.214.198 as permitted sender) smtp.mailfrom=3dBsaawoKCHMakYflXYkfeXffXcV.TfdcZelo-ddbmRTb.fiX@flex--jthoughton.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796873078;
	b=2x8gkuB7VMurKbmeWDBTLGyVPhkkNb6Z9qZJ0v9Kh8UzXPZ9ftpRvWBTYtGcOkOPBJlBG3
	ejbnyn6BhKpg8tlIGCSkDTSh7Fl56uQ7rM2fL55100ehQE5vSiZSpIuK1hCQwev9rI3+B8
	Lb76dTXpTKAIozWjwjgzHXn4E+591e4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796873078;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Kp3lo1I3Qe22/QvhsftdSGU63mXkfARdVatVjFB5oXU=;
	b=n3eiN7LL+9PV9avmZUBCDtyg26/zTWiL/5itYeIVdV8tVyV1hbuycivKTEm3nm2JezyrLb
	MWCLZ5+kZBjrx1CgSsyfYUZvcGtf5qemSLlZZeOiaByOu0Hl0nkaU+Q27rsHPcI36CWkRx
	s98SOIgcBgnhuuVxM2McYJDauK8g0V0=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=DCa75cCt;
	spf=pass (imf23.hostedemail.com: domain of 3dBsaawoKCHMakYflXYkfeXffXcV.TfdcZelo-ddbmRTb.fiX@flex--jthoughton.bounces.google.com designates 209.85.214.198 as permitted sender) smtp.mailfrom=3dBsaawoKCHMakYflXYkfeXffXcV.TfdcZelo-ddbmRTb.fiX@flex--jthoughton.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f03aa5ff3bso23787205ad.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 19:24:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796873077; x=1797477877; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kp3lo1I3Qe22/QvhsftdSGU63mXkfARdVatVjFB5oXU=;
        b=DCa75cCtWy3cRpXtFtSkz6B7ISbPFErfiPSG6/mnYye8sI0BqH13Oxc1OmpWVmj6AB
         hXwUCGTpxS6MsDiA8jtqpUyeAba8sJOe+6ZOydqhH/yScRPTuXtSKiwA+25P0A3Ea6N5
         qknzscFdo1hEsbqbLFHFavKT5eLZrIUj1pcHHjJFpGQQT2VQ95zTXmYgtcN2lT1DnCQA
         3LrdUGggTz3NilJvCEqID66N/ttQHt9Z9PNOwdtN40nfrQ2qLpkNOwSSeJaqJ44wU4cp
         EPOslMXtotxo8DmaMfT8LAt7hZ+LwBtfP1IUz7+0jMXAOv6qmw6TxgoDdaqqdNDrq9Qm
         kfJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873077; x=1797477877;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kp3lo1I3Qe22/QvhsftdSGU63mXkfARdVatVjFB5oXU=;
        b=haJa/WXxMJSe60P35dw4nd/XEKdqDOXZPSySEmzV+9v7T+FDs6gWMg2u+byG31mL7r
         R3foo9Dig4Kd2CxoxA+jV3gAc6D8XhLd29Prmb868K6NyE5vlJ0czikkmYEzMsVS/o3O
         Y1VHxR3Ez99Sic3ieQYEuqXvuabdGZy3V5e75/zXGOp+Z6pQ8kzwqxILVMa01STE253G
         7DF5gzELWJGez+o7MJml8RUaN4+4CLkBxaa4D5TTyN+gMqhfS29tA7M/YKzSVqWRGyzU
         iyxA87RpjiHVijMa3ibE4YISf98tuYH8oMr6/fIqexK9BfKnplV1wAzo2jMEeZh1jwqy
         tSng==
X-Forwarded-Encrypted: i=1; AL+hErFze2/DsWe538fJsy8HVkeJIhUYxqQ3qnyW4CHbRitnE7w5LUK/2omln1hjKKh7xvx92Z0AW1E93g==@kvack.org
X-Gm-Message-State: AB4q+uF1gahQd2d6YyRjoDRwqGWza5+kqtJKVLQV5oqBuI9ULA4vmZqb
	PhPTE6QsUaCGhAnGa9eLYR9pMkMnfz4IbTmtXw47++YJ2tEeVihoBXOX1izQwA94GLWXOo1drTo
	Lg70OHiifTU7mrPnft6wMeA==
X-Received: from plnx13.prod.google.com ([2002:a17:902:820d:b0:2e1:2a71:d15b])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:f551:b0:2f0:4200:7bae with SMTP id d9443c01a7336-2f42c34ab6bmr48414535ad.7.1796873076614;
 Wed, 09 Dec 2026 19:24:36 -0800 (PST)
Date: Thu, 10 Dec 2026 03:24:09 +0000
In-Reply-To: <20261210032427.1373164-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210032427.1373164-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210032427.1373164-2-jthoughton@google.com>
Subject: [PATCH v5 01/18] arm64/pgtable: Clear AF with LDCLR on supported systems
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
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 20A4A140002
X-Rspam-User:
X-Stat-Signature: 6cdarnxhsytqhmknsyj5nk4ikasq4yrj
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796873077-326422
X-HE-Meta: U2FsdGVkX181gdDOvF2BGJJdSvmyJJimwlb3RK2hytE2jCZ8kTNY/LUEAKpuLt686Cq/OKxjF1v/ET2WYoaWRTUXArSTTfh3D13ksqOlm8XBKefDDgl5b0ltq979+IPxmWvuprTKmAzJMG3rea9mcB6i87r+61ivqTwZvUOmRIfBMFL2JF1i2sNfIEem00pXYezF7WNmSHDXvghqUcgTAUPDx4gZo8VrxL4EkKGH++F8gSLRe2wFk7jNvmMSO3NpIe6/5g31ngTXm/8yH8C/SOhpsrZXg1WMTXc60p0v9K4wzLR6HuhbMx3I6PNNUDZKOnS1LIqXCtdUHEEINOjZy7Yh6tNmwxclerhJ4sywWeH8podEjsg8qfQuTsJWgJvSxRVVEswEyJqMXxHK2BbLlxT28npeszqYfmMVVHt+Kn8IwrDWm7qpkg53Cmn8/cHrXezpW+v/fovHCvfIxQRufhfYRPACBolk/8V/xV0z1DVJRNMXLzZ9ABpait13oyIcQzQGIZQ9k7wCeJs6nbF0bv1d/+cu9c69sf0n9d3+kIhP4tNBJ6QaVaOEsYvdPjCixjsxn58NJkh82vJoDpXhjIbb1MyLwR5ZAKfAiQ/4HKxmWFlLMew19uPNDoJg8FzLyl4XDPcAJXgUZGWAwZ7lSgTqLFomQelThBvlDN7TYHvykHFigLUpTvnVyX5OdVlLtyRUogdNNgTjYzFg1hxtkEIHl0JvQ2tm7EKZpztxAEUjxyypsH0mSBTqBT8ifkVd2P6IJ142pY4+zK2IYKrpFFYyJYtEEd91ru+8k+jcwZM7s8ilugFw1y/FQneU2QSi03PG6UlkT2F4EmH4YAWO71uB2qvPXqmJ/BTsGq6LfKEBehu0Oem1RrR8PpwM7jzmnysKQgB5HlbiGta4qffHKTi1Rw9SXyA/hgD9TqYgK1fzzx8fOJtDvHHANxJSvUhym93LZEZ8nbFQUeUwWUO
 ap3tE42v
 z2aSNs+rHOwxeIboTrFhTkaQOyK9jWAFIC/tOveHCkJY9Esz5natWKoUC4bJFp7toicDHQzwfdsyFZpbjrF5J4StRHZ39jDmdYQuB8i2AJY3Ee0LbbxEjffbglOqHC+Suk1dUtyhtPSpytmmDV6eh8U5MgH+SiEIy7S1P9IqrVG/uqtIPnYoxDpLmgRfPhaL8rNxdbH+KRrLNabC78V4Y62sxUhYwH8Fz5CNrImxMFROnG19YoRK+ZyfUfFgKzx3XbZenjUPQiZVIh0ufI5M786QPbT/bBzy4LzkVqT0W3TQvFxEKLaizQJM+Dt1xSekXOqNpgYlyFQBiiE32alv8xEMAdCHdoSbrodsBSEkaKyGH/hQqriPFAFz4b7qrMDfPC+I5/oh3YjkadTCPKtgtcOH32UXldyalQ2BGz5YWPCihfmWC5ZTyBMM5mwxgZqfKMD2zv5pHRbU4t9aaKLB/cAl9NR5l5RpAjCkODkAxr5TX8vO9CImqzGF2v291DGeUirQsu+fjA1as6JEf2ZB2KX5M84EsmwHauTRefMYu7TQHbXOoOgvDwnd5B4L+XQshpBajdC+5eBB3QuFThN19blIUU11Pa8Y103sG6cJw33JmJ9djzz8EiULbFwDq2Rgb4kuKzU88oxseV/7GK6Z+Nwv3uyJTi8ur5Shy8apMHIYa0qfn41GBXnQquykrz5sA3NscK/o1h4nmb5EttOj3JhwwCyK9CFriGRK8Dq/k0UT2OPKQzMPWZOCmhKzwwImWJWG5B8DGAoptTGRD6o3PyuIx6JlX8VZlbL8QMORtWB8lUpA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the cmpxchg loop with atomic64_fetch_andnot_relaxed, which, on
systems with LSE atomics, should end up as LDCLR.

This is somewhat overdue. In recent versions of the architecture, if a
system supports FEAT_LSE, forward progress guarantees for exclusive
monitors and cmpxchg loops are relaxed.

Mechanically, I would love to write test_and_clear_bit_relaxed(), but no
such function exists (test_and_clear_bit() has full ordering, which is
also undesirable). Implementing test_and_clear_bit_relaxed() properly is
a pretty large change; use atomic64 instead, as pte_t contains a u64.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 arch/arm64/include/asm/pgtable.h | 14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

diff --git a/arch/arm64/include/asm/pgtable.h b/arch/arm64/include/asm/pgtable.h
index ce51c1b9be22..4285b7e7a6a7 100644
--- a/arch/arm64/include/asm/pgtable.h
+++ b/arch/arm64/include/asm/pgtable.h
@@ -1252,17 +1252,11 @@ static inline void __pte_clear(struct mm_struct *mm,
 static inline bool __ptep_test_and_clear_young(struct vm_area_struct *vma,
 		unsigned long address, pte_t *ptep)
 {
-	pte_t old_pte, pte;
+	atomic64_t *pteval = (atomic64_t *)&pte_val(*ptep);
+	s64 af_mask = PTE_AF;
 
-	pte = __ptep_get(ptep);
-	do {
-		old_pte = pte;
-		pte = pte_mkold(pte);
-		pte_val(pte) = cmpxchg_relaxed(&pte_val(*ptep),
-					       pte_val(old_pte), pte_val(pte));
-	} while (pte_val(pte) != pte_val(old_pte));
-
-	return pte_young(pte);
+	/* Atomically clear PTE_AF, checking that it was set before. */
+	return af_mask & atomic64_fetch_andnot_relaxed(af_mask, pteval);
 }
 
 static inline bool __ptep_clear_flush_young(struct vm_area_struct *vma,
-- 
2.56.1.987.g2ec0ab4260-goog


