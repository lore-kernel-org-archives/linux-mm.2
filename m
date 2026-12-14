Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9203A606A696
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 16:42:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=WNTE1Lg6
Received: by kanga.kvack.org (Postfix)
	id B8EEA6B05C1; Mon, 14 Dec 2026 11:42:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B3E9E6B05C2; Mon, 14 Dec 2026 11:42:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A06806B05C3; Mon, 14 Dec 2026 11:42:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 70CBE6B05C1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 11:42:37 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 048F21A046B
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:42:37 +0000 (UTC)
X-FDA: 85543157154.03.A57E82E
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf04.hostedemail.com (Postfix) with ESMTP id 56E5940011
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:42:35 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=WNTE1Lg6;
	spf=pass (imf04.hostedemail.com: domain of ryan.roberts@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=ryan.roberts@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797266555;
	b=ruEIQCLHIawLEXSkPsH/+FtAIlM6IYDlZKeCMEVoaZ6sh59T+0PywXJYkj6lCGBp1GSGNn
	W4WGTQ299McMsvI7mQP0eTgGgBlJGLP/ElsJzYg3DufWAULlhdPKCdxfVNqH3SFYWUfbls
	JMVM5AFAvjRiOc3F69qAcLrRPgD2sCo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797266555;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3ajeXWyCVjoziwpcFb+7SU5Dyljk9Ww+IXVBvdKdopU=;
	b=f8tnMI2AjM1eVFVLH8I8HpD3IExpmAx01267OQW6LWzvWQsyAnG7K10koeWUupCZ77TWh4
	IADhkpbHd4lnys1QNz9tMS+dyzAV34WR0OUpJE7VqYBWsUn84FYEAUqPqQ3y+tmcN9bGYJ
	BiYjiNQ4wrd9UJpHlcrJ2inMSP8FGk8=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=WNTE1Lg6;
	spf=pass (imf04.hostedemail.com: domain of ryan.roberts@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=ryan.roberts@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id CCCDE1764;
	Mon, 14 Dec 2026 08:42:31 -0800 (PST)
Received: from e144440.cambridge.arm.com (e144440.arm.com [10.2.199.104])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id F2AD53F628;
	Mon, 14 Dec 2026 08:42:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797266554; bh=Hln7CKD/j7+Qy42hW9okXOtDKtnGAykib4Jw82/34u4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=WNTE1Lg6YLvKGdVJ7DDhhLoB1xWALNYhs3E9gdEtuqerh+iJGzu38sACb3nZAs6b2
	 Si8uity84hRbzZS9gumeXJ6kghmxyFDXiUqeHDblfNPn/TN7Y6+PCkflmgnHL+koaq
	 Bomzms74sTuA1KtAqGm5Hf6IQFuEK0+sOvpk5Thk=
From: Ryan Roberts <ryan.roberts@arm.com>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Nick Piggin <npiggin@gmail.com>,
	Peter Zijlstra <peterz@infradead.org>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Dev Jain <dev.jain@arm.com>,
	Linu Cherian <linu.cherian@arm.com>
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mm@kvack.org,
	stable@vger.kernel.org
Subject: [PATCH v1 08/14] arm64: enable TLB flush synchronization for break-before-make
Date: Mon, 14 Dec 2026 16:41:48 +0000
Message-ID: <20261214164156.176202-9-ryan.roberts@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214164156.176202-1-ryan.roberts@arm.com>
References: <20261214164156.176202-1-ryan.roberts@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 56E5940011
X-Rspamd-Server: rspam03
X-Stat-Signature: do46a81ef7xj9suz8yj6f5kkw1ge1ybg
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797266555-938823
X-HE-Meta: U2FsdGVkX1+XLvlF8NCMFP3Go4tpkk2KMH6R6sdJnnVqC0/qqLB2R0Xi6giaPU95400T+ndpESmd+7OC4tFzAp4wHUrJuibcZHeUuc+lNS3uy9Hb36g2Hn2qR6xLyzE9WSxBYG0eXBZCTbQ8rwUCK0k2KyFqsAJEY4nJ0mR5VIzGzakwsT+Q0Dt4PnjnX7eNRojLP56RT3g3aglSbg39zBqVxAgAuxLQd28WywvnrDR1V5LLCfz5dq+HNy7+b6tUkTFyekhnREk0f49otGQLXxAl+oQbTEWxcwekFMkWbxwbw7PLULGN4AkZPYf3kG0ec+1ytJfMbufx4aVp0VIk46FBFmki1K2CrjK3frtMsQmivQDqi6HgIMdJQdrHlzNn7t9LOt7glcwkRG6EFu+V4XAjRGR5SzeOe+2sWOs6RNIboqpJXyWUWwTqHYOFwaiR2wh8IL4OiX8KSubL/4LqwGdQceQ1NlIZh1ZwmWqYKdyCQ2LhjRwZqYUVcA0+obZqB4DGpkr3UJi920E+Tb9VJFLM7dGvwpvIpfSq+YBqdJifYs7zKS//8Sk/3sW8SpBAWkbfQUGhk+/B9qYj0a5f9gNf4YVpq3IT/P7OaUoSqxKj58/WHjWU+UKQwBFIgEswds5D37Y/hHYKle60g7k7m6PGF5AEjfPnWxfFR2Tz4BEfvqU7AbjQFAOXzs5cz5LGOxUA/5D+AuaaJChRw2BzKU8a/TyxKz4VIJoDjO4lNdiSZbZwSBKKE7dgxzAhLAed5ej1SJ+OvlJK6O80Z18zHbdgToIlfSRmZ3AL/ynxHTjjnIkTd6sS0bT+dRJGvXE+EnSiqIpjhyART4Q67yIn44qs0V42Y0P6Zey8fzKdvghb80bMgVZXgiVk94W/YaqxWbMfwbjGg+R5JEb8Q4r9a1ZxzxcPuGgSktwzK3kD8fBut9Fk00qn1YZ+kG7HcxQqDrU/4bVJ0lr57dGZkmG
 7GhDtbl2
 nVFqGjXfVaMLC42rG6Ah2KfsPibnWmeuw+Wy6Um07RXhA0naU09r8RQwR+sCqJ9+cbZNFUkvNAisjMR5XTX3WXND0PKNcBQpsYjqc2jCM8ML8D37YM8gjhedrLeDtT2O768Cnq6+N35uOXZgEF96bsuRUvJIJEV1VnlKHSww4OwLlZvU2ngtGt4l95JriIzwTGFOYWmtNOT5iKMEMmxQhf+xsFflM+xgVfs+cSYT1S+bQilH0ZC3erY3EbS8FZm7MF2tj8tpGX6KMDQMDrHNtV0pILRNFpIRL4DNQgPl/v2pAyxw1TgFVea5CcBpwjcPF2hhd+uSv0SgtvEGNejJpk8xpwb9n9nMKvnDdykhR4g3sBv4yZQyEOt3XaIqxQUQacHIN+FRtce/g8msrdiXLwjGdjkylft2nKU0moN0UatUPm0kEyZ5cNZl0QTnL6bDTXXkvlkZsKVkfkOxbxsQ5n6LljvNlmHUwyqsBgVwD8yhE9Ux8z1Dr7GATqg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A PTL serializes updates to a PTE (or PMD/PUD/...), but an mmu_gather
can drop that lock after clearing the entry and before completing the
TLB invalidation. A racing operation that sets a present entry pointing
to different physical memory can leave translations for the old and new
mappings visible together, violating the architecture's
break-before-make (BBM) requirements. (see R_WHZWS, Arm ARM DDI 0487
M.c, D8.17.1).

Select ARCH_NEEDS_TLB_FLUSH_FOR_BBM to request the core-mm checks for
pending flushes in paths that can install present PTEs in a way that
races with mmu_gather TLB invalidations.

For stable backports, apply the preceding MM fixes for all affected
paths present in the target tree before enabling
ARCH_NEEDS_TLB_FLUSH_FOR_BBM on arm64.

Fixes: 58d0ba578bc3 ("arm64: TLB maintenance functionality")
Cc: <stable@vger.kernel.org>
Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
---
 arch/arm64/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/Kconfig b/arch/arm64/Kconfig
index dc4292f29a7f..b025fed8abab 100644
--- a/arch/arm64/Kconfig
+++ b/arch/arm64/Kconfig
@@ -63,6 +63,7 @@ config ARM64
 	select ARCH_HAVE_TRACE_MMIO_ACCESS
 	select ARCH_KEEP_MEMBLOCK
 	select ARCH_MHP_MEMMAP_ON_MEMORY_ENABLE
+	select ARCH_NEEDS_TLB_FLUSH_FOR_BBM
 	select ARCH_USE_CMPXCHG_LOCKREF
 	select ARCH_USE_GNU_PROPERTY
 	select ARCH_USE_MEMTEST
-- 
2.43.0


