Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B00C1606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 04:44:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=l89rKIrY
Received: by kanga.kvack.org (Postfix)
	id 3D8276B05B2; Mon, 21 Dec 2026 23:44:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3885D6B05B4; Mon, 21 Dec 2026 23:44:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 277996B05B5; Mon, 21 Dec 2026 23:44:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 026FF6B05B2
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 23:44:48 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 38549A9B85
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 04:44:48 +0000 (UTC)
X-FDA: 85570378656.03.10D26D1
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf09.hostedemail.com (Postfix) with ESMTP id 7EDB014000C
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 04:44:46 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=l89rKIrY;
	spf=pass (imf09.hostedemail.com: domain of linu.cherian@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=linu.cherian@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797914686;
	b=C3XDPA5bzkwJuGGqs7hCSjwz/R06H2JB1pr3G6Qfk2Aw2vwcrjDLxsoYXeJrLrKlqlZh4V
	fulPbd9bQVpkDyfNg7n7bGlGCigRTffMcaqZN6wKvqARRVERtbjDY37M7Y49u4jrONzvVT
	ldOssFhZGQxSQotmlcBAfT21SjOuHzc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797914686;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DI5TwSgoSB4nBGGUuFfUpD4lQgXEOlpRFSkuaLgWA3A=;
	b=nxj99ReX+PIVfyIEbKpD4zrp5N7lKV5xB/Q1pHQFdwlN4R30fWO//+bAMgQG0XnkBm+Apl
	XYSYmhd2uzTp4I32leM6lHvk46tTgu0/HM1oUhISANH4wdXVr23t5b3JjzBtALrBqjQ9H4
	TILFmqLtd1SP+1aynI9F4RDb2WS6C/w=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=l89rKIrY;
	spf=pass (imf09.hostedemail.com: domain of linu.cherian@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=linu.cherian@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id BB6251576;
	Mon, 21 Dec 2026 20:44:42 -0800 (PST)
Received: from a079125.blr.arm.com (a079125.arm.com [10.164.21.43])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 12A873F628;
	Mon, 21 Dec 2026 20:44:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797914685; bh=ptoBBSPHiss4Y8xYrNI/EOLTM5ofNHIGMTUokMGGAmI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=l89rKIrY09oAZVXAWXPtEk8tdj00r01NCF/Tia1m1zZ2LDJCLCzGblPjYlUEw79yj
	 G0LEFYD1Pf95+V0kb90W0RQadz4JmhoOFzYN4p/jmVNgQhKHg8ssHRak9+67BPilZy
	 hK4Ngw//36TXfn5cudMw0wkrPlLbfZOk2UXBkTXI=
From: Linu Cherian <linu.cherian@arm.com>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	David Hildenbrand <david@kernel.org>,
	Dev Jain <dev.jain@arm.com>,
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>,
	Nick Piggin <npiggin@gmail.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-mm@kvack.org,
	linux-arch@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Linu Cherian <linu.cherian@arm.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] arm64: Remove level 3 TTL hint from flush_tlb_page
Date: Tue, 22 Dec 2026 10:14:04 +0530
Message-ID: <20261222044404.275475-3-linu.cherian@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222044404.275475-1-linu.cherian@arm.com>
References: <20261222044404.275475-1-linu.cherian@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 7EDB014000C
X-Rspamd-Server: rspam03
X-Stat-Signature: hesq1h67euanrac1zcbn4r49sy3th7t1
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797914686-667473
X-HE-Meta: U2FsdGVkX1+VlKRPhRGxgWAqCC48tavLtrbQqT76d8r9IelNxI5MEKWP1oOaHk3fMs0o+UjUwOFee2+qs9H/nToNyKLFAT1G25G04bhzn5236I8vnOGzCK+bHbLKjqyjfhM24KSorsd8Rb0Dz6kmMR583HrU2ldqbVa/qNY+6bk+c3gJbF0aN+ImBM+ALnNQTdOO9cQaDG9UcjVsuD2Rt9Hoig7ymGSVdUzrds3Ry6KypaW27QYk3XXPUZz3OHSWde12dwT612f3stxMmMlnBoi7jIn84eHri73Or06CjQAx6ve0ap8vJJ2fQuacMsH8fPvt1H5wmzjbkWToTnTsMCD/uLvY89VGON9D93e5X/Oa0SHyyAYcW1W25Bstvm4FSd1cACN1UTs9+4TTKyFWTMnNa8luPQxLqfCNGRn+gQBxcZNkm7XSUbtpMlHtx1tUYSfBiwmLYsOo++zVvUNOWd5+bTqCsQNoyT0PDb/OpFa1MEFo3URhZFtceCx+EqeMj5onv4g2LC4pnFe/TBTr1cJARhM+LwLgJnXioI/rHeaubirFU3lkleHTn4/1bLGMQk4229vD9xxYlR3jPXY5Dmt2rijYVc3kSi2++Nthz1BBfAN47EQudHU7sOF3p0tqNm3HiIs/qVQQyD/ET8+0Rk25Tv6JMEx9Ho9V+ciZjHST0SBP+ce8n5TPgsOE2h1eKOwn96VosExEjCtz1XrVpbIKZTmwlRUKqeMdcUTx6YnsGQ1knna0heIdH5D2RuNHELDfK/lQ9Rl+KZjT9/a/x3oY1rMQ3fOilEJI8sshFu67F8h61YIw9Y4TcFaTHdFZziytopbMikIDzuisx0fUr2LC9N8OQG7LcRmIdeu3KXXpaXUQbB5G/BXBkIny/VoJ3FZVN9JtxrukPSXYpUoKnk+aM1Q53NaJOlWrEWXTgnzn3ysxkXgWxcGWsGzq+BJji7XzGu0LcFqoBDDO8wI
 RUsQ5vBF
 RCbBmp6/7Ns12b7frNlNb6JktfIReR8PqSHVgiaBh8jlCCjakRyaiq6n2m5OFOgYTd7k51IdYrS5s1kJljB4/oY0byhJ+YDRc5njyjHxc657RFezTNaHedVrp14Fh0qucjoPxonH69AmuWPOgTDCirgEoFiBLyRQ1Fu8/nbzpCesKhPdx6Div7JwPcU7U/1sbuPe06wKg9ef0p8ak7CSV89CITcfCE8mPhWlQCpb1OtBNiZLxp5+b8ZAqiqqE/Yhd3DeZTh04aB2RUveDaj5hM/JZi6s52PazpSIwYL/HBY0dASRqQ8teb3+Cfgboanfw9IcVzSePGe1XLqnGsGWzNhHiDWumdiwtQJm4PQltAk07xL+Gly1e7pDVnOg7XScLKswA80PVtpJKEO+/Pt2qQuepGJ8hfu7thari3qTr2bDnjvupfp17VBunxMbAfOka0705oIoZBt0omnW0Xaroe0E/xv879GcTwPVZJBXtK5pI5ym/GFEsV6stTSCQuABTQtAc29XikW+ONybNzjmgeyfZ+diJwcdYIafC
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

flush_tlb_page API callers do not guarantee the cached translation
to be always present in level 3 of the page table.

Fix this by partially reverting commit 752a0d1d483e
("arm64: mm: Provide level hint for flush_tlb_page()")
to remove the level 3 TTL hint from __flush_tlb_page().

Fixes: 752a0d1d483e ("arm64: mm: Provide level hint for flush_tlb_page()")
Cc: stable@vger.kernel.org
Signed-off-by: Linu Cherian <linu.cherian@arm.com>
---
 arch/arm64/include/asm/tlbflush.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/include/asm/tlbflush.h b/arch/arm64/include/asm/tlbflush.h
index a05520d3a013..618ec7480242 100644
--- a/arch/arm64/include/asm/tlbflush.h
+++ b/arch/arm64/include/asm/tlbflush.h
@@ -347,7 +347,7 @@ static inline void __tlbi_sync_s1ish_hyp(void)
  *	__flush_tlb_page(vma, addr, flags)
  *		Invalidate a single user mapping for address 'addr' in the
  *		address space corresponding to 'vma->mm'.  Note that this
- *		operation only invalidates a single level 3 page-table entry
+ *		operation only invalidates a single last level page-table entry
  *		and therefore does not affect any walk-caches. flags may contain
  *		any combination of TLBF_NONOTIFY (don't call mmu notifiers),
  *		TLBF_NOSYNC (don't issue trailing dsb) and TLBF_NOBROADCAST
@@ -647,7 +647,7 @@ static inline void __flush_tlb_page(struct vm_area_struct *vma,
 	unsigned long start = round_down(uaddr, PAGE_SIZE);
 	unsigned long end = start + PAGE_SIZE;
 
-	__do_flush_tlb_range(vma, start, end, PAGE_SIZE, 3,
+	__do_flush_tlb_range(vma, start, end, PAGE_SIZE, TLBI_TTL_UNKNOWN,
 			     TLBF_NOWALKCACHE | flags);
 }
 
-- 
2.43.0


