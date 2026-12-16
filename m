Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4EAD7606A322
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 05:39:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jllW6wt1
Received: by kanga.kvack.org (Postfix)
	id 627636B05B9; Wed, 16 Dec 2026 00:39:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5D7956B05BA; Wed, 16 Dec 2026 00:39:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4C6F56B05BB; Wed, 16 Dec 2026 00:39:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1458F6B05B9
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 00:39:32 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 431F98068B
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:39:31 +0000 (UTC)
X-FDA: 85548743742.28.21C9CCB
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf07.hostedemail.com (Postfix) with ESMTP id 96F8140007
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:39:29 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jllW6wt1;
	spf=pass (imf07.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797399569;
	b=BTl3dVUcsYZNAD8ylQEYsQ5KsWTJqLJgmAPS4ncgg3kWVvoxABfTngXqCyF9ltCvQjY7Km
	5B/5NHicQdHcxcA9L8QyFUb1IABvcEOoxntanh/KDTZqyMl8pdY0iAR/axQu9uHOPTp5fy
	EDjFckeVlcWOyH6EGAlywIgs5faTFec=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797399569;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6X/sqK7BgDLv+vqJNQXcdDfMAkyAbs+N39t97C4Xbsc=;
	b=7YZp+dFu+R+m1VHnQn9l+3KUnXhoTCTVHyiBED1q8HWmzrTsOIvE7idFrG2vfKsaD+/x38
	ZxB2RsnMjpq0i9EuvMApqktULaAfVqRhftWOXNB5pULzWtg4IbgTNLKQsRlD/fl8sc5eYn
	I8W/dgejPOllQzARxadYkw61I+rLfrI=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jllW6wt1;
	spf=pass (imf07.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2D6A060A54;
	Wed, 16 Dec 2026 05:39:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09E021F00936;
	Wed, 16 Dec 2026 05:39:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399568;
	bh=6X/sqK7BgDLv+vqJNQXcdDfMAkyAbs+N39t97C4Xbsc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jllW6wt18ogzvCT2/X67K9Y2/QuealhR0NEMiKXV0FrISm8K0ySxm46l1QFpAJ+1+
	 ALzCsYW6eBvkaleOktV1Hx/PXgpgaNZTlkGBYJNhcdLBfd0JquaLujb8LJNpefEZqv
	 XtZOpiO8pTfV8c+GChKnXGSqInNDdQGP3xpNNbCIR3eaGmVq225NngFmFylNxQqCaY
	 DJjtpPFQVghKAu8Z6vFJ1R8fULnHT+l6S8J2whniJFXY6pvDT1WYskPWjbArvyLtC5
	 Z37waDwJ6bAxKByw7l1fcasuj1kIHMIv52Boime6sEqydvfzLbr4rtfyQJye3eTswL
	 g7lXTNoHMfl2g==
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
Subject: [PATCH v12 04/37] s390/mm: Clear memory before making it shared
Date: Wed, 16 Dec 2026 11:07:34 +0530
Message-ID: <20261216053807.127524-5-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216053807.127524-1-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 7itjhe3386tos8i9t6ciznnxsn1gm9or
X-Rspam-User:
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 96F8140007
X-Rspamd-Server: rspam01
X-HE-Tag: 1797399569-433699
X-HE-Meta: U2FsdGVkX19bZ36uu5chk78O9luGW3pH2q5n17t48dIzE58bNBG8EEydp8GsRopnABfXF2K5aDKhl8r3iRDRbRzQSVQTdFiWcLqjwUh2EXGbLd4H6ncN1eItbe4wQumSlytWhewu7XVPXA9242a4YB7dwDq/fwkrcst7LDMmwB51nRhcAqb2Sl0v0H7vca19urWKWfNT/7VRlh1P9nobE0asNOI06nJ87MLoNMf+7bYWOQTwyTWVSMGfx3CnJhLwRLx+XquX8sUONFEzVYE9/fEXjjCvPPQAzwzRUBE2ApSmP7+D+Jx5mfNw8zlUSkV/5CsxX8aTvnrGsHOF25qdzmD9P4foFr9u8s+A6YgeUOUNjm5xYeIVKsrHsFJxpRSRlNvxqVZfv6677C/6DUFour7kSCVv+J2JBdgYTeeDUIth30RzrPoQwV3RJ9CGT3JPZLRXJvXbIAUn2b9qH0kIRp+EU+uqAEAYiGZchWWdeq95pIbUowwRF+GnjvW5f9rnRFn2r1wil3ZCJQUYhk24bJHsVto4VryNUsMmVJEkAv39ffyn/n/hw3vJFajuFfjUWVghn4LiBTvfmiAq8XlBmiBIwgLKi+DvX+Wqksi9apSj5gJe3aQpqb7f/nrwGZc3VEQrcumY5g/meYrmLIrvs+/xDTC4Us76CMTLQKBVTTjyBOfoWBGI1Gd9nfojjfGz6ePQtOsaC/W54YrbrTKuSKk3D6LmtzaXRSk4DeY0+nSDQp3HLVyLWVbnusiAuQoO3hnRKm+tOXJJj1T7WwL5HcipTvWJ0ovQTRYpVqgjzB6cOQc/Fs+xlWYyfggdolrVNLS5LHaiq/r7q3BV6nr5lriS3DFPaH7hnfF4ycYNHLhDHKPZfOMs/mdOPW4mrbJ61lXF3REJvE478zycwH74Nj1gBmxznS7hyrF2fGMvUOPTjKs6FikuLb0KLo40Lqihho/WcIH4kiDm3zAhum3
 Y9hZJtvx
 P4lvNTh7fEcN+K8Io5kpBR5CBDJMzrcOd3anCK62CnQenWRNZnFBm5SENWESZbw37uXe4vx2sEEp4TLUhx1XkFnxgjCIUo4c5q3Ggo68aQ0HaaBo1Nwm/EvE0rIL1uw70qrnoW7TSsS9BkoyeorvJPh/wi3FPxhCn0Eamvl8pyMAoOoaoeAnUPdcvhMulld+kDVCMcr1EhB/bjju58uTZr/7HZZsQB5eBHx4UB6BAHfAeQN0VU8bk38DafyQ2sMl2XZp6wriR/vBc3FOUZ+UTENZQFsH/cHAdgIKspWDV3+Qb70IAGXL5ed3f4oQ2uqYORXYSvD+522B6sz9Vv1bnvNWVXux07QNQZWTilNZj/RhC9D3obqpl2R01Ocx3QjMZZ+O7CLzGC6FEVdrQIl9pr9ulWHZHQ3kH0yFeXlTB24+Y2t+GS9dcHTslGPD0VgpQ0YvfXBN/dILge8RGQ4HaNG8E+28j+M6gx9qf3IKriDUPOMg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The comment in share() warns that sharing operates on whole pages and
can expose unintended data to the hypervisor. Memory whose previous
contents must remain private therefore needs to be cleared before
uv_set_shared() makes it accessible to the host.

The common CoCo allocator masks __GFP_ZERO because a private-to-shared
transition may modify memory contents, and currently clears the
allocation after sharing. On s390, that ordering could expose previous
contents before the clear.

Clear the range in set_memory_decrypted() before calling
uv_set_shared(). This also establishes the zeroing guarantee that
subsequent patches will use to remove redundant caller-side clears.

Cc: Alexander Gordeev <agordeev@linux.ibm.com>
Cc: Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: Heiko Carstens <hca@linux.ibm.com>
Cc: Vasily Gorbik <gor@linux.ibm.com>
Acked-by: Christian Borntraeger <borntraeger@linux.ibm.com>
Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 arch/s390/mm/init.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/s390/mm/init.c b/arch/s390/mm/init.c
index be7e009e7b59..fdacd9380286 100644
--- a/arch/s390/mm/init.c
+++ b/arch/s390/mm/init.c
@@ -129,6 +129,13 @@ int set_memory_encrypted(unsigned long vaddr, int numpages)
 int set_memory_decrypted(unsigned long vaddr, int numpages)
 {
 	int i;
+
+	/*
+	 * uv_set_shared() exposes existing contents to the host; see the data
+	 * leakage warning in share() in asm/uv.h. Clear private data first.
+	 */
+	memset((void *)vaddr, 0, (size_t)numpages << PAGE_SHIFT);
+
 	/* make specified pages shared (swiotlb, dma_alloca) */
 	for (i = 0; i < numpages; ++i) {
 		uv_set_shared(virt_to_phys((void *)vaddr));
-- 
2.43.0


