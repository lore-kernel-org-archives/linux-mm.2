Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0C1FC606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 11:04:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q0Yw0zkI
Received: by kanga.kvack.org (Postfix)
	id 0B4846B00EF; Thu, 24 Dec 2026 06:04:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 08BE66B05B0; Thu, 24 Dec 2026 06:04:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EE4096B05B2; Thu, 24 Dec 2026 06:04:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C8FA56B00EF
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 06:04:35 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 4266D140B6A
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 11:04:35 +0000 (UTC)
X-FDA: 85578593310.12.CF3B796
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	by imf09.hostedemail.com (Postfix) with ESMTP id 78596140007
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 11:04:33 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=q0Yw0zkI;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf09.hostedemail.com: domain of zyhengzhang@gmail.com designates 209.85.210.169 as permitted sender) smtp.mailfrom=zyhengzhang@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798110273;
	b=xZsYdXgEjezL4OjLCAGUyE/I9gU6rZoibXxVmfBF0VWHhN+qLcyhaPR7tfNeoRNDtP2TKa
	LWrH2gBzdV3MdisqNthrVnTmvJOyK+cdLT+xivCSi3w+28+0HXYg4vUPefP8dtWN0cL4uZ
	50xZYYJ5WFViXy15+c3FBqf/sV+Ndhc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798110273;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=NsSuKpDaXv9Jo18WISzyGS9YP8bnpnk8iY6s9s7QeJc=;
	b=ECTrFB2tBNPCQxQW82a9Fl7fUo6v78W3XvOtp4DVLzRhq2R/M5y1BgLIu2wzBh2kPkaLAf
	+viJ1rDhTgl2GXrIJD4Uz+cxN/19LQrQI+cbUT3DtkFl700y3eQK3wlStJB3E3csIP2rps
	PHxnXi0YlsJAXo2bP39bAlv6YdUX3fI=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=q0Yw0zkI;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf09.hostedemail.com: domain of zyhengzhang@gmail.com designates 209.85.210.169 as permitted sender) smtp.mailfrom=zyhengzhang@gmail.com
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8f22638ba4dso1850823b3a.2
        for <linux-mm@kvack.org>; Thu, 24 Dec 2026 03:04:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798110272; x=1798715072; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NsSuKpDaXv9Jo18WISzyGS9YP8bnpnk8iY6s9s7QeJc=;
        b=q0Yw0zkIvKIpqRy8sJ/YNjGNDJJ20/6zftMIc5jrnVYmfFK/D1KWNXZnsgvtZLPrvM
         oYEJV9H8iR2qbfENLPb4FO+NP9e8h5yB01P5hdpO3fpIQPvZXsCn8v81hRGJK6VbN6KQ
         EupuOs2JVtgXrLzKMWkkxQBYKvse55ECvttojHCF1CjPbmr+yyd1Vn6C81m8sZTphzB1
         DzXzUVRyKpv07vTqC9HyinQAogOnY2BiPrICJn7Fb+y0Jrmt4Vfaa5BRpQsc25GZVw17
         aeEyLOHK+iYYiO9NYmMm1knHEzSwUgZiNqeuOhwrQ37kILPqR0LkW6WXJYcDu17ZKaMv
         p48w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798110272; x=1798715072;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NsSuKpDaXv9Jo18WISzyGS9YP8bnpnk8iY6s9s7QeJc=;
        b=DYS7sKjrz2rf/9yVb8BDia9rkJw6PMkR2R0fiAhAFTGaLQ77spQY9hce2TOnRSm0pI
         Ef4wTrCdipGoH0RkHSpq37gzn1rHFlfJnsi6yY5FO7ZnDeHArztWCUCylPwkscvAvuPx
         ZQN86A8Wy4M+FACzHXnv10RJNnLUOkESNCrYkXs+Wn2qyW5O6uAgjC6lFOEytcJ04Mcm
         efUWWp54lpxklZP3rKoR6wGh1CpGPD1B4Hck0U2CRDB7f1KA2QCXg2DEXRpWyok5uhN5
         ZooiHryNjrmYyo9AWKGbev3NGt0zr6rh5nowDeUGZ/m+kPKpvyoKJmPw16EHjKR5MYyJ
         MyIQ==
X-Forwarded-Encrypted: i=1; AL+hErGPg1WFrX8W30WgObVfSrqHCnZonibQpVTiJG4ynnY58hVoL16gZf9Ukm+zhXBltFOEsC3uIcm1/A==@kvack.org
X-Gm-Message-State: AB4q+uF5Ib2h9E2PH3bW6lp5RqSEPlac7CAnWo16gz0V1JYq3VsSotUo
	6pRcD4rucuhK1ZOg2OBBWAB/zImRWrGApsCWL2NhRKWJe/ANa6/C1YLP
X-Gm-Gg: AZFdTZeBx7v+Sj4VZY3+CXIt64Tn6sZyuiUi0mhvYEmEZAZ/9lax/iK3TF9KJLk3XIc
	hQErku1cqzVYXwAFio/hR/imx/ye1Ch26aYS+d6ip9btT8s6NBvb5HiTmuKuK5hEtjQktcQ9MpF
	7ADeozKcXxrpG5MieCPrjdlICU1FgRoREkTknGV17XWGSeuuppn0UiswK9QPa186/4Xj1PIhJDL
	AOlsQX4EfVwabyxM/KP5N8BC/TvzTHcp9uESosE145g6Uxp57tzwVbG0rFDJa3VBf7xXzTuo9Ao
	jbN48hP7tfOr58Owg5weLK5rHZNklT+v0ONvUyyuKZi4S2WvkC9Pxs5NRccbLCvr1MPFshWe3Ee
	D/Yt3K0EVfwrNqaMVWXpTOLKvZXmDVSWJBE8K+WclNJji9PuxKvx2Ya1UDXjRh+F2MBz+VHneot
	D6kHrnvxQWLDkaZiIW7g1HGxgb6+4Qo5+p3axnAljLBGWRCRqYttajYHoGj1nbKWP76XKKkg+lT
	l6FMF8pf4wpHPRuVzpECN1uWE2aq46BH34rCyj7OIszWh4PYo+adamlrDOMcZZq8ECF+ZBnjwFo
	CkRQO85Wolj2AGZGIcYRMeLSUk62VNfxfsKzWkiSt0gDuc14faRAGmkzcIW+UpsnGan7miLIkMZ
	XwzKHG8S1Qg==
X-Received: by 2002:a05:6a00:4386:b0:8f2:42b5:6a40 with SMTP id d2e1a72fcca58-8f274d78cd8mr7222766b3a.22.1798110272102;
        Thu, 24 Dec 2026 03:04:32 -0800 (PST)
Received: from localhost.localdomain ([14.116.239.34])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628ee1esm12874560b3a.47.2026.12.24.03.04.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:04:31 -0800 (PST)
From: Ziheng Zhang <zyhengzhang@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Oscar Salvador <osalvador@suse.de>
Cc: Zi Yan <ziy@nvidia.com>,
	Jinjiang Tu <tujinjiang@huawei.com>,
	Miaohe Lin <linmiaohe@huawei.com>,
	linux-mm@kvack.org,
	linux-cxl@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ziheng Zhang <zyhengzhang@tencent.com>
Subject: [PATCH] mm/memory_hotplug: handle hwpoisoned large folios in do_migrate_range()
Date: Thu, 24 Dec 2026 19:04:20 +0800
Message-ID: <20261224110420.1256975-1-zyhengzhang@gmail.com>
X-Mailer: git-send-email 2.43.7
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 78596140007
X-Stat-Signature: jfxohxtwtoubgdbpry966a3po8tebgz7
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798110273-841623
X-HE-Meta: U2FsdGVkX18kZhVYGfmgi3+YJeAbYvS8yzOHAxqfHz5k1v6hc0G++CHTtFXbYlNX8uWJfMZF7IFyWVhjjOqb8RGrjrS+LUQIm2R06ddz7xAysfPj5A9fvgob/ymQH2SUfttgt9Gp5figJhw4Q859XoPvZTPZvZ2nrehzJ+gXI/zXvOon766rtdmVBcP+nRVoEYHMnhJ3v9bpwNngsRoDH3VYrWssvPi0Ej5CXlu17u5r5lzrIYq2mWNeyYgHlAo2hT/V2n9W8u0o+QLnrOmkyo5vDc4/ExqCb4muv0BoOzN239o/Xo6SiZallgU2ApTYfgzr8B36hXG7x89VvDEdwHnY9Q1KSN7uxmK0eRUoSEQ2z9ON1TZsS3dWP5T6IOS53n8/K1T1WYeZU0y50MjZhcm2sTzNAwq4+LDoUNkvI/YcuFSQ0CN2ioaHfkCTglHm1CjxxjJywtrkwEu2MDyyIJVHJUp56h/apD+xztwnuKwWOqmv2l1cSBVjEk+W8V06L8qoE/+JDUzw1DE9f9UNjsqWjFilqRRqrX7Nrs0O+W+oakMza+lIdPd/DtKdO2MFNcHcCPwfKmPuVZj4MVrME9iR/d//NObuMPJlDDTHyKai6+ilJa9opiGrDkRwoB5EvxDearuxyZKw64jIXv4/Ps+BUQTnDOt9qpqstsyqS7duXAGjszgue/qke2DPrPh/M98eLJDrwB2J/amh9FndX4rA4rz1HD9M6Ff9X/2C1vucJ9chpWQ2XI47srrbMl3OiP0O+pfwTcldBvnSDHNqwYOpBWEaQzHkT0Aj01ak+bGlMofHjnR1ANhTn4xi0sX26crg/Wtmihu0KXtWLfadmzhNnMlC5+P9rPwdJol4hdOfeh6D49U34S5LZqoCxWlRmGSa0tFKEDU8lRk1m3pWKiqkQ06s56da4YtfXPJxij4KApg8TVzTfEsAFASTIkNAoQUkuPE8YpiZuTuLAqd
 FAAc/ho2
 2bLEMwKlludhuk6Iq2G130o037FB99AzjWwEVmuxX+SJQ6oagYBOu4hs2k/cO30ZS08BMsYwmpmuFhzwQcICYscbaMTQXZHu4lM5kDlFJiBICvadzdyLU0bafUQV1G3AEHbhYEMS/gfc5pcaKtaD6qfZ4ctoMdjDHEtGWeNTuod9lEeIT5eMxfXgihJiE5auoC2fKVv+kqojiyQgHfd/G/W827+4/D5IpA9sSbSni6agIWTMURMWXcrAlF68Ygrh5pi9EqIXG/XSEhiCRy/pTBuB5orl6L+uDTqXnvRcgXRrZTo9IruLya8jwtUtAude1UhZnNsgQDyokzIKUSro3XoPRhsazJrIweOObFuJ1uYBVQ/4OoH8IlFiN2L7fMDAXpm0lAHvCPSUy68ibeUVI0ps+2EXjd7EtmAp4M1vzlRfcgIhFrS/tv6ekPiSF+98icMm1O/fU/TDmLw39zNL8S9e+TxMJUf0KkNrh67t1B5fGl918cE93fTpVqzctOzzBfuHgc1ScOQtwAbBOrmyCc7qH6a6Euv8gTMfMFgTbvUSna46l/72/4UOdER3R3+IdaAqGXbRPr0/z0amYZb2YsCfBvHvmGuzEcZnuKW+5g5kvFM5I0dqvtB67/4fR41XaKB2q/CqjbxYdw7Act+LllIe2EmRrA4UHy2jrh6QqhrTBPF+ZcOXx7adIGEqq0AuHN3OFbo33e2A3gH3T+SdwGZnQHgjIHgJ9b7+SUbfJoy2Y5aAdbPf/l4uuJ7qd+QUz+XuMLdlt3D49DsO4F15S+TnmONEBRVO/4E47UfzccIamJrEwGQUmp86VvKbmdFeq+/ZE
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ziheng Zhang <zyhengzhang@tencent.com>

Commit 397f6d14f9c3 ("mm/memory_hotplug: fix hwpoisoned large folio
handling in do_migrate_range()") avoided passing large non-hugetlb
folios to unmap_poisoned_folio() by skipping them. When memory_failure()
cannot split a large folio to order-0, it exits at MF_MSG_UNSPLIT_THP
with PG_has_hwpoisoned and PG_lru still set. A later offline_pages()
then loops forever on the same PFN because scan_movable_pages() keeps
picking it up via PageLRU() and do_migrate_range() skips it. This is
easy to hit with a THP that was transiently pinned (e.g., via vmsplice)
during memory_failure(), or with a large block size filesystem like XFS
where mapping_min_folio_order() > 0 prevents splitting to order-0 even
without pins.

For pure anonymous large folios, try-lock and split to order-0 with
split_folio() as suggested in [1]. On the next pass, healthy subpages
migrate and the poisoned subpage goes through the existing order-0
hwpoison path, leaving no page-table mappings or cache references. Check
folio_expected_ref_count() + 1 first so a transient pin retries without
repeatedly unmapping and remapping the folio in
__folio_freeze_split_anon().

For file-backed or swapcache large folios, log the folio and return
-EBUSY instead of spinning. Folios with min_order_for_split() > 0 cannot
be split to order-0, and even when min_order_for_split() == 0,
memory_failure() returned before removing the folio from the page or
swap cache (shmem and dirty swapcache keep poisoned folios cached via
MF_DELAYED anyway). Splitting them here would leave a poisoned order-0
folio in the cache while offline skips it, allowing
remove_pfn_range_from_zone() or memory removal to poison or free a live
struct page. Pre-existing order-0 MF_DELAYED folios (such as order-0
shmem) have the same cache-lifetime issue, which is out of scope here.

That earlier commit avoided aborting offlining so a concurrent
memory_failure() would not fail an offline. Because memory_failure()
sets PG_has_hwpoisoned before taking folio_lock(), do_migrate_range()
can still win folio_trylock() on a file-backed or swapcache folio in
that window and return -EBUSY once; retrying the offline succeeds. Once
a folio has actually exited at MF_MSG_UNSPLIT_THP, failing with -EBUSY
avoids hanging sysfs offline, ACPI hot-remove, or virtio-mem unplug, and
offlining works again after the file is truncated or unlinked.

Fixes: 397f6d14f9c3 ("mm/memory_hotplug: fix hwpoisoned large folio handling in do_migrate_range()")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/linux-mm/8c9719f0-c072-40bb-b7f6-6f2cc41a31dc@redhat.com/ [1]
Signed-off-by: Ziheng Zhang <zyhengzhang@tencent.com>
---
Tested on next-20261221 (LOCKDEP + DEBUG_VM) in QEMU: unpinned anon THP
splits and offlines; transiently pinned anon THP retries without split
churn and offlines once unpinned; XFS 16K LBS and tmpfs huge=always both
return -EBUSY while cached (tmpfs pread returns -EIO) and tmpfs offlines
after unlink.

Disclosure: An LLM coding assistant helped analyze the code paths and
draft the patch/changelog. All code changes and patch details were
reviewed and verified by the author.

 mm/memory_hotplug.c | 69 ++++++++++++++++++++++++++++++++++++---------
 1 file changed, 55 insertions(+), 14 deletions(-)

diff --git a/mm/memory_hotplug.c b/mm/memory_hotplug.c
index eee55e6ef52e..a670275d8a7d 100644
--- a/mm/memory_hotplug.c
+++ b/mm/memory_hotplug.c
@@ -1861,13 +1861,14 @@ static int scan_movable_pages(unsigned long start, unsigned long end,
 	return 0;
 }
 
-static void do_migrate_range(unsigned long start_pfn, unsigned long end_pfn)
+static int do_migrate_range(unsigned long start_pfn, unsigned long end_pfn)
 {
 	struct folio *folio;
 	unsigned long pfn;
 	LIST_HEAD(source);
 	static DEFINE_RATELIMIT_STATE(migrate_rs, DEFAULT_RATELIMIT_INTERVAL,
 				      DEFAULT_RATELIMIT_BURST);
+	int ret = 0;
 
 	for (pfn = start_pfn; pfn < end_pfn; pfn++) {
 		struct page *page;
@@ -1885,12 +1886,46 @@ static void do_migrate_range(unsigned long start_pfn, unsigned long end_pfn)
 			pfn = folio_pfn(folio) + folio_nr_pages(folio) - 1;
 
 		if (folio_contain_hwpoisoned_page(folio)) {
-			/*
-			 * unmap_poisoned_folio() cannot handle large folios
-			 * in all cases yet.
-			 */
-			if (folio_test_large(folio) && !folio_test_hugetlb(folio))
+			if (folio_test_large(folio) && !folio_test_hugetlb(folio)) {
+				int split_ret = 0;
+
+				/*
+				 * unmap_poisoned_folio() cannot handle large
+				 * non-hugetlb folios. Split pure anonymous LRU
+				 * folios to order-0 so the next pass can
+				 * migrate healthy subpages and unmap the
+				 * poisoned one; abort with -EBUSY for
+				 * file-backed or swapcache folios to avoid
+				 * leaving poisoned pages cached across offline.
+				 */
+				if (!folio_test_lru(folio) ||
+				    !folio_trylock(folio))
+					goto put_folio;
+
+				if (folio_test_large(folio) &&
+				    folio_test_lru(folio)) {
+					if (!folio_test_anon(folio) ||
+					    folio_test_swapcache(folio))
+						ret = -EBUSY;
+					else if (folio_ref_count(folio) ==
+						 folio_expected_ref_count(folio) + 1)
+						split_ret = split_folio(folio);
+				}
+				folio_unlock(folio);
+
+				if (ret && __ratelimit(&migrate_rs)) {
+					pr_warn("cannot offline hwpoisoned large folio pfn %lx\n",
+						folio_pfn(folio));
+					dump_page(&folio->page,
+						  "hwpoison large folio");
+				} else if (split_ret && __ratelimit(&migrate_rs)) {
+					pr_warn("failed to split hwpoisoned pfn %lx ret:%d\n",
+						folio_pfn(folio), split_ret);
+					dump_page(&folio->page,
+						  "hwpoison split failed");
+				}
 				goto put_folio;
+			}
 			if (folio_test_lru(folio) && !folio_isolate_lru(folio))
 				goto put_folio;
 			if (folio_mapped(folio)) {
@@ -1911,6 +1946,10 @@ static void do_migrate_range(unsigned long start_pfn, unsigned long end_pfn)
 		}
 put_folio:
 		folio_put(folio);
+		if (unlikely(ret)) {
+			putback_movable_pages(&source);
+			return ret;
+		}
 	}
 	if (!list_empty(&source)) {
 		nodemask_t nmask = node_states[N_MEMORY];
@@ -1919,7 +1958,7 @@ static void do_migrate_range(unsigned long start_pfn, unsigned long end_pfn)
 			.gfp_mask = GFP_KERNEL | __GFP_MOVABLE | __GFP_RETRY_MAYFAIL,
 			.reason = MR_MEMORY_HOTPLUG,
 		};
-		int ret;
+		int mig_ret;
 
 		/*
 		 * We have checked that migration range is on a single zone so
@@ -1935,13 +1974,14 @@ static void do_migrate_range(unsigned long start_pfn, unsigned long end_pfn)
 		node_clear(mtc.nid, nmask);
 		if (nodes_empty(nmask))
 			node_set(mtc.nid, nmask);
-		ret = migrate_pages(&source, alloc_migration_target, NULL,
-			(unsigned long)&mtc, MIGRATE_SYNC, MR_MEMORY_HOTPLUG, NULL);
-		if (ret) {
+		mig_ret = migrate_pages(&source, alloc_migration_target, NULL,
+					(unsigned long)&mtc, MIGRATE_SYNC,
+					MR_MEMORY_HOTPLUG, NULL);
+		if (mig_ret) {
 			list_for_each_entry(folio, &source, lru) {
 				if (__ratelimit(&migrate_rs)) {
 					pr_warn("migrating pfn %lx failed ret:%d\n",
-						folio_pfn(folio), ret);
+						folio_pfn(folio), mig_ret);
 					dump_page(&folio->page,
 						  "migration failure");
 				}
@@ -1949,6 +1989,7 @@ static void do_migrate_range(unsigned long start_pfn, unsigned long end_pfn)
 			putback_movable_pages(&source);
 		}
 	}
+	return 0;
 }
 
 static int __init cmdline_parse_movable_node(char *p)
@@ -2085,10 +2126,10 @@ int offline_pages(unsigned long start_pfn, unsigned long nr_pages,
 			ret = scan_movable_pages(pfn, end_pfn, &pfn);
 			if (!ret) {
 				/*
-				 * TODO: fatal migration failures should bail
-				 * out
+				 * TODO: other fatal migration failures should
+				 * bail out as well
 				 */
-				do_migrate_range(pfn, end_pfn);
+				ret = do_migrate_range(pfn, end_pfn);
 			}
 		} while (!ret);
 
-- 
2.43.7


