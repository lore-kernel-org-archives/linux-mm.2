Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DEFA4606A32F
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 12:12:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=hV8RO0/T
Received: by kanga.kvack.org (Postfix)
	id D138E6B05B2; Sat,  5 Dec 2026 07:12:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CC3F86B05B3; Sat,  5 Dec 2026 07:12:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BB28D6B05B4; Sat,  5 Dec 2026 07:12:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 7E1636B05B2
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 07:12:35 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id A957D1203F4
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 12:12:34 +0000 (UTC)
X-FDA: 85509817428.05.F5B6ABD
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	by imf29.hostedemail.com (Postfix) with ESMTP id 6187D120005
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 12:12:31 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b="hV8RO0/T";
	spf=pass (imf29.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.216.52 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796472752;
	b=NZw656bQAsvOmYUMlubd7YZJUSzV0+jxMFGV45E1DrbJKGSuFfQZJhds3SQ+8p3PgJeQNv
	wrEdG5wdO4W9D5UDOE2f7OWmYWfGySMeVGy/hMo2js2i16Eqq/+9FgnFsbr3e/R9xQG2/y
	MM4JzpeKkBv83PoFBkxYWUiEvlLINh8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796472752;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=qIJV7qJbvCqJwb1Xx3W+NpN6oK2g7D7lekRl2ko6KuM=;
	b=kiQPr6tgjpXBDt1a5iO9Uq/Obop6f4V2Pp3G14JZcOqAKXvUhE1i62rE1SUGDXr9opNMNE
	0TbAepyvnUGF4F+vXQenoAgMsAwBWH6oH3Whv7R0Jip2d5fdP4c1JZzWyV14XFrgX5r5xU
	TO4fZGBg0JBvPOWfMkg1SJFP3LtRaYw=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b="hV8RO0/T";
	spf=pass (imf29.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.216.52 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b54096b2d0so1264804a91.1
        for <linux-mm@kvack.org>; Sat, 05 Dec 2026 04:12:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796472750; x=1797077550; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qIJV7qJbvCqJwb1Xx3W+NpN6oK2g7D7lekRl2ko6KuM=;
        b=hV8RO0/T7yhyMU6yTn21S1BiR2jiGKMa876Ocn5PEYkbljKFGEqSQqvDW38JNOSGWC
         r4EgtofbsPhMxFYn8xe4q3aBqqylbc5Q6sZrZmH7OWKXR2XOyCcOB9BNqo8kpLA2dBbm
         FEb9oY/h4660Xx4WxBGeO2tc3eFXxR3gAB+TvXGIXM1Z/jrBf5YnfZB+5S8bScwJgqI7
         Dyxt4rUQvBWycARpAj/JbWSVlgrl2YZB+2c4NLECEWIf5xc7cZV/imNVqg0mf2sjFpJW
         21afHpE5E6K9TmCb2BBNVESPA/D720dzkC6xanBcbi8NIYoiiOX6WgV7A/eq5oLq4iJJ
         ZM/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796472750; x=1797077550;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qIJV7qJbvCqJwb1Xx3W+NpN6oK2g7D7lekRl2ko6KuM=;
        b=OXmNRW3N/NM13ndsPPdMVPvmVdUm9BplB1FBqgTFzXBG0DbBIOAxiTbzjIyEUxwtsd
         ECwjXgUXR4xMagWmAO5OxBp28pWLOWou3WROXyjuOM63ixE5GeqMEdvHD5aZJu35/yRA
         ug8TsA2sCoq+sm2LS7gnBASEF7RnfueqoT575qV9RT+MhwTiLktzUnQRAObi403OznBs
         MFA0JW6gyzVgIyPkApJ1e8uSwB1frP16vQayiXinbOOIwdfMgie23cqlZWawmjyEAyY9
         nEv7HuCppO3DvPa8MKRlrb8eF/+4hM4YjVX7sqNmB5+l8bArbZRNeCAqJ1YqN1ONuC7t
         X+gQ==
X-Forwarded-Encrypted: i=1; AL+hErH/4CRhFDjDJeZgy7GUaFnqT2cQkMPjHZHh08zU2HpbHFS3AXeH53CACBN28MZkkCsuqx1CpfB96A==@kvack.org
X-Gm-Message-State: AB4q+uHH9hiNZMlTPwCnw/1uWr/nurpDOoOR3WPmRXS1djLqWrj+zcg9
	eWZM8OgauYaS3UfcuJbQWO/3eBu/+Qps78i6FgoLf3Xh8v7z9d3V1f4OBLxYhuaxM8Y=
X-Gm-Gg: AZFdTZdReT5ND0GG5YqZe/BN/IhYAPRypfpt+4QRNdviOnnI0CbS+Uau4f+Axc9wCa4
	yaDSebkbzyir+TY0ge47jC5chCFM4ialT8CFNaMCzkgtvO351disz9sNdps517kyKL1u8zgmODO
	O/zz9TnrGwsQA/VGaIOeSQf22ebeH9r7sba+JgpBCUvsmzDzPpU74fS2nafRP6tNWHVv+sPYsDe
	3xD7jYBl5OUTJr+UF7E+z705AOEdWqXF7y+cYNVa67+DKw4uWOCC+48G10wf+iyYnbLwzeaMuTO
	t4yrB0kbcAf3bSgyUReEtdMWe8ePiQqx1wXs76q9itUcQmrTwJ8GiKirVo52udza74XzrzPC9iP
	IrioZJc1rtarAjXt7qshrfl0yV7CBY3gKAB/0q1HqRYY+q6tfcB93I5QkjIlW7jteD7V7qiFW/q
	Ih7/F8QGtXjB5QNpq/TPGsaUo4IEtEKnfUs3eygWJczEa7hMczLny1c85j+8LXCqJ1iOWqIW+pP
	xnKR4viWz6RDHoOFpBuSyUjSWonyuJxgkcOf9wVuCFJnG5tJCavFfrXbi1Ocml1adYEqSUiDt6U
	wdtvQr9RxyjsU3hwYOHP9+2VhAps3ioAeEUgxiP6tm6k3GW2W7dpdM6Zz9QMzakWUNGlTjIWQBo
	F
X-Received: by 2002:a17:90b:2cd0:b0:3b3:cfc5:60b3 with SMTP id 98e67ed59e1d1-3b5e06bff17mr4879697a91.63.1796472749852;
        Sat, 05 Dec 2026 04:12:29 -0800 (PST)
Received: from G6L4RL2QG9 ([2409:8a00:1832:6900:bdaf:c63b:725e:ac60])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce123461206sm2856847a12.2.2026.12.05.04.12.25
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 05 Dec 2026 04:12:29 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Oscar Salvador <osalvador@suse.de>,
	Andrew Morton <akpm@linux-foundation.org>,
	Miaohe Lin <linmiaohe@huawei.com>,
	Mike Rapoport <rppt@kernel.org>
Cc: Muchun Song <muchun.song@linux.dev>,
	David Hildenbrand <david@kernel.org>,
	Naoya Horiguchi <nao.horiguchi@gmail.com>,
	Joao Martins <joao.m.martins@oracle.com>,
	linux-mm@kvack.org,
	stable@vger.kernel.org,
	Muchun Song <songmuchun@bytedance.com>
Subject: [PATCH v3] mm/memory-failure: fix races when handling free HugeTLB folios
Date: Sat,  5 Dec 2026 20:12:05 +0800
Message-ID: <20261205121205.83068-1-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: i1itc8x3ybsh3tssx8ox5xfmwax8136g
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 6187D120005
X-Rspamd-Server: rspam01
X-HE-Tag: 1796472751-13487
X-HE-Meta: U2FsdGVkX1+yS0VmKWl3b2nI66XGB4qW8OVjd93I4tiA3PYK1xhrFJE8Clo2qT8CXlMpyzoGz79GnacMLRJAvqU0t4ETOvfdAGh/IGqU26Shz8Zga5c4TDPwRoK11puG78ixyLTdFglor6JPdBVKoquuv7KKs8PCDnsU7kc/9pJAYX9V7nheDFslRVqgzyTeJBuyQ0I7e+BxnzbjfnmsYqcCSjvx/7zZ51xoeWCYTJcyoUtBAovXM6uUaAWcfsvBZtvAXsMb5oieMLaOVtIiyzewV1aP/0ngpa43Se4ZALRGfZs73Qemu50n+Ajgw1nPjQCchg5V7cCUZC7US/mDztBwffpAfLddYoHfMdjDuFFkjU9jT/doMpVrZWn5Pmxb5+e7miOQN13s7QMPIKvY8LTY4cB1pK6C8JguO03WB7WooJ8AK035TYdZ6ax4z3g4d+4KZ3Xn36ICOsNuBq1+8q2WNrSK3qosamCp4zntvq2GZcZSO7CLr9pZoAhUvnBfDeMlOOpmtKWmB76JqLAzajJ1EWPxAn9nUK2dR3csnyLQ7nT74E+SBdR/XHgVh2vygX+JcCF+4lhuo+BcDgtoTMk0qxIxDbEfUwlytj/4SBixz5bBHMZ8yW1lfBHuxcGilCzeZ4cbiW+bMXby9RNuFy8lS4KN0BtyXC57fpxkTFWkzZWz2IhX7RnQ9VKCCHSDquh3FrJKJ5MswlgQ1GmzO2mFFSqaF0q1548CH0iqdvKUFxnVv5ewAhcQcfO5Kv28r4QITjiWXUdY5ZextUMC1cqfM8xsYvsUo2h3LFE9jZJYetFUD/3/m822hrCvylCMnLlT1cOeOu3ROGLusO0xSXPzPOTtXOW86pgv+o5HZ5rFTsNhZ5lAUhFSIGm0NuzyEOJPIHSYrfKTBymxdYswntfJd7/eykDptNdk8zcnyLd/Gdtq3Tt7esIflPYUCWrEFyxiYN+Wo5EULTKpe1q
 sflOn7cN
 i4ImTyEtSNxhMHbZ4GXxN1GhldBvzUUdVR+L5WiNJV0EtOh3slVWTUTaDr1VpfHBTN+gUbdNa4PJDzAwnZe4Ki1WbENAkpjdsORTOTJeb2nu2jshtoenXT+sMWAl2m9xZH/HaTn0Lbk9XNYsIkpm5msIL2C5xstrjnohCFB+ejlOI2Y0U3ZEPC4wd3AXJMBJwk3CGR2rnfMEQFRSzDZboBqh0OZe/NAKCdKv5yAWUmZccbYWESHzySb9fpV8tEHoRiZ4jIavj9TFSRoRJtJCKUBtl8I+ogN+7ZLaSt0FIbnvswh5IuI/TOJqHYwHP2vYczirz6OrCt8oDjEO/YFetvG64K2ih31B7r0VrW9nYmn1Rx585Vw+LrwwYF6gib2zVNZg6xkv23HcpnHlLLUf5fVu4AYlRIlHMcjnNurPS5n3cfZTPeeccJ/vuDk4rFJKLs4cpUxsmLDpA/OGu9IRhj+anCSS/s4d3WCLaE+40KACnANyMkOm1mvaOggprdQy7pXmlqOfBSZI9xgbca5TvoB3EiDfAuK1FFoTgA8Jj21wGivneUNftQIkbniv0db8yU91ioPk0RQsGaQCTAQueFV4KOq2qk9LAZl7d3Nsd15cB1QA46qknRorADB+syWPo8KhXum3WmKaSU20=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

try_memory_failure_hugetlb() does not hold a folio reference when
get_huge_page_for_hwpoison() returns MF_HUGETLB_FREED, but it still
locks the folio and may clear its HugeTLB HWPoison state after dropping
hugetlb_lock.

A concurrent pool shrink can dissolve and free the folio during this
window. Locking it can race with the page allocator's free checks and
cause a bad-page report and a leak, or modify a page that has already
been freed or reused.

CPU 0                           CPU 1
try_memory_failure_hugetlb()
  get_huge_page_for_hwpoison()
    spin_unlock_irq(&hugetlb_lock)
    return MF_HUGETLB_FREED
  folio = page_folio(p)
                                remove_hugetlb_folio()
                                __update_and_free_hugetlb_folio()
                                  folio_clear_hugetlb_hwpoison()
  folio_lock(folio)
                                  free_frozen_pages()
                                    __free_pages_prepare()
                                      free_page_is_bad()
                                        /* PG_locked is set. */
                                        bad_page()

Cleanup can also interpret reused tail-page metadata as raw_hwp_page
entries. Resolving page_folio() again does not ensure that it identifies
the folio originally marked HWPoison.

CPU 0                           CPU 1
try_memory_failure_hugetlb()
  get_huge_page_for_hwpoison()
    spin_unlock_irq(&hugetlb_lock)
    return MF_HUGETLB_FREED
  folio = page_folio(p)
                                remove_hugetlb_folio()
                                __update_and_free_hugetlb_folio()
                                  hugetlb_vmemmap_restore_folio()
                                  __folio_clear_hugetlb()
                                  folio_clear_hugetlb_hwpoison()
                                  free_frozen_pages()
                                /* Tail private is reused. */
  folio_lock(folio)
  if (hwpoison_filter(p))
    folio_clear_hugetlb_hwpoison()
      folio_free_raw_hwp(..., true)
        __folio_free_raw_hwp()
          /* Reads and clears reused private. */
          llist_del_all(raw_hwp_list_head(folio))

Batched vmemmap restoration exposes another race in the same window:
HPG_vmemmap_optimized is cleared before the final TLB flush. Cleanup can
then write HWPoison to a raw tail page through a stale shared mapping,
corrupting metadata shared by other HugeTLB folios.

CPU 0                           CPU 1
try_memory_failure_hugetlb()
  get_huge_page_for_hwpoison()
    hugetlb_update_hwpoison()
    spin_unlock_irq(&hugetlb_lock)
    return MF_HUGETLB_FREED
  folio = page_folio(p)
                                remove_hugetlb_folio()
                                hugetlb_vmemmap_restore_folios()
                                  __hugetlb_vmemmap_restore_folio()
                                    /* Restore without a TLB flush. */
                                    folio_clear_hugetlb_vmemmap_optimized()
  folio_lock(folio)
  if (hwpoison_filter(p))
    folio_clear_hugetlb_hwpoison()
      folio_test_hugetlb_vmemmap_optimized() -> false
      folio_free_raw_hwp(..., true)
        __folio_free_raw_hwp()
          /* May use a stale shared TLB mapping. */
          SetPageHWPoison(raw tail)
                                  flush_tlb_all()

Perform free-folio filtering and HWPoison cleanup in the same
hugetlb_lock critical section that identifies and marks the folio.
This prevents concurrent dissolution and vmemmap restoration during
cleanup.

Only lock in-use folios, whose lifetime is pinned by a reference.

Fixes: 8c6c2ecb4466 ("HWPOSION, hugetlb: recover from free hugepage error when !MF_COUNT_INCREASED")
Fixes: 161df60e9e89 ("mm, hwpoison, hugetlb: support saving mechanism of raw error pages")
Fixes: c24f188b2289 ("hugetlb: batch TLB flushes when restoring vmemmap")
Cc: stable@vger.kernel.org
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
v3:
- Handle free-folio filtering and HWPoison cleanup under hugetlb_lock,
  and avoid folio_lock() on unreferenced folios
- Drop the vmemmap_remap_rwsem changes from v2, as hugetlb_lock now
  keeps remove_hugetlb_folio() out of the cleanup window

v2: https://lore.kernel.org/20261205013246.18791-1-songmuchun@bytedance.com/
- Take vmemmap_remap_rwsem for write in try_memory_failure_hugetlb()
  instead of folio_clear_hugetlb_hwpoison() to avoid sleeping in atomic
  context and recursive locking on the free path (reported by sashiko-bot)
- Skip taking vmemmap_remap_rwsem in hugetlb_vmemmap_restore_folios()
  when the folio list is empty (suggested by sashiko-bot)

v1: https://lore.kernel.org/20261204122056.85384-1-songmuchun@bytedance.com/
---
 mm/memory-failure.c | 46 +++++++++++++++++++++++++++------------------
 1 file changed, 28 insertions(+), 18 deletions(-)

diff --git a/mm/memory-failure.c b/mm/memory-failure.c
index 227148d116dd..bc38993bd0d6 100644
--- a/mm/memory-failure.c
+++ b/mm/memory-failure.c
@@ -1958,6 +1958,7 @@ static unsigned long __folio_free_raw_hwp(struct folio *folio, bool move_flag)
 #define	MF_HUGETLB_FOLIO_PRE_POISONED	3	/* folio already poisoned */
 #define	MF_HUGETLB_PAGE_PRE_POISONED	4	/* exact page already poisoned */
 #define	MF_HUGETLB_RETRY		5	/* hugepage is busy, retry */
+#define	MF_HUGETLB_FILTERED		6	/* rejected by hwpoison filter */
 /*
  * Set hugetlb folio as hwpoisoned, update folio private raw hwpoison list
  * to keep track of the poisoned pages.
@@ -2069,6 +2070,17 @@ static int get_huge_page_for_hwpoison(unsigned long pfn, int flags,
 		goto out_unlock;
 	}
 
+	/*
+	 * Free folios have no reference pinning them. Filter and clear their
+	 * HWPoison state under hugetlb_lock to prevent concurrent dissolution
+	 * and reuse.
+	 */
+	if (ret == MF_HUGETLB_FREED && hwpoison_filter(page)) {
+		folio_clear_hugetlb_hwpoison(folio);
+		ret = MF_HUGETLB_FILTERED;
+		goto out_unlock;
+	}
+
 	/*
 	 * Clearing hugetlb_migratable for hwpoisoned hugepages to prevent them
 	 * from being migrated by memory hotremove.
@@ -2129,8 +2141,22 @@ static int try_memory_failure_hugetlb(unsigned long pfn, int flags)
 		else
 			action_result(pfn, MF_MSG_HUGE, MF_FAILED);
 		return rv;
+	case MF_HUGETLB_FILTERED:
+		return -EOPNOTSUPP;
+	case MF_HUGETLB_FREED:
+		/*
+		 * PageHWPoison prevents allocation or demotion from the HugeTLB
+		 * pool. The folio cannot be locked without a reference.
+		 */
+		if (__page_handle_poison(p) > 0) {
+			page_ref_inc(p);
+			res = MF_RECOVERED;
+		} else {
+			res = MF_FAILED;
+		}
+		return action_result(pfn, MF_MSG_FREE_HUGE, res);
 	default:
-		WARN_ON((res != MF_HUGETLB_FREED) && (res != MF_HUGETLB_IN_USED));
+		WARN_ON(res != MF_HUGETLB_IN_USED);
 		break;
 	}
 
@@ -2142,26 +2168,10 @@ static int try_memory_failure_hugetlb(unsigned long pfn, int flags)
 		if (migratable_cleared)
 			folio_set_hugetlb_migratable(folio);
 		folio_unlock(folio);
-		if (res == MF_HUGETLB_IN_USED)
-			folio_put(folio);
+		folio_put(folio);
 		return -EOPNOTSUPP;
 	}
 
-	/*
-	 * Handling free hugepage.  The possible race with hugepage allocation
-	 * or demotion can be prevented by PageHWPoison flag.
-	 */
-	if (res == MF_HUGETLB_FREED) {
-		folio_unlock(folio);
-		if (__page_handle_poison(p) > 0) {
-			page_ref_inc(p);
-			res = MF_RECOVERED;
-		} else {
-			res = MF_FAILED;
-		}
-		return action_result(pfn, MF_MSG_FREE_HUGE, res);
-	}
-
 	page_flags = folio->flags.f;
 
 	if (!hwpoison_user_mappings(folio, p, pfn, flags)) {

base-commit: d0d65ff2e433e741c23715e8359c4a248d432179
-- 
2.54.0


