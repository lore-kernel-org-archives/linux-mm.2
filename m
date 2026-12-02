Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 252B4606A325
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:57:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Amzt5TGs
Received: by kanga.kvack.org (Postfix)
	id E81C16B0645; Wed,  2 Dec 2026 04:57:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E58A56B0678; Wed,  2 Dec 2026 04:57:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D95FB6B0679; Wed,  2 Dec 2026 04:57:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id BDBD06B0645
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:57:51 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 2817D1C28D5
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:57:51 +0000 (UTC)
X-FDA: 85498591542.06.27E109D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf11.hostedemail.com (Postfix) with ESMTP id 8C0CE40007
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:57:49 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Amzt5TGs;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796205469;
	b=r0PYLyYDf+lZ3CJq6rSQ4Dcc+4P1zjGBpc17H29GgKjkqvRz2iWoRrFSFYQ0yMXQWEjvhr
	efP2aFexCg/WKzEPU45Bxm3S2UXqEnLtpInOGxRWFuYfrLV+jD2Oc2JnFugQ8haPZmhabo
	kqwKX/h3qcsnFWL/hWuk9fmMlQtmiKc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796205469;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2ghFFUhGi4LJtpOyiLentf64DCRMrHVc0FgBwcaEQyw=;
	b=p0UTWZAE8LOvwLyWrHJvCMhZpVTf1zZ5z8PwrkL7B+QQSXRKkhZCwX7YurZVmZYzKuYeIW
	CPM42DTpuwOHgOH7hh0Vir0fduiQ6g6xMFXPfHJ80OxmPbfkxzwRfvHO26wKs73jNOjGDu
	z8Z9b3/SVsYNMwW42QyALAvEw3LrYqo=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Amzt5TGs;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 187CE626D3;
	Wed,  2 Dec 2026 09:57:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43E5E1F000C1;
	Wed,  2 Dec 2026 09:57:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796205468;
	bh=2ghFFUhGi4LJtpOyiLentf64DCRMrHVc0FgBwcaEQyw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Amzt5TGsdCXMcJZYVMxr5xCWgkdIyftb9ujncmNZDmIwTaKnpdkUgo/S0FKQG0fw0
	 A/kfy7rRTVkeDH4OpCCsp4Kgb/g4RYoIX2P558z/78FmtXvYJBhAHFsjV5m5Igmfc2
	 vsXwc7+0eig24xX0HlTQ1bAA2cNrNw78jjB48ja9gMEUP1eyFcYEcV7I29PyOoJb12
	 MUuoU1nz6NurN7wlteQEO84cTIq+0XtdHlKzxS1F8J+CaB3Ce6sb1KlmT6Rvak0PP5
	 CocT/FJrDqhvC4mhWyie36qbUsBPdXdRI53JZ5553XtjH1++SIYBJ0fJl0PcQyqTOE
	 5pehNID3OqB0A==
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
Subject: [PATCH v11 12/23] mm: Avoid zeroing CoCo shared allocations twice
Date: Wed,  2 Dec 2026 15:24:35 +0530
Message-ID: <20261202095446.2029567-13-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 8C0CE40007
X-Stat-Signature: 7e4qyo9j4x9ng7dp1w6upotfs5hieawx
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796205469-63104
X-HE-Meta: U2FsdGVkX19l9KXJanigCbaU3nEoTGzpnWyBRLd6ghk1fIkM/nVGFw9NMJnwW8gxtZjN1HVLyGMHxjOPcSn9OL2wvN4MWsnu06u4indECScsel15/ZgVbohA22BWNY335vruaXVaxbOlQdI2jPIVHA4MUBRMXTyJY9ZOPcEgfhvDfOrcgEZ9SlH9MwjZ02jVpbn7OPrM2m3qwfZZ1YNQd1L4wT0BTd0iBzej5bX6fyWDe/8/YdiBoG9wSjyD4FBYFC+JMGVlFyFcAm5K9IrINfMs1sg3NwMm7v/tkxfOMKUaNb2e7N4TQpf/5uUCt+bvdMpOZZMXCrJffP75ldGHcm424WUJnr4fNWlnoB3KaEHOc2cfYP65N5U+uw4LZtuSNIJ4XdM22ftWQWXxwcH9kxjwyKHTutiAdVi26vKjjxxMqx0k8SVP9kzBV+LsBTZ4uS2DAbiJ182x16zJSD8bOe2ljDMjnRKmEBxhWxBr6AniM3SHqEVL7ZwFpc0ZPkiTsy0vUY9rJGzLNJEn914SzvU3gHL/jSCJYQClxb/TjDLHGRiGdAj98fYTtoLBXU9nECSz0iJyYJNbyuvjH38601z4NNzGCwZQP9bKXL1eDHqxtj5vpuReCZQ5eQSqPzeYY2C1svNODWEmFD7/83m27akyzDQMdPge4z2voz90U2rDriXC1cWSvgzf4SEqCWIgXUlexmpoZQ07lVJXSbhoWNhJWp2KUM95EtqeQySzOn9FHNMVr84y0pqsECWQzoSo6ZFPVeQQfnJwTV/CQUccQaEq6ZvbbW8h+YF1YNFcsvMmJG+qD5ZRZkmDZxFE9QNkholtikIdj65dPRIeUvIyCUDSqFLp7OoAz4VKtqTOs3wpDUgT5tYr7VhbRXeKyr4at5Qyl2a95DOKAFAuN7Y4yg7B6UTA5/ktFJB3AzwBho6vxMlGu+kl6kTY3+a4i43O01Nrh0tnXsy/yb0O2Sc
 zHlnYpZ2
 14NOO26E36pWA207OO4v29ORR41PyNxPMotNvWMPdhZyk0p1X/yoQrJMaKpIyJCjWyauNwqtw1bQQ8UNQw4fYHb+Nky3TA8uiWOSBNbdG6AaG5rRZ4YxoWAKs2unAudWGmfayZ9UUljMRt+Z7cxNXSxKBi+TsaN213foa6T3mcgvbXI0n5zw/1Ftn+JjI+/6heekDv1vkGErQK7Q/KXBwvR/4gsJyjSeNC9UdzOM9SOgX7/dugM2arWkV0Va9kgy0s/lXZ3Rr7xrbI4948N0W43Xf6s/Mu1XXEr29cXMjdhmNYqk6vDwx4mySbTKDe2Xx5yuSPTLTwTfTIEUB2jGQ2U9h7iha90T/PGWo1oqJR3RRUzFNvxDPJ4SJf9F32nV3zzfbW5tlao8TET8kh/5POpxPv6LNCqEr0HVdR1J8uRXSvNxzgJHGo2xxP69qR5Z54stTqQhkd/nUz2Y=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

cc_make_shared() now clears memory as part of the private-to-shared
transition. The subsequent memset() in alloc_cc_shared_node() therefore
clears the same allocation again.

Remove that memset() and leave __GFP_ZERO masked when memory encryption
is active. When encryption is inactive, set __GFP_ZERO so the page
allocator supplies zeroed memory.

Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 mm/cc_shared.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/mm/cc_shared.c b/mm/cc_shared.c
index e60e2269adb6..7f114ea68ae4 100644
--- a/mm/cc_shared.c
+++ b/mm/cc_shared.c
@@ -120,6 +120,9 @@ int cc_make_private(void *addr, size_t size)
  * allocation or free individual pages. Release the entire allocation with
  * free_cc_shared().
  *
+ * When memory encryption is active, making the allocation shared always
+ * zeroes it. Clear __GFP_ZERO before allocating to avoid zeroing it twice.
+ *
  * Must be called from sleepable context.
  * Return: The allocation's linear-map address, or NULL on failure.
  */
@@ -148,7 +151,10 @@ void *alloc_cc_shared_node(int nid, gfp_t gfp, size_t len)
 	 */
 	gfp &= ~(__GFP_HIGHMEM | __GFP_MOVABLE);
 	gfp |= __GFP_COMP;
-	gfp &= ~__GFP_ZERO;
+	if (encrypted)
+		gfp &= ~__GFP_ZERO;
+	else
+		gfp |= __GFP_ZERO;
 
 	if (nid == NUMA_NO_NODE)
 		page = alloc_pages(gfp, order);
@@ -171,7 +177,6 @@ void *alloc_cc_shared_node(int nid, gfp_t gfp, size_t len)
 		return NULL;
 	}
 
-	memset(addr, 0, size);
 	return addr;
 }
 EXPORT_SYMBOL_GPL(alloc_cc_shared_node);
-- 
2.43.0


