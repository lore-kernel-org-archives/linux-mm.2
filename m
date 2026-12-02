Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C76EE606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:56:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FRoR64UP
Received: by kanga.kvack.org (Postfix)
	id 57DD26B0601; Wed,  2 Dec 2026 04:56:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 555906B0669; Wed,  2 Dec 2026 04:56:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 41D266B0616; Wed,  2 Dec 2026 04:56:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1949C6B0669
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:56:29 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 9ED5F140236
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:56:28 +0000 (UTC)
X-FDA: 85498588056.04.16679FC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id EDFC84000A
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:56:26 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FRoR64UP;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796205387;
	b=LKxKqn2dz1SyZXuPvZEPS1tTcU3gDWgcyRGa5RknkmMgDHgUYFCOGuCbkGU7FDaTiHUFEm
	vreOcnRmFT4vTCpvgyltr5MqQFf9ODNk6fQ1CQvJoYPUn5mMerm5gll49Etchvwq5Meq+d
	QZgbbRsdjOqQt6aqBdGAELbUNAC01Zk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796205387;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=g49VQ8tAMIdfz9m4XFOPlOMsbYUB4YYvVeaQkGiWb4A=;
	b=HtB3LWLPtt6YW34u8a2+Z16hLExm1cnQRNVbqoI4evABmg/RvTGhEvzvFVuf9QwfZyBEgE
	keUeWk5CFxO+NuQ6IzzFTMYjy6goRtK0TqAdulnKsnEdbYnx514EJluRGFTzWn3WjMl+5s
	javK53CLlPYpZ0c5WjPzR/TuD/c7XGc=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FRoR64UP;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2FA6040DF5;
	Wed,  2 Dec 2026 09:56:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11CF11F00926;
	Wed,  2 Dec 2026 09:56:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796205386;
	bh=g49VQ8tAMIdfz9m4XFOPlOMsbYUB4YYvVeaQkGiWb4A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FRoR64UP+8nwmNvXjUKwqeRMreGPWfSVpzyMuRWE2a+dctU/urSOVoHpdVebx37eK
	 5CIaUL81tCdhCAidJfNFG0PSo4gEdYQ3cTQCZhUt7LjVWu4Auwtwj0VnBLHbW+hAzH
	 D0r+5uzYp01OZuWF9a5KJLEX6RVNxViSO26HR9tOqN9lMnUOhCxR10Quf1jyE4cYbK
	 L93d6hQoxLInvAy7MuUWXPzR20TdcaQw636zfkgR39o6Nj/JFzJ5vPON+NCHxOXhDd
	 2b3iBpvxjGPtHF5JYSb07KMyHFLjA3LrXngLjzpq1xOvXBUpb9zwFjrG7Vc6/eadsg
	 3JI6+Q8kJi6Bg==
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
Subject: [PATCH v11 06/23] arm64: Zero memory during private-to-shared transitions
Date: Wed,  2 Dec 2026 15:24:29 +0530
Message-ID: <20261202095446.2029567-7-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: j7adjc1nphjkdujd9tapj1ffoieaf8pk
X-Rspamd-Queue-Id: EDFC84000A
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796205386-323920
X-HE-Meta: U2FsdGVkX18xM2Hs0xqDnMvYhu7SqNcNcwxDILDJbYyFRHWHXx6RH0OEGaK+U8XHsM4mSEzxCnkuUkURDc6YY4VipMP99q5YeWgs4n2p8jlKIaadIA61Zb08EugFyQvFjW2xitPte4hndQ45JYSjuh17P7oDcW5odjxLomaY1s+ijT0XgF2bPl8iSzSdwQgt2dWJ9/t19eKgOB6MmnjZgNNd2dkqQ4bonLNWEmJq+XFT1CXFFP1s92bT8aCSyRMBvbiqyaVOtrtfPLm23hC5wtCXhDwSBOOfBWwEBHCNhNllQYJ28vJPaw9LlSaKceLLPpdAXqjoDRWPSO8Krvo1KegmV0bA/crxwkrLG1cX2R02tMNCBhZh58adFbXg0w4fXEif7+/rwTExuROG3RckK9j8/3lYiqkHrc3LLKAOdF/immB7jG4YyCs54p0QlWbBw/HZoRuVlqxTZL3AZqr2aBhPFVb3LXDwoR46C++6E8bMuiTN8FZHl3Xq/NmncBAFJgPZYMzOV9JMSHViFAjDKe4p7kYYVe3wVQW4phRPSun0kFTyHgqT/KlGN/7dPc+PRXF0tF7vPNQS9AeM1dDxCrMjUMnLr9qXb5+W1XcSJxWh1iRBS6kTrTLMXNZzkj9ra4a4vK8TizoZ9PYs8fuXmBTjN5G0rD9s8Kiq4cT3UqqP6DGpavF/5EGWuRApdYUvxSTwChxAkVuuN0arsduThVAoxTChasEO21s0nLGa6Q7o1DNeCP4xEXKZZKg8nGss6tZlVYC8XJbMr+cw02bzM3JqlR6AnOd3NoncaE5RQnhyuoKd7S7PJ2saSWuXCaiO88gr8IkmSyyeIHL9Ct0533HWzu2H3qkgm5OokzIwitkhTERiBE4WZquIdWn+BZYsxtz3gW4x97MEY9zLpv9gP0xzuczVACCfYgwmMVRuA1qZVKz/t9hHcnPJp2jEkdW4OZX6HnfZgLt0NwPXP68
 Xv2ZII+1
 nLcFSXkIcF9VUYi8NBH7e1E+lwST4P/MmGoOxPL734s3OlYLOQIFtOrRFGGBKk71QHqRCSj76gjBE/VIGrhu+I4zycoPV7sGEUk/ASos/YNyBVmt7uhxlnOMob6wEvhwrb7r46pHLgtyrNBdaUdgt8WNPGBsUQgD4tooPMVYDzM9O1Qu2ymICqi0K5V+QK8CzuJLfTvbIQC86SF78s6evXLNHTW4w+E3nhEYVvXwKUUfi7nMguWZt8P9z65cl//9zBWEnvGIZf3Pgi4eAQpPFq+XZJhQ08jXdJx9K5VPnalgCWiGiqqOqRSO5jCKVkhVqYRGybNI38YTrDoNS+ko4K46QqsuvuwvcO7Y0R5rpi/cqK7E2iqemYePW3h29DAzvH3pjRqEUW243vCl2Zq2AvSUwwdo2LENddmixRypt+kcxlakR3OWwwbTefvGlDcU54eWVVs30x07C8rJsFcc78rTgQILBuDYFjykrm+I+VTSRaCM1fUibhWQkAflBc2qa1RTEGDzu7nxjQAQ=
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


