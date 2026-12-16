Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D2BBC606A322
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 05:41:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i67d2Lnf
Received: by kanga.kvack.org (Postfix)
	id E43966B05C8; Wed, 16 Dec 2026 00:41:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DF3F86B05C9; Wed, 16 Dec 2026 00:41:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CBC176B05CA; Wed, 16 Dec 2026 00:41:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 66E316B05C8
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 00:41:42 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id EF43D140382
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:41:41 +0000 (UTC)
X-FDA: 85548749202.29.B50D049
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id 4457C18000F
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:41:40 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=i67d2Lnf;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797399700;
	b=o6aM+xirHuQFc/ENMiMzFi8Rifo9o+T98ac8S5MmzINu69yiDA1geiDooruHOAvfuVUoiD
	EC78Zhg3knsY1YZYeQa8FnhTYjJGstgC5y8Qj/5ua7k7MDQEZFRF13FKLiZTPaCrX4ShyW
	NCHjr7zsuh33h5cCZXfL0+fBqBE1ZJ4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797399700;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2ghFFUhGi4LJtpOyiLentf64DCRMrHVc0FgBwcaEQyw=;
	b=XMYr1rpqK5p/Bd0mlvl0oxbj+nj4hQRqCo/ZA9qRComNMrPxvzO5LOolbSNPDpncjd5Slq
	TWDrZDXwhzF6wyDApvuNfvvJVoc8JIvfMDUTdVjf9yzqifSK+fmwS1ixt56Yx0caJQdg9T
	ZvbmmQ3Mh5X2l4b9EKZ4+Pm3PZPoMgM=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=i67d2Lnf;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 70589416B8;
	Wed, 16 Dec 2026 05:41:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A79141F0156B;
	Wed, 16 Dec 2026 05:41:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399699;
	bh=2ghFFUhGi4LJtpOyiLentf64DCRMrHVc0FgBwcaEQyw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i67d2LnfVjyLVNxgikpRnreftRpVNxkLwWjVgLCcueV12/+nDmooOwzdVjuNGOCYn
	 8C6FfUQYu0jGPR6q9ZMfIAJPeduR7kafqiv5OdhC/L1zkHaFGEp7s4ixjgTeXL9Qxl
	 tq3LiOJasIZmwfRGpyFEaFdAcyKv7gYpiHHGqv01fIQOcriSJduPwyPBYITTl9h4Dl
	 ggulp7TbU6iOPOycEjpxoO05qSe9n/PnjXYvkmy8uN2p6mKDGCBq1CNeV9Tco0zkMv
	 NgkOko0gVKeDPrcYTg6GsaCv1GkmOBVqwwBvfrGAeguFqVEpERMZmsaRcn6bZXhVnl
	 2pTyxrjEqGlzg==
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
Subject: [PATCH v12 13/37] mm: Avoid zeroing CoCo shared allocations twice
Date: Wed, 16 Dec 2026 11:07:43 +0530
Message-ID: <20261216053807.127524-14-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216053807.127524-1-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4457C18000F
X-Stat-Signature: sh9oyamw8skruio3ri68h5ym5b4kkkwm
X-Rspam-User:
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797399700-92859
X-HE-Meta: U2FsdGVkX18DBAfwmJnN0Toim5uhtwVypmYk0zR9lNGpRcyVQh6sN8G3AG4R7zHIaG4XblVI9oshL6lBsmg8d8EogzYPolMJRJ4+OJjUHMfqg8KWtxqHKq14hUUxMfuPAIqaVwbfv8jbLGxt0IwfikCYgfnAzfJYd959jARRfocvcrDErCRI00852AowwnoakRLehd91d3kLMOa2XeEvEEef5Yh2yDWYuvAjWgFzANTmRVOhsazBVmpa03TQbInVYEvwfuJ8foSC0KBwRcyUbrAaqfQwki0gj4ng5ec/3ylS7mdj+TfgDuqBlOgHWJWkBs7NeZxsAY0D/gRGRTUfiaghpbjVIeZN/fR9fg3oSyJSc0wXsdYKI6JHiRBOf0Aq9NFSoN4Iq1GQI2Mfc1uEjdlF2jYHnniOiOs8S4NUh6YdPIz8Nxk2QHV4IIyd8a6x3jS0mxW+7muJppOS1Djcb5B9LD4/3T5Uhd3XB5y3kfdALJMci9XxzyZ22/k5DHrlu/9I0edkaQY9JrLorHfSypmwLQtqcz4ofKheOJsrrH9FGVonJP9AUz+GPR9S+Sobu1GIbIz3EgmPEHNNvueZ1IrI4bdIjCvnajRW6n4la0/pPvPyDSyzGKnM19bckZMzJa40RalSA+kuv7LK8akbQdewi+a4SmOhZ8hr8Uj7t3/AXR8MWHLgLPvLKVjg8WEC4JnnvZaVcq6H25s4tlUtgmxXPxWwAowoxiQWjtmQhKHh9PWM85cgY6FbASAiYcpaby/TkAFDnUKSCetzpWXSCsYiuEV+9K8tDVPN6S8EJ6PU74UrVae2VKBE7iE87OnpBco+Sekd8N30B0+GjutKXOArigMT9I+tVlygMQb3Tf3wGrmu2eumKvB6wEX0+zz/anvdHD6Mve7dGhf6pqjvxNOaSKfFuILYPQJoe0GWBSozopYGGAWKlVgUIRo/27DAmoR94o2kHRVabg/Afuq
 6iJ1vG/m
 ZTftipUjtJufRfyct4OOCnJ4R+UFmrw4njbz6n80GW/QUdWzbnYJ0uZwTAKO9FVT2LzDvUbTRxJS/zR1ctUjoDev3vv8OmvsecVwKkNiBV9dLqAaMWgsAtLAtr8jgtoyQtp54VRiqCQl9I76AItVbXnZQ6wM2uFdBeU9M5u/AEsOts7nQkxNPmg6HpijzPciBYF2dtnXyc5L1DUR7uR62dmlOGkGMvkDu119A/HsCfex6wp1j6wB1/HXdB37hZe5hqFuAz9Hie8+VFMWqchXKrYHBz1ChqI+9vijsZpOqOx9W4GyUiRNwXVgyRJqFNGRspu6b0SK3jDiLat9pfk7ya1RrKROQXIKAIh/JfTDBsXk1nmvXdbPSSMJlA1Zt5XBQ38ZQLD/g3gVodOJOEtwjsUmdk2LlRI5lmvom42oHvX41qyz/9reK2dEOnCDFY2rg/StYqHrwDT0vvyRyUCSY3tw0w7tVYQbfe+1tF4ANBg9exjZy8wMls6CFx1oinfJJ+0R6+DFxYv3IoFWwyLIAxHoxL6qx+RZE6RluV3YKbBqH4MScGPTD+NiLkxCI3lBNo1FDD3gssmrZBX7jcHADAIB2y3iw0NOP2eVFncfWN/wbAI9O7L2U1KrlJQ==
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


