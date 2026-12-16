Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AF575606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 05:39:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dl+IXuYW
Received: by kanga.kvack.org (Postfix)
	id B102B6B05B7; Wed, 16 Dec 2026 00:39:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AB9A36B05B8; Wed, 16 Dec 2026 00:39:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9810B6B05B9; Wed, 16 Dec 2026 00:39:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 645506B05B7
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 00:39:17 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id D743B160399
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:39:16 +0000 (UTC)
X-FDA: 85548743112.21.FC278FB
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf11.hostedemail.com (Postfix) with ESMTP id 2E60140002
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:39:15 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dl+IXuYW;
	spf=pass (imf11.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797399555;
	b=F0KpA4zaUIIOY068x+bbFESdemAOPsFJ9fBQfLvZU5gS5GRDJ4lx9KsYDGt9TNEG+rGbfH
	rdiAO3RmN5ny8IAHE5z/eDdMPbX3Sj+UvaSnVnfJe4my0eqODmX2yjAZ8vFZBrMgFJTd2F
	wrD+GBziRGKOrvcw59wbANFxAztbOL4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797399555;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1+88iWM5YDdYJy8TI8/YKaUDlyFubNetG3zovPqAP7U=;
	b=iQdqYJYTAO1XMQDCiH0nCXUbBTAjFmwlFhTzl08ro1AAORbXibHcnJlwM6Tw1RUv2QUuc4
	bwnz29upmGkPPfCWTmYjno5udgn4l5zDPPLAtd9oXzZbfISCSBfOvkL4aCtidvjufvWikZ
	Suq80yKAuAp2eNnFswW6c9+xXTXhCMI=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dl+IXuYW;
	spf=pass (imf11.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 70CB740B20;
	Wed, 16 Dec 2026 05:39:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72D621F01562;
	Wed, 16 Dec 2026 05:39:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399554;
	bh=1+88iWM5YDdYJy8TI8/YKaUDlyFubNetG3zovPqAP7U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dl+IXuYWTgO2HfsFEpRC+6zvKdD+JCEa0jpRJzs03b7twxSa8r7Cb1Y1Rjp5InpOs
	 IuuSVyWYSlUyiGNQdaS/a3zCvIhgE9GogGr8B5XKC8KZiTIxEL3bLfiHXM0RoAjD19
	 nJ7i9oxCeu2BWw/hZ6UWGSKAVl8+pEWCaD5JOqVYSAzhQi2e6YqHTJ4kdFjqWVuCYo
	 NW/vhBc4fxnUVjUBr2FduGiUQvvMfnkiXfelwDQ0tVfJ1NpAWHClPm6gzw1AafPEMq
	 p0XKgQVCLOffAha0D4HTrLvFSc7E08Mt0LGHy/3Y3L86YX0bV4PFC8ZiKO4T914f+O
	 Rt4kUxatF7GPg==
From: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>
To: linux-coco@lists.linux.dev
Cc: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Joerg Roedel <joro@8bytes.org>,
	Marc Zyngier <maz@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Will Deacon <will@kernel.org>,
	"T.J. Mercier" <tjmercier@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	x86@kernel.org,
	dri-devel@lists.freedesktop.org,
	iommu@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	linux-media@vger.kernel.org,
	linux-mm@kvack.org,
	kvmarm@lists.linux.dev,
	patches@lists.linux.dev
Subject: [PATCH v12 03/37] x86/mm: Use the non-zeroing decryption helper for VGA mappings
Date: Wed, 16 Dec 2026 11:07:33 +0530
Message-ID: <20261216053807.127524-4-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216053807.127524-1-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 2E60140002
X-Stat-Signature: i1iq7tamxpyy9cb3j6osu8rbtbuz9c8o
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797399555-781849
X-HE-Meta: U2FsdGVkX1+TzRRldS3njsyIW64q7PJxLw5Q+6+OGjZ+U0DRmrxVlKRWmfzgWCg7LlcFa1Gv5SmLRHcRaMaHYBpkKowgm9QLQnHd8FfyqOAQ/xI3cCLtk3OFLXEDTh0kPt/5Ojn+X2PMfSxvvBbexIAJp1/9mPEpJVijZo7a3GsHke8uW3c7oflJyWqIeDm3jYVhlKTG+SxJXjVffQhtPsfwTQcGYVpdt4HirXJ0WRgZD4uIsLiQTyXrJ/JDaqqaCZoXjhCOwLli4veIG9crZXGtfdmmWo7S3FTDli3oUOQ+EQ1e37Vca1k/nhAsxzHonPAaZW0TA44E4zQGXnA+sdlPN5r8KpmsgE0odeeB4DsI2GHcH/HxOYY6sRMpI6AE1vS5DJoSLGX3xgSPh1rcfdqo4q322hcV1+pdO+De+1KS+KfLEiG+T/8DksIGpL69MPOyYAQ0UZkch5KOFM883lPF3h6g90Mm/2SIn6ZxLrRG+9E7lPxX/iwLSVmH66pCMfissvq2EsRp6LxecxowVESvrQGoLtmMVtxnmLknFUCbd9P2ZAU+MxdTieY1R6Jm1E6YWGoFa3qZhh6Keh+Bq379lOEHS+UDglNC1kQnuOj3x7Ad0pJN0msw8VSWMV8IiRc4Qdp36JjOrYvfJKCfcnm/ntPGRie2IEBVZLI0JhWqT8C0PJs5eMdTtd1tkXw+0Fy7ZLYz/YU6u2dNx16mu2X6iTMBPjFzSkcO7zDPDCmArzboxF5ZnhNAblvUwy9BH1ypUXekGY9kAd4YjtHLN+uivw8Ui39LB+yAxk7Nn5SQVWZgYvPTF9q64rbZeyKbZssf2M6O/LJGJ1dzxXschlas9iCCVjP1IPr3ZhrrJqgHbr51XDVasQ+dQxYKu/FFAOiYyShysaJjU5Ajbz7ImT33Rb7PzbvE1U8L4W795bhqULlCvzpPzqrOboZLNZYSa/8iCcjjYoU/WsIyAyh
 vqL0CkQt
 p4Ehfa8T7hRR54jqaj6CuEXqD6tDeyDCiIdqx33lNpOWmRPYq0E/thTsUcsg7SoRhhUxabJS93hVWCSdRZUv0Cg9PKPaddvPzXu7vxg6KS2ectTpHAI1TXylmQ0yv3VqVwOvJmDuy7H1SqRc6RUSiIiGWxqPmwpLkTMP11mFzcGIsrK828BfJJYG0snd8E9FYdnR2HPKHRjIKuH6sxOlUn7Oh3Kkc3gZo8Zj3QMFGmgSf99MaSrKzRLGOOVIhZfK+0LcB/pDye/6kDscZ6gdN9r2hEJou+qqEh6SSXq26jOdSM0K+Xc1D7QYH+l9yUFaJFhRUPeDQt49dkDPDx05fzwpqLnDlzS7oIuKVGVNlD1ZzErygHMLAtc6sxrjh9sBE987FDRmMgDnqO0NCE9o7fx5EOqj93z8eNpgLKq6+iHNq2nA1/duMxLSERaoA/o1r4tNvSWRyHX7MFpEuElF5g9MjFQhg6ykVGLCrhbaLnzJrlFPG+2n+BYGK4REMw3WOhqSr1oOKXygqcQ2oD1C850D4FaHWyET2kXuBCBhbf/PzCSJWdMPFsitGwpkAWDELUwmZ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add set_memory_decrypted_nozero() with the existing x86 decryption
behavior and use it for VGA_MAP_MEM(). Video memory needs a decrypted
mapping without an explicit memset() of the mapped range.

This prepares set_memory_decrypted() to zero memory by default before
returning.

Cc: Thomas Gleixner <tglx@kernel.org>
Cc: Ingo Molnar <mingo@redhat.com>
Cc: Borislav Petkov <bp@alien8.de>
Cc: Dave Hansen <dave.hansen@linux.intel.com>
Cc: Andy Lutomirski <luto@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>
Cc: x86@kernel.org
Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 arch/x86/include/asm/set_memory.h | 1 +
 arch/x86/include/asm/vga.h        | 4 ++--
 arch/x86/mm/pat/set_memory.c      | 7 +++++++
 3 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/arch/x86/include/asm/set_memory.h b/arch/x86/include/asm/set_memory.h
index 39271a5ea925..dfac1dde3714 100644
--- a/arch/x86/include/asm/set_memory.h
+++ b/arch/x86/include/asm/set_memory.h
@@ -52,6 +52,7 @@ int set_memory_4k(unsigned long addr, int numpages);
 bool set_memory_enc_stop_conversion(void);
 int set_memory_encrypted(unsigned long addr, int numpages);
 int set_memory_decrypted(unsigned long addr, int numpages);
+int set_memory_decrypted_nozero(unsigned long addr, int numpages);
 
 int set_memory_np_noalias(unsigned long addr, int numpages);
 int set_memory_nonglobal(unsigned long addr, int numpages);
diff --git a/arch/x86/include/asm/vga.h b/arch/x86/include/asm/vga.h
index 46f9b2deab4d..e1e91dfa399d 100644
--- a/arch/x86/include/asm/vga.h
+++ b/arch/x86/include/asm/vga.h
@@ -14,7 +14,7 @@
  *	On the PC, we can just recalculate addresses and then
  *	access the videoram directly without any black magic.
  *	To support memory encryption however, we need to access
- *	the videoram as decrypted memory.
+ *	the videoram as decrypted memory without clearing its contents.
  */
 
 #define VGA_MAP_MEM(x, s)					\
@@ -22,7 +22,7 @@
 	unsigned long start = (unsigned long)phys_to_virt(x);	\
 								\
 	if (IS_ENABLED(CONFIG_AMD_MEM_ENCRYPT))			\
-		set_memory_decrypted(start, (s) >> PAGE_SHIFT);	\
+		set_memory_decrypted_nozero(start, (s) >> PAGE_SHIFT);	\
 								\
 	start;							\
 })
diff --git a/arch/x86/mm/pat/set_memory.c b/arch/x86/mm/pat/set_memory.c
index b1d5c5a0ffb4..2aea3c72dd75 100644
--- a/arch/x86/mm/pat/set_memory.c
+++ b/arch/x86/mm/pat/set_memory.c
@@ -2549,6 +2549,13 @@ int set_memory_decrypted(unsigned long addr, int numpages)
 }
 EXPORT_SYMBOL_GPL(set_memory_decrypted);
 
+/* Change the encryption mapping without explicitly clearing memory. */
+int set_memory_decrypted_nozero(unsigned long addr, int numpages)
+{
+	return __set_memory_enc_dec(addr, numpages, false);
+}
+EXPORT_SYMBOL_GPL(set_memory_decrypted_nozero);
+
 int set_pages_uc(struct page *page, int numpages)
 {
 	unsigned long addr = (unsigned long)page_address(page);
-- 
2.43.0


