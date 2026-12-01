Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5A9F6606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 15:09:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dBFMkjg3
Received: by kanga.kvack.org (Postfix)
	id 46DAF6B05F4; Tue,  1 Dec 2026 10:08:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 445626B05F8; Tue,  1 Dec 2026 10:08:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 312DB6B05F4; Tue,  1 Dec 2026 10:08:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5D0E06B05F4
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:08:24 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id BA0AD80EB6
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:08:23 +0000 (UTC)
X-FDA: 85495745286.29.02CF0E8
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by imf22.hostedemail.com (Postfix) with ESMTP id E97EEC0013
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:08:21 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=dBFMkjg3;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf22.hostedemail.com: domain of 35OIOawoKCEUq0ov1no0vunvvnsl.jvtspu14-ttr2hjr.vyn@flex--jthoughton.bounces.google.com designates 209.85.214.198 as permitted sender) smtp.mailfrom=35OIOawoKCEUq0ov1no0vunvvnsl.jvtspu14-ttr2hjr.vyn@flex--jthoughton.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796137702;
	b=BXXvgSy9flQ+yGkysoyGduuNFWgzFoNR/k17Aqnq6jfed1Y4TmL+8cefUXYdvqzCPpUArl
	OiFrf1s85qNKocrWOb8WERYJqtDv47Pw39p8wQwLkr2uzdG9eplZLnsvxwFaDKpx096tSd
	LdpIUpsTVFM4lEBtocsJSzjKdjcaW+U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796137702;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HCFEKxJ7gPxaQZc7Cc5oKB2wSDCDwgRiskS4RWnR3Vc=;
	b=TxA0uYMTak+uPxKJIxSCd5iUmKEIdN7+J3tYA8aMBpwy/vflFtd0/DXiYnSM2BURtYArpb
	lf6VVEcWVoFCHWl1flUJOWDhSx6tAeUkYNMGv1yYy/hOCnLjcW18jF4gKmK90ejjbDSPej
	iHYrsFvm26qGfT0zRYFX15hybfLWvrA=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=dBFMkjg3;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf22.hostedemail.com: domain of 35OIOawoKCEUq0ov1no0vunvvnsl.jvtspu14-ttr2hjr.vyn@flex--jthoughton.bounces.google.com designates 209.85.214.198 as permitted sender) smtp.mailfrom=35OIOawoKCEUq0ov1no0vunvvnsl.jvtspu14-ttr2hjr.vyn@flex--jthoughton.bounces.google.com
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0f5721453so42719985ad.0
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 07:08:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796137701; x=1796742501; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HCFEKxJ7gPxaQZc7Cc5oKB2wSDCDwgRiskS4RWnR3Vc=;
        b=dBFMkjg3v/aPTuOa/j0rcDeOrgXMv4IXcIltzCWgy/ZKS++lq2oe0hiysymqFJ0KQG
         /YeCM+KlDIc8shaObOWl/abFi/NjmpAlK8bLaD97gi8sYN/CNrxRmV8/8GCWLGNsbqjz
         njPCSM7z78Jj9/2R1IGR322WLrHd6rQTQCvBrXMVO9EY1KHV6KExQPOAmw6SDOII+A6D
         hxgzryeDgFJEuciwA5ilWZUy1NvdoM8DwwlkSMSsAiA1ZOmGv9vajn51D5zD1HHV2vBr
         b9QTwQYoZ8TaEE4zri0hRayQ6/Qel13kSJOq5Dux1PdNRt2fJ4A8FIQP8Xtx/qpIolTT
         IrUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137701; x=1796742501;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HCFEKxJ7gPxaQZc7Cc5oKB2wSDCDwgRiskS4RWnR3Vc=;
        b=w8ZuL9tJrQdbAHRh0fgC2hK6lS59KE660Im1WGt+AgWil+NSBREG4I62CH6FG5WvNU
         VilIKkDQPGltfwkmGaEeM9MWP5aBdu0y04AjDq63W+9oMZrcr86m9/O/gLLIoVkp9D3S
         g/QUtD4qe13jFv34bBgAcHaeSGFkor9p7yGdi3YJhKkYvkifs5dB4IrRe651kx3OtVae
         bCxMjhjpjROe9P9W5oxBx4PWMoFdp4GxQlTb7lJXprTYMPe5Dvydgh/PykdIwxGFOEd/
         IBure9cNVABHDWhLP4oJhuYsSBUmZSxLB/hL+t0PDMtMa0xHwXhaGHvMirGBHMg3+Ng3
         iS0A==
X-Forwarded-Encrypted: i=1; AL+hErFWWWJAPOqTPIm+1W8CrRHJvcCB2sLtfeLsL5ipTFHGzJQugHlDt8//KT8rqiQH1NgFKCbrd4Ydfg==@kvack.org
X-Gm-Message-State: APuU4Z84YMotA7w7dZV7Dv1h4y41QsEIo2MV6LbvG86ZiDfM7rC1NPbg
	fqZIp4Ji8hXklguAK+JiZKyLYNxbS0R5vgOz20YmiXTUSBHCZWq2FzosDZMe3D9CaDhAFS1JlK6
	RJNo0OmpAM+XDSHtHcNeWIw==
X-Received: from plbkc12.prod.google.com ([2002:a17:903:33cc:b0:2ee:2d4e:e83b])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:ec8b:b0:2e9:66f6:7894 with SMTP id d9443c01a7336-2f03f15c27amr364425315ad.40.1796137700312;
 Tue, 01 Dec 2026 07:08:20 -0800 (PST)
Date: Tue,  1 Dec 2026 15:07:57 +0000
In-Reply-To: <20261201150801.2239894-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261201150801.2239894-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201150801.2239894-16-jthoughton@google.com>
Subject: [RFC PATCH v4 15/18] arm64: Implement vmemmap_update_pmd using AF trick
From: James Houghton <jthoughton@google.com>
To: Will Deacon <will@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Andrew Morton <akpm@linux-foundation.org>
Cc: Kefeng Wang <wangkefeng.wang@huawei.com>, Nikos Nikoleris <nikos.nikoleris@arm.com>, 
	Linu Cherian <linu.cherian@arm.com>, Mark Rutland <mark.rutland@arm.com>, 
	David Hildenbrand <david@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, 
	Nanyong Sun <sunnanyong@huawei.com>, Yu Zhao <yuzhao@google.com>, 
	Frank van der Linden <fvdl@google.com>, David Rientjes <rientjes@google.com>, 
	James Houghton <jthoughton@google.com>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: ygo87nyjh1y6xc7rf95z1ady9cz7phhp
X-Rspamd-Queue-Id: E97EEC0013
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796137701-269538
X-HE-Meta: U2FsdGVkX185pEjvOBmLRYsj74DNCGaTbhb615fmbXNA0Ho3jo13id9F/PyRTywek2Em4lWdXvw4LqUeq9+NZK74Sa1y0NbkeFp/PE5XL91DkDG7eRdXU2FB74OsEYOIGOJx1z16QS2/+HgXlPcsKkemP2WAVS/mmV+k2gPcJXDPhaPvDzqjgMp8H2a2MnraV/RxekmxXyFEbDlG+s5UphmIvOeVId2PmVod3Wkd8boK/aYttfJzS/nCll1Ua+LSVnTb7Vg5WMUkZYYDxmx0voV4SP5I/q1jECH4oaW7kd0lEbukp0Xs6Gr4RqMXjnCGnSab7gXfPS1+Wjy5TbIT0k/V9Z+E1dQrBF2L7RWfqZI/maBWR4Da9eqEB92OkmHt0+AvapF2VEOSD2TsYUXv2nQO375DABkwhOatTntzHsAHY4w97AEw+oHC48ZMXRdPcLg97CibnHCfUtA8VeTQDgU28HG4mFd3ieV5kZln0AQpFkqQNOk8NVUSjAX4b4vbXvPINGMjNu6YooYmtJUbXLYjzXMCkAVPqtzmN9ewDS3IKLBY6g+r26xWB5FuoNyBQ0V9Fn/WtXPQpvGITbrrRsjBVOCrvHO6k/7xW9ut/t2afr2if3SGVHwXTqzbQQwfe8fVqMrXrDSqqDFZ+s2GujIaBAskB9gFiLRnxG10mUV/3JSh5p7LrdWbIbHaPt8A0t2I5XdxwiTDwOUILNxQgWnW5vIP2XMf6J4P3/eWIoXeRmsLIFJBubcuqc92ZEpUUu2i7JAvDjqONNHsLdBYyQbjZs/2TnUqicczqRzhEooeGDvp0fhEyYIgZsb5zvwDmaAMHQlS97mbr84X0gekbSDVCZpCtkKgGdmtFVbvk+/DyEChwZ7Dx6GaRUFctE5f9PexBuMp4pzMFhf3qeyAM3q8GPChFGDRPhhRW46JLVApRSeMTen5P3cST2ycEJQ3dMYTY1uGgyIK5XGiKKV
 1JQ8/CCA
 haIiuDnhwBoGeRc4JU1dQjweAzCOk0QHWsxi+W437wrDo+jCcOVw1jGNrkpUFYsg3MQaBFXFxVE1r7nd0ITBxcNKG1fKgSSXaTxl1uKz+RIfZM4D1HXDYAy5A6Geq4IaUSwHwS0BXso4vw8raZwQ526JjqVywkgFW6ZA7xkiZC4RQPGf+prnLyp6bvYzlFjXL7JUddwKqjTUvuh9X+cKnQfw9ztYt4b+feqmS7ZsdvZvMycXgapAavTbi7aGtMkQrYuPjEuwbkMDlKTUhzhUbnTGCfU5SV5BMNNqifVPGTEWv7K1KL7sTOhOa27Z23b0SlmX2DvA+N5LE85Fi1wCLmDQrBLFMz4CpwgCsAa9chIJDBVps4xrZQkksNViQPVe/IgrCPc4dTiwr61EA12FRQ5JrMqLCJzvreJqPVxyEpyYFRHnro7uRckQpEQuNtXeIOUwcwxoJY270SKeRgHzg5thddLUcc+1aKkQBvcXdRJJgU9zSbtXoubrC+hf6jvUX06nAmKAwyPNfW1dU+M+O5VnTDiG0seC07gA7wKk7HcX4663r9yaoRR9+Yt9VKaTjpGISgcO3PLG9h0HLlaLdS+CMjPiFEWvXEYdjrBe6Dq9cffY1fxDn0w/Ww0xF8GgyRIoiH9pj4n67W5woZYW+2PjikIyt0ol4c1kYK+VkUrbHQpA6UDYrrVhuFSO0x0DUv4h/6qm5LqksRuyiBcvWv8Dd8N7FFi7YRUEBvj9dF9AiB7vJxMpd2KyDO7JmBHE3FZpD6IQWsn9pB1ztUDNRqHoeYkrfPj9EU2/E+b3Y+RDgkNaRgql0WSCGOMNAf0zTSSG+DM/jauJOOY15hvvj35OSSX4tvBmAQ6i7
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This routine is to be used for updating in-use, leaf-level PMDs in the
vmemmap without introducing a window where vmemmap accesses might fault.

Implementing this on arm64 requires some care: use the same access flag
trick that is used for vmemmap PTE updates. HAFT is not needed and the
TLB flushing routine remains identical, as we are not overwriting a
non-leaf PMD.

For systems that support BBML3, there is no need to use the AF
trick.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 arch/arm64/include/asm/pgalloc.h | 58 ++++++++++++++++++++++++++++++--
 1 file changed, 55 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/include/asm/pgalloc.h b/arch/arm64/include/asm/pgalloc.h
index 421e07545cfd..54a68f7bdb53 100644
--- a/arch/arm64/include/asm/pgalloc.h
+++ b/arch/arm64/include/asm/pgalloc.h
@@ -125,9 +125,61 @@ pmd_populate(struct mm_struct *mm, pmd_t *pmdp, pgtable_t ptep)
 static inline int vmemmap_update_pmd(unsigned long addr, pmd_t *pmdp,
 				     pte_t *pgtable)
 {
-	/* BBLM3 is required. Its presence has been checked. */
-	pmd_populate_kernel(&init_mm, pmdp, pgtable);
-	return 0;
+	const int max_attempts = 16;
+	int attempts = 0;
+	pmd_t old_pmd, new_pmd;
+
+	if (!system_supports_bbm_through_af())
+		return -EOPNOTSUPP;
+
+	if (system_supports_bbml3()) {
+		/*
+		 * BBML3 allows block->table transitions if the PTEs underneath
+		 * do not conflict with existing, potentially cached
+		 * translations.
+		 */
+		pmd_populate_kernel(&init_mm, pmdp, pgtable);
+		return 0;
+	}
+
+	new_pmd = __pmd(__phys_to_pmd_val(__pa(pgtable)) |
+			PMD_TYPE_TABLE | PMD_TABLE_AF | PMD_TABLE_UXN);
+
+	old_pmd = pmdp_get(pmdp);
+
+	do {
+		if (WARN_ON_ONCE(!pmd_valid(old_pmd)))
+			return -EINVAL;
+
+		if (WARN_ON_ONCE(!pmd_leaf(old_pmd)))
+			return -EINVAL;
+
+		/* We should never get a contiguous PMD here. */
+		if (WARN_ON_ONCE(pmd_cont(old_pmd)))
+			return -EINVAL;
+
+		if (pmd_young(old_pmd)) {
+			/* __ptep_clear_young() returns the overwritten PTE */
+			old_pmd = pte_pmd(pte_mkold(__ptep_clear_young((pte_t *)pmdp)));
+
+			/*
+			 * A non-contiguous block entry is cached as a single
+			 * TLB entry, and invalidating any address it maps
+			 * removes it (see unmap_hotplug_pmd_range()). Flushing
+			 * the whole PMD_SIZE range is unnecessary and may
+			 * escalate to flush_tlb_all().
+			 */
+			flush_tlb_kernel_range(addr, addr + PAGE_SIZE);
+		}
+	/*
+	 * Translations without AF cannot be cached, so we can replace
+	 * them without BBM.
+	 */
+	} while (!try_cmpxchg_relaxed(&pmd_val(*pmdp), &pmd_val(old_pmd),
+				      pmd_val(new_pmd)) &&
+		 ++attempts < max_attempts);
+
+	return attempts == max_attempts ? -EAGAIN : 0;
 }
 
 #endif
-- 
2.56.1.839.g22a8290db9-goog


