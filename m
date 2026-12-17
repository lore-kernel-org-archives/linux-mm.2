Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B4D6F606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 12:17:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZmqxYt/q
Received: by kanga.kvack.org (Postfix)
	id 962CA6B05B5; Thu, 17 Dec 2026 07:17:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 939D36B05B7; Thu, 17 Dec 2026 07:17:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 850C76B05B8; Thu, 17 Dec 2026 07:17:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5B09D6B05B5
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:17:35 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id E6C251401FC
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:17:34 +0000 (UTC)
X-FDA: 85553375628.13.9B319CA
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	by imf17.hostedemail.com (Postfix) with ESMTP id E5A864000B
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:17:32 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="ZmqxYt/q";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf17.hostedemail.com: domain of zoucaox@gmail.com designates 209.85.216.49 as permitted sender) smtp.mailfrom=zoucaox@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797509853;
	b=YqAW7S/u7aKuKhV7r24t8Q65UIqyz+zPLgOr4YY+XD6pXh7W5BOCzUfhmo8Bo+JLXhQlM9
	y6PeGGDSYhnuIUwVK8PUnmMIBflRTbqen1mMi/7rKWnGZrK6M7fUs1goWifDzMyZdNpLej
	NEWofr1/mLC8XqkD3RvbnLOus/5Tu5E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797509853;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=Z5GIbw81R/nh35+/iDQQDfWl9SKfAvgzjANQ9JiBZ1Q=;
	b=wDTqyV7f94tiSmmw3lhaA9PChLf7+j8RzBmifMYBwGlxFH0oZourxvFx+rVm+95K7Fojxt
	Fz65VzvLik4SrNaFDZLtszFbkO1XeWZ9t0IoqhtC6Svo8Se/dkKPY5bsGyN5FcvAJ3422I
	hq9W3SYtYkRCd6S++YAb96mSDc8ZR3M=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="ZmqxYt/q";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf17.hostedemail.com: domain of zoucaox@gmail.com designates 209.85.216.49 as permitted sender) smtp.mailfrom=zoucaox@gmail.com
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b83df6b9baso343886a91.3
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:17:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797509852; x=1798114652; darn=kvack.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Z5GIbw81R/nh35+/iDQQDfWl9SKfAvgzjANQ9JiBZ1Q=;
        b=ZmqxYt/qnlRqbXd5Q85C5dpB/fL1+ljmBrJ+rvefU+SoO+ncBPKVZpUoGmvNKueDpe
         cBMyhq4M/ByAsfF8qMRLLv0JKuJ3aDZxuEFHijsdRR2ctN9GwUNGywMV8jze4+fnD3ox
         znPNZiRlT/h9XLNTjrT9bARSYgz4s8ZtT8ugoNRv4z0h9IGHQ0PW9owJLSP06GH8dE5d
         MaCUj4bU4kMzj7n2sCtyAE5HTNf5LNQVgUNVfaDdeXhsj5ooDoo4bnGdVjTdkLssYbZ6
         LsQ+PQ2uYOrp4vMG4o4OK57p7F/U8keB6uerNcQ4d7PGmxcoJ9gCIZFOoikO85eEY1l6
         Zn1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797509852; x=1798114652;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Z5GIbw81R/nh35+/iDQQDfWl9SKfAvgzjANQ9JiBZ1Q=;
        b=2eIrvX9LOy/yW7AXuHb/YIOfj7m+SUOc+e7maYbyBlNYn3gOax7g8P3sjrq74/9RnU
         +GHyOAl+KX5gEMCdoea1Cl0VvAM/axt7oHl+X9HGEm2T3lSHiUsX3XphSBd4mwGQywzp
         OLtQfW3TFmZJPg865CFZcAaOqVz5iYOlsSE0DxebMOV9Wb30BG6tO3N09F4dqi4CcH0Q
         N+86N42Zd2HZzCh9lZQH9KjKUeh+Bfrqm5N1jlfYmK3oFaT7kN12pDkdWHty2cCLRI0F
         aHkhJ45Ob+xizZ+HFN8o/lHjD1oojRlYlBM6VLN+O4Lo9MQHV1JrIgOQ11mLtAIZGCyw
         zr6w==
X-Forwarded-Encrypted: i=1; AL+hErFDCcWA6ECfL76Rz/LJ3vvQ/4rzU794v7NSFnAyPbKqdjMxQC1lvGYfYBhQp36HJQg8e9NZe/mG+g==@kvack.org
X-Gm-Message-State: AB4q+uFIMTwaJ/fnW1lnuxQzdM+ynbfinLXkSRA5bJD++2Q1Opxfr2j9
	O4heZ6BJRkHjq9KQg0jVlYveaqbrBwflUdI0/G0qRcCckVpi0XaQip5e
X-Gm-Gg: AZFdTZc51xPmSaqaMnLEVkN0BN0fXIlt4glVJoyOar2wZVcdOOIPh29EfGV2QjxuNPG
	h853juu7/Jo1H84nYTTRZp5xx7VZ8RGeTGx1TKDNiHjwJfP8IAss0nHJQUsUvlbbTpNlO0wi8Vg
	DoN5WXg++jjAXwa/6ox5JjAwF/gEolvnlg2aQkTXn3VCr15HgwvrXcQ4NK/ws34qb+8wX3LVq5f
	SUeQMc7rKcfM0/3UountDOi6/6TZJ0hMne6+2KkGwhB5K3summfc3caTqj1QBPC9YFvppKH8IDM
	wUz3VsVPj8f3BOM/GS1fuOm11rCtbQ/HzeEI0nHbooKA5nuS53BXuVnbS1IfxmgDIi39VvdSqke
	FACIwq1St3iI72wL0ZxGvuom7uU2UudAeBnwQ1zGrgShyUcqTW9OHXC3daU62pi+fAYhsYucwlW
	XfHbQJ7Yg0I4qeB2GK6ANJhTRh69t8kzXm6mBv4egK7LgJDuQms8AMwBbeWJYj4Hg1wzi/sPxft
	B3iIxRirNeeyMAh9bLVQ255yIhYBsY3uGVBNJk+Ai5hTcwAb0d3Te23ZntlGIh2ucw0/KfXGaow
	ww18I0kqj30Yg7sedzYjFtatN0kgmm7zrvAEcA6fthn2AlFFu9d8uxswuHC6d10=
X-Received: by 2002:a17:90b:4d86:b0:3b5:b5f3:52fa with SMTP id 98e67ed59e1d1-3b97013ddb2mr1301855a91.10.1797509851563;
        Thu, 17 Dec 2026 04:17:31 -0800 (PST)
Received: from [30.26.58.38] ([119.147.10.200])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3da80d88esm6111913a12.1.2026.12.17.04.17.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:17:31 -0800 (PST)
From: Olice Zou <zoucaox@gmail.com>
X-Google-Original-From: Olice Zou <olicezou@tencent.com>
Subject: [PATCH RFC 0/5] partial huge: early-reserved, lossless promotion
 to huge pmd
Date: Thu, 17 Dec 2026 20:17:01 +0800
Message-Id: <20261217-partial-huge-v1-0-9a3fbb223444@tencent.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAL3SI2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0Nz3YLEopLMxBzdjFKgnFFiSpKpRYp5qmWShRJQS0FRalpmBdi4aKU
 gN2elWIhgcWlSVmpyCcggpdpaAH441aJ1AAAA
X-Change-ID: 20261217-partial-huge-2adb58d7e9b8
To: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, 
 x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, 
 David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Michal Hocko <mhocko@suse.com>, Andrew Morton <akpm@linux-foundation.org>, 
 Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
 Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, 
 Baoquan He <baoquan.he@linux.dev>, Youngjun Park <youngjun.park@lge.com>, 
 Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
 Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>
Cc: linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 linux-trace-kernel@vger.kernel.org, Olice Zou <olicezou@tencent.com>
X-Mailer: b4 0.15.2
X-Stat-Signature: g3rhmoixtq68ihobmfyreyo4bnfzkuzw
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: E5A864000B
X-HE-Tag: 1797509852-803242
X-HE-Meta: U2FsdGVkX19Rs5HCRW3dx2A4AYYvLKDC20rGLZjOZEl6drfPcfIfRyz8O0Oy61QoIlvJU2Cgk9u00tp805X5/S9epwTw324ljH1p6vheC9WtDNJ0NZOidetr8ucSZPjDwgWH0c7l4JIl7Fy6j6NDycZPRCIMPM0lhyxYPodw4HbIChcFGSa7d7Kb4lyMltTRGGTfuEYNlwmBoSdn31AtlN5MSr5Z0U8lwZ3ptfo9h66P4FpvtS/ocK3enz4KJ5LveIq8StQT0r99+h9cyCfwrYm5TubvtPy82vfHhzRfyU6Mhryf4TpdyWc2Qk/yUQ8vSZFckQcR7Is/I3nf4U33b9ZcNbg25L8Ee73eiIj81+M0oosEwKwY6OfQR197+zTltUHeX7uY55pkA10lNPB+7H3uqqpbIj3m9qIBfPK6di67J7kg/ZHauw55ObH0gsSU59BgZOzg0OybPjrA9B+cQxLf0SbeLN9CWfRDyx4lTW07yPF5SjQ0QKH0+2qnOhG6dc0vc3UjR/QY8ASpZzuN9zi98em+RYul5jfm0RuwaExrxV+/aAy5G2ZLb6ikDiViC4GtVBCYQ9UulLWztDsSiPqb4N6J+z+s7TjLr9cUqX+C8GHYY0tX41D8CaBZfdjuFtjcu/BPIUAodN+VQwTZHIzjJE4YICT5/IUGdj6DeybcSnuG5wc4zS32bYHbAxXHB4lqQxqDXCj0JteJIT2E4BsJzMFEnkhKGlakjUe4N1j4YQmgNbfUWqhytsC+C02C1ZiEMlRu0hE7m5a7OoauQaiquMxTsDDOuzwiuz9UWvsONHeMpBg/vr7fjv1to7sggxD5hef+k/DPG4Zd5fvOsTEK7tiRbdZlfz/GCUPG2io+Vqi12el3tasWBljWUTXch1EdoUBQM8iVZaUAkLa1rlsMPhWlO4J4RPzRnE5Fh+O2KW/Psy12nBtY/NX8atnrNLhlzhkcTVRutA0JCqx
 w8ENZidt
 DdOlsqchQsGRENhAYrxRjpLJfiMBT+bilaED46J152H/X6uOj+veZME9wOHtnCuqxWrJe/IdyQ+s294o4u0Kv3VVFitBw1jbgE89955fsBs6HBMphXpGE9FC8ObmZsWCSqBV8eIvh5UlvDVBVj39/ed6kXW1pBoUD1sUznWpT8It2eQlOZ3DiCnB1TiNp5lD3vEhTAAUQxSrpUIqAvm/D/hiLE3G0JV7Xi03cB/yiR2KCTVAipZLOC6EqNxVhAYczmzkmPIFvmUHGalFDEkFuzrtPmIMBH/ktNyjvb15WPKVGsPA33Fd2edHTdnWDq7eOTT36KmyEOMDWgKtu5RX2hlPkXxsr3hfb050W7wz+9XQh2Gqcufgp5A9n7fc81AU93sk8pzdFC2q1+mTpQg5IzbU3DaCeKj21uNcoVWpkpafMPchqTs8WldT9h/ooNAsZJhSZmqJs58iA2guxc4xQz6TUWhewdaGyK8KCtvYja0rOucP7qLr06JlSykBsNVNiHD56riGIgXJnP/t2v4WNdgpEfn7QMiFyUFwzjRGr/GjtrUpaUqs3h4kV39fa5eidBjbEhRKPSAFoeTseLMBTNy87vcKzWQ7jcM0E+mv8opvhECWxPkDbFGGpOOUs445ZoXwbVC4jvuKm8t3ZsL2J+ufoPVw+OHl4JWu/C6rqQBs4n3EvNOLGJ8yn8H+jD9YSbnF/4peJc1edbl5eW5mJm7kbi7Mfj4DQniqon6sdX1XoBr0BriV1P2T1zCPHDnZd0WKeZMpo8uBDICQMpSl+NBrSU+/z/0ApgQK2l+VCs7+nAxp0dsyuPClDMii8WkTszFitpGF9I/AhgdHgjVPR+FixkxHLciIIjsSIFJRH/WfkZ6XiJP1LeG9l8ZaPrsg5NbdyOPyidzIrekG6T/OrqpD2SpuQhXiRpaBChQw/OD/xrXckrbDJqc3cQsQPNJl00zbgH2wJ+eIxurQLu+wVR3zptvqF
 QZL3EGJ6
 FKfP2Bm/1Wxc/Ak9ovWxbcZ2wyFvcboqXjHSzoIsK2tnNjIn8GKyzU8gwEtoNfeRULWYIk1S6hmOOY9HpbFxdbhjIvC6vOEop7wD85wNgQEuB8jvYchRnG75xe+qj2DrA4aaNR/iYPwc/vbeC1/C69sIYXX/1vlxIiGwyN9cpgbg6t1pkj9RiHYQmdIINSe+SjZ487Dx9kmDDrhaTEQwQvEnUsFCLRdtMFSHHZbVb6BYD2d+UFFgehzTP2BTDlq4/PwbvlDEMYpBJSQrm9awnqAuueS1lrBpWCe1CWTJveZ+wL8LDPjrPnjedtJAl+W5WkYALgAdNdNuFbYo3ibg0G4SqcCGAgW/LKZ0XX0f//dDjFalKI4XVg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This patchset implements early allocation of 2M huge pages with deferred
promotion. It was motivated by vLLM workloads where large amounts of memory
get pinned, leading to severe memory fragmentation and eventually OOM. To
address this problem, the following approach is taken:

1. Aggregate huge pages early, instead of waiting until the khugepaged
   conditions are met and then doing migration. When all 4K pages on the
   machine are heavily consumed, khugepaged can no longer allocate 2M huge
   pages.
2. Promote to a 2M huge page losslessly, without sending TLB flush IPI
   broadcasts, while still guaranteeing TLB coherency across multiple CPUs.
3. When the machine is short on huge pages, perform a huge split after
   memory shrink to reduce intra-page fragmentation.
4. Compact multiple partial huge pages that are in a half-filled state to
   free up 2M huge pages (TODO).

Real-world test results in production:
1. The supply rate of 2M huge pages increased by 30%.
2. Machine-wide memory fragmentation dropped by 50%.

Core implementation:

    write(0x200000, 0, 14)
	     |
	     V
	------------
	| pmd none | ---> partial fault -> 1. allocate pmd with partial flag
	------------                       2. allocate huge folio
	     |                             3. set pte0 with swap partial and
	     V				      map folio index 0 page
	other fault
    -------------------------------------
    |pte0 swap| null | null | ... | null| <=  512 ptes
    -------------------------------------
		    |   page fault in index 2
		    V   folio_page()
    ------------------------------------
    |pte0 swap| null | pte | ... | null|  <=  partial folio fault map
    ------------------------------------
		    |   page fault in index 2
		    V   map the offset page by folio_page(folio, index);
    ------------------------------------
    |pte0|pte1|pte2||pte3| ... | pte511| <=  512 pages of huge folio mapped
    ------------------------------------
		    |
		    V  later it will be lazy transferred into a huge pmd
                ----------
                |huge pmd|
                ----------

Olice Zou (5):
  mm: thp: add PARTIAL_THP base operation and configuration
  mm:thp:partial: add partial large folio fault and partial huge pmd
    transfer
  mm:thp:partial: support transfer huge pmd
  mm: thp: partial: support deferr split partial huge
  mm: thp: partial: fixed some pte leaks of partial folio

arch/x86/include/asm/pgalloc.h       |  18 +
 arch/x86/include/asm/pgtable.h       |  21 +
 arch/x86/include/asm/pgtable_types.h |   5 +
 include/linux/huge_mm.h              |  31 ++
 include/linux/page-flags.h           |  16 +
 include/linux/rmap.h                 |   8 +
 include/linux/swap.h                 |  10 +-
 include/linux/swapops.h              |  20 +
 include/trace/events/mmflags.h       |   9 +-
 mm/Kconfig                           |  17 +
 mm/huge_memory.c                     | 764 +++++++++++++++++++++++++++
 mm/madvise.c                         |  14 +
 mm/memory.c                          | 113 ++++
 mm/mremap.c                          |  11 +
 mm/rmap.c                            |  74 ++-
 15 files changed, 1127 insertions(+), 4 deletions(-)
-- 
2.34.1

To: Thomas Gleixner <tglx@kernel.org>
To: Ingo Molnar <mingo@redhat.com>
To: Borislav Petkov <bp@alien8.de>
To: Dave Hansen <dave.hansen@linux.intel.com>
To: x86@kernel.org
To: "H. Peter Anvin" <hpa@zytor.com>
To: David Hildenbrand <david@kernel.org>
To: Zi Yan <ziy@nvidia.com>
To: Baolin Wang <baolin.wang@linux.alibaba.com>
To: "Liam R. Howlett" <liam@infradead.org>
To: Nico Pache <nico.pache@linux.dev>
To: Ryan Roberts <ryan.roberts@arm.com>
To: Dev Jain <dev.jain@arm.com>
To: Barry Song <baohua@kernel.org>
To: Lance Yang <lance.yang@linux.dev>
To: Usama Arif <usama.arif@linux.dev>
To: Kiryl Shutsemau <kas@kernel.org>
To: Vlastimil Babka <vbabka@kernel.org>
To: Mike Rapoport <rppt@kernel.org>
To: Michal Hocko <mhocko@suse.com>
To: Andrew Morton <akpm@linux-foundation.org>
To: Chris Li <chrisl@kernel.org>
To: Kairui Song <kasong@tencent.com>
To: Kemeng Shi <shikemeng@huaweicloud.com>
To: Nhat Pham <nphamcs@gmail.com>
To: Baoquan He <baoquan.he@linux.dev>
To: Youngjun Park <youngjun.park@lge.com>
To: Steven Rostedt <rostedt@goodmis.org>
To: Masami Hiramatsu <mhiramat@kernel.org>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: Lorenzo Stoakes <ljs@kernel.org>
To: Rik van Riel <riel@surriel.com>
To: Harry Yoo <harry@kernel.org>
To: Jann Horn <jannh@google.com>
To: Suren Baghdasaryan <surenb@google.com>
To: Shakeel Butt <shakeel.butt@linux.dev>
To: Pedro Falcato <pfalcato@suse.de>
Cc: linux-kernel@vger.kernel.org
Cc: linux-mm@kvack.org
Cc: linux-trace-kernel@vger.kernel.org
Signed-off-by: Olice Zou <olicezou@tencent.com>

---
Olice Zou (5):
      mm: thp: add PARTIAL_THP base operation and configuration
      mm: thp: partial: add partial large folio fault and huge pmd transfer
      mm: thp: partial: support transfer to huge pmd
      mm: thp: partial: support deferred split of partial huge
      mm: thp: partial: fix some pte leaks of partial folio

 arch/x86/include/asm/pgalloc.h       |  18 +
 arch/x86/include/asm/pgtable.h       |  21 +
 arch/x86/include/asm/pgtable_types.h |   5 +
 include/linux/huge_mm.h              |  31 ++
 include/linux/page-flags.h           |  16 +
 include/linux/rmap.h                 |   8 +
 include/linux/swap.h                 |  10 +-
 include/linux/swapops.h              |  20 +
 include/trace/events/mmflags.h       |   9 +-
 mm/Kconfig                           |  16 +
 mm/huge_memory.c                     | 764 +++++++++++++++++++++++++++++++++++
 mm/madvise.c                         |  14 +
 mm/memory.c                          | 113 ++++++
 mm/mremap.c                          |  11 +
 mm/rmap.c                            |  74 +++-
 15 files changed, 1126 insertions(+), 4 deletions(-)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261217-partial-huge-2adb58d7e9b8

Best regards,
--  
Olice Zou <olicezou@tencent.com>


