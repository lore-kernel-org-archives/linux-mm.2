Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3F5DA606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 05:42:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ttuc5ojG
Received: by kanga.kvack.org (Postfix)
	id 4A8936B05CE; Wed, 16 Dec 2026 00:42:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 47F106B05CF; Wed, 16 Dec 2026 00:42:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 36E6C6B05D0; Wed, 16 Dec 2026 00:42:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E78666B05CE
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 00:42:26 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 356741608C0
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:42:25 +0000 (UTC)
X-FDA: 85548751050.16.2254FCB
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf20.hostedemail.com (Postfix) with ESMTP id 978411C000F
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:42:23 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ttuc5ojG;
	spf=pass (imf20.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797399743;
	b=ql3oSu8G/SeBWbMr8dWkBzFPlOtNdOIbeOFgyXwtW49OZMUqxE+thHgWVj/yopElOMyIvJ
	tfAe4M95MZrFtcDJU8P9mJ+2cmuxJVkX6ku0pRlsHi4G0eyZVFffqGEeoV2tfJbekjgj92
	G9j71lcfay0a8rGKcsGQ4pLb6PzO4GI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797399743;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ozq/oMn8tyjBAa8QXSnSxeP8Rco4WHwbnKuTtilJFNc=;
	b=Mk7c353cK2fVfXNoU9FZ01Ixx8HMmJ5q65LJuTClF24J+wuvVlFc0STFFIenysgockbOmT
	XcI1OKazsrqZujyhTDhp6mqsVpiVm3xJGCYR+VdLf/If+h/RRlKHmQnm/t8uFp+KBXCgg8
	o5rP+PEKbXDLtLOhWzzRsMYYlNrfciY=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ttuc5ojG;
	spf=pass (imf20.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 29FAD60DA4;
	Wed, 16 Dec 2026 05:42:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F9EB1F01567;
	Wed, 16 Dec 2026 05:42:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399742;
	bh=Ozq/oMn8tyjBAa8QXSnSxeP8Rco4WHwbnKuTtilJFNc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ttuc5ojG54W1DnchVIt0mKUu7jw9i6NpfLgChfWryiUUZSBye8hysuQ3Uux43cGCa
	 oTLow0CqOTNO4Tq7jg5cU/y/pRmHwyWHH33mVJ8EF4A9bm0yBZHwfqEPRBnPxQzG1b
	 2vAyBh6Wz2+bymbv1NzD2g5iUWjhW9h8YsOx/mjwLQf9wH8P03O8f2/VioT1O8A236
	 CBER6REFF6hpIAAnfhGVH2kx4gSUZ1S1SVSC25ox8277nCt9LaPVNRosFQ3JGg9Xq3
	 aQ+pPClNAYDvgrhGJUc8W5axQGovDbrB2ZOLkRpPiGDBkE+HfA3g1gPo8iu5cc4yJW
	 WwPHYg5WOlu+w==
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
Subject: [PATCH v12 16/37] x86/kvmclock: Allocate clock memory with alloc_cc_shared
Date: Wed, 16 Dec 2026 11:07:46 +0530
Message-ID: <20261216053807.127524-17-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216053807.127524-1-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 978411C000F
X-Stat-Signature: 3qxeei6ggok9z86broonrhy8fmz6j9pg
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797399743-762649
X-HE-Meta: U2FsdGVkX18RGLgPZfQXDvD7qlV7NQP0LFrlpDfXIfguMp3A6hVoLP3khcAuKfZmyO/iExyWToe1/HvEiUYeK8Mv5iq8FF482iOETXE0B+u/oPIRoyH99eotxTGJ/Gb3A9/x4wRfbYnjm7iaXcIm1jAglfO+7SZ4LAlyS/dZnmBn5EAoHqUm8USuMFi06bPJjybQw1YNIroKMUgKHttVvvaaNzD2K6fbwUiKJtc/c+CYRzjlBxYXpJr9pqEVyhwnM4QnKLvFSJ7uzRiwztf7NXyWmFKF5DsbNju1boK+ePLdkfFD/fod367zBP7knQPnDz7b7quWWyrY8nozz04F05w/h+KGxeSUZGtlmMTRvf8ECGErwcQAbR6d3/VUiv6nNK+70j3sX0n9Av8kSGsroddWJw+srmSOoQTxD2ySzfERfS+RfJF2rpk2QfWAdsjJPW7B4eyEEQnlGgTWKOdKQd+BZmV/258g2/Nc2M21BDJemNrnUFh9Ct3pE0YskHxfhAhy2PR+r6Rq4FL5asBPE15gEH6ZAodpp97AbAtkGF+mfYpvLThi+niyQDdtjfUYHZKLN1X8mRddQE4uGKs4qAocP6dh+iE4GLK+f77stAlEXxVj/onuAYMG2TxuDMy4IBoxysOQsQpbmbBFkwq/8JR637mbfw9u4glC0nR7tZvTnIguwFZ50h+gBC8lhTTs9LJDVmaoDoo6Z7CiBTR8mYLjc2mHfTRpKeDtrAOKoHBwj6Q0Og661owLr+hDZGITwDwDLZHqbGlIMIndgmYso+bGJI3Oa/iA4cyJOeFAG9aRriHt5PCOgqr49nMrkK1ECR+FajrPe9G+7doE3cy4gHt6RHBCBz7xZI40o9iGqJpQuBrbeTgTajkjAnFCYDwcpQzgfPDCv8qGHqXsZYefmbB2p50Xy4atS2eWEwVIuZ+tg57OQFQ1dm8eNusf0jPAHXwMdYs56OO9V7LjdyA
 RMhInN7F
 p21BWP/oTgtKOpC3q+o1oeozslQWQa5Jjln84S6JDGjww6hCmQWCZaOF7fcSwy+3ERugdwGj5h3xQckCK1XudT8IClFZD4pfsTupJg+RA9lSeOS9xxK8wDGgxBZQw8dCe8chgCOnV/UnUMMTcH0JkQql02EivKcBiEx4dyYp9Lc/akjZH7u8qHmG6dxqc0rcvnlCOqxw8S7FcTml59JWdxTbssLqxxIkMm0kJch2kJzNjoBGRWQeb1mntSr4ZTiZQQWAsNpx7nBzkSkuXBdN+12V/oTMbqG4Ek2kjIob3SFxE00PsBvHZnOU4Y0CheffZH6vTKIyAW6A7NrIuz7cFrlwTBNnV7kQPBUI+gAGX4mzf05Kifpq1sCHNSLIKS36yW0vamEdq5+ggOXSYEeHtxALPX9EkLV+tzvX7t/Aj0LUhpChaIIUzQVUg/pgUBOskQhcQ1/yQTxTlcbwtZMgM6LqBkpZtUHOwnc/V876x/W+gBmSWdseeRKaqrFbM/0jmjNCs
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use alloc_cc_shared() for the dynamically allocated KVM clock array.
Remove the separate memset() because the allocator supplies zeroed clock
array both with and without memory encryption.

Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 arch/x86/kernel/kvmclock.c | 32 ++++++--------------------------
 1 file changed, 6 insertions(+), 26 deletions(-)

diff --git a/arch/x86/kernel/kvmclock.c b/arch/x86/kernel/kvmclock.c
index cb3d0ca1fa22..bb429a7141f3 100644
--- a/arch/x86/kernel/kvmclock.c
+++ b/arch/x86/kernel/kvmclock.c
@@ -3,6 +3,7 @@
     Copyright (C) 2008 Glauber de Oliveira Costa, Red Hat Inc.
 */
 
+#include <linux/cc_shared.h>
 #include <linux/clocksource.h>
 #include <linux/kvm_para.h>
 #include <asm/pvclock.h>
@@ -15,8 +16,6 @@
 #include <linux/sched/clock.h>
 #include <linux/mm.h>
 #include <linux/slab.h>
-#include <linux/set_memory.h>
-#include <linux/cc_platform.h>
 
 #include <asm/hypervisor.h>
 #include <asm/timer.h>
@@ -225,40 +224,21 @@ void kvmclock_disable(void)
 static void __init kvmclock_init_mem(void)
 {
 	unsigned long ncpus;
-	unsigned int order;
-	struct page *p;
-	int r;
+	size_t size;
 
 	if (HVC_BOOT_ARRAY_SIZE >= num_possible_cpus())
 		return;
 
 	ncpus = num_possible_cpus() - HVC_BOOT_ARRAY_SIZE;
-	order = get_order(ncpus * sizeof(*hvclock_mem));
-
-	p = alloc_pages(GFP_KERNEL, order);
-	if (!p) {
-		pr_warn("%s: failed to alloc %d pages", __func__, (1U << order));
-		return;
-	}
-
-	hvclock_mem = page_address(p);
+	size = ncpus * sizeof(*hvclock_mem);
 
 	/*
 	 * hvclock is shared between the guest and the hypervisor, must
 	 * be mapped decrypted.
 	 */
-	if (cc_platform_has(CC_ATTR_GUEST_MEM_ENCRYPT)) {
-		r = set_memory_decrypted((unsigned long) hvclock_mem,
-					 1UL << order);
-		if (r) {
-			__free_pages(p, order);
-			hvclock_mem = NULL;
-			pr_warn("kvmclock: set_memory_decrypted() failed. Disabling\n");
-			return;
-		}
-	}
-
-	memset(hvclock_mem, 0, PAGE_SIZE << order);
+	hvclock_mem = alloc_cc_shared(GFP_KERNEL, size);
+	if (!hvclock_mem)
+		pr_warn("%s: failed to allocate %zu bytes\n", __func__, size);
 }
 
 static int __init kvm_setup_vsyscall_timeinfo(void)
-- 
2.43.0


