Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BE1BB606A335
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 09:33:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=VfpAc4nn
Received: by kanga.kvack.org (Postfix)
	id 3DFF06B05B2; Tue, 29 Dec 2026 04:33:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3B6296B05B3; Tue, 29 Dec 2026 04:33:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2F2696B05B4; Tue, 29 Dec 2026 04:33:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 07A826B05B2
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 04:33:04 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 715FD16087C
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 09:33:03 +0000 (UTC)
X-FDA: 85596506646.17.79AD0B6
Received: from out30-110.freemail.mail.aliyun.com (out30-110.freemail.mail.aliyun.com [115.124.30.110])
	by imf08.hostedemail.com (Postfix) with ESMTP id 97F52160005
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 09:33:00 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=VfpAc4nn;
	spf=pass (imf08.hostedemail.com: domain of fangyu.yu@linux.alibaba.com designates 115.124.30.110 as permitted sender) smtp.mailfrom=fangyu.yu@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798536782;
	b=SJ5PUiINlpW9xn/E8qSEWqwM7mouUQEuBXw4WGrNw51tviWqrvfGnKYqgsVtXh9C80D1eA
	skHAALZkWIlzGQ6Kl3KQJ1yWUUe6sG6vKtSsu/4hGktnCDGIA0IfLjmI1yw2vwQv6/iluI
	tnmSL/Fo/x9XlAKKUxIMXQoey/O+GPU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798536782;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PKxqoeF4BKmWRsc84l2KPoDiiFcA/f9rV4yO/vne8ug=;
	b=1Wr1AfkT4dgHhLbNUZkIQT65RgOyTtuG4yeph+2qVL3h3oSScOEFIO9p2tf5TwyWy7B/u0
	m+5YNk2fbhx1iR6dDJSb8wnvKZ6HKM0rVYqZMFKFamSBJgRp4HQ7KFiM9MP5P8o+P6gk+1
	cgM5s+j8lo+gRgdrr6WaYhtu/AiQr5U=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=VfpAc4nn;
	spf=pass (imf08.hostedemail.com: domain of fangyu.yu@linux.alibaba.com designates 115.124.30.110 as permitted sender) smtp.mailfrom=fangyu.yu@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798536778; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=PKxqoeF4BKmWRsc84l2KPoDiiFcA/f9rV4yO/vne8ug=;
	b=VfpAc4nndENr/UQ29z/dc6rW8cJGMT9GhFumU06RwpneQ2WMCWtML0Ayr3GzGUDcvXTvWuYz3yNz4o2vhiyke43mHv/dzdJtJLT3CcY411/EreJSuU/38jnOOwZRUvgKmGZLm7WLP/3T7zenmY9GeOyU5Uq93l9xWNy7T7mlj9I=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R511e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037038246;MF=fangyu.yu@linux.alibaba.com;NM=1;PH=DS;RN=16;SR=0;TI=SMTPD_---0XJ28Fjv_1798536776;
Received: from localhost.localdomain(mailfrom:fangyu.yu@linux.alibaba.com fp:SMTPD_---0XJ28Fjv_1798536776 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 29 Dec 2026 17:32:57 +0800
From: "Fangyu Yu (XuanTie)" <fangyu.yu@linux.alibaba.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	anup@brainfault.org
Cc: david@kernel.org,
	muchun.song@linux.dev,
	jszhang@kernel.org,
	akpm@linux-foundation.org,
	rppt@kernel.org,
	fangyu.yu@linux.alibaba.com,
	guoren@kernel.org,
	linux-riscv@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Subject: [RFC PATCH 3/3] riscv: mm: Mark the PMD table pointer for the kernel image global
Date: Tue, 29 Dec 2026 17:32:49 +0800
Message-Id: <20261229093249.78801-4-fangyu.yu@linux.alibaba.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261229093249.78801-1-fangyu.yu@linux.alibaba.com>
References: <20261229093249.78801-1-fangyu.yu@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: zn3qrjdy5zt81rpes4pxh1nu4dnb7gts
X-Rspam-User:
X-Rspamd-Queue-Id: 97F52160005
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798536780-822825
X-HE-Meta: U2FsdGVkX1/jvzr9k3m+FzR5/XIv4rF7j1mlg0Q0cWXCm1wo7RK3locvOEJU/anRAg5kN9RAi/Ednn6hXLC++GzWY1oT09DvLs+6CIk+nICXfeNKIt6mKXhhuXneSnuZBga13P5YZsZ7oEX60Q9dxw6jRmGXrAvZF1vWsL6HCAY9Juy0ID5U2op5o9rOXhejMPOom/EeuHtqrN+F31h/r2JKvVEnla96vkbuQyCqM+PULyHac8GQup/Y/FxQOcEnnRUqrhbpSFVyLEa1R4h7TYq77u39L9cJvL9uqswufCsvgr9u1HLpGGcZm1eEYM85ana4NAqYp5DCtjbslBZvEvpjrCawDImN+s7y3gVtELAJfCEEH8LrrKV+vV6N9WJ2ExpIygKHK7/RKCmhO/rzzVAskNDjKqW9//ALzb3DKDOrMaZCth47K6iAue0Kg1aFrJOykb0NrK9CiobvfxX2hVp4oxAslRjmkMm0nUMyCMayuhXEQHMqyNLjjdqqrKVub5qWewfyV0TnWNNd/bIpqvu2EnX2EpMsj1z4Mok0kIVzrZl7qRwrOgyzmCpqyQqeu28SlHx56Jnh3TGL9w68eji5yDqgexeNF8S6Hal5IMVWgdEqv5FQc+y5O1zXbFWm/b9Fh1jImiOl2xiqb9AitO4sE+C3tigu9r8giQoA8t5vA5Vb9z4CF5RKbMJMcB9vgSy1/rLdl7gACLAYOAgfj5f27VfMq2ZchYaYaXUyVvooQJTlWGRPJ39g+MobT98doY98weSl9PcnmIwWep/kxoYkgEgcJnkPIIXyEgXDnH++UyRQTjKeLcqn1kl/agXQhszczBvoWIgsndeA7NnPeCoimy2r3DjZ7kWnRCZ2MaZMApiRmc4nYTzKgufzfVeq6Nflk9HEeOaV47sDFu6wnRQGJjdEEYj3kOsEstR48/e5HIVYmJY3jXMbNHLyWi/tp20q7dIfSlV+uO65sTy
 TeCTYlhf
 FwR65RSYz5n75gTvrfKoh35W1tVC+IXPL4JcOCPc2nA9iwM/q/ImU4WEUthAC435+OSEXcyFu29TBjtjqaI0nZ5ce0tOWhoGpPr1GiUM1yjZ15cEcNDGvpRSg8itt6+CmoKEBtm+LQdWUvjaatAJNo7Gu/2ozmMoTCFPFwyfsqua4CeiSQXamY0ehz5P5sLsN5opI7uE/g7NSQ8oBOlvCkEXP5nSdMh2O33x3awvBc6jlFsk/FoIenBLzwhc3obNaPFgA7uB/zZ++8Tv1i/3bGT8ua8EvS6yTFCzht8kYGfJuhcEi/nK0OpgAH3bUH8LWtmE4MulyOuQDA5re1f3RaXRKc73/t5ar7XRGwV/7tnhY4ZOuge5R0wU4gP0fYFwJ0AgDbpPeD0o8coGlCRWVQYYDTQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The final RV64 kernel image mapping uses global 2 MiB leaves.
Allow a page walker to reuse the pointer to their PMD table across
ASIDs. This can help a guest with 4 KiB G-stage mappings even when
its VS-stage text mapping uses large pages.

Limit G to the 1 GiB slot containing the image in the final page
table. All address spaces share this slot, including any module or
BPF JIT mappings that KASLR places there. Its pointer is a PGD on
Sv39 and a PUD on Sv48 and Sv57. Larger ancestors can also cover
the KASAN shadow. Leave them and the early page tables unchanged.

Signed-off-by: Fangyu Yu (XuanTie) <fangyu.yu@linux.alibaba.com>
---
 arch/riscv/mm/init.c             | 9 ++++-----
 arch/riscv/mm/pgtable-internal.h | 9 +++++++++
 2 files changed, 13 insertions(+), 5 deletions(-)

diff --git a/arch/riscv/mm/init.c b/arch/riscv/mm/init.c
index 836c49d31252..cf449fa08cce 100644
--- a/arch/riscv/mm/init.c
+++ b/arch/riscv/mm/init.c
@@ -952,11 +952,10 @@ static void __init create_kernel_page_table(pgd_t *pgdir, bool early)
 
 	end_va = kernel_map.virt_addr + kernel_map.size;
 	for (va = kernel_map.virt_addr; va < end_va; va += PMD_SIZE)
-		create_pgd_mapping(pgdir, va,
-				   kernel_map.phys_addr + (va - kernel_map.virt_addr),
-				   PMD_SIZE,
-				   early ?
-					PAGE_KERNEL_EXEC : pgprot_from_va(va));
+		__create_pgd_mapping(pgdir, va,
+				     kernel_map.phys_addr + (va - kernel_map.virt_addr),
+				     PMD_SIZE, early ? PAGE_KERNEL_EXEC : pgprot_from_va(va),
+				     early ? KERNEL_MAP_DEFAULT : KERNEL_MAP_IMAGE);
 }
 
 /*
diff --git a/arch/riscv/mm/pgtable-internal.h b/arch/riscv/mm/pgtable-internal.h
index 3742dc048ad5..a493c58fe94c 100644
--- a/arch/riscv/mm/pgtable-internal.h
+++ b/arch/riscv/mm/pgtable-internal.h
@@ -9,6 +9,7 @@
 enum kernel_map_type {
 	KERNEL_MAP_DEFAULT,
 	KERNEL_MAP_LINEAR,
+	KERNEL_MAP_IMAGE,
 };
 
 static inline pgprot_t kernel_table_prot(enum kernel_map_type type,
@@ -24,6 +25,14 @@ static inline pgprot_t kernel_table_prot(enum kernel_map_type type,
 	    !(flags & _PAGE_LEAF) || (flags & _PAGE_USER))
 		return PAGE_TABLE;
 
+	/*
+	 * Only the 1 GiB slot containing the final kernel image is
+	 * eligible. Larger entries can also cover the KASAN shadow.
+	 */
+	if (type == KERNEL_MAP_IMAGE && size == PUD_SIZE &&
+	    start == (kernel_map.virt_addr & PUD_MASK))
+		return __pgprot(_PAGE_TABLE | _PAGE_GLOBAL);
+
 	/*
 	 * G applies to all descendants. Require the entire entry to lie
 	 * within the linear map and below the KASAN shadow, which can
-- 
2.50.1


