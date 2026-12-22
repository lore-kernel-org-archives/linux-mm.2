Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C1D7B606A333
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 04:44:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=WWEL/ZAH
Received: by kanga.kvack.org (Postfix)
	id 3B1886B05B1; Mon, 21 Dec 2026 23:44:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 388D46B05B2; Mon, 21 Dec 2026 23:44:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 29EBE6B05B3; Mon, 21 Dec 2026 23:44:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 08F916B05B1
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 23:44:42 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 6E30316018F
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 04:44:42 +0000 (UTC)
X-FDA: 85570378404.16.DE720C7
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf30.hostedemail.com (Postfix) with ESMTP id 684FE80004
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 04:44:40 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="WWEL/ZAH";
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf30.hostedemail.com: domain of linu.cherian@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=linu.cherian@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797914680;
	b=rEFVg5bLR1TYzuMXwAcguQ/nqbvdACRDkYEGam9BU+MVKxpSN9fHIO3xUYXrofE+k3vx4a
	vBxBkzLhX126jFB9OdnUCOzv1DtOLLqDwJxPiON0eTb8W+I5FWLdzIboI3ngeRaOgUXt9T
	FhT/oNFjqJHv5xMPlU398opoe05Gmh8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797914680;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NvEQuTXY1zaSntp2q8++pDsnsNZo/0KC312YBE3HNao=;
	b=j5+ucbmRPCUvGA4609vvycNZE+rqPquMyico5G/BREQTSwRlU0Ua/XsACN1kxDVdGMx2jy
	uCUTIYf7AVUEidzLhjnVumrKCFuBJlVW2MX5dyTZg9OXHsPFqPL71bIjgW91/PctchsPaY
	cxV82WEWRHCf/9Byp5MUuL2Mq/NCccY=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="WWEL/ZAH";
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf30.hostedemail.com: domain of linu.cherian@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=linu.cherian@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id CCD081650;
	Mon, 21 Dec 2026 20:44:36 -0800 (PST)
Received: from a079125.blr.arm.com (a079125.arm.com [10.164.21.43])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 5ED083F628;
	Mon, 21 Dec 2026 20:44:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797914679; bh=FxYrbQagD7tZlnq3qPy/MmpCvHirjVQG70/6yCuY/Xo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=WWEL/ZAHX9sYPuDXDT3EmsrvJk9ZYmOQ+fmX6TvwTZxPRN2l7xGn5XwHw0LxONYr5
	 zxZ+DNaSB/2dguaIZTYVlT5Nea5FvxSQay+ycHqtdyKeMHC6OMVYIbfploxakyIKKT
	 qD1QKf65E6Teaxfdsp9h+WXOynOBaJ2B25M+pE1s=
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
	Linu Cherian <linu.cherian@arm.com>
Subject: [PATCH 1/2] mm: Clarify size/leaf level assumptions for flush_tlb_page
Date: Tue, 22 Dec 2026 10:14:03 +0530
Message-ID: <20261222044404.275475-2-linu.cherian@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222044404.275475-1-linu.cherian@arm.com>
References: <20261222044404.275475-1-linu.cherian@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 684FE80004
X-Stat-Signature: tyrt1bro4zjncbmsb7p4xtzwyj3mg8am
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797914680-311077
X-HE-Meta: U2FsdGVkX18qEbpI8+y0HX47r0CrIFr9PNS8Q52ns065rW0zDnpZpDoMA8NAFOu7lSGBkLnOqgldsQfxZE3wqR1GJtY92D1T6z1PC3+HYtZzaTpPFMLpNxVVLaw43ouS05Lt9X9jXJ6lNLvBB11y79hxk8/qd3WFkndBB0XnqGRL0Ky1I/cadTMoUtMucgsv/gvUlZfWQxh9OjzJmhTVBAMF8Vb4UDKgi3I40S3qaC+g2S0DsuzEGzSY5X4rWzXDp5sLkwnqyJ4c1t6R0n2ckGRIQH4/Iel45XtSeptByNpRudIX2yc+o/JKx5VJU1w4nG37eteObfs9ubtJ/svCMx+9o6IgvJhNZ8nH8saPALtMVHSLQcm53agqfMjY4WQ2cyMZce6X6jhvdrFSglv1An8RLKJ85HjSjpI+gLCeHZA0FtwiU6d3GbdEr7QVEMrLKJdau4nYboyxqHpba4+AXtnKqKEdXov8RG+QuoZgCIiFFmz50TxFiODvpn9Dl96IfM36LJIdp2NgSLqa11inIGx5vZ0yIVvA1YsAlGdI7nI2IhQNSinf1OQc9jhMTopRg33QJ4oGFRhMPZ7je8RNbaCoDh5b7VVEywm0hJT/kjZza2oAcYTurrL4BxGNSXEXbAgTypIXpcODiKqsn+A1aWRDJP/1YXCAK5F0n7O39a+K6ONW1lwrN7R1QZ+V4SnKH6bcl7qvT0fbIIFWOuqU8rLFkGCl2l7F9mp6KbsopwEj6hpd4imPZGr+MuVsoVcw1WJ2bVue5qvk1CmMjS1ZgUFPiRk+zLgF2qbSVm/DAgORwA50iGkgG9vxJfT1L7pM9YN0S8ocSAFBCyVzjK+ajqllsOy/GoCvyUzdYrtCJ0673RZ2kdEh0EgeMyAd5kO4ZuijncKpt/yvgWmwGjQKygMQVvtNGljHBdHmm9Yqab98j43fcDIHgqGAO+T+3C/7XvNxLYglIc6k/12fJao
 unuYAlhL
 ngmdZqSXBxbwaTZ0fBb7wsKP5WCNmcsLm6ijAvMq42omgHaviyCYGwBmil3mpWl5j6Qpntw+i6tkt2h5LAezXuAmuqGBtOxmEks9qXuw2SCz6esDrWUul/DXmjD62mAgdu23YkxRZAgGE9Gvmw5g4Ws7YF1EmuR1M93676sGX3gE8tXzdole6fBv8THLty7IGHmfSRCgoul9Wz4fHQnl/6+FS56SrRwHw8N7vRab9RzOxsZWPV5AILen1SkINPyL5vN1AJRgQCdtOmI4dWxi2XhLdL34i3DukkZ3MRczhuncX3Yd8r/GdRg+CzleQ/z6FimTJgE0Fos+7c5GMrXKqLTJdFdDoJbQUd4vwyt+1bHis5+PtM8Ia1YR8o8ysDi5FeXbQzCO8mf4GABve07zibzOLLNe5x8Asr8Gx+C8SNZDza4OIfc5Q45fD4Ee3zqifjQ1uRcLpYaRxg5SkHGaxUWJ0G7k85755QT+V3rov4EFfNgveruBOw6sW4TPoDjQEkwNAfxb3afmzk5A=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The existing wording describes a PAGE_SIZE-sized translation,
although the cached translation covering the requested page may
be larger.

Clarify that the flush_tlb_page API name does not imply
size or page table leaf level of the cached translation
on the TLB.

Signed-off-by: Linu Cherian <linu.cherian@arm.com>
---
 Documentation/core-api/cachetlb.rst | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/Documentation/core-api/cachetlb.rst b/Documentation/core-api/cachetlb.rst
index 889fc84ccd1b..835f596e1da0 100644
--- a/Documentation/core-api/cachetlb.rst
+++ b/Documentation/core-api/cachetlb.rst
@@ -72,13 +72,16 @@ changes occur:
 
 4) ``void flush_tlb_page(struct vm_area_struct *vma, unsigned long addr)``
 
-	This time we need to remove the PAGE_SIZE sized translation
-	from the TLB.  The 'vma' is the backing structure used by
+	This time we need to remove the cached translation from the
+	TLB covering [start, start + PAGE_SIZE - 1] where start is the
+	page aligned 'addr'. The 'vma' is the backing structure used by
 	Linux to keep track of mmap'd regions for a process, the
 	address space is available via vma->vm_mm.  Also, one may
 	test (vma->vm_flags & VM_EXEC) to see if this region is
 	executable (and thus could be in the 'instruction TLB' in
-	split-tlb type setups).
+	split-tlb type setups). Implementations should not make assumptions
+	about the size or page table leaf level of the cached translation
+	that covers the requested range.
 
 	After running, this interface must make sure that any previous
 	page table modification for address space 'vma->vm_mm' for
-- 
2.43.0


