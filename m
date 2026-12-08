Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 085DB606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 21:11:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=EMjqBFs7
Received: by kanga.kvack.org (Postfix)
	id F30296B05B3; Tue,  8 Dec 2026 16:10:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F075F6B05B4; Tue,  8 Dec 2026 16:10:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DF56F6B05B5; Tue,  8 Dec 2026 16:10:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 99CA46B05B3
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 16:10:56 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 0DDBBA77EB
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:10:56 +0000 (UTC)
X-FDA: 85522060512.13.18A7637
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	by imf23.hostedemail.com (Postfix) with ESMTP id 2C41C140006
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:10:54 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=EMjqBFs7;
	spf=pass (imf23.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.169 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796764254;
	b=cxTdomN4TqNzyyGw0eMbg43sJ6SZUhcXWGmtu67IExmLFV7KymDv95RLQVdQZOQ9qISaBs
	72v2ERVtW9NXF4M4N70WZFYkdhFRGIZnB++rHNeDjRGdwiBsZbfUm+YAHb6/z/4hGBWUfI
	zP3riSMoM7w6xJWUUNAmS/H47Qz4rDs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796764254;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FbG5Nj0t4gETPREFja67b5GZBx5hfjFZwb5XmutvOqQ=;
	b=CaEn/qT0Ssw8tdAffH07SfHkFx0xyF+hAkioMFA2JnAOF5mY2wHg6XR0no99mD6jUNsfpS
	rBcsbIbIrP0XgGIYIHHYqhYxjhi/hOtjENjwk0CFahl5UDNNRhA+W7BNzTRDUUQ12k1cia
	oJubvyjBeJteq2PgUkRFz2xa0TlIots=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=EMjqBFs7;
	spf=pass (imf23.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.169 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b4e04eda5aso2520127b3.1
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 13:10:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796764253; x=1797369053; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FbG5Nj0t4gETPREFja67b5GZBx5hfjFZwb5XmutvOqQ=;
        b=EMjqBFs7A4awwnQdaMKF7EPvoNQXSpHPNfrqnyrEce2o0EJ3estMWZQii5Wd7Q02O5
         tEPqIKX1rTABVj2sFORQxZo0uRy92WNSZY9NYX6Ap0/M2GY0PT3wXos65yvJknKZyMhj
         dVG8StVlQdm080EqH3m+a3Omjex6SQ9uMc8Jk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796764253; x=1797369053;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FbG5Nj0t4gETPREFja67b5GZBx5hfjFZwb5XmutvOqQ=;
        b=yiVBFajNWar15ICS0CWHTuMqRrulUJ9uoLpSVSUr+06bgaU+LZl12XKGNjrYmRf2JH
         BW/ddwBF4XC8iPXtV21KD0rt7s87Y5vi3fGuaGvJxmd7g1MpG5nvCgsfLOg33FycQf3x
         I67QnASNM2wPc0O59TKcR3xki2hjK544fyFaoZ4Zlbwye3sXaga1Kf47tmd1UACf1Sh7
         SZS7fFdEoIJ2Dx8o7jBhD0udQsExa24oWgurh9yX4jtKgHxlWz/MSSHIjP6P7j+dQSFi
         IHYgOvSWTUMISF+7tY7K78SStCPy1Ue30VA73g0A/5r0HOWXmJ4C44Max7nSRWiYyJ+O
         trHg==
X-Forwarded-Encrypted: i=1; AL+hErFpENPJMpiAUEn9Z+kiNA2KOErCGbQlH3/CGH++/gtE+W+F/5CHufHr8LAw4/fv4eowIMaLZH/FPw==@kvack.org
X-Gm-Message-State: AB4q+uFCWFRQxGYTIjSh4KG+qWXhPPAaEH+caTBy8rweDKSpLXZWDhYe
	uHoBXZJArYEKvmek2T4IsK3CldwXfd+BKiWpv/6qOrTWrjxrIqN1yGHcNg1yY9LQ4Qs=
X-Gm-Gg: AZFdTZdEScFFDzEWLIAglIL14UhWh3JygiN5nSIkqEGfmZV4/C7Q+OVxVDZyffliiE4
	1wmYNOiRXB/lnVGCGf7Lb40LWHTMSGPDOq0Ax8x9XGQPgWBtLB8CrmSBovch/REMNqhnJijFToW
	1/rYJW757Qni1OZDLC/HGzeumESU96cbbTN6v99bhHMwPJagf2QbZGY0pc7904j9x48TtfTz54B
	0gJ8wW/HrZyCxD7pLKr6cCNwtV4EpqtIzz15PJQi96s2LG1l89Snf3D/nytnCsCRU8U0xrQJlwR
	5Ryx30IJtNaXNYnP0sZQj8bG7HohjNYwB9u6/mHMsz3MT12SZM2xutnEv30JfY2smuO4v9dXKzQ
	9btBUkYfbC0KNfZN7+Q+bqEOwhs/I4PsnG0zuCdAuRjLcNcmKa9jjVc7qp4U49gYCaUi1vpoRe3
	LA2a7w742VO0C5m2M/3hdzk9Lu6i+JW3RwDr5dAoPQD7+3mYobKuJaLrT6tiOAsKaWd34YGB9j/
	0yzd57QN40u08YD1mIu81xzghn0gXvAtDuMGoFHYI/AwfyjeO1unBVAoIGd3JgYWVlIAcb2Ejkj
	kTxx9H6ku4NW69SgP9q4o8jDIyuXNcQkal2GfRj6zCKndenkNvOTp8xjO7y4vcAze9EUmH/nl0A
	Y3e1qjoHstnV1EudSZmmDPdWJ/2aEczDqiIbMMGUa2R2f05bHktU/3LMwrZxC+R5nlIyCblzm27
	prddWVJutmrPV3t8VMRx1BoZ5GbaHGHo83qSR0JiGW1FmXb/nkgXPUYxJ3cwmb3jXJrmxnioLSN
	Vca3KAMaOeLbv6mnXcwo+xO5/H/wXakn1GpdIMDOQ==
X-Received: by 2002:a05:690c:12:b0:8b4:d621:8849 with SMTP id 00721157ae682-8b7359e56cbmr3263937b3.15.1796764253309;
        Tue, 08 Dec 2026 13:10:53 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7364ea303sm1426767b3.4.2026.12.08.13.10.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:10:52 -0800 (PST)
Date: Tue, 08 Dec 2026 16:10:50 -0500
Message-ID: <3e9cb7667b68535a6cdf6c7dad733537a7fa6277.1796764025.git.chris@chrisdown.name>
In-Reply-To: <cover.1796764025.git.chris@chrisdown.name>
References: <cover.1796764025.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [RFC PATCH v2 2/3] memblock: add memblock_phys_alloc_hugetlb()
To: Mike Rapoport <rppt@kernel.org>,
    Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>,
    "Liam R. Howlett" <liam@infradead.org>,
    Vlastimil Babka <vbabka@kernel.org>,
    Michal Hocko <mhocko@suse.com>,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    Pasha Tatashin <pasha.tatashin@soleen.com>,
    Pratyush Yadav <pratyush@kernel.org>,
    Alexander Graf <graf@amazon.com>,
    kexec@lists.infradead.org,
    Muchun Song <muchun.song@linux.dev>,
    Oscar Salvador <osalvador@suse.de>,
    Frank van der Linden <fvdl@google.com>,
    Tarun Sahu <tarunsahu@google.com>,
    Samiullah Khawaja <skhawaja@google.com>,
    Suseendran Bhaskaran <suseendranb@google.com>,
    Changyuan Lyu <changyuanl@google.com>,
    kernel-team@meta.com,
    sashiko-bot@kernel.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 2C41C140006
X-Stat-Signature: gwfhetuc19mwc94tid1za7g3og4wkaxd
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796764254-476633
X-HE-Meta: U2FsdGVkX1+sEf/e+Vjj2PaxAnVJ27tmEcG1dFkTJC9Neur5CePSUzf9YUR2uCKfwdmT8JmEqDag0SLjRryNZro72cxOkMWpZ6nuVYR3NRESBVg3GdNXu6+1Z4dyYxhUagJ0YyqhHqYCPSrK0m1UYCdWW0FvcjRpoXZf/cPeBDsM3MY6A9ZlHmkmUxivcIjVzBXS/LxBkRlEl/3wria4Cl/h5YpBv48J2ue1lC4XEX3cYnyI8k0tfblWvRgcAFgyT1gKqwDLuUYgiY/lgpMmPy/6R85lisi3PGDRVNFAIABLMZhefjPljYIQJ6+qf+nk0/AVzhcxGpFs5iqlld5+QAtMTeV+vSHMfjAnFEagTX01userw+k4FxQ6reGdJDy9bG3BhWoZLGswoA7qABS/gmwsKbrk4eGxR/HCqviR1nhxlRGIE3B6vqRwK7IBFIpLgcMNYlQxcXuHwQSSaycRUaf8IDH3h1QUrEKK6BvlLb62DW/qHmyEle+gruLZ7Nobn/8x66WcwTBjGPaDrcdAUDwtGACZsso4jci1BfVRVvzH7cfjiiQOZv93Ff6YPZdQxiQYXZKCFXQJyPhFY3tl+JzCEf24Z60Dm/v9CpGrkxR90IXK3ToTP5lp+w2aDIrC+hzPj7OWlU/zz5d9Jpi7JfDuGvZpgrtqjR0jxu0gLxjdBHC/4TgaeJk/oRrctTN5lZ/FnNOYe0i1dJHfcohj/zjXmh7ROvGohfrva/++YA/ZLIkhx83QAHQMbWUS9AfLRSUO3PR3tC+EsSVxR555Jp8nTw8ijonZVHzshbcLhgMMif7DJ435984gsc07KdwxuCfyrsNz9cCFONg7ToyP3JbtUF28aflfCDFBF4//su/7sTYUt9FS7aLsyZhmWgrhf301597S+EsyBGAsNyYvTFPf+AvNKpk/17IOdq568B+UgnSjX7Ted6c9x0PSmGlarJ6bHPttSYGo/YeijW8
 TlK5H6+X
 57y2XJmM80uXb2Txyrwjv7fNc33dPaOAJ1JjAoZsvdWkNQGhKROlKJ6DkgV+MMeKREYwlg4KgX5gt+MK2p4jNjc1aHh1OVKucT3YQIEUEjzRiyGaPedKpr/J2nKAxujLD7ql/klQ3vgTcjibgSRICcz9B0rGJpxDddqiiXOaa2gI3CS+mVp0U8VAnRQa/sDo8Hd5pNuvMqlbAnLc1mypEP2OyheTcrj3OUv2LR9/RjiiSgctOV+32W6yMbkLHTx1HhMLK70wcTQrp1ck2J5aKXHtYyD5zuIRPNzItXhfbpcOPupT+f4/HJ5oIAUAogt1igxbOkpq9EUuaQmldVYeKg7cbqa23xkD0h7Pfv+nqC/pN19eg3qqvI/Bh/yzltC0oeq/dapuYHGMhV/C95xwrgnouQLmwuUwSJy1gjnXcIQSzQ9OCndFaUoG9ZVy43hLwrjtFh02ebWGP/ynr0ADyCHxBlscthPkNH9G0na+Re99ls6bULG1FpogAsXQGCeOuzqfj7s2uhk/84FG0HbODrQi3ApgUMGuoPLHge/2/9K9AkHS0QOMrJ8buPLI5+TzKhcBn/mIlqH+mUGt955ysq85inCOyOJx+iqY2QNesz7iEi+xCAW3lEUxW214ka6UddAZWNg+W8saiFYhd1f+hmPhQq3oN+Xz+rq/N+KD2PWKYLcSbIYhCZRvt8TUt0f8tR4kFOZSnSSQUngQY8kRnXILsAAMtQpN954zqLpdmOu6AHyM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

memblock_alloc_hugetlb() allocates boot memory for HugeTLB pages.
Importantly it is excluded when sizing bootmem.

hugetlb_cma areas need the same treatment, but CMA can't use
memblock_alloc_hugetlb() for it. CMA needs an alignment that isn't the
size, a minimum and a maximum address (for example 4G and the limit),
and a physical address rather than a virtual one. So let's move the
allocation into memblock_phys_alloc_hugetlb(), which takes those and
returns a physical address, and make memblock_alloc_hugetlb() a wrapper
around it.

When a candidate overlaps bootmem, the retry now steps to the next
aligned candidate, which is @align away, instead of past the whole
candidate. With @align smaller than @size, stepping by @size would skip
candidates that start inside the range just rejected, and some of those
may not overlap bootmem. memblock_alloc_hugetlb() passes @align equal to
@size, so its retry is the same as before.

Getting past a bootmem area now takes up to (@size + the area's size) /
@align retries. For hugetlb_cma, @align is the gigantic page size, which
is at least 1 GiB on the architectures that support KHO, so that is
about one retry for each GiB of the area and of the bootmem it overlaps.
Each retry is a memblock search at boot, so the extra cost is boot time.

There is no intended change in behaviour for memblock_alloc_hugetlb().
We are going to use memblock_phys_alloc_hugetlb() in the next commit.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 include/linux/memblock.h |  4 +++
 mm/memblock.c            | 70 +++++++++++++++++++++++++++++-----------
 2 files changed, 56 insertions(+), 18 deletions(-)

diff --git a/include/linux/memblock.h b/include/linux/memblock.h
index 40e6e0aa2f8d..32257bbdf2d8 100644
--- a/include/linux/memblock.h
+++ b/include/linux/memblock.h
@@ -418,6 +418,10 @@ void *memblock_alloc_try_nid_raw(phys_addr_t size, phys_addr_t align,
 void *memblock_alloc_try_nid(phys_addr_t size, phys_addr_t align,
 			     phys_addr_t min_addr, phys_addr_t max_addr,
 			     int nid);
+phys_addr_t memblock_phys_alloc_hugetlb(phys_addr_t size, phys_addr_t align,
+					phys_addr_t min_addr,
+					phys_addr_t max_addr, int nid,
+					bool exact_nid);
 void *memblock_alloc_hugetlb(phys_addr_t size, int nid, bool exact_nid);
 
 static __always_inline void *memblock_alloc(phys_addr_t size, phys_addr_t align)
diff --git a/mm/memblock.c b/mm/memblock.c
index d81f2074e16e..9a04627d1db5 100644
--- a/mm/memblock.c
+++ b/mm/memblock.c
@@ -1745,32 +1745,41 @@ void * __init memblock_alloc_try_nid_raw(
 }
 
 /**
- * memblock_alloc_hugetlb - allocate boot memory for HugeTLB pages
+ * memblock_phys_alloc_hugetlb - allocate boot memory for HugeTLB
  * @size:      size of the memory to be allocated in bytes
+ * @align:     alignment of the memory
+ * @min_addr:  the lower bound of the memory region to allocate (phys address)
+ * @max_addr:  the upper bound of the memory region to allocate (phys address),
+ *             or %MEMBLOCK_ALLOC_ACCESSIBLE to allocate only from memory
+ *             limited by memblock.current_limit value
  * @nid:       nid of the free memory to find, %NUMA_NO_NODE for any node
  * @exact_nid: only allocate from the specified nid. If %false, the specified
  *             nid is tried first, and then all nodes are tried as fallback.
  *
- * HugeTLB pages are always aligned by their size, so the alignment matches
- * @size. Since the memory is for userspace, mirrored memory is not used. The
- * memory is not zeroed. Does not panic if request cannot be satisfied.
+ * Since the memory is for userspace, mirrored memory is not used. HugeTLB pages
+ * can be preserved with KHO, so KHO bootmem is not used either. The memory is
+ * not zeroed. Does not panic if request cannot be satisfied.
  *
  * Return:
- * Virtual address of allocated memory block on success, %NULL on failure.
+ * Physical address of allocated memory block on success, %0 on failure.
  */
-void * __init memblock_alloc_hugetlb(phys_addr_t size, int nid, bool exact_nid)
+phys_addr_t __init memblock_phys_alloc_hugetlb(phys_addr_t size,
+					       phys_addr_t align,
+					       phys_addr_t min_addr,
+					       phys_addr_t max_addr, int nid,
+					       bool exact_nid)
 {
 	enum memblock_flags flags = choose_memblock_flags();
-	phys_addr_t addr, start = 0, end = MEMBLOCK_ALLOC_ACCESSIBLE;
+	phys_addr_t addr, start = min_addr, end = max_addr;
 
-	memblock_dbg("%s: %llu bytes, nid=%d, exact_nid=%d %pS\n", __func__,
-		     (u64)size, nid, exact_nid, (void *)_RET_IP_);
+	memblock_dbg("%s: %llu bytes align=0x%llx nid=%d exact_nid=%d from=%pa max_addr=%pa %pS\n",
+		     __func__, (u64)size, (u64)align, nid, exact_nid, &min_addr,
+		     &max_addr, (void *)_RET_IP_);
 
 	/* Don't waste mirrored memory on HugeTLB pages. */
 	flags &= ~MEMBLOCK_MIRROR;
 retry:
-	/* HugeTLB pages are always aligned by their size. */
-	addr = memblock_find_in_range_node(size, size, start, end, nid, flags);
+	addr = memblock_find_in_range_node(size, align, start, end, nid, flags);
 	if (addr)
 		goto found;
 
@@ -1782,14 +1791,14 @@ retry:
 		 * update start or end. Now that the search is opening to all
 		 * nodes, reset them.
 		 */
-		start = 0;
-		end = MEMBLOCK_ALLOC_ACCESSIBLE;
+		start = min_addr;
+		end = max_addr;
 
 		goto retry;
 	}
 
 	/* Found nothing... :-( */
-	return NULL;
+	return 0;
 
 found:
 	/*
@@ -1801,18 +1810,43 @@ found:
 	 */
 	if (kho_bootmem_overlap(addr, size)) {
 		if (memblock_bottom_up())
-			start = addr + size;
+			start = addr + align;
 		else
-			end = addr;
+			end = addr + size - align;
 
 		goto retry;
 	}
 
 	if (__memblock_reserve(addr, size, nid, MEMBLOCK_RSRV_KERN | MEMBLOCK_RSRV_HUGETLB))
-		return NULL;
+		return 0;
 
 	memblock_prep_allocation(addr, size, true);
-	return phys_to_virt(addr);
+	return addr;
+}
+
+/**
+ * memblock_alloc_hugetlb - allocate boot memory for HugeTLB pages
+ * @size:      size of the memory to be allocated in bytes
+ * @nid:       nid of the free memory to find, %NUMA_NO_NODE for any node
+ * @exact_nid: only allocate from the specified nid. If %false, the specified
+ *             nid is tried first, and then all nodes are tried as fallback.
+ *
+ * HugeTLB pages are always aligned by their size, so the alignment matches
+ * @size. Since the memory is for userspace, mirrored memory is not used. The
+ * memory is not zeroed. Does not panic if request cannot be satisfied.
+ *
+ * Return:
+ * Virtual address of allocated memory block on success, %NULL on failure.
+ */
+void * __init memblock_alloc_hugetlb(phys_addr_t size, int nid, bool exact_nid)
+{
+	phys_addr_t addr;
+
+	addr = memblock_phys_alloc_hugetlb(size, size, 0,
+					   MEMBLOCK_ALLOC_ACCESSIBLE, nid,
+					   exact_nid);
+
+	return addr ? phys_to_virt(addr) : NULL;
 }
 
 /**
-- 
2.56.1


