Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E73DE606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 05:40:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nU47jOJ9
Received: by kanga.kvack.org (Postfix)
	id 150546B05C0; Wed, 16 Dec 2026 00:40:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0F8BE6B05C1; Wed, 16 Dec 2026 00:40:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F02636B05C2; Wed, 16 Dec 2026 00:40:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id D01416B05C0
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 00:40:30 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 4ED03C074D
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:40:30 +0000 (UTC)
X-FDA: 85548746220.19.FD73CD8
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id AE4A520005
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:40:28 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nU47jOJ9;
	spf=pass (imf03.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797399628;
	b=UanMh+tzHyKPYbbwzxPwGIzOakWRwAVa8Z1mwOl/hvqrk56tJqoBkkzzru+Oqsz0wb62qW
	enQ6VSeknZJO+M3vmHxWQhbuAKuckkvftP5BHRXeKI3ZwiF2I2EImMqW/U7LTw8lpfzhYW
	13/KLR3s9gjLyN6sb6spI3ICmqPeEno=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797399628;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=V52t8YUSz9ptK3atJLyRMXqBK4ID89bS9YGe7MarFV4=;
	b=RJ64uG+i+dKLY7/ztK4v/SboiaewOOMVleX9sUE3PBOY7DFVCZrzm+ykOjKj8UKQ/2W25/
	mgOvnW4CEgJdaG9mWuVJ0OMiJrFc8DKWUFDoa7TpTS5fJnTQuN5QjsZ7Svvw1d56+oMNSt
	M571r92tOvRtY3LdUWs4yjaNOlrCqWI=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nU47jOJ9;
	spf=pass (imf03.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 251376137F;
	Wed, 16 Dec 2026 05:40:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75B511F0156B;
	Wed, 16 Dec 2026 05:40:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399627;
	bh=V52t8YUSz9ptK3atJLyRMXqBK4ID89bS9YGe7MarFV4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nU47jOJ9E98rDKBvJZHIfxRdF6w5+QTQgjz+yymvUS2q3amTUrokjapmF1Ud+m9Ko
	 vxeeSjOODwTWD/KwS07xfWEl8XkqyhCFugLyccT0VRKgqm8YNPgLZRS4jmlRQQakmg
	 YaYFZrjcjFK7cNie+SI0ih/1DyfxCxGxrIBJGuZC4LccHOlVkyftF5akuVU5FCb6es
	 nv4Xcl+kDYc2dJf5PsbRLlYq65Lex+XkCqV5wNDgORJzKSOOzjuWULLpVy7HBqloJy
	 ezg3QEUgyBNDK97e3mfUOzPbgjrFBpOWBWF7viaYCve51C2M9yh/7M4dseYQ7KBAAY
	 kG26Tfe2m705A==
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
Subject: [PATCH v12 08/37] x86/sev: Preserve nonzeroing behavior for guest request buffers
Date: Wed, 16 Dec 2026 11:07:38 +0530
Message-ID: <20261216053807.127524-9-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216053807.127524-1-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: eqwb4q9wn6t44z8qcuzofdtnndad1kza
X-Rspam-User:
X-Rspamd-Queue-Id: AE4A520005
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797399628-860262
X-HE-Meta: U2FsdGVkX18mX6CZkoBPu9wHNJ+HqMXJ2bkwuFhM9i2RVpR/CZ2/pfbhvhp+qyrxkAZ0kCMtlOJIHASO9bQRDZVvT/PH9xe/7Sr7JyMo31KgU4FeYNQPpCFIlsXWRnfUO7uTbuCFzR8gponWWVvqneFDDCfY55clLhzYGLF2Ya7SVFDf8FHwx2SCX4U81tRp1ZJuY+v8QAKCxwN3KmcJmkxwGFiFSIG+Ot+MGmbCeAAwCv15rkuzvz+mdg1Vj3uMtpojmZ4epM8M98q/pSZht1HW4E9F0imEuVszi8wnjGR4pazq8FS+ukvVliVgOD6nLn9P3K1BtlYBxMbcNUvyogQ3eJ7oidNXtDk7AbcSKLMEVH5xjsmrUZ1jgAjE9TNY4qOaN1IBQhVBaJaeP9HzMIY9fzDHPBgnacWzD14Stq3aS7GSSbZ55h3gw4CyU1aL6rpqMEc4yOFYlJSzF2mcdKb0sm29RodzREmOQdk1fb8rooV16HOsk6MS/b/9dTIXt5tbv57IOC7Bo3m70RoaxxgjyM/zGK65eCHLM0R2Wk1q2MDoqC3RRfuzfB0MptVnvNtVqvdY1F888Su8K6qdpcFLiJRlDdMRmRPvUS6wQGJzA+3gn9EQIUYL7Rowtb+PQhYlBi+COklMb8/83gz9Je1l8S4CQRcGzaWjElchJkR/68THCTjn4tY+vBD5CB0/VhOTSozn4SE03+r9abA6nxedfXMwYjzohdS9ImUlq8Xm5mOInaihDdqt19iqKi6884Z/kQhzGA5uqUH2hRICEnwOZB8lWaswM6nVdNpSjum2O0Ta+yGuRBoQoyjLtaq/JjN02QG9TOGiL2Crv2dKC2zh0jeIcm8+KIxBr67nqJt13SM2tyyLmEcGhgQAefrANJcrpxwHc8XytJycC67gGVvpyL0hoMhCE7phcd5GrU5uZICsfC/yujcWmslv6np4O9lbUvrO6W355g6C7yh
 ewtu2R6d
 6EhwWwqqfwSy/H4MtS+JJJxoQFz9wR3+v57ErKefDfrqU8oTHnP2Kjcn8MeV4+kT09O25OmJTCqsBUJ2umBQrfVGN5NWNA6tOm/cpK31fv+sYG7DITOjPM/CvfHZ5P/jUU+jxkgJHDU/GriHXu5Cv9k7t1ZRqXkR1roR0KOoMW0g1WIuwqbrrOjYsFcOhr4Ig3xJALrGBTL2p+VkHHTuuve7g4h9QvkBW9K+gO2yA52URRG0u3JAyKI5l3+qdGQ/hJkm1vN1bKbAIQJh9fx/i02FLNhjeP5lbEwBxL/DSg4eFpwcMZKkLMt11hC1tSfnKvPGfL0z4/QMIecbqc1M4dtUjV5mfV0j8dBMpQcuTp9MdU6AEnFj8EIjMuA8YGR7TKBgJxB8/7p2BoSWyABm0ZI+8iheNKbOkzj3KJOrB7RlWalDAXCwjTr6TB3kjWv4chiDhCHHFSboxbHE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use set_memory_decrypted_nozero() for the SNP guest request and response
buffers. These allocations did not previously request zeroed pages or
explicitly clear them at allocation time. Preserve that behavior before
set_memory_decrypted() starts clearing memory after successful
transitions.

These guest allocations can possibly be switched to alloc_cc_shared().
Defer that conversion, including its zeroing and transition failure
handling, to keep this patch limited to preserving behavior.

Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 arch/x86/coco/sev/core.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/x86/coco/sev/core.c b/arch/x86/coco/sev/core.c
index eb2e853e950a..30f86eb3c44d 100644
--- a/arch/x86/coco/sev/core.c
+++ b/arch/x86/coco/sev/core.c
@@ -1517,7 +1517,8 @@ static void *alloc_shared_pages(size_t sz)
 	if (!page)
 		return NULL;
 
-	ret = set_memory_decrypted((unsigned long)page_address(page), npages);
+	ret = set_memory_decrypted_nozero((unsigned long)page_address(page),
+					  npages);
 	if (ret) {
 		pr_err("failed to mark page shared, ret=%d\n", ret);
 		__free_pages(page, get_order(sz));
-- 
2.43.0


