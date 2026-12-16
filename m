Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 75FB4606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 05:42:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mc9UmcON
Received: by kanga.kvack.org (Postfix)
	id 746E66B05D0; Wed, 16 Dec 2026 00:42:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7181F6B05D1; Wed, 16 Dec 2026 00:42:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 606456B05D2; Wed, 16 Dec 2026 00:42:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 38A2C6B05D0
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 00:42:40 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 96EDE408D3
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:42:39 +0000 (UTC)
X-FDA: 85548751638.07.746207B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id 068D84000A
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:42:37 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Mc9UmcON;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797399758;
	b=5c/LDd7+2ZKhEgSq7V5j6k5wys9zhjozsLPcd5JuqAwc4TgM4O6lw/G+e5+K03fv+O47Gt
	szpy1DffXmySlBdtFrLTCmLheqhbaJaLGkiibJmmm9xA/GIMxH01HLrA4xkL1vs4aj+z2/
	nyUiui884QZP1vqY+T5hCBeNuLcbJlw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797399758;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+ydKeO5dix/NkvbeZhzTxlFyVk1+fcLs6+s7LyVWrv8=;
	b=reSjGleLDQEu1oE7JKFWdfi1H4aNhlQq/ouo0Q2Y5G6K9S5qMlzKpUbZhOxcoCja9I7IyL
	57sJ8F6nwgfjrnd+NK91UD1a/D1eYf71dFckL0JFjHT87mIxeYgU8mCmticnLigT1BrJmI
	fyP6b2RzOGlzN+isInC1vmegm9Pg4WQ=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Mc9UmcON;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 965A761EB4;
	Wed, 16 Dec 2026 05:42:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9ADB31F01565;
	Wed, 16 Dec 2026 05:42:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399757;
	bh=+ydKeO5dix/NkvbeZhzTxlFyVk1+fcLs6+s7LyVWrv8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Mc9UmcON/dd7jsfrdS6tWS4LP5UivYlxQBuXUxmcByX/FwaDOpXq2MmZO77tBLA6L
	 Bfkhx6eh/OSwWthxjOBPh8nE8DJKMFiP3VvCWZpWt4nAyhvGGwif/1+hJhHoa2sp3B
	 png24Bb1cR4qehpvt+IsaQRAnjCdQKgJsodG8EJjZI1oNyQC+MQxFRVVhYYPnfSj61
	 AdWhBbZELZjgea9MkQcDWFp7nAqJUxt8Mym1IAJ2kchwYYU/UmUdkhJ/IRyvU8KPw+
	 EN8QQAG4nL6a8WuiXW/+nJpcdjVuE2iKSYf75Bx5eAQDK75SYdE2eA0eTu1EiERlIB
	 n5r83cxKXkOXw==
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
Subject: [PATCH v12 17/37] ptp: kvm: Allocate clock pairing buffer with alloc_cc_shared
Date: Wed, 16 Dec 2026 11:07:47 +0530
Message-ID: <20261216053807.127524-18-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216053807.127524-1-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: abausrm4391ekaja7xmbefcm9b1xyhtq
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 068D84000A
X-HE-Tag: 1797399757-647763
X-HE-Meta: U2FsdGVkX1/VNGTma++vA99XZ3DV6RWtq2bX3bBqDI5TZM8fjkrgjR0E3oCzwrfXVwQ32zx9oLVBvZe1B36nW7ycRaHmI65EYDmSNypfr1ZM0lwFwegdCMJx86xxqHdL7NFodS1afoHOVAhtm/6lNjaWgJ7nNi7nBifq/Qaz20hc6GNMzdR/00b83QsYYDjdeFDhZKGyVh+XaEWCAXeabZ63R3V3S5MXufpZ+uNdeisHJh0iTE5LycYkrjHMjFNOEM4182IlcjFTdRBXBC9Ygg+uYb0pMKCNiqzH0jrW/8Z8tP5+ynrzwyidzpC6dNDqdB4zoHV+gMI8kOxIH3RJ1fYz/W/jf65OMZ0hT/A5EkLQ6p7QgaFWikXpksmJDa1fpJIgjEn2bLJqhFT6TEsmHF75406yrqFp/13vQs5ynJije8e5TUzhBWqzH6tqhCaxIQmznDzUGuj0S7OCsa5mMoG2/PklCmUHwPKIYmFf8cfNcsjLakLWGUK/P2YQYQFwsUDZscUNXhA8Fp+ZZEb4YEGDtYbdJQCk/bZU7+Ko3B9+FIJiCe10qVkfaaQ5+qNN+ugcr3tB3CutNy0vjG1JSNRu80x2pQ//IoNlds2XjgkeJPb6/hc4Q6dqEFnBkb5vqBAgW0aIczD081DK5GrrVDo/0V0kteG3PjaHMZolQ8wrz2oA0PcWbcfOAV4A/yEdBR/mB6zH/3XSNzgPvXFyUzuqp+gjcVqHmRWtjqKPSv4+MiZhByVgoKw7N8vJbM14OY4PoQyEQPDYqhFyV66lk3+pKWTgEU00Gvb/s9cjXSvYrhaopAdm0hjC5+np8qrKRFB4NUSAN+jurnp3As9B8nNxX+vv3w9XCVoJXFPJYFfnXe9gsRXLza55BnCQKlTVSXHcE8C+3qT/mEfs5J+D73WssCTeGuJAB7ic5ECTLUbNy80rqaVqsag8BuoZxaZojiQekbB7NpvPBxsJkAd
 /Ak7TDv7
 sle3YOKl7MYWAMLXfBIkaztKi2145s+ImlyvMrwbRODBzbu4QnFMWKaQNeDyL7wkS1Oc3pXC80nCZR9nKlgZMoIBx4nP4eNmr0ojMLmqML0unn3Z4/fdPE9PqQuztXz3mEZLa4yScu8tbAVCR0gQ2CWU0Gsssegjjukx6TgQBKWdXs9v/D3cUkmcxGrtOB0GWHTW135Dt1WCpx5+1PhW46WY9m/Q38oLrsBMjerPwTzN+r+tPUeXcDud0wuXv4/rDJyT242OeAQT1OqF9rM2FR3/TnreK1Jc36MZmoLHE7xG6rRxMnRLFTEJiNh4unjGFM5icj/oxRVs4jRjLVE9l6KFTkX23gInOOJ0dUbAPsnqPwp2ojGm1NQTfqUWDT/chTCAMB2QDa90HJuDLniP/8DRQuS3ir4EN4LzdHcDZ9jvxPB+RnXPYmr4Z0NfjnwMaJNfCmHVawzIgWs+uVXuZ3UnTmsuO4D2OfQghyq78OYMJGioJ7ugqhJ6C1DlwabVhG0tx
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use alloc_cc_shared() and free_cc_shared() to handle allocation, zeroing
and the shared/private transitions.

Keep the CC_ATTR_GUEST_MEM_ENCRYPT checks, so ordinary KVM guests
continue to use the static clock pairing buffer. A sharing failure now
returns -ENOMEM through the allocator rather than propagating the
transition error.

Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 drivers/ptp/ptp_kvm_x86.c | 23 +++++++----------------
 1 file changed, 7 insertions(+), 16 deletions(-)

diff --git a/drivers/ptp/ptp_kvm_x86.c b/drivers/ptp/ptp_kvm_x86.c
index 811758bd8b0d..27ac0617b55b 100644
--- a/drivers/ptp/ptp_kvm_x86.c
+++ b/drivers/ptp/ptp_kvm_x86.c
@@ -5,8 +5,11 @@
  * Copyright (C) 2017 Red Hat Inc.
  */
 
+#include <linux/cc_platform.h>
+#include <linux/cc_shared.h>
 #include <linux/device.h>
 #include <linux/kernel.h>
+#include <linux/pgtable.h>
 #include <asm/pvclock.h>
 #include <asm/kvmclock.h>
 #include <linux/module.h>
@@ -14,7 +17,6 @@
 #include <uapi/linux/kvm_para.h>
 #include <linux/ptp_clock_kernel.h>
 #include <linux/ptp_kvm.h>
-#include <linux/set_memory.h>
 
 static phys_addr_t clock_pair_gpa;
 static struct kvm_clock_pairing clock_pair_glbl;
@@ -22,24 +24,15 @@ static struct kvm_clock_pairing *clock_pair;
 
 int kvm_arch_ptp_init(void)
 {
-	struct page *p;
 	long ret;
 
 	if (!kvm_para_available())
 		return -EOPNOTSUPP;
 
 	if (cc_platform_has(CC_ATTR_GUEST_MEM_ENCRYPT)) {
-		p = alloc_page(GFP_KERNEL | __GFP_ZERO);
-		if (!p)
+		clock_pair = alloc_cc_shared(GFP_KERNEL, sizeof(*clock_pair));
+		if (!clock_pair)
 			return -ENOMEM;
-
-		clock_pair = page_address(p);
-		ret = set_memory_decrypted((unsigned long)clock_pair, 1);
-		if (ret) {
-			/* The page may be left shared, so leak it. */
-			clock_pair = NULL;
-			goto nofree;
-		}
 	} else {
 		clock_pair = &clock_pair_glbl;
 	}
@@ -61,16 +54,14 @@ int kvm_arch_ptp_init(void)
 
 err:
 	kvm_arch_ptp_exit();
-nofree:
 	return ret;
 }
 
 void kvm_arch_ptp_exit(void)
 {
 	if (cc_platform_has(CC_ATTR_GUEST_MEM_ENCRYPT)) {
-		/* Leak the page if it cannot be made private again. */
-		if (!WARN_ON(set_memory_encrypted((unsigned long)clock_pair, 1)))
-			free_page((unsigned long)clock_pair);
+		free_cc_shared(clock_pair);
+
 		clock_pair = NULL;
 	}
 }
-- 
2.43.0


