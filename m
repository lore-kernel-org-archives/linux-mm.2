Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9E7A4606A334
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 00:08:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QsDwea3t
Received: by kanga.kvack.org (Postfix)
	id 394C46B05B3; Fri, 11 Dec 2026 19:08:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 36C056B05B4; Fri, 11 Dec 2026 19:08:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 282186B05B5; Fri, 11 Dec 2026 19:08:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id EB4066B05B3
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:08:04 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 81DBD1A0B4D
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 00:08:04 +0000 (UTC)
X-FDA: 85533393288.12.8A9705D
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by imf18.hostedemail.com (Postfix) with ESMTP id C0CF31C000E
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 00:08:02 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=QsDwea3t;
	spf=pass (imf18.hostedemail.com: domain of 3YZAcawgKCFQ54wC4Kw92AA270.yA8749GJ-886Hwy6.AD2@flex--jiaqiyan.bounces.google.com designates 209.85.216.71 as permitted sender) smtp.mailfrom=3YZAcawgKCFQ54wC4Kw92AA270.yA8749GJ-886Hwy6.AD2@flex--jiaqiyan.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797034082;
	b=gcvQc/lBP4n6pfKwPxJEHlxo2/yNJTHG2KetYGJ5VagvsD6sgLOEb+AB5pcQHJRFTfbO2N
	oYFLgywbtJIMxmdC99rPPeZJTqfkhsHTBpA5vAks06RY/7dM4bdl6/08xm/gC561jNSN0V
	7qVR8MU5yNgmlqDc7Fn/1L9BZ44SFq0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797034082;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hc6pjEWRkhKUw8yIIZDG1doeMb+klbdwyr/dyJTwKhE=;
	b=RlXiDBd5qIkxop8nuW7CmrLS+0uIYv79BFpamLNbaAajPxl7P5NJTWuCgP9EjJ5BunxaU2
	GhJiW9QwZ9Hb9msfk++lTapnqkePvYy/AZXWehobsXYxDD7pnAxNFmnnTnXzD63cQjmsQr
	HQDqPzZKbW3FgO9s0OUvcsZ2JWYjyew=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=QsDwea3t;
	spf=pass (imf18.hostedemail.com: domain of 3YZAcawgKCFQ54wC4Kw92AA270.yA8749GJ-886Hwy6.AD2@flex--jiaqiyan.bounces.google.com designates 209.85.216.71 as permitted sender) smtp.mailfrom=3YZAcawgKCFQ54wC4Kw92AA270.yA8749GJ-886Hwy6.AD2@flex--jiaqiyan.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b574438300so1816233a91.3
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:08:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797034082; x=1797638882; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hc6pjEWRkhKUw8yIIZDG1doeMb+klbdwyr/dyJTwKhE=;
        b=QsDwea3tLtJPu/wMS+1TYUYiHZJ4vjHhmMOobw6BBm/rF7qMoCECQmVITefdbSLiPk
         MfEJhiWAVbsMuy1E+OTAqcz8adUodLzliVISxRtL/RmbIaHDyQIv+ghTciAfP5nFmt+A
         YabkD85TVO/tPKXcPLP70aZ7MnJwom+JH9NkJCzl2zIDlcvnZ+efu0t817+g05DRElnX
         jL0OT2T99g2srgRyW5n3SQFbptDivdUecD31ardaL5+Hljt54i6fIlPXTWEkhQHD6Jhk
         8qPD5XWnlCWX8qffyRys/mRQBLS7WiNVWqaGgbYRfKHbi8uAqlR/ZyeZL5Kk3z+7hxSo
         gNow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797034082; x=1797638882;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hc6pjEWRkhKUw8yIIZDG1doeMb+klbdwyr/dyJTwKhE=;
        b=NaIsq6TOHC1UZ2QC4UCIaBhcHa0JPsTbUMhbkWkK0+PbPs9QcCq8pbLHKhziRd2u+N
         Nerr5wfHQnVLwNTO6kI2BdvnmEnauWYFD6O8yBIYlTbV7yIlbgwufRsSKBfkmbA9DDFG
         LefWhMhrxk3xZ0spEDJ5mP/ddN2qwB2GRMaS1NdKrVfXoGCOErNlJ4NPWS9V+vmqgmHS
         T/QvjC5ecCWOtoMyh9HbUu4I7ia+wTMSgQbukuFZSJERGntOMaBSwBv5SK/GRN/BSy6r
         tO/XCRnPTFhSXxdKcD/ZT3RCpRQnynTjdJmFL2F6mnX1Vl4MjxmnpD0rHPyVKipjQkFp
         6giA==
X-Forwarded-Encrypted: i=1; AL+hErFUKcbJQ4lhXYk3u0eVFDb52H5a4vWwPelL2pQIKOjFbYKnBJTeMLiRRPk8MayRr908b1OYvsNjrQ==@kvack.org
X-Gm-Message-State: AB4q+uEWL24/WrJIJrzAzWbQWvxjzThjnWUBMxGUks5hsyNquxAUjFNu
	D3C2m3oAn5tBvIyYZcfqQSbVfAJpqKTjbmdBlPIwWEAtYaebvlEQXz3GNPrJz3/65vfXvw73rjl
	DsCfmRLpb0/YHYA==
X-Received: from pjkv8.prod.google.com ([2002:a17:90a:7788:b0:3b8:dc59:2938])
 (user=jiaqiyan job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:3c92:b0:3b5:6f17:c2f1 with SMTP id 98e67ed59e1d1-3b8e06ec554mr158784a91.63.1797034081343;
 Fri, 11 Dec 2026 16:08:01 -0800 (PST)
Date: Sat, 12 Dec 2026 00:07:58 +0000
In-Reply-To: <20261212000759.1879770-1-jiaqiyan@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261212000759.1879770-1-jiaqiyan@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261212000759.1879770-2-jiaqiyan@google.com>
Subject: [PATCH v1 1/2] mm/page_alloc: reject whole folio if it contains
 HWPoison page
From: Jiaqi Yan <jiaqiyan@google.com>
To: David Hildenbrand <david@kernel.org>, Miaohe Lin <linmiaohe@huawei.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Naoya Horiguchi <nao.horiguchi@gmail.com>, 
	Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Matthew Wilcox <willy@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R . Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	Harry Yoo <harry@kernel.org>, Tony Luck <tony.luck@intel.com>, 
	David Rientjes <rientjes@google.com>, Jane Chu <jane.chu@oracle.com>, 
	William Roche <william.roche@oracle.com>, Kefeng Wang <wangkefeng.wang@huawei.com>, 
	James Houghton <jthoughton@google.com>, duenwen@google.com, boudewijn@delta-utec.com, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, Jiaqi Yan <jiaqiyan@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: C0CF31C000E
X-Stat-Signature: w8h4snnbmbf6hp8od7xo5tg3tg65fxc4
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797034082-564365
X-HE-Meta: U2FsdGVkX1+6i/8SyQQxzDB4hK8+4WjBI11C1WkSxf4mcvNNH8mIPkX96LhqJCiUcNHltr8YSwwdtIHlaZEYoJJ72HLfJ0oFAD4k4sJw9Rr3/e7WVg2VaF+aOtgNab5NN8rV3DvWrP6ScwBdS3543YJlWFUGGvFesh5d2XNbKtDYlbPXgKd0DUV9VJOoCp0DjfKZ3p25GfzfMJM58xwxI4ynkyokyc+XN2FqolEp8XpuhxXEMhc5sC83xWXkFG1A62v3hbLyzj7b5m6I5WstrGD+Yyyrw0SJksmYHY/GaURfLwkUp/2N5D+mX4514R2mEi16Tw1RIcwM4F58snc8bmx2S3bK1et3Ib+xfZ4F/dMzk8kidIIL5ox3igo36iVAhFoNTk6PfNt/k5fiLJ5ZkKXM3ygpVr1xd/kfXRyNChcVqx8PjzMeN1GVNwZZh+iN6M5vW5R/n2UHsC9CW/98vB/1sAiXzWbSECMbfW69/AmsWjhyqqrj9I822E1y9uKSkhdhpfWNWk6u1DkN+85mJggkl8A8aMf3OOsDki7EK4N0ZY1m9SeA9GVHRhnSMfkgtI9ponG5DrW6F/YEszlf4/4xpO+phQMdSH7Fmz3KVbcS+qzWGylYaYYjNkLdUjl18xqbrG+MaTsCAHQBnrwPIN0BiGgavjFLyfuy3rwFtsSVZY1sj8rfV1SDvtnMoHctDSHagPxXObuhu1i2qZmnK0/rJlYa6nSyTwc+pTpqsInR/uFp0k59FTiW6ck+4B0/68a+IGDJbR08yUXvCs4361WbMaTuikKJ9W17cktUntk+3VOPivLOOOXVnJryxtq8r6bqm7gy+jX8EoSbr3kGoB5/f8oa9mJ+2hN48z72L0Wyy0FMzrDw5atE92rBatQLWzTr/iwmoxia265CocDzTE+OPa/d8u8o8l05SJOBMUpH9aK7RfPfkHd3BCiKdXja/9PsxkJC3oAhWkhvE3f
 HKm24e+N
 FQO4Ne5Yk0Rbg3CTz+oymfg4K7sDm7GnGUtHmjdCLKkeTXtPEcto+V4xD+35M5rWYlmLPUUW6ZyM4flNIsk+boItP+ngxeaht7kD/MlK57J7h/JUljSBf5NnOMi/l26XvoTARhCJss4itFU+BL+muYYqdljJ7sBC79Nikco6gbw2yqasw2W9a5tLD85MUKJeyeCDCbUwpi3ddcZJuDdvzYTAdt36UvlbrQPBMbYlzp2aTCZi+EgtCJFn6ATciSAjGV78b6fHGg9jBrqo/S/3M9DVR2SHKP/nfRIPZwarK58pxJqWjvpgqVnGkTz36fN7F0p+b5h6ftaPjDhjdukVLH43V+G4k19zCRYB6PODSbwsn82tsTfvJ42JKXyfphDduydTwxxiwHWsaWirnJVV1opmmJc0yUku34GFCa5/atGO9ddE+dOfERiqW3bsxLEw6j4woeH6wHzhoybyVAMElTnO12/ca2XbiilH3IDA/7pOajHvJZxJi8TCMHDxKkOJVnyUGnaHJIgVrn2rGTPxb8yB4OKec3OnTvxopSkGPf52vGz+v6kG9o3b/LACEEY/W4naBHar4+6mo5Mq0w/82a6PTuQWhNRzuReGhVq7RJlCQY5431O1+B1/oYegPjml4cJgfgw2kPHo1WxLhdivl7KZaf6L2ciw4H/gk31V9U9FxRkgZcY5uDpXK37bdvSEhYtuDiJVOk/JwZfdFmVwOjj5gW1ku1OW+4UISHRDHOKGYGTvHTcOiNkhS/PBIG/u/BkIyG+Agc5qiwAmLPYRlJxEMAKMzMenmbXOYVzLpQvue14wi0/hHLCsTP3ye89gdkqs49+/qNFkDdYwK5UwvN/aWhC7duHM9mNksGhuXp0pqatyvSDkiIcSG6elrAP/cB8XwmzH4L36YJ9yxlJ3B31gaygnTFjX/61vMk18yFrJJH6ex264FynziRGhkwmtLKIQhdTq+++kqjcKwSHNNBfi3roy4
 ECSgfQ4V
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

At the end of dissolve_free_hugetlb_folio(), a free HugeTLB folio
becomes non-HugeTLB, and it is released to buddy allocator as a
high-order folio, e.g. a folio that contains 262144 pages if the
folio was a 1G HugeTLB hugepage.

This is problematic if the HugeTLB hugepage contained HWPoison
pages. __free_pages_prepare() only keeps an order-0 HWPoison page
out of buddy allocator; for a high-order folio, the raw HWPoison
page can be given out with its buddy pages and be reused by either
kernel or userspace.

Memory failure recovery (MFR) in kernel does attempt to take raw
HWPoison page off buddy allocator after dissolve_free_hugetlb_folio().
However, there is always a time window between
dissolve_free_hugetlb_folio() freeing a HWPoison high-order folio to
buddy allocator and MFR taking the raw HWPoison page off buddy
allocator. Worse, a free HWPoison HugeTLB folio can also be dissolved
outside of MFR, e.g. when shrinking the HugeTLB pool, and then nobody
takes its HWPoison pages off buddy allocator.

Another similar situation is when a transparent huge page (THP) runs
into memory failure but splitting it failed. Such THP is eventually
released to buddy allocator when its owning userspace processes are
gone, with some of its pages being HWPoison.

One obvious way to avoid these problems is to always check
PageHWPoison() when allocating pages, which check_new_pages() only
does if page sanity checks are enabled. However, it is against the
past efforts to reduce sanity check overhead [1,2,3].

Instead, keep HWPoison pages out of buddy allocator when freeing a
high-order folio. __free_pages_prepare() already walks through all
tail pages of a high-order folio to check and clear their flags, so
checking PageHWPoison() pages in that loop is cheap, as pointed out
by David Hildenbrand [4]. Unlike PG_has_hwpoisoned, which is only
maintained for THP, this catches HWPoison pages in any high-order
folio, including dissolved HugeTLB folios.

If any page is HWPoison, then after all checks pass and the folio's
metadata (page owner, page table check, alloc tag) is reset,
__free_pages_prepare() returns false, so the whole folio is kept out
of buddy allocator, like what it does to an order-0 HWPoison page.
Sanitizing (e.g. page poisoning and init_on_free) is skipped too, so
nothing writes to the HWPoison pages.

Leaking the whole folio is intended. For a 1G HugeTLB hugepage, one
memory error now costs 1G of memory instead of a 4K page. HugeTLB
already leaks a hugepage on purpose when its raw error pages are not
known reliably (raw_hwp_unreliable). Handing out a page with an
uncorrectable memory error may crash the kernel or corrupt user data,
so reliability is preferred over memory efficiency here. To reduce
the cost of leaking the whole folio, future work can free its healthy
pages to buddy allocator and isolate only the HWPoison pages, like
what [5] proposed.

As a result, memory_failure() can no longer take the raw HWPoison
page off buddy allocator after dissolving a HugeTLB folio, as it is
not in buddy allocator. For a free HugeTLB folio, or an anonymous one
that becomes free after being unmapped, try_memory_failure_hugetlb()
and me_huge_page() call __page_handle_poison(), which dissolves the
folio and then calls take_page_off_buddy(). take_page_off_buddy()
would always fail, and memory_failure() would report MF_FAILED. So
these two callers now only call dissolve_free_hugetlb_folio(): once
the folio is dissolved, its HWPoison page can't be reused, and
MF_RECOVERED is reported. The raw HWPoison page no longer holds a
refcount, and unpoison_memory() only clears its PG_hwpoison, while
the folio stays leaked. Soft offline keeps using
__page_handle_poison(), because it marks a page HWPoison only after
dissolving the folio and taking the page off buddy allocator.

This commit message text was reworded with an AI assistant, then
reviewed and edited by me. The code changes are my own, but they
are reviewed by the AI assistant.

[1] https://lore.kernel.org/linux-mm/1460711275-1130-15-git-send-email-mgorman@techsingularity.net
[2] https://lore.kernel.org/linux-mm/1460711275-1130-16-git-send-email-mgorman@techsingularity.net
[3] https://lore.kernel.org/all/20230216095131.17336-1-vbabka@suse.cz
[4] https://lore.kernel.org/linux-mm/8e48c288-2183-4d58-b69d-5f78344b5da5@kernel.org
[5] https://lore.kernel.org/linux-mm/20261110053331.2708996-3-jiaqiyan@google.com

Suggested-by: David Hildenbrand <david@kernel.org>
Assisted-by: Antigravity:claude-opus-5-5
Signed-off-by: Jiaqi Yan <jiaqiyan@google.com>
---
 mm/memory-failure.c | 20 ++++++--------------
 mm/page_alloc.c     | 10 ++++++++++
 2 files changed, 16 insertions(+), 14 deletions(-)

diff --git a/mm/memory-failure.c b/mm/memory-failure.c
index b215312f261b..8ab5204a7c4b 100644
--- a/mm/memory-failure.c
+++ b/mm/memory-failure.c
@@ -1200,16 +1200,12 @@ static int me_huge_page(struct page_state *ps, struct page *p)
 		folio_unlock(folio);
 		/*
 		 * migration entry prevents later access on error hugepage,
-		 * so we can free and dissolve it into buddy to save healthy
-		 * subpages.
+		 * so we can free and dissolve it. The free path keeps the
+		 * whole folio out of the buddy allocator.
 		 */
 		folio_put(folio);
-		if (__page_handle_poison(p) > 0) {
-			page_ref_inc(p);
-			res = MF_RECOVERED;
-		} else {
-			res = MF_FAILED;
-		}
+		res = dissolve_free_hugetlb_folio(page_folio(p)) == 0 ?
+			MF_RECOVERED : MF_FAILED;
 	}
 
 	if (has_extra_refcount(ps, p, extra_pins))
@@ -2150,12 +2146,8 @@ static int try_memory_failure_hugetlb(unsigned long pfn, int flags)
 	 */
 	if (res == MF_HUGETLB_FREED) {
 		folio_unlock(folio);
-		if (__page_handle_poison(p) > 0) {
-			page_ref_inc(p);
-			res = MF_RECOVERED;
-		} else {
-			res = MF_FAILED;
-		}
+		res = dissolve_free_hugetlb_folio(page_folio(p)) == 0 ?
+			MF_RECOVERED : MF_FAILED;
 		return action_result(pfn, MF_MSG_FREE_HUGE, res);
 	}
 
diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 15ff5c1feef4..031163c1da41 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -1320,6 +1320,7 @@ static __always_inline bool __free_pages_prepare(struct page *page,
 	bool init = want_init_on_free();
 	bool compound = PageCompound(page);
 	struct folio *folio = page_folio(page);
+	bool has_hwpoisoned = false;
 
 	if (fpi_flags & FPI_PREPARED)
 		return true;
@@ -1376,6 +1377,7 @@ static __always_inline bool __free_pages_prepare(struct page *page,
 			folio->_nr_pages = 0;
 #endif
 		}
+		has_hwpoisoned |= PageHWPoison(page);
 		for (i = 1; i < (1 << order); i++) {
 			struct page *tail_page = page + i;
 
@@ -1394,6 +1396,7 @@ static __always_inline bool __free_pages_prepare(struct page *page,
 				}
 			}
 			tail_page->flags.f &= ~PAGE_FLAGS_CHECK_AT_PREP;
+			has_hwpoisoned |= PageHWPoison(tail_page);
 		}
 	}
 	if (folio_test_anon(folio)) {
@@ -1418,6 +1421,13 @@ static __always_inline bool __free_pages_prepare(struct page *page,
 	page_table_check_free(page, order);
 	pgalloc_tag_sub(page, 1 << order);
 
+	/*
+	 * Keep the whole folio out of the buddy allocator
+	 * when any page is HWPoison.
+	 */
+	if (unlikely(has_hwpoisoned))
+		return false;
+
 	if (!PageHighMem(page) && !(fpi_flags & FPI_NOLOCK)) {
 		debug_check_no_locks_freed(page_address(page),
 					   PAGE_SIZE << order);
-- 
2.56.1.987.g2ec0ab4260-goog


