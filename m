Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AC3B7606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 21:35:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Aze7LTuj
Received: by kanga.kvack.org (Postfix)
	id DE5726B05B3; Sun,  6 Dec 2026 16:35:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D6E916B05B4; Sun,  6 Dec 2026 16:35:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C5E4B6B05B5; Sun,  6 Dec 2026 16:35:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 13AF66B05B3
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 16:35:15 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 39DE6A84BD
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 21:35:14 +0000 (UTC)
X-FDA: 85514864148.27.B9D283F
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	by imf22.hostedemail.com (Postfix) with ESMTP id 465C6C0009
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 21:35:12 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=Aze7LTuj;
	spf=pass (imf22.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.53 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796592912;
	b=RVjTHRgOdrcMQqcZhNYT/g0+zEenn1k/eJim/pKcyseON8GRSUTPj9p0CVl+9LurdNMZdK
	iT74dDSLN4bTArxX+lcAf7+4QQ5DUCBVl8vA/D5eB/HInbMvK2gNIn2bSdjHBNHA0+o/3c
	+i2KsMhJsOC7M5lb08HGA0NGE8KYJyk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796592912;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jp+Zo0H9ZBTiW7rBi4EgU02rrLoXHxq1KK954WqNkFw=;
	b=heKZS2JgVwIqaBDhOcqxu6w55mIUJVCMKgl3E8xH7YRgKTJMuSmjvwl4a3jcM6iFoRwfbR
	7pX36dtvn9OJrHk1e3ItuOzwTRwupTVrXCJmxLByoNyzv0GdwDNO6p6YfKuckYFqicI42m
	xCgNJUYfZymztzU9KB3avdy4hi9UqCw=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=Aze7LTuj;
	spf=pass (imf22.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.53 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-675617e81f9so2301333d50.3
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 13:35:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796592911; x=1797197711; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jp+Zo0H9ZBTiW7rBi4EgU02rrLoXHxq1KK954WqNkFw=;
        b=Aze7LTuj4McE4Kn1X74tXXaDkOn6kYEQUVMYvFvnVN4div6n+RwDGMb+MwmORPahpr
         YptpTQBCey0G3oknHCzuLPjVVOYvyx8Z9nbD9PfDt07MGFF3QnPNJmKsOvVY+lusrY5F
         yEhJd70Q+cR5F0lP6NZUr7P0DrbchzgRb0/8Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796592911; x=1797197711;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jp+Zo0H9ZBTiW7rBi4EgU02rrLoXHxq1KK954WqNkFw=;
        b=BvhG76G+9Kv51me/Fx6kkpapcuoi/+6leYDfkLlkjN4O3dxppI5vK6XIrEqL8Bw1UB
         r00K99S/mw4f47kvpmZDzdEVajFbE3IJ71ryi7f99ALGgqs0qx7aekJnE0LcBxIBdHG5
         NBHX8pjbAacBbKozpeJLxkQ0aBKDAzSwsXMalsC1DqqSgpt7bwaJ6eHA2oEkrcFkbjid
         xvCwhc7yxUgcOwC/RIJajKHMdPLZjnmNPdWB1igPPPyXu5hxJ0+WsZS0TkReLb9X88G7
         4udnnq5SbhFpuq+AsbFsesBksut2+0tg+FEEdDWuoLc59ew0II26UsMmzh6jX/TvlCMj
         Ektg==
X-Forwarded-Encrypted: i=1; AL+hErEKT0Y9A7Yhckrqv8WvwVg6iTVVSU+VuOnCvX8iTYu1r0q1xAHgC4Dui0zt3M0IStiUx8XTkXz6/A==@kvack.org
X-Gm-Message-State: AB4q+uGeGIjPkbS0rwoFbZ63Y1Q7Lebn70WRU3uoDENFM2o02YjvqqqB
	GjSJb+UCOSldwBWZDoj1aJmi6mfj8FuG4fgFzY9DrOjZSanEe+fLkdGXcsE2dh5XJgg=
X-Gm-Gg: AZFdTZf+5QGMGObqr8Mp1lSSS3lOfjOp0otdtEY/htYl6iuLlQ9Bz6Bzc7Y3OM7CHI4
	danFsuFTD4EkiPFOmboYng0qe8m0qFeVGPeT69R98EeZsCJFzlw+90SwMNmXUYQyHYnP2mvWpSA
	fykpMJP5F885KTsztDLBsiKgkwzGPr/RHYrkCefmjjBXNa3ApUFJPHO1/A6WK0QLuQjpfpYeJNo
	Adj0eLvx62pKK0T3dYpTBJzm4OTTInp6WQaqTfIeorYURKEE6afg67uCFIICJLtm+syvQm5R4Il
	fZITVlQhLVE9Lg9C6Ul6203O0qHmGg1nY+Z6/7lJyjJvOGZqX8J4WiXU5m4WZhEkoazS36XFTIs
	3nsd+XzGdCLBat5Tz3z9C4sxLYqTTAWc609fKNx1BlrgSlvLtqjELdB4PIeFPtuS9ERz36a1DCp
	8HYq6eM6YA7gikzdel0HJseMdbLb4XuzESDpmMflnYuaruOdln7wq6HUcETskc3jH5yg03JNER+
	3pf08B+/QBQw4BjxgDZgjem6Gi7tN9EdEedNKSxWbL5vSCR41A41MZcvBmWHVePOBJuwrBeF5d0
	tVJ5Fcad3TXy3yLFKlYpGODg2gjZ+p0iqaKmXKs4hpSV6HFnVLPEsIFdH94+we22ojs8/VR5sbV
	RmLRe9NFd8vMNb9NMNKey5Vt4MjRHuh26e/E38d3uWt+JxJbHpicTankp8W2d7irFJAYXVsky+u
	TzhjnKsoB+6ViD5kb06scT4OXY6fHz5QY5/yRfvTV/rsk1tzbWROAZ/gC5hwe7fXD0W7NKFadlL
	um9LOXgMAUGbCDdOwoUNJk=
X-Received: by 2002:a05:690e:13cd:b0:67c:1fc:2a49 with SMTP id 956f58d0204a3-67f6ec7e617mr3760918d50.54.1796592911335;
        Sun, 06 Dec 2026 13:35:11 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0c087d4bsm3656289d50.4.2026.12.06.13.35.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:35:10 -0800 (PST)
Date: Sun, 06 Dec 2026 13:35:09 -0800
Message-ID: <34cde057de08e05f40a6b0e52e859d33e35f4595.1796592593.git.chris@chrisdown.name>
In-Reply-To: <cover.1796592593.git.chris@chrisdown.name>
References: <cover.1796592593.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [RFC PATCH 2/3] memblock: add memblock_phys_alloc_hugetlb()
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
    kernel-team@meta.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Stat-Signature: de8yxxb6xdnp7ywygtqujrbqwe3sm99z
X-Rspam-User:
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 465C6C0009
X-Rspamd-Server: rspam01
X-HE-Tag: 1796592912-658407
X-HE-Meta: U2FsdGVkX19ldQ+8GVFBHYW7dJTkjcUbrOLcjwP03fi1Iv/aWUrv8DwZnSCRnK4ne8h/07tsfxlBE9cyLnoLmp9KBed/BDX8kachMqLmR8+QkTVcuIDcyEAGwanxvZjViA2v3GO5sNYl0Ll7i7mMhB84QVsiif63q/cnnzEt4lEtn4+s+Zo3tu5k3D8NyBiT3+dv5jOp1b7Z/mrfvts9VVY51Y1WUj3jUv7klX/RH62Zj5PzsrcPa9C2qcEXnxY706PJyUQpldNYZC7gI/DEOBsfzd/jWlPVViCWBECnLdsPmQ+rptqEzKRhPbyZXrchpi8kIU11gS1ihxe/tUowFUsqWoyAABZA85ABLjKluSfdqKP9v7jwoyMQfSpX+eZ9DSTMQni3FIAL8PtpmsCDPvHpc8+yPxDRy4eJ4/4wHBTQGXfJA4iyw2dx7lWH5+iMprIbTE39xShFjVoT5QdtqeW3wJtj6lRZnYHKLvasbmneaUd4O4Hv22xG4eNxUQaLPr/Iehvr5uvVMrnFMYrktK0VIYuCHCCdp1K/6bVQZwAmg9i5gKLrK1uM3S7B9q0RkkL7/KuRqsNCBTvSaVtmQm5+jz5+2IZZNQl8Cwi3GjKVcY/kYp3Ja6Fez/ZUffA/AZMHfwPwkE+GYp0LWv9Hwr/K/SKpY7JVUbnw//4J/FIGRmwpKc0PTZt7dw/HGKCiln+4Eoboy5UNXsXMe/xVokrwagTbFyNQDapjxV6Rbj/CCzdeMybSPV/aQ9T3w5x6Hr/PAPbpf0QwmauOoP1ZYG451mA9GR74z3Mr2W56O5SmdqBP8B/CQ2D5VCHIMTA/RlXZM3TB0JlitjYfjk3nOF9kdyE/FLti5cxwkKjWY/Q8ykSBdHO70Bf/B/WsyMBQt0tSzoeOWDzAcUlp6NmkLfF+9rY9yecBk9QFX6fjM6oYqhYPWrAuY2jn7ObXDr5xIull3sjyltg7N3lzBtr
 4dXQEN52
 J+zfoezRs+74IN0Bwt5STkyJEVCiQnOz8IrOGk/aPk7SJ5E6d4tBd2Q392BohoLynFH+3065rx+0rfw2mYb6TKT0/eoC9sfa0rdcgRSm0oxxdQ2DsPQoNF6WObzWBsrC3rUf3XYebJyYo4QHj+X1Vu27kjW4SDZEgw62Cuo4eLja9h7PfFzg6TB1LX2RP5x9jOUKDG7SJJnpn4lPrhA2mCUPHmCEn1yelUF8/Ne9jykFFisWK5qNwhRu86N66bV5hH3Mty3MayT/5n42YjG7MrZG2tU9ZZdRL6MUy/58ZuDZmjVDq7o6K5NpkFYKdYRuoivuv4qGhcwOEDMwgL6sqYe+WxpAVMgvMn2hM3XNQ+tmkCs/ankLxJRHqKx6fuunnb5dpu/rEvtcrVDupcQ6JTon1cX08MYEUOSeTX5hFRQhOrXmWlXzel/A96UGH10VP90ym0R2LBDwS4j1WyD5+LXlD/+QijBkfGb5APgx1e6B3LbQxgIQeF4Dg4KnOe3TE43rrSyMtpT8aajqpn0Nk8gftPVmTu4usb2AoqdHY9fljoti3YAqUcBTDtksasIUTxXemX0KC5K85U1KKe8fqGo0DQqAP4lePAt7BRJcpre5VVIOLaoYjzOFkuEvewPa6kZumtbP/uW+zww3WLA5HPAuWd/iGDqX7C/IogIQLRVQpqIt8TAmQu2Bg+w==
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
@size, so its retry is the same as before. The number of retries now
grows with the overlap divided by @align. Each retry is a memblock
search at boot, so the extra cost is boot time.

There is no intended change in behaviour for memblock_alloc_hugetlb().
We are going to use memblock_phys_alloc_hugetlb() in the next commit.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 include/linux/memblock.h |  4 +++
 mm/memblock.c            | 73 +++++++++++++++++++++++++++++-----------
 2 files changed, 58 insertions(+), 19 deletions(-)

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
index d81f2074e16e..06636d2a0483 100644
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
 
@@ -1782,37 +1791,63 @@ retry:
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
 	 * HugeTLB pages can be preserved with KHO and no preserved memory can
-	 * be in bootmem. So retry if found address overlaps with bootmem.
+	 * be in bootmem. So retry if found address overlaps with bootmem. The
+	 * next candidate is @align away from this one.
 	 *
 	 * Bootmem areas are normally not very large, so this shouldn't take too
 	 * many retries.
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


