Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 395F9606A323
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:56:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZMlxMTeV
Received: by kanga.kvack.org (Postfix)
	id 5CB2F6B0610; Wed,  2 Dec 2026 04:56:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5A3286B063F; Wed,  2 Dec 2026 04:56:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4DF7A6B0665; Wed,  2 Dec 2026 04:56:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2E5336B0610
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:56:16 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 8B9B8140246
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:56:15 +0000 (UTC)
X-FDA: 85498587510.21.CFB2252
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id E46DE2000A
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:56:13 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZMlxMTeV;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796205374;
	b=JnJtevpi1SlXWssuxmNPOQpUnQ1UaoSmoGC+OCiYXNcWe5ZW7p8GgvvgZsiUPZ2RQom1a7
	UjuKlJO2qCmEcBpiQxuA6RMQRH0rWS5M2hSsFCJ515dBgSqbsmUWmbvd/4UjfAEPxGcARp
	pC41D/ivw9C//jZOKJMvu0aQDA2Pe10=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796205374;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FlkQyuR4+McvuxWLS5Lp5NlWtzDB1aXeUnjIH9C+kwc=;
	b=feRpEv342iN8ExN4uZgTyecuLZaz9L4PqqLvyf3dCrOpnzP86N29jZx4ZCiVJsbPVGGhnb
	T57A47GId5vQZ+BDXdzvcn4GhRsjpTWHeU2dNkWSdqXBUg6zmBkxIFvCzrEtipaQIPL8tx
	+OprXVaASUri/iDwXUl2+HpPLl8n2aE=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZMlxMTeV;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3D2E340E20;
	Wed,  2 Dec 2026 09:56:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CD1A1F0089B;
	Wed,  2 Dec 2026 09:55:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796205372;
	bh=FlkQyuR4+McvuxWLS5Lp5NlWtzDB1aXeUnjIH9C+kwc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZMlxMTeV0a6Vq49rwNTS/gVxmbq8StsSoo+bKBn4eriGu02ltqcPLrhDpxK6Gc954
	 XWkJBsVgAULzgAvY39qLVYEWdjFIaOqr+X6kAYA4qpk6f0XBqESSfGhHbfGvWWTkb6
	 sEYhpBfITjq6FhNWyEmstwK+Fn0i+4peQS4HE/+1i+dAMUO2kvKxSsdVQOm5HUF+C1
	 KUfg2wdJWcgJmU9ey9qh5Ov+YFdUxgclo5LT+pw+8VAdah7vw+TRA0ccilUrVymzzT
	 1F8hf5RbpbtXWXOV8mgQB9Fa74zclQuoHBWNCeB8mTHQ84a93rxzifFEa7kWFRkioo
	 3AtkLtmmhro5w==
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
Subject: [PATCH v11 05/23] powerpc/pseries: Clear memory after making it shared
Date: Wed,  2 Dec 2026 15:24:28 +0530
Message-ID: <20261202095446.2029567-6-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: x4kki495agdoop49nuw85w3j11wc3gwb
X-Rspamd-Server: rspam03
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: E46DE2000A
X-HE-Tag: 1796205373-91024
X-HE-Meta: U2FsdGVkX1/9qzdBlq/GT/7aRGTwOB/I2HfQovGy3Lpld1TQSnzGR3GTi43SlpJM3Iiesy44nIHJIyyLXd530Z1F5tG2/QZBEORQbH0mRtA148zhc//cFcE6XAyjh26bP0AjAkDk3elocEXNNftoEtZ+hZmaIV1GLybaECvi195Qkhg23Z3QPBkI22LI13B0JkYNJyQfmSMI1de0L5FZA0OCG5Q6691XE73uu7LPx4bokBVTqxJpUejLGtNl9Jve8I991h5t9Wuv1rJgf3UYcYV0rV+V+egi+2ivy7xZvsDpbF3Fi/kqhVmfVJWxDbh6kz6/eADIiZrvWNFdY1BMqFjaaEiweMtbZjDOomWIKwgPQrrfcUymCOneXbD2YCI+j9a7+EOSHZuF/Cxlpu1whqvZSm/q8axhqKrQDDXmsNFBILUmjy0/Xn8cPRJTlpVfQSgX0Phf6SoazAvhLa31CO2/fkbPXP8wyJ1Y4NB2mW5km9V5lCqxBtl6eO1vh9wmLkA2X4NsSLhXfp7F7CgNW6IvAnTEqt/NeydEgkD/QYzsmMvziVhCRxl8YyYxsemVKQaXf7c54X4ldJRkrHyfWLaDFlRhQ/hfNvLWu6D+V5wMDc+ZbuviXa+bu/r+sHMuS08vEGkYtP+BmSCz39QhznA37N60Qc0tG+Oubjfcbr9KZ3AAeuQ20r80tvP+VXdX3dOpJWhe5ukpM0PRvbH0CpGdNbD+Of9dwjHNhdJ+VfDn66mdjZivXAdcJSAnJNKtC1BigNHX7naDIZ0M6z/9Y5q0kPs94tal+tHj+9hoTpcYDYVFd/UjHxpIvhHH5bHaLlWhVhKB2F/EjTo5DA5qAJKQhbelCCL0FAzmfmRR4vVwfFBzF7fuqo/na4wmgrt1lbU7m8h5Ws8lVyvWAUEPWdiSNrhGmZgubDoteYe0g/1ac9fISG8+C/PUCM435ffG5uf9WvAzNWob9MJBBTv
 od2bMQzI
 wkG/2JSHRzRRn1vQnzNtFytyX6//1f/FrKsLLoVAyuSJ+W3ooanGTXis2u/q23ZeHVohyM8wBdynXYVm9fiA4KziCSxIPrr+7FJp8Zo0Z42oSQUlDz8Gb9ANWdK/HH6nXUGAyNqVE3vf1YM0ORuiD2GJflZ1+HubZOEG73Zi6EAr3StwjLD1jK+3HF+IoIM1fQeSuIb4/drzeh2zsc9KPjsWuczuxAiIoGPsmgOoDtiPKLtgEWEweOOJ2Ts65Jsbb/x6tu8KbJ1zNQdnrbNy78BKHhXBgroQk9RczNi8Rm2un8oYeKPyRvGBnP+lXJIb+09k6NYfqPnFyumEoHcmvaD33LkWozqhS3NnuvsQMZqjc+0iIxkHau0MtGn0VsHtS93tn0965y3ZStdUiVoQCoTNjt4XAyepzCQvuiPWlnGzKFipb91kgm2eEINU0AAxU/JCCLP/V99kTwiFrTrMyecNO48SUGM5qmZzlcWCKfLOoW3Q=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Clear the final shared mapping after uv_share_page(). Firmware may scrub
memory with nonzero values during conversion, so clearing before sharing
would not guarantee a zeroed result. Also clear the range when memory
encryption is inactive.

Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 arch/powerpc/platforms/pseries/svm.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/arch/powerpc/platforms/pseries/svm.c b/arch/powerpc/platforms/pseries/svm.c
index 7a403dbd35ee..0970f1fb76d7 100644
--- a/arch/powerpc/platforms/pseries/svm.c
+++ b/arch/powerpc/platforms/pseries/svm.c
@@ -9,6 +9,7 @@
 #include <linux/mm.h>
 #include <linux/memblock.h>
 #include <linux/mem_encrypt.h>
+#include <linux/string.h>
 #include <linux/cc_platform.h>
 #include <asm/machdep.h>
 #include <asm/svm.h>
@@ -53,13 +54,17 @@ int set_memory_encrypted(unsigned long addr, int numpages)
 
 int set_memory_decrypted(unsigned long addr, int numpages)
 {
-	if (!cc_platform_has(CC_ATTR_MEM_ENCRYPT))
-		return 0;
-
 	if (!PAGE_ALIGNED(addr))
 		return -EINVAL;
 
-	uv_share_page(PHYS_PFN(__pa(addr)), numpages);
+	if (cc_platform_has(CC_ATTR_MEM_ENCRYPT))
+		uv_share_page(PHYS_PFN(__pa(addr)), numpages);
+	/*
+	 * Firmware may scrub pages with nonzero values during
+	 * private-to-shared conversion. Clear the final shared mapping
+	 * after the transition so that callers receive zeroed memory.
+	 */
+	memset((void *)addr, 0, (size_t)numpages << PAGE_SHIFT);
 
 	return 0;
 }
-- 
2.43.0


