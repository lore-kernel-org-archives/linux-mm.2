Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7B4A2606A332
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:57:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CWgC8qxB
Received: by kanga.kvack.org (Postfix)
	id 9C5116B05E6; Wed,  2 Dec 2026 04:57:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 99D666B0672; Wed,  2 Dec 2026 04:57:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8B2E26B0674; Wed,  2 Dec 2026 04:57:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 701396B05E6
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:57:23 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id D736714022B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:57:22 +0000 (UTC)
X-FDA: 85498590324.19.C4ECB03
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id 2F4FF4000E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:57:21 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CWgC8qxB;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796205441;
	b=YYtoTKKJW9lwD13BQ7u0oxWqYpSXvoVBSHyvEq0Xsx2r6m3/EUJz0cla7lIZvBgEE5G3qs
	/qV3LhHiKLsR4igo4ReRHLLW1umBUSeBtnSV6d9kHOLzkZ/a1qQs6JzRFsmOEYCfCmtXmp
	QaP6d9+CjyiZ+K1ZFhIt3XgEgpbEHUI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796205441;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Gf1ydc2xX1bF/SCiONQ92C2MPvxZDx76lwsO4iLGppo=;
	b=n5WeDqYRSo7S4vDklO25E7vuZo0Q9fVlJ796+69Bbo9kaZlDdKcVYPDAcDVWw9Er+IiWgk
	7lmaSuyEagKDdtg8EFjwIddwS/goaPy8peGqKEoAweU074valMtH2EnkrGVZdf38aL93fp
	DDvor0kgfFhvc4ggBcnjcOgE63YD90A=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CWgC8qxB;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 84C8D40675;
	Wed,  2 Dec 2026 09:57:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4623E1F00935;
	Wed,  2 Dec 2026 09:57:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796205440;
	bh=Gf1ydc2xX1bF/SCiONQ92C2MPvxZDx76lwsO4iLGppo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CWgC8qxBRabUlXy33MB7nmDq1wIyAwMq7ZEbfGqrfH6yd6Qf2X9BQdXTWp5x5OuG9
	 MaSNbhJuVZ+cj/lQ2JpgUBiC5Ih/OFBsX7hsJlTG6aB8c2ZnMfFASFqZ5XueAanA/G
	 JJ1x28Z3+aur1Cps4qQ+1IASsfZnpH+BXG5UN+fL2IJ6b/DhfIdmrJtpWKntd7NyzM
	 KMfcHU7ZP5u9swoIBRD/CRZryrOq+c9auQ99RpwR67BNkDtic55GtPR7C2WD0Yzx4z
	 F5njzy7+UChPbegRbjdPgx6cje8Lv2vVFuRWGsSJnwtXXDc7E+LzMaIiYj5fBnnLHh
	 nAcBkAluSizmg==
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
Subject: [PATCH v11 10/23] x86/kvmclock: Avoid clearing decrypted clock memory twice
Date: Wed,  2 Dec 2026 15:24:33 +0530
Message-ID: <20261202095446.2029567-11-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 2F4FF4000E
X-Stat-Signature: q88fp5ndmunp5gwekh8sun94f46zqqoo
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796205441-82283
X-HE-Meta: U2FsdGVkX1/MAytlPZhGA0Z4ZHseHcIhGkkEA3YKwhapFVgjjRqlCibOb9Vtbg0iEhFNAhdF2TbR1XGLjT8JbiubdkO3vjEYa5uTiSkeQMYUsmDQ7c0i+7BtmHFut4JehbUQzLAXupSo3vwUQnaFvxgXjRkg51CkyxwG9o/tyfBeSa7eAFn/2WLoZHP7UuuWYbCvrrF8R+Oc4tTNyEdBHn5VbF9zEZtUr4lTIB/jqOUHDK0UZYV4hU9bEnGDaVVvXnoSyGfKPIYkoIvd3SmnYilLSZQf45uEb7tphu6PjDjR/JL3fs3E2re1M+ImuPM8+lYswon9ALg43pQb9pooykluRi+QwD1S/ApaBtnqbgZu054X2se/KcdBSaPQNqZWJA0TPUgMpcERHVXXZcJtHPGGbWNJoQmme31hsanGteHbTk9WvKoa2oLSmWXV756rnE6FPq2Ineugrjec0zVmozlC7WQEX7qPFXghXWqpY9oiFp3uNDxfFCIQD0qU5+AJ/087eXxcRgA5J8faFnBQeSO9MWlO66cuTZiIdRVHQTFHBRNT3b/kz/agDqObgC3+Mr1mOkU1OfxhEbIyJapUpEQR8+BlVlvoJDuj6xoBZlHwi39F2h5xdAGNP7EQakJbWlSFuRSf+hENqGkMk/7mLQrmtMlDbbsUXusA/QI12wkSk53UJXB0u3EDQ663aH2KP4CWk7IH9W8fyQoISKmatG2OM0Kxj2pENpqzaBymDc2ojGwrQHYJjYAF/QucraPFo9UMo6kqt77C7HD4q/Td/UIiWdzBYAk8QIhU1fs7kxSWvG99Co5z8EiVzNljQmCxt61xrGlF+oSqokuKrVlVqKr6oJIxp7oSyng9ZPIs/JYmLHnp5VQc8cJ/GdCFucU+OU2EYU42DCXLX/b5Sv5wtdcUV80nDADcGoB3A0a3C+SP6ZQZMUob7uKJPNTiFKDuY5A5JZQGs24ivuYFd4t
 OMRIXkmC
 JsS/o9SERSeYyBPu5aU6A1ShWuCa+glx8yzfJC40uAhwjdQddXNwFecpklCkC3I90dc90CAXU4FrCuwu9KEhq08t/ju5AjngRj+lXfyUK1WVjG8uiNqRr8wURZoeLQ89qtibpDhm3+fMNxYIQKRyJe1PAAhQw3EBVah05Q2+w9t7JwaSXMPW6xS9lPCK41j1efNZk5LTpMdY2pGiuYvLmW2ENdA7hwoC8TbXjWm/XtgaZkrrVfwwzYi9pdww1OymllY/KcdopB90kyYrWz7uytk81WavZPryy71VP2NH3mNzACHQRG2xui4+K7zJYzgNH1aXZBNZ9GXqmNyuKizkTnbdgK2xHGf+dEowzneSpQnRTl8F1eHfQ+iJ9dZUoeiF0FrMf4Ub8vVxr6+07eLrhRvtapkFJlX+zOrWwB4dJnmT7T+piwgz7tDIWhrpLaBYNruSjnGYPJF6v5mTwmZIgp7eoVCpQeKQoPHaRzYFcacn0bQLPxPT5IiVBwg4T9oc0KZ6Z
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

set_memory_decrypted() now clears the range even when memory encryption
is inactive, so call it unconditionally and remove the separate
memset().

Cc: Paolo Bonzini <pbonzini@redhat.com>
Cc: Thomas Gleixner <tglx@kernel.org>
Cc: Ingo Molnar <mingo@redhat.com>
Cc: Borislav Petkov <bp@alien8.de>
Cc: Dave Hansen <dave.hansen@linux.intel.com>
Cc: x86@kernel.org
Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 arch/x86/kernel/kvmclock.c | 18 ++++++------------
 1 file changed, 6 insertions(+), 12 deletions(-)

diff --git a/arch/x86/kernel/kvmclock.c b/arch/x86/kernel/kvmclock.c
index cb3d0ca1fa22..c7c306275a64 100644
--- a/arch/x86/kernel/kvmclock.c
+++ b/arch/x86/kernel/kvmclock.c
@@ -16,7 +16,6 @@
 #include <linux/mm.h>
 #include <linux/slab.h>
 #include <linux/set_memory.h>
-#include <linux/cc_platform.h>
 
 #include <asm/hypervisor.h>
 #include <asm/timer.h>
@@ -247,18 +246,13 @@ static void __init kvmclock_init_mem(void)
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
+	r = set_memory_decrypted((unsigned long)hvclock_mem, 1UL << order);
+	if (r) {
+		__free_pages(p, order);
+		hvclock_mem = NULL;
+		pr_warn("kvmclock: set_memory_decrypted() failed. Disabling\n");
+		return;
 	}
-
-	memset(hvclock_mem, 0, PAGE_SIZE << order);
 }
 
 static int __init kvm_setup_vsyscall_timeinfo(void)
-- 
2.43.0


