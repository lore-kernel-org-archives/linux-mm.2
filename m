Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3EEA8606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:56:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cviu/P+m
Received: by kanga.kvack.org (Postfix)
	id 1AB8F6B05E3; Wed,  2 Dec 2026 04:55:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 134E86B05EE; Wed,  2 Dec 2026 04:55:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 04B416B05F0; Wed,  2 Dec 2026 04:55:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id DAB636B05E3
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:55:48 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 78CC3A0190
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:55:48 +0000 (UTC)
X-FDA: 85498586376.20.F67BA9E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf17.hostedemail.com (Postfix) with ESMTP id CBB1840005
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:55:46 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="cviu/P+m";
	spf=pass (imf17.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796205347;
	b=MjSQ4TkDUS2xBfubHuhNRGYtSN3l0lD2o+b8BZsuaDLXPPV05qimIhEnCeCWk7tgjMxc/J
	/SvTqIMX7NlX0FolsWhyChgVGk8dyfrzz7o+MhejcV/W18SJlVqzZtdApfqMYtaRer06cu
	SP0YblKdgoCLbmCUMLnG10HyEbWYF+s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796205347;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Mvi6mSYfv1ozf8gigh5MFYsjec/Vr6EyXi/KXInHCTg=;
	b=HlndJtfJh1uP4kjjk0BqAVdWeC4iUEi3WlcOgrUG9lrT83Lq5OjIV3LMI2hADwz1Ki38Tb
	7zgTKtkCe4GjAe3jyuh9NW76Roq+H4FS9NeuPexQkrFBxc4YTBCNjRCg9tevQEDyjengRB
	SRlgkoJQOtv4WWcE/cRr4sBidzRKxiQ=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="cviu/P+m";
	spf=pass (imf17.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 291F243DBD;
	Wed,  2 Dec 2026 09:55:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 565341F00923;
	Wed,  2 Dec 2026 09:55:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796205346;
	bh=Mvi6mSYfv1ozf8gigh5MFYsjec/Vr6EyXi/KXInHCTg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cviu/P+mfOJzmOfquxp7flT1ke+w0p0vevp7/jX1E6cPG2tkaj7GGSTykxgi+JhWT
	 /mjQo89AnC2BGY/sMA/cw1TvJfty7bO7wlSdGPhanZScPBfNFbfS3WpyoPAb3UnD+S
	 wNMll2u2OdqiOMIOFDn+4/mwkQmASvwd12GVP9cIgAxtSF6O0Wx+/nzor0JEjRi3q0
	 hg87PIuvnQ/WE7wed1885lNq0SrGfDNQkNlMkowOgaVUI/6LtuHbEn/L0m0PIhfWKi
	 42QDF3Ra2ivVGffttRFyfnGI9YVl9IkLR2F6gNBybYXOYzCaOqIrxyp9/ZhESn99tf
	 /09yuzoGpRC/A==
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
Subject: [PATCH v11 03/23] x86/mm: Use the non-zeroing decryption helper for VGA mappings
Date: Wed,  2 Dec 2026 15:24:26 +0530
Message-ID: <20261202095446.2029567-4-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: CBB1840005
X-Stat-Signature: ded58spqz96y7bjh4guazcw4jmeobm36
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796205346-852597
X-HE-Meta: U2FsdGVkX18OCkt3XRpVZSH2xDX/12GGIf2JRnQQSYq6QQX+V6XtB1T1f7kfD9rN57I0NpYGpHFRApG0D1NAy0gMzhrdPoSFYUnlSl3Ir0XMPFPh8tB+GNyCLiiAMmKeNomhttDon2JRO1Y8OKdDgHMQ6e4JFgs+60niQurzGgW+aeqKETaehMwVlY6PvAQtqn1jUId5koMyVJ7H84nWbXxejOCMGqWbgJkU6xZ21iSXTPXBaQDpBpNUUJ29yw682fLta/x9dwAAixwokfo92fvNWpdCJD1jn+JfLjRMqE8FsvHgLpM78XMDppPsJSZ6oiEJf0x6I44wIGbnchMtX3fXqJDaXcOaoKqyknF5WnqWOMjRqYrO8mFv60or01l9/I7S2GHaJgdt+wP+A4Hs6pe7wH276IBaohgzpQlTC7xVrcaSakfMkONTnIKL7QOA5dYARG/PcdLJr7Z4Qi0qg8xiR6pS5Cj8Kio89z9oPIA3RMFEPMiQK7OcqqqPriymN9kAjIPZTpVOXKapNad2NnmP6Gdyri8unoG9GZXd6G6idufctWDkoeqxbkA3u7eUMhsHJ5HkOtWHCrV8DEAdHfn8GESA077VbaY0brx4sBKlT9rqbj38gNg4XCzkR2v1UvDLb28yBfR4cDmGq8SwEUheEXmbK9/KORtM7bNSUHGEFnCyi2J6y08ZF1bTE57SIoXi7K0pf86VhV0dBx5dIn4Acr/qkEkQKBv6yGcszZFkLn34dLhMFAU0emnVzLnBSZb7ZnygSwoY38K+H0EGNMiSdJCm8m4POudrt86ZgV444z4N4ILUbP1k4s0c/l19bmAjjcUToc4osmxlPgbsuNvi32OsWFXuTWMEepgMRPgDLT7tnj4gWpTt5Vsb2y9M/x22XxaaYgiUBXxAjQUYVFaduFjCmxt7rW45ILqGZQako/MvyVBaL4iMzH+/QZN2WUrfKW0n4BT4vFLnHmK
 WSrbSJiI
 fNmEu2fKQYPGAG2P8Lp33fTfcTfUFSXdfS+ZUHYOonHyFBFf9PB3A6yap1xTL/OxsCEGjWURXCGMO7M7KD6bKYjcEyKxE40JsI5R9Xot1bx+2xrrSTyFFHj9clmFROoKpIlOfYYQz475A9YsOUVriHA68Ikc29l2P41pMSoFtkiTIt+ukx1hQt1RVXvNGl2XKNX8zDUxc0+hOmCa+/C2SU0Fi/2IrveOgGeA2jyWCCJIPRD6htxxRmWfwb1afe5wVqI5RbYomWnt3cyZqHoyayB82aAqi+lo+VaQ7IVxcuse/a6nc3a1wWJa5n6+33fTbq7njDeCZYA2Z3RnxvSgQ9rTwwYuqhkYGQEx7lKiulomGlc6hZhWXHWxb5OJxji+oqlADpOg7ooNoBS5F6HGoHrU66UZ2WqhSdwKvm8MGrRiEn8koItHnW2VDbp47HX2O/ltN5tM/dGKrRak99yUwkore3r2x5d/iKQy7RID14yUTGkifgZRnx+sHEvCP+eLHe8FyTPs7YGhfnDRkQGHF7aD+tADbKzSHOk4VITtjReBDlEYRP8pC1NtR5V+O1ZhVvOH8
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

This prepares the VGA caller for adding zeroing to
set_memory_decrypted().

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
index b1d5c5a0ffb4..16f3f57f973b 100644
--- a/arch/x86/mm/pat/set_memory.c
+++ b/arch/x86/mm/pat/set_memory.c
@@ -2549,6 +2549,13 @@ int set_memory_decrypted(unsigned long addr, int numpages)
 }
 EXPORT_SYMBOL_GPL(set_memory_decrypted);
 
+/* Device memory needs a decrypted mapping without writes to its contents. */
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


