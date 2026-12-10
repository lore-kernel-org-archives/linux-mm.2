Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DC6CB606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 17:53:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aXEylFFa
Received: by kanga.kvack.org (Postfix)
	id B22436B0907; Thu, 10 Dec 2026 12:52:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AF9876B0908; Thu, 10 Dec 2026 12:52:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9E8046B090A; Thu, 10 Dec 2026 12:52:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 753136B0908
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:52:33 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 1790F1A0644
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 17:52:33 +0000 (UTC)
X-FDA: 85528818186.21.ACEDC37
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com [209.85.128.70])
	by imf19.hostedemail.com (Postfix) with ESMTP id 578411A000B
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 17:52:31 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=aXEylFFa;
	spf=pass (imf19.hostedemail.com: domain of 33eYaawoKCHYpXihhYZilnaiiafY.Wigfchor-ggepUWe.ila@flex--vdonnefort.bounces.google.com designates 209.85.128.70 as permitted sender) smtp.mailfrom=33eYaawoKCHYpXihhYZilnaiiafY.Wigfchor-ggepUWe.ila@flex--vdonnefort.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796925151;
	b=e0LssHxV/ucJIo5S0UBuDt9HvXeE2QGFzs3ZLiHmnXi3FZqSfKJAf6hzbAI0k96KSN3v6w
	K0pIv3WoxVx8A7vZRyicyYy6oPtdn6Zd83qCAhlewfnicTft9gXRiqmvTT3dZBc8ItIUf3
	DJAuEBUunKDTRikqyTuQ+hW9OHF/6C0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796925151;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=g+YsAu1r25YKMqocjwtoUdKEUfQ3YEMr+mzb3zpQaMs=;
	b=qXiFtG7Ehy2KwAj92Lna9XFdidneWaqC4tb/4nHb7qZy8qsDR+XzsUfUuxgZz8jYjjKoaE
	Z/z0SbLPQlGmOnh7ZYMOhjE9dVRhJnDCeJjSc1JtmBE/n1dMzQqO7RVBKxY5/0CUHpwYmD
	3d1yeDVBwzsAtDYCBa9aeIOm69KfKB0=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=aXEylFFa;
	spf=pass (imf19.hostedemail.com: domain of 33eYaawoKCHYpXihhYZilnaiiafY.Wigfchor-ggepUWe.ila@flex--vdonnefort.bounces.google.com designates 209.85.128.70 as permitted sender) smtp.mailfrom=33eYaawoKCHYpXihhYZilnaiiafY.Wigfchor-ggepUWe.ila@flex--vdonnefort.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4a4654add56so414265e9.2
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:52:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796925150; x=1797529950; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g+YsAu1r25YKMqocjwtoUdKEUfQ3YEMr+mzb3zpQaMs=;
        b=aXEylFFae997oOvdOfoNSLVUeDbt0vjpk7K3KQjbMA8SnPjVyhp7SEM5lkkBI9a2tB
         G73ifZYt5kKORqGoGtyxsB93FXD2YDNcTjjv9kZYSqxAp1tFKqx2NhDjjJF/Lt0mWqaz
         At7f7BYAfQ9mLvcss0QdIpup/ORNlMJRY+jXf4GavizADdWmNfhgpvRS6lTHy2up0dV/
         0slngUZbLkubpXLBvUO/NqV9utsnQOmTxFf5XiDxtELnxG6GzLRsgSjJU7dR4Xws5xqw
         m3Wqe/NosDVhZxCVbtnNvmodD2/rnNtkPS5/sc0z9Ae2DESzxSJ5OaEFwiToGuLTPzZ6
         BeoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925150; x=1797529950;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g+YsAu1r25YKMqocjwtoUdKEUfQ3YEMr+mzb3zpQaMs=;
        b=C0YsgEF3EMjEWfFqjGQBkW075KOCmasu5jlhlOtSfwznM0PpF9DIwZoqXTabKLpspo
         JYJxgFgGpUK9dpcPo8gagbqD+etGfchudaJ9toQf1KTG2/ZwY/fRJ3Yzo9r6bRDNoD3I
         mfZZMyY6RxSjsgaBDZuWBJv8MAurklk1vdAmlQPphcM3cS7G3rRSOMkOnKeEPqU2v1Au
         5AsQr6V9jklmxKlWJS+xbfjvEiJ70EuIXjC6coIlIw1SjQIYt74KDWjhIDI7vG90bH/U
         XJN+uuEyHtDH/9HRVDW3LdbuC+u7Izl6yf5MqMTg1Z4f+GdyxBiYGd7hviOuazIfmsPV
         NxUg==
X-Forwarded-Encrypted: i=1; AL+hErEihzKxSp3vx5U6ZMP7qEcWcKCfgDFMfmHeSD2jA6p/Np7CWplU0j96RklnlnJWiuFewubhq1dvhw==@kvack.org
X-Gm-Message-State: APuU4Z/9cFA/jigf+DC8rgzj/0m1+P735GqnBSrB32umgLOUzUdWoacF
	zdFOiMR18/2ZsIpntiGnwcg1ZGfrGvm8PfnoId+zwz9jdUacpzAGaGMFWXMGViQwo5GI0LHX+ux
	iBVRKkAVsy+Hp5veDHjjaQw==
X-Received: from wmbz15.prod.google.com ([2002:a05:600c:c08f:b0:4ae:362d:4d6c])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:4e47:b0:4bb:5d39:95fa with SMTP id 5b1f17b1804b1-4bc27a0d510mr1891225e9.12.1796925149957;
 Thu, 10 Dec 2026 09:52:29 -0800 (PST)
Date: Thu, 10 Dec 2026 17:52:07 +0000
In-Reply-To: <20261210175209.224169-1-vdonnefort@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210175209.224169-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210175209.224169-8-vdonnefort@google.com>
Subject: [PATCH v4 7/9] arm64: Extract non-splitting direct map helpers
From: Vincent Donnefort <vdonnefort@google.com>
To: catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org, 
	akpm@linux-foundation.org, m.szyprowski@samsung.com, jenswi@kernel.org, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: mark.rutland@arm.com, robin.murphy@arm.com, ryan.roberts@arm.com, 
	sumit.garg@kernel.org, sudeep.holla@kernel.org, ardb@kernel.org, 
	thierry.reding@kernel.org, david@kernel.org, danielmentz@google.com, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, 
	iommu@lists.linux.dev, op-tee@lists.trustedfirmware.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: mnk1jqcank9unfuiwz3ooyodg9wypj5r
X-Rspam-User:
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 578411A000B
X-Rspamd-Server: rspam01
X-HE-Tag: 1796925151-895573
X-HE-Meta: U2FsdGVkX18PA1PhcoW0YWmEgL/iKazspYLN0TZ4O0V7Q+CcB/mF+BA857tKNla4NsAdiNrdBdw3hkYiMD/+bUYr2/ZxKWDi9RA2LfReI6IgBIK2Jl0v2S+vRkNP4tgR7Ut3grORp47/GNefjEJhEE1bzhdoEZYAf4MivlJb6XKu9kDE1hmq3V4I8puBSsWk8n5TYQ+midBQ8YNLke/YOoQDfypoBItChA1B27HfhLT8RkYvCXAbHzep0E5paYhptr+CFnS1ql0yagCxbCCMARUqlU0jTGwYDjbfVIjT+TiVRd8D1jEsJ9IxEwz5o4ClK+iAdXr68K+FhtTrOdJPWOrWjbXKyakS9HJk24QbQrfx8PMkYkuogrn4aBRpu3PXQC/pYyAR48ymqbX1qj6JQ1RbXH/pSd0ml5n26+p8QGhS5p2FgzCKdrBIfJw11vjdkgJ12hYVZiNFT55ZZtE9i7kjhC3KC1RkTEQKcdee/oMRAyp86w5hDPw705JZ1k2L1UmHOfT60nwqx04jG9/FpAix9dVDtY0fr5bS6ShyUchcZs8ykP1E60ahIaRWfBsDHBK15Zs5Cs9OBL4L4ey+4DasL7aiLFaz0MSJwrVi1m8axb+b/7+VAc7r25PEhYBVtgadyyRwVKZbPuFWN2gjqGTExnEhFg7GEHQabdOia8pTKDpgBFUyw72PUSGDvkdcg7YJw4kRUAMZzw0zEX4/pS6A3h4o/urxZAfdkK0ag9Ftqbz92/RbP/0XZYCbTYk7seI+/FgeoGkFhQveMAzDaznmxxezPSqXkEdQXabAmJBpiLmCMZ8mx3mksv4EmPLGGQswhRZye9ckVDoTd/yyL9fUZhAXjutLrAvmAcv3XQRPsyFeT/IL1guRKyZipxI2LZO1KBioelp2CJIvN2mZFI8BtieKpk0Uun5ClkTrwJYkTkncDHzPmERkWd9bCsDZeWtvM9oG7gH03a/+7Sk
 vEfY2n9t
 5jfJ4KSAy04I1ycUF0IroPZDIcLPRE03RolFDi/2DvdQyO4aprwTAghrIyN0n+hKFhN+iIGTOl2ffJUbul0qcSNTXHxNqdc/h6t5ZC4SW+AiHJRu2ZiYEi4GNf7/A2Soe+eMgi+YvHsfB14XuJwRetxQcZGiuKJluJmpP3WUK71brsDDi6X0XD6ZXY7KA9c6KGKghMSC3xjCfjB/dCiVT2m23F82gwRySXoLAxCLym0yAmonGyl3eqFYM6ufJfd/ixbprfs+pIGmm0MG/sBANvYdNEfYw2i/nfvkNtoDbjt9ytMuQ1ptY098pzCNzU1X+9/42f02MUQkt/WiUzaImSgKF7HdkNuRz7LFJecXAbLa6X6GZDjitE3LuuPYc/sBwVnaoGEIbLs+VmIs3DIy/+7yrKqh/qYstNZBP5hsc1QZT4mpGy+f8rs6MH6s8BR7REbxq56th7LLKGRmxh7MVqrNtns7VDcr+cmOO+od3KpyCWqj7y97t/xGCVq5zEA0yubwnacK5mtTmEzfozu+9ZWx1vEOu3aQrWksnW6mm+UiTvSEWyOdJMq/jRAECeKSeZHAhuytgz//JqRFcLWyGzkrWYj7KepvLAvk4L6QqMtxsOEYkA11Jck/ckCpJkLIJoN9YGPDxZtk0iHznzwS1k3Cc6J0lBQF/NMhafY5Xrff/owzWuBcIa8cqjcqKnWgUMRQqV9eN63JQmO0NQ3vWUrlkII/hjkkqJTLTv4pbGVJZ0hgBOzLhq1szRETLgi5VfAU0UHCqvgcp7wBF4JUJbKvsa4SvJcHJ7ZfyVPItR0VMH1irM1SXLR9jQisyFJkDUJ74DExGJW6nlroE1fOQSbsPjT5oLLC9Q+gMMGqYAQnD0FhoQcEDUtp38D/b8sxNcOnKetg/hM4gZ2XxqxRAkWP3KHOq8VC+q/YX
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The direct map API set_direct_map_invalid_noflush() and
set_direct_map_default_noflush() are gated with can_set_direct_map().
While can_set_direct_map() is globally false, it is still possible to
set the direct map without the need to split any block mapping for
specific regions marked with MEMBLOCK_PTEMAP.

Add the unchecked __set_direct_map_default_noflush() and
__set_direct_map_invalid_noflush() helpers so it is possible to set the
direct map on MEMBLOCK_PTEMAP regions.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 arch/arm64/mm/pageattr.c | 58 +++++++++++++++++++++++++++++++---------
 1 file changed, 46 insertions(+), 12 deletions(-)

diff --git a/arch/arm64/mm/pageattr.c b/arch/arm64/mm/pageattr.c
index 7e476caafd5e..07d3dd932459 100644
--- a/arch/arm64/mm/pageattr.c
+++ b/arch/arm64/mm/pageattr.c
@@ -167,8 +167,8 @@ bool __init direct_map_is_ptemap(struct page *page, unsigned long numpages)
 						      NULL, NULL);
 }
 
-static int update_range_prot(unsigned long start, unsigned long size,
-			     pgprot_t set_mask, pgprot_t clear_mask)
+static int __update_range_prot(unsigned long start, unsigned long size,
+			       pgprot_t set_mask, pgprot_t clear_mask)
 {
 	struct page_change_data data;
 	int ret;
@@ -176,10 +176,6 @@ static int update_range_prot(unsigned long start, unsigned long size,
 	data.set_mask = set_mask;
 	data.clear_mask = clear_mask;
 
-	ret = split_kernel_leaf_mapping(start, start + size);
-	if (WARN_ON_ONCE(ret))
-		return ret;
-
 	lazy_mmu_mode_enable();
 
 	/*
@@ -194,6 +190,18 @@ static int update_range_prot(unsigned long start, unsigned long size,
 	return ret;
 }
 
+static int update_range_prot(unsigned long start, unsigned long size,
+			     pgprot_t set_mask, pgprot_t clear_mask)
+{
+	int ret;
+
+	ret = split_kernel_leaf_mapping(start, start + size);
+	if (WARN_ON_ONCE(ret))
+		return ret;
+
+	return __update_range_prot(start, size, set_mask, clear_mask);
+}
+
 static int __change_memory_common(unsigned long start, unsigned long size,
 				  pgprot_t set_mask, pgprot_t clear_mask)
 {
@@ -316,28 +324,54 @@ int set_memory_valid(unsigned long addr, int numpages, int enable)
 					__pgprot(PTE_PRESENT_VALID_KERNEL));
 }
 
-int set_direct_map_invalid_noflush(struct page *page, unsigned int numpages)
+static int __set_direct_map_invalid_noflush(struct page *page,
+					    unsigned int numpages)
 {
 	pgprot_t clear_mask = __pgprot(PTE_PRESENT_VALID_KERNEL);
 	pgprot_t set_mask = __pgprot(PTE_PRESENT_INVALID);
 
+	return __update_range_prot((unsigned long)page_address(page),
+				   PAGE_SIZE * numpages, set_mask, clear_mask);
+}
+
+int set_direct_map_invalid_noflush(struct page *page, unsigned int numpages)
+{
+	unsigned long start = (unsigned long)page_address(page);
+	int ret;
+
 	if (!can_set_direct_map())
 		return 0;
 
-	return update_range_prot((unsigned long)page_address(page),
-				 PAGE_SIZE * numpages, set_mask, clear_mask);
+	ret = split_kernel_leaf_mapping(start, start + PAGE_SIZE * numpages);
+	if (WARN_ON_ONCE(ret))
+		return ret;
+
+	return __set_direct_map_invalid_noflush(page, numpages);
 }
 
-int set_direct_map_default_noflush(struct page *page, unsigned int numpages)
+static int __set_direct_map_default_noflush(struct page *page,
+					    unsigned int numpages)
 {
 	pgprot_t set_mask = __pgprot(PTE_PRESENT_VALID_KERNEL | PTE_WRITE);
 	pgprot_t clear_mask = __pgprot(PTE_PRESENT_INVALID | PTE_RDONLY);
 
+	return __update_range_prot((unsigned long)page_address(page),
+				   PAGE_SIZE * numpages, set_mask, clear_mask);
+}
+
+int set_direct_map_default_noflush(struct page *page, unsigned int numpages)
+{
+	unsigned long start = (unsigned long)page_address(page);
+	int ret;
+
 	if (!can_set_direct_map())
 		return 0;
 
-	return update_range_prot((unsigned long)page_address(page),
-				 PAGE_SIZE * numpages, set_mask, clear_mask);
+	ret = split_kernel_leaf_mapping(start, start + PAGE_SIZE * numpages);
+	if (WARN_ON_ONCE(ret))
+		return ret;
+
+	return __set_direct_map_default_noflush(page, numpages);
 }
 
 int __set_memory_enc_dec(unsigned long addr, int numpages, bool encrypt)
-- 
2.56.1.987.g2ec0ab4260-goog


