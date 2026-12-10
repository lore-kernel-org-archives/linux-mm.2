Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 08B3C606A6BA
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 17:52:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cVyh6KGN
Received: by kanga.kvack.org (Postfix)
	id C4A196B0862; Thu, 10 Dec 2026 12:52:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BBC5A6B0902; Thu, 10 Dec 2026 12:52:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A36516B0900; Thu, 10 Dec 2026 12:52:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 74AD46B08F1
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:52:29 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id D43801207B2
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 17:52:28 +0000 (UTC)
X-FDA: 85528817976.04.59DA417
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com [209.85.221.72])
	by imf13.hostedemail.com (Postfix) with ESMTP id 1F62E20008
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 17:52:26 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=cVyh6KGN;
	spf=pass (imf13.hostedemail.com: domain of 32eYaawoKCHIlTeddUVehjWeeWbU.SecbYdkn-ccalQSa.ehW@flex--vdonnefort.bounces.google.com designates 209.85.221.72 as permitted sender) smtp.mailfrom=32eYaawoKCHIlTeddUVehjWeeWbU.SecbYdkn-ccalQSa.ehW@flex--vdonnefort.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796925147;
	b=tyCQMb0HoX8kaXXb+lJYdeiTGadW+RYdAc2+V1Z0eAkY+OCbcABpCGdaN5QqDHMfJkF0Ni
	4yJIvwR11YpV3NOtUrFa7cDeO1MAag/l8nPxRrKIGZt+KFydbh8x9LPBhCU7LnJUzA48G5
	rRJz51jgPklm3CYCLx+EXC9EQG01Bpg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796925147;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cSpsiyLrWAD0ZkqaV3cN0JRFdtx3zD+VgX5t3HrZKBw=;
	b=wWhPwxnNdaSBGZvdNPwsFFjpxpgRaRdpAWosw+284+FawjE6+4Jd68vXH2JVA9IazaxnoW
	Z+1L0Su7wj/tpAs0oJ/BH29AkDzGDGzgp0pOg4VTrxrOwIsvFGa+pzV43uN1l8066jUAKO
	H0pxtaPbb15q6SGEg7MdnFwWkW7CHuo=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=cVyh6KGN;
	spf=pass (imf13.hostedemail.com: domain of 32eYaawoKCHIlTeddUVehjWeeWbU.SecbYdkn-ccalQSa.ehW@flex--vdonnefort.bounces.google.com designates 209.85.221.72 as permitted sender) smtp.mailfrom=32eYaawoKCHIlTeddUVehjWeeWbU.SecbYdkn-ccalQSa.ehW@flex--vdonnefort.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4915ba023d4so18968f8f.0
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:52:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796925146; x=1797529946; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cSpsiyLrWAD0ZkqaV3cN0JRFdtx3zD+VgX5t3HrZKBw=;
        b=cVyh6KGN+IaBpGsXy0piLfyGbn/08c0XgmWQGwUWBXdWEMhe/iaNavhCy8qk5zxla2
         OBgHV0F8Nm1ILEJSPlwkqZ26CwGlsc1Xm7CUHlO4+uo5f+YKRXUvILu/xk78hTdvR0vz
         Lw3qfgtZ4tTgBXTPHqwNb9pxpbmEj32J+thgUU2FJMNip3xCtDVsA5bUmIe0F2SRlOTp
         hZfbvRA8MSryJkth+RwA5Ph8ijiPLURLuk6zKqvRtOy9DbXrQKa5sIfLcpL6JuFmhXLE
         eEEyCOr7D0SryzkuLebJNKCLlGMvlZj1kH00/WTqfNq1JquuReFVhTP+8fewXgW8hVqd
         hHcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925146; x=1797529946;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cSpsiyLrWAD0ZkqaV3cN0JRFdtx3zD+VgX5t3HrZKBw=;
        b=NH/lLtrEw+93xMxPatmzqeRAVG7ZqqTXOuFi5zk8+YMkk+R1GiO0ImfLAUID++pUcs
         HKqAFKm7ef0kXtCQB4/GXKTeFLqB2Y1Pyb4iWty1sP71zUJHsQLMPiSile9OC7UM4F3y
         AJbuMdW0vlSj4wxnzainRo/X9XBl7X9Iv2E1Df5bZHy8cVPnAoZftcnxGElt4Vss+g0B
         rs62o7SayMpDWLA/jXyyzaeJOlhPeTtvZQ8Mm8rd0Sz6ElFu6w0+pMGsqDC68EVIXswx
         pEtigsgYGlF0PbD/i7EkgRibPJweq+eVgrPq+j3Kq5YlUvpDR4eCSfT6hE9pfhIFBBNT
         COJg==
X-Forwarded-Encrypted: i=1; AL+hErEvt+A5W5fqJrI0fFoHII9Hnlmk8NaxnDE0H00RycaAB6Mun5nk15Iho3PCda3iflr6ceBWQqgBeg==@kvack.org
X-Gm-Message-State: AB4q+uHxD6YwDW9I+LSwvLnvUHVvb2JoROTMiBY2Ct0l+z+ayCPeCNd2
	j8L/0r6t9InPAwq/vDA8ehny+PGzWYaiHhqzvU+dczh+Bg5iNlpZavg3SizM5oE5gORX7Xw9r+s
	kQYWdFFi4Hw/XLLeGNTo3IQ==
X-Received: from wrfa15.prod.google.com ([2002:a05:6000:50f:b0:4db:dde9:b914])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:4504:b0:4b4:510c:51da with SMTP id ffacd0b85a97d-4e04879959dmr8821689f8f.11.1796925145356;
 Thu, 10 Dec 2026 09:52:25 -0800 (PST)
Date: Thu, 10 Dec 2026 17:52:02 +0000
In-Reply-To: <20261210175209.224169-1-vdonnefort@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210175209.224169-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210175209.224169-3-vdonnefort@google.com>
Subject: [PATCH v4 2/9] arm64: Add support for MEMBLOCK_PTEMAP
From: Vincent Donnefort <vdonnefort@google.com>
To: catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org, 
	akpm@linux-foundation.org, m.szyprowski@samsung.com, jenswi@kernel.org, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: mark.rutland@arm.com, robin.murphy@arm.com, ryan.roberts@arm.com, 
	sumit.garg@kernel.org, sudeep.holla@kernel.org, ardb@kernel.org, 
	thierry.reding@kernel.org, david@kernel.org, danielmentz@google.com, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, 
	iommu@lists.linux.dev, op-tee@lists.trustedfirmware.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 1F62E20008
X-Stat-Signature: owynejo1dejdze4goz4ktrmfdj1tah5b
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796925146-964346
X-HE-Meta: U2FsdGVkX1/01NtmBzG+hgo/Rd6Lvfi27k4GFy02M+jzDjuET8fyzFbVU/NcpjvAsnPwDRGETiDKOXfwYEa8LidhJ7XVyN4Z1z8yUAhK1obKeU/4FPvs/qCwjMIGup1zH5lp0Eiap6D8WqEeihxlVMLNTtR2vIAH+xeIuB52pEFwqbQ5Kx8BgsKbM4Dhg2teCVvArq5h3UKFM/Tmq620jLmtUjqOQN6onZ6SvnFWHoSIl1sJV0OMIav+Yu4PvnbQBqf+iCoQlQBECOATqotuFdX4wZaCxYjQQcm4M7ci0qCkGDVXY3J1/KzkkW+Qir3oxrbz08bm8WChvGhfge14cdeEg6AbF1OXKvCa8rBwBUuFVkj65NSEov9rxwnue3ZBJJkNFiLSFaRv7j6RXw0HBlp29xNhh/+CLjbSVcE+9O4z/2bx6JhQj1xTjvDMxFGzlF5Ii3t6TqLApXUCkMD0x/TmW6S1FPByz8tgtHSHim6qFKrZKuyO0VppTkka+YTej6hmGKzYqD05mccJYcsGeN9QSR9kz1M8zYixN/kNtrdb9FrqUdC3wTR0UyP8G2y24JklCrlx9h2PHQWQVcEFf3Ap9xz3BP2kvxQcWDfySLLQ1Wbfd7e1dC0pLdivdkiGFGay+iqdlUDMPGHX0ygd/t30DEeSShNM738aWAOIZVpMps189SG53ASud8wRX93uXQv8DdXHIfXVLiLmlv0CIE+tThHQ94SoW64cKUvWTQpo//elqfD3rfJ1LiqB4JFwd9lQYOESiKsXSPXi5hEBhrXRmGEsMP08eeUE58lg8J5jVt4ffSFWFvkWWqNhrRbeqkWUZ9Vk3FG6VVsd7YVz6/wITLiNc3JTNV1Q01G6f1Pw33hJXIM8i8qrBeIxUR7DgoO2eT5rtSrBuYSHAnVtQus10NrqPavs+xjUNuUWpD8Lud68T/TLwrC6TTtOjDZlNaIIKmPkc9nSx6w/U0b
 t/u8vYWD
 quYli86+ekk47nwdMKmQrYIotTfGC86Rjo2c+Rj7AeWjSJOutk3J8O/Itn+kj3K9+RbBjO9fIyzZFHgSAodIE+UwHFdecdLomJI7IV0TA7IhGzSZi1RTHMwe0FmLNiijsIcnEoNul00ivVYW1Z/KR+iZVOcm1nzsfCm+sFXutH0xbFiFLX4S7dlTKb2RBp7TDEgAinh7j4STApDmMvhXFGTTU8grSzxxHhB2/U2inVEn9OELQHK6KHzdXkYJx3bPOARKc70e3ZQZtgQQJOkmNMwwk07ossK12AJr44bUooBShVHjEyo/TxfPO9P2UAuW9o8qXN2Dw+PD6Ukr12FvqPuUsa/KBb5vghsjDGZq0bkKrMVBl1U50MlQ+sH9fTQMZuW0F9QgT8qsHRPG7tniqFtcreLg3JEWxDox3/dE9TWd8f6k2pV0Vlr5NsamoO+I8UMp4Ax+77zKwUE4QjLchb4RkI96yMN15ojUBCimcelMhuHhILigV+/ksMrXOs2ZZgEdWmUmzc8NANKiZxk0Tq2AsgbmBQ2QE0w6RaO63mzQBrP5yp0izP5tu32/U5MRXMT7CNtzuk381EbnF7CsQoWj/wlWnMWHNcTdqiXLFAHDMr4A36ze+oWr9rmaqwL/9T9etIu1s/XR+8XXuWmZBXH9muSGvYo0P4tzimJYTYjXBxiCP95kLgKwK99dvtvEUUXx6fQ5C3IzVqccVQa9KMpojUpl3Edw3YDwPbKXixOUHUegsB8NpSjDri56AflHCX2HXwhtG+UGzWi229B4J/HZbZYGCV05UZH7zyAmazM5ToNbum5iyIRir8BIERiuozGuix87uPfvG17izxqnCqupgEOqy/wNMswSFA+UtRISpzoTzy4h7FF2b8l1BJhK5FekkOTDw+482TsVYtRpRQemFZAQa0YzJuVo8j3iMTZ61LRnv/QgGx6rpWrTdj8UOxCmGhxvW89Mcaz8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Force a PTE-level mapping for memblock regions with the MEMBLOCK_PTEMAP
flag set. This also disables contiguous PTEs to make sure any page from
the memblock region can be safely unmapped from the linear map.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 arch/arm64/mm/mmu.c | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/mm/mmu.c b/arch/arm64/mm/mmu.c
index 19459a4a870a..f90138dcfcc2 100644
--- a/arch/arm64/mm/mmu.c
+++ b/arch/arm64/mm/mmu.c
@@ -1184,9 +1184,8 @@ static void __init map_mem(void)
 	phys_addr_t init_begin = __pa_symbol(__init_begin);
 	phys_addr_t init_end = __pa_symbol(__init_end);
 	phys_addr_t kernel_end = __pa_symbol(__bss_stop);
-	phys_addr_t start, end;
 	int flags = NO_EXEC_MAPPINGS;
-	u64 i;
+	struct memblock_region *r;
 
 	/*
 	 * Setting hierarchical PXNTable attributes on table entries covering
@@ -1226,9 +1225,14 @@ static void __init map_mem(void)
 		       flags);
 
 	/* map all the memory banks */
-	for_each_mem_range(i, &start, &end) {
+	for_each_mem_region(r) {
+		phys_addr_t start, end;
+		int rflags = flags;
+
+		if (memblock_is_nomap(r))
+			continue;
 		/*
-		 * for_each_mem_range may return sub-page-aligned boundaries
+		 * for_each_mem_region may return sub-page-aligned boundaries
 		 * after memblock_mark_nomap() splits regions at byte precision.
 		 * __create_pgd_mapping_locked aligns phys down to PAGE_MASK,
 		 * which could accidentally map no-map memory on the boundary.
@@ -1237,17 +1241,21 @@ static void __init map_mem(void)
 		 * regions. The cost is at most one page of unmapped gap at
 		 * each boundary.
 		 */
-		start = PAGE_ALIGN(start);
-		end = end & PAGE_MASK;
+		start = PAGE_ALIGN(r->base);
+		end = PAGE_ALIGN_DOWN(r->base + r->size);
 		if (start >= end)
 			continue;
+
+		if (memblock_is_ptemap(r))
+			rflags |= NO_BLOCK_MAPPINGS | NO_CONT_MAPPINGS;
+
 		/*
 		 * The linear map must allow allocation tags reading/writing
 		 * if MTE is present. Otherwise, it has the same attributes as
 		 * PAGE_KERNEL.
 		 */
 		__map_memblock(start, end, pgprot_tagged(PAGE_KERNEL),
-			       flags);
+			       rflags);
 	}
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog


