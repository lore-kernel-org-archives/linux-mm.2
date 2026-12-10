Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C19CC606A325
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 03:25:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WucmQxfE
Received: by kanga.kvack.org (Postfix)
	id 9BB8C6B069B; Wed,  9 Dec 2026 22:24:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 992136B069D; Wed,  9 Dec 2026 22:24:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 859BC6B069E; Wed,  9 Dec 2026 22:24:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 571A56B069B
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:24:56 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id D89FA1C360A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:24:55 +0000 (UTC)
X-FDA: 85526631750.12.255E312
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by imf23.hostedemail.com (Postfix) with ESMTP id 26B14140006
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:24:54 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=WucmQxfE;
	spf=pass (imf23.hostedemail.com: domain of 3hBsaawoKCIMq0ov1no0vunvvnsl.jvtspu14-ttr2hjr.vyn@flex--jthoughton.bounces.google.com designates 209.85.215.199 as permitted sender) smtp.mailfrom=3hBsaawoKCIMq0ov1no0vunvvnsl.jvtspu14-ttr2hjr.vyn@flex--jthoughton.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796873094;
	b=iPeKDIMvgWqmGMdz7y3zvWwuMdbGjct/V24QbM37VmMwRPQNigR+tQYyD4x+fOvzbBejCV
	okBkZIlWrrxhi3X57jlzhDhyYJ+gGUb+RLPX+LRNS4zC6rrNdparRUuA5hRhLWKqZEapQF
	Vw7cK0YhIwLxLt9F1UvACZIRcZWs8d0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796873094;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=iSSOefpSbD8sVpjkpWw//cDN0aKgvGwKNBHFdIn6L2A=;
	b=WqzPy2BhARx4M1uo84vEPHHPu6p6fMsUIMWphWZbS39GRsUKPJbJoP8Le+3cU14o4MODle
	OSZC/5c3BJjpAT3npGOPENev63wDnvuGOvPYyVAuDRIh1PcGYJHUkUe7eT3rjRLtkRei0Z
	mQNM2+HPg30RdDUFkfqUbSAk6ZqBkuY=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=WucmQxfE;
	spf=pass (imf23.hostedemail.com: domain of 3hBsaawoKCIMq0ov1no0vunvvnsl.jvtspu14-ttr2hjr.vyn@flex--jthoughton.bounces.google.com designates 209.85.215.199 as permitted sender) smtp.mailfrom=3hBsaawoKCIMq0ov1no0vunvvnsl.jvtspu14-ttr2hjr.vyn@flex--jthoughton.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce131c6d29dso1576289a12.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 19:24:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796873093; x=1797477893; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iSSOefpSbD8sVpjkpWw//cDN0aKgvGwKNBHFdIn6L2A=;
        b=WucmQxfECSr9PWlvaba4lzm+bU92MpFqDB/nKhtyPjQ6jHuypj9+oS6OHB6QPm6rEP
         1iWUiXWynHhUW+RwiLoFbQ3QDLhdpAMvq3sC6zUBUXZ7OHfDdJIWRwueN0t0L7KZxkWd
         5h6K21UaBNxVynuifkA271ygKI6BGG4n8B5Tiw9cfKsxiYdlXMwvng9Y/+lQz7K06aTF
         /piluGZTK07F4i0CResDT0cQ7qqqOZG5DhoQaBYmZHhIG05LEsaA7dAbcfUumZnbG+Bh
         56JLRiiSl2lb1YnvQ0BbaW0RTrovsj8tbcB91cwtNvG7C4CDD7jvo8EjHN0i2cFkHNMA
         TQLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873093; x=1797477893;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iSSOefpSbD8sVpjkpWw//cDN0aKgvGwKNBHFdIn6L2A=;
        b=JBO+kvHmty6ChyAxJ6qOmKmjU4exz3+frY4ObYcvRr3cv82zPvuBfgLNmjsW11w6hI
         0C0qr6ArF+TJ9lZ3P9Zmv1tQ5UDB/itzuiyLbu+P+1JG4XFAWRLSBL1kehnjqbxUxm0o
         abm5yHBUZrYj7sJ7ZeL3vy5/5EqwG5Dbia5DmHp4vFzLSo84bDnN+dquqzmh9vJqJpOG
         ZZqLY0VIElgLWGjYSWWceqs+5t2QFQcoyxfi6qI3RdnzvovJlv2idOZstmShiYwasih9
         vHKWZnKs5S5E7AmJtkC61BNegQRdwuTj76yrJzg1n5QOgyMVbK5oiH6QW+aXHEaehym3
         r+9w==
X-Forwarded-Encrypted: i=1; AL+hErE1fI1QIFXLo8cbmrPQ94ZUiRpt+LgsZdAvjUC8kz73ybLM5lKypmalHKKru2WM3PFgriJQcPu3og==@kvack.org
X-Gm-Message-State: APuU4Z9U30vmQeBkIA2b9n7Zj7iqwnN5h4ciuUwWMTxGRmcVLtbRJjKF
	fET0ArplTgx/y4Mj8Qc+Roop+1KRN107oZHeyJMzNHaKL/t8unEPasdJL4a8mIfzOLBP169SkGK
	hbm8fRhTGwS7t2PY8xc8QYg==
X-Received: from pgbdp14.prod.google.com ([2002:a05:6a02:f0e:b0:ce1:7808:f30c])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:400f:b0:40d:5157:feeb with SMTP id adf61e73a8af0-41c565bd0femr5267891637.10.1796873092835;
 Wed, 09 Dec 2026 19:24:52 -0800 (PST)
Date: Thu, 10 Dec 2026 03:24:18 +0000
In-Reply-To: <20261210032427.1373164-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210032427.1373164-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210032427.1373164-11-jthoughton@google.com>
Subject: [PATCH v5 10/18] arm64/mm: Align vmemmap to maximal folio size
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
X-Stat-Signature: oyagdwxjy47hifqabkjt359hd7yk35kb
X-Rspam-User:
X-Rspamd-Queue-Id: 26B14140006
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796873094-608259
X-HE-Meta: U2FsdGVkX196pQ6FIUTlheEIftogyYet3QnlgzIWTenIVAdlEErZBRmb2rfddbLiiH4DiYn59fDAcHpPyepXP2+OTPEORZZjYa1Y3amvTezvMzvCmvkR8qrnv+FjIQX0AHgTjOoxwwkgLv0xEHWZqEBvla+JRo4tecKVqGzCwi0RH0juh/qg9MaMRBpefrArQ3gB1IXww1ZcA4d0wwyUHZfkvrWsNvyTj59nZsPy6BzRB5FWFMor3+drU00Co1g6Rmo7NF3rCwlDF0sHM++bGiEyaif7IwdgGYXuGThR8iMHGw/WAVgb/+Ulp8wcI9Jtd7o+Bg8okqB/4qYHIbN3jSW7dsb+cZb7FYJq9Pvr1V8vg/1mIl6gsfq0c610a42qgpr539WK/lO8OxtLiDWJtf+0WvSsIPcflO+lRw8zF4TkQQk4ujap5icq+eOxL9msxLFdWccvs0ILwX42PPqpbaUpK8jo7fbWgCE1Iaiwl7PLUrAA05haj/yeThtHbP+L2gqbw1gSBuik7z0cSoYXbEYxJXGMBxaYp+nxiPjviXkpKkcwsQtdC38VXNXmrrZ6SBL82QoAPdP7YVa+xIqWzHsFEsVFxIuuD1tpdlhjeSodibBKGjhuM1P5tQ9nqX+LAuArx+LWUl4dsVmLpPG4FjwfLFGb0hMzbt4LG9GsS8RLboNrgTwSXc5KrNGNwShozjmr/vAeO7RHEu5u2Y0tH4AfE0yIs4xgHnEQfMMsJuhrkyXjrEvBFdki2a9mWt4J+FITB+tRasIbCt5dmRjhVfnVk7YxAAQLz+8ufyrphuPBY8HqFenYt77OhJZfOgVKzdrYFmVPtrjawvmQ047oL0eQIFmbox2/MI4Lpce/tYzVG1l5IN6ZBQquyYlHHPB/rZfEnPz/CIg0dSIV3lnjWYA1Vu68CRId9IVrWtrJ/BVqrP42fkyWkJ28F/IjxXMFiUTZpVWDVm1CzPVcaN/
 OiUCZjPp
 agZJeqdC10OLhkyEZAhAxU8y9k0KFSUQ7lxehqAPScsHFTcxwm4zQNI6EIU9Hqg8c2WAVE+6ufqDlhuPu4Nkh8yl5QTXMaeeaZekGmgesl9eWwdjpT2wbc3W5BQUZL60BixZYDdLEy1/6sUcgT+WXUIOvtzkcdxGjFh2ADeAdLBWBGWJsBfqJwrbJQgKLEkIj0BkHr9dG1yw6/TFyur91ALAc20/0SMbb2nh8TVUu1JfbvA36/dJgjtcFaDiMDTT3tmdrbQ/tsW1s1M5ehuWgEP8MdOmJmDM7LAfPkohapbmH8TpsoupfqKSd/uVaGw1/TcsJV8l0MqxOLpJyJ6pPQDt4J0gTNN1jv8rIqwn6xxkbIEZ6i2NFvQWBoCWKf+mHuRh1BY3dr+NDkqCKr3IhHtEgPf55BIIFtGML6eLDI8AQEv0k4UjU1YDn8aoJrvLSI1vrf5Xgv1oFF7GNThmbZHyKzFEzl2sFcyPSg1R2yEoEMT1XTEeVlKXrvKkJKmQJzqigLMhu+N3ktvPxWl2hbWnCiJPcR/U30GhWJaX6by34fHUQhX6WoNawBUzmSbyDq+hexYnM1G6/yrtl4cYO7GiOpOCatXyzFeCicqN77HEuzUd2yG0mjVCniKFdP7aG3k180bgVqDlFUrZFBLZqIDYpomBkfQNV7Lyy4wfTeUxFH/0mLf15a20byn9ef+2tsmiUUA+cepV4onjAzgWIEd6RGDSPBCAo3PnyCvm86N6vQp4SdySDqPrhPuwbG13klrxGpdkLwQEwoJIdhkXsZE2SYEM/z/9gEAulhtkJLUwD63w=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With CONFIG_VMEMMAP_OPTIMIZATION, compound_head() derives a tail page's
head by masking its address. This requires the head struct page of every
folio to be naturally aligned to the folio's vmemmap size, up to
MAX_FOLIO_VMEMMAP_ALIGN.

On arm64, the vmemmap is offset by memstart_addr, which is only aligned
to ARM64_MEMSTART_ALIGN: as little as 512M with 64K pages, where 16G
CONT_PMD hugetlb folios exist. VMEMMAP_START itself is sufficiently
aligned for all supported page sizes and VA sizes.

Raise ARM64_MEMSTART_ALIGN to cover MAX_FOLIO_VMEMMAP_ALIGN, and assert
at build time that VMEMMAP_START is suitably aligned. This is a no-op
until arm64 enables HVO, which selects CONFIG_VMEMMAP_OPTIMIZATION.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 arch/arm64/mm/init.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/mm/init.c b/arch/arm64/mm/init.c
index 4e7682dfe366..c3e937b842aa 100644
--- a/arch/arm64/mm/init.c
+++ b/arch/arm64/mm/init.c
@@ -35,6 +35,7 @@
 #include <linux/kmemleak.h>
 #include <linux/execmem.h>
 #include <linux/arm-rsi-cmds.h>
+#include <linux/vmemmap-optimization.h>
 
 
 #include <asm/boot.h>
@@ -92,11 +93,22 @@ phys_addr_t __ro_after_init arm64_dma_phys_limit;
  * in the virtual address space.
  */
 #if ARM64_MEMSTART_SHIFT < SECTION_SIZE_BITS
-#define ARM64_MEMSTART_ALIGN	(1UL << SECTION_SIZE_BITS)
+#define ARM64_MEMSTART_BASE_ALIGN	(1UL << SECTION_SIZE_BITS)
 #else
-#define ARM64_MEMSTART_ALIGN	(1UL << ARM64_MEMSTART_SHIFT)
+#define ARM64_MEMSTART_BASE_ALIGN	(1UL << ARM64_MEMSTART_SHIFT)
 #endif
 
+/*
+ * With CONFIG_VMEMMAP_OPTIMIZATION, compound_head() masks the address of a
+ * tail page to find its head, so the head struct page of every folio must be
+ * naturally aligned to the folio's vmemmap size. The vmemmap is offset by
+ * memstart_addr, so memstart_addr must be aligned to the largest folio size.
+ */
+#define ARM64_VMEMMAP_OPT_ALIGN						\
+	PFN_PHYS(MAX_FOLIO_VMEMMAP_ALIGN / sizeof(struct page))
+#define ARM64_MEMSTART_ALIGN						\
+	max_t(phys_addr_t, ARM64_MEMSTART_BASE_ALIGN, ARM64_VMEMMAP_OPT_ALIGN)
+
 static void __init arch_reserve_crashkernel(void)
 {
 	unsigned long long crash_base, crash_size, cma_size = 0;
@@ -218,6 +230,8 @@ void __init arm64_memblock_init(void)
 	/*
 	 * Select a suitable value for the base of physical memory.
 	 */
+	BUILD_BUG_ON(compound_info_has_mask() &&
+		     !IS_ALIGNED(VMEMMAP_START, MAX_FOLIO_VMEMMAP_ALIGN));
 	memstart_addr = round_down(memblock_start_of_DRAM(),
 				   ARM64_MEMSTART_ALIGN);
 
-- 
2.56.1.987.g2ec0ab4260-goog


