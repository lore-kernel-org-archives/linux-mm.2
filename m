Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 53441606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 05:40:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KqPQf3x0
Received: by kanga.kvack.org (Postfix)
	id 58C566B05BD; Wed, 16 Dec 2026 00:40:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 53C936B05BE; Wed, 16 Dec 2026 00:40:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 42D226B05BF; Wed, 16 Dec 2026 00:40:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 0E0EC6B05BD
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 00:40:00 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 6D2D91608F0
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:40:00 +0000 (UTC)
X-FDA: 85548744960.02.B3C4B37
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf27.hostedemail.com (Postfix) with ESMTP id D74C540006
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:39:58 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KqPQf3x0;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797399599;
	b=MT6CmaLz1SzCVRBylsTDv9sEF051CcE+qOiJJVIg+uNSClD8vikJ3cde688KgFlXt06YbL
	fUpTv0lHBn8lw1WmfHgQbdps+VoVWqHJRGCdEQkT5cquGK6m3AMsn5wWIpCxEsPSE4k7XI
	RXHXPs3axetwEhQsoNrLUfes5g4C7l4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797399599;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=g49VQ8tAMIdfz9m4XFOPlOMsbYUB4YYvVeaQkGiWb4A=;
	b=a4kBwtbZa2ngunGJiyUavNitVs7kPyQVxP94fHc+k63M5QHFzkHJMaNqdY1TAMepQkOqg3
	cBlY6t7SdCkjM5loSmVSo9OWzhgDPLy1jt3mxMMP390Awxw/Co/PPPUH88miK20BO+inC2
	3GAC/Y/txYkIkMVQ3A1kGMC4x/wTFxM=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KqPQf3x0;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7338161F54;
	Wed, 16 Dec 2026 05:39:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61DB01F01569;
	Wed, 16 Dec 2026 05:39:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399598;
	bh=g49VQ8tAMIdfz9m4XFOPlOMsbYUB4YYvVeaQkGiWb4A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KqPQf3x02Z+7F3bi9P729mWNCdiESNRQLZAvX1tbHVEMLbfh7rvhTPfX47pFe7kOf
	 Q4luPQPd1QwZoFHTPfd2f8RpJCisxxdK1bWIwaWEHwiRr53DEzc5e+EDW13C6fMal1
	 iVQV3zl+248f94R7djFy1NTZ1XuZmOPGwu0DzHQHJLEFxFnY/IvaHY5UGjImS8QMpp
	 4M+agap0DsX3IRwsx1l/wTPKZE2+TncYGJ2WWcvC3S3KQZkDP+ZDSQoxw4qx+2+4qB
	 uVtNnHYJhn99WUHkAlZHL5UwoWjutzv7s5v5hQJj3rfXHrIwOKBilKhbQDBLE15Sqs
	 0x4eeobkMngig==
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
Subject: [PATCH v12 06/37] arm64: Zero memory during private-to-shared transitions
Date: Wed, 16 Dec 2026 11:07:36 +0530
Message-ID: <20261216053807.127524-7-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216053807.127524-1-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: yg8wutdhdghzmi11r68br4x6u4be57gd
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: D74C540006
X-HE-Tag: 1797399598-352962
X-HE-Meta: U2FsdGVkX18nyWV7jIpB3kocRweUp4vfXq7XYn8HIayOmiA9qljkonTViBFii85X2+mFAhRHtt5nQ6MCGWvpFfbeVK1R923ge/UHTPPVx2V7N0UzV6kEqy+mMkv0wcSnP+13j6rl2BL1eqg9+aBYWfbpRtp37jxKJl2wCkKl4lSfLMS/0DngyJdBuCTNjRWtibSFNDyq4TnmqPLLKKlOOrdylpFAt8NDTNJaRy58Mo4cJ+8v4v+dw80LenEXZaCkhdGKwQwoKx2JN0hBqmdC/qOduxbOR4Rl/dHoPTAAY282D7lPH/ZLDOlZ1JQhLeC1SdJLXP0hYiXmDze5tQ07+0M90AWWVuhnkqoviwS9ob9GOJh9p7ZmptyvCU+dc6cJ01iEuPmOB+xvCDR2QsNShjaO8SbOcCNCk1w9i5YS1eKACDLfcxepywQPXoJhs2RYhGGKKgwxgaJxBMcqTz1um/AoCJboXLTroKY29/aQME3OdIXQm/DqhtaP/o7qRXAchHrvRroIBftwdayMYb6PUfTEuyynNU75SyODei3T94XKHu8F16wa+jeWp8daq3DbPSAEp8YFkodZilgx14NxD/mm4XBTrJWg5ycLflIjDegNv9/dNDXy5G4n8Sm7enf8S9iFHeUOkcTFSRO4yaG4oxNk7SxZ/C0jHDpTnyj52VLyhbC0cf3/PZ5Gg+y0ZdtIU5Jb+28UARheI4fdM8sa73W9IxZ7J+f1OPQMW4iDxdc97mIhcuOU9j7CcCM6fwZVZLHM7Y+no/iX7sgtF6FMSDGj7JlrT/JmBanTElVvkk25fNs8aYffcRJn0gJTK67FtQ0I9kvWsT2XE1NZGn/MZYYJCR4SKQvSFpE3QiryR59SAqTO/2ktMVRZdRxS386mx/KgprYMOVDj5M32Zr467lz3n/51J+Qb8E9xdYcsYjdtyWOhX25cR9jCXTcEzW2d828y/gRKMTUTLv9nP9Z
 beiu5y2f
 /QyfgAHmuauCV9cOkKPrDPIsPBpXOEAhDKuWaMxUOx1freBim5OIZuL3kT/q8UgfOIkHQ0YY1H1oe8eLWxo0+vDPex7APcisbaohDvIwCHTzVEwIGmXX37Bcips8qWgP17m32rBtfT7Yd/fyhqmMFcIG816nG46LBhafIQTBhFcSp4s13sbXOZUJ2x85z23JETvjyz6jz//HS6XMn3JZKOXlEE75KlOc2lUo0JXD92ScKrRuvWEn/7OvciZAD4lrq/XdrPaEahd1ReYi2BfxYV07O+SydwH6LrAZ0/1MFAC+4XrpgXd7rpWQU9guuSDdGqZaHi/nI11yCn/MLrvdMrgaHmmZYpd6GvRRJDcTFCQIPqpcB9pExEo2JE2hIcGUz5unR1hrOFuOWm0m2/xri6wiL0Yb5xHG/cE6yZTImYLKAtCRQRdip7AUaSgwzHrPYMhpGQJcHDzGywtJ9Hp6apsR0XNvOMxVWQZhF6zBqGZ38fsVCsHBpoLl71P1A5hQJGgs/1BxLfphI6cIFm0k1lmTGZrBfuwVrLlVIJwQFRHJxMnEKiR0AoYFYKxSOpnvlpM4ay0y/rzK6NlsaWh5Z4SDlo+JqXblmIR9kTiNitE5PuVA2Wu/kDpq3+6tzTgxlTbfJ/gcmi3GdAyXoI9Pqt+Xt/pOl9nVUux/KbkTLxiPWW5wxXn9qLsU19Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Zero memory at the point required by each arm64 sharing implementation.
For pKVM, clear and clean the private contents to the point of coherency
before the host gains access

For CCA, clear after successful conversion because the RMM can modify
the contents while returning the pages to the host.

Clear the range on the no-encryption path as well.

Cc: Catalin Marinas <catalin.marinas@arm.com>
Cc: Will Deacon <will@kernel.org>
Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 arch/arm64/mm/mem_encrypt.c                   |  8 +++++++-
 drivers/firmware/arm_rmm/rsi.c                |  9 +++++++++
 drivers/virt/coco/pkvm-guest/arm-pkvm-guest.c | 11 +++++++++++
 3 files changed, 27 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/mm/mem_encrypt.c b/arch/arm64/mm/mem_encrypt.c
index ee3c0ab04384..25eb67138b28 100644
--- a/arch/arm64/mm/mem_encrypt.c
+++ b/arch/arm64/mm/mem_encrypt.c
@@ -17,6 +17,7 @@
 #include <linux/compiler.h>
 #include <linux/err.h>
 #include <linux/mm.h>
+#include <linux/string.h>
 
 #include <asm/mem_encrypt.h>
 
@@ -42,8 +43,13 @@ EXPORT_SYMBOL_GPL(set_memory_encrypted);
 
 int set_memory_decrypted(unsigned long addr, int numpages)
 {
-	if (likely(!crypt_ops) || WARN_ON(!PAGE_ALIGNED(addr)))
+	if (likely(!crypt_ops)) {
+		memset((void *)addr, 0, (size_t)numpages << PAGE_SHIFT);
 		return 0;
+	}
+
+	if (WARN_ON(!PAGE_ALIGNED(addr)))
+		return -EINVAL;
 
 	return crypt_ops->decrypt(addr, numpages);
 }
diff --git a/drivers/firmware/arm_rmm/rsi.c b/drivers/firmware/arm_rmm/rsi.c
index 0fcc4e33bd92..2c1591028b0e 100644
--- a/drivers/firmware/arm_rmm/rsi.c
+++ b/drivers/firmware/arm_rmm/rsi.c
@@ -6,6 +6,7 @@
 #include <linux/jump_label.h>
 #include <linux/memblock.h>
 #include <linux/psci.h>
+#include <linux/string.h>
 #include <linux/swiotlb.h>
 #include <linux/arm-rsi-cmds.h>
 #include <linux/kobject.h>
@@ -146,6 +147,14 @@ static int realm_set_memory_decrypted(unsigned long addr, int numpages)
 {
 	int ret = __set_memory_enc_dec(addr, numpages, false);
 
+	/*
+	 * The RMM may scrub pages with nonzero values before returning them to
+	 * the host. Zeroing before conversion would not guarantee zeroed shared
+	 * memory, so clear the final shared mapping after the transition.
+	 */
+	if (!ret)
+		memset((void *)addr, 0, (size_t)numpages << PAGE_SHIFT);
+
 	WARN(ret, "Failed to decrypt memory, %d pages will be leaked",
 	     numpages);
 
diff --git a/drivers/virt/coco/pkvm-guest/arm-pkvm-guest.c b/drivers/virt/coco/pkvm-guest/arm-pkvm-guest.c
index 26fe9c3f22e3..819c26004c99 100644
--- a/drivers/virt/coco/pkvm-guest/arm-pkvm-guest.c
+++ b/drivers/virt/coco/pkvm-guest/arm-pkvm-guest.c
@@ -9,10 +9,12 @@
 
 #include <linux/arm-smccc.h>
 #include <linux/array_size.h>
+#include <linux/cacheflush.h>
 #include <linux/io.h>
 #include <linux/mem_encrypt.h>
 #include <linux/mm.h>
 #include <linux/pgtable.h>
+#include <linux/string.h>
 
 #include <asm/hypervisor.h>
 
@@ -61,6 +63,15 @@ static int pkvm_set_memory_encrypted(unsigned long addr, int numpages)
 
 static int pkvm_set_memory_decrypted(unsigned long addr, int numpages)
 {
+	size_t size = numpages * PAGE_SIZE;
+
+	/*
+	 * The host can read the pages as soon as they are shared, possibly
+	 * through a Non-cacheable mapping. Clear them first.
+	 */
+	memset((void *)addr, 0, size);
+	dcache_clean_poc(addr, addr + size);
+
 	return __set_memory_range(ARM_SMCCC_VENDOR_HYP_KVM_MEM_SHARE_FUNC_ID,
 				  addr, numpages);
 }
-- 
2.43.0


