Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B49AA606A329
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 15:08:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YRrDXrRV
Received: by kanga.kvack.org (Postfix)
	id C35CF6B05E8; Tue,  1 Dec 2026 10:08:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BE5916B05E9; Tue,  1 Dec 2026 10:08:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AD4BA6B05EA; Tue,  1 Dec 2026 10:08:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 708FA6B05E8
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:08:14 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 0002440EE9
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:08:13 +0000 (UTC)
X-FDA: 85495744866.10.0B70604
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by imf28.hostedemail.com (Postfix) with ESMTP id 30A8DC0017
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:08:12 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=YRrDXrRV;
	spf=pass (imf28.hostedemail.com: domain of 32uIOawoKCDsgqelrdeqlkdlldib.Zljifkru-jjhsXZh.lod@flex--jthoughton.bounces.google.com designates 209.85.215.200 as permitted sender) smtp.mailfrom=32uIOawoKCDsgqelrdeqlkdlldib.Zljifkru-jjhsXZh.lod@flex--jthoughton.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796137692;
	b=1Pl41HQac1bBzXSpf7i7uIoMRjwc57X1EU2i/NCA31jkCp2Q7ujB0KSGvB+mDMVgGGqvbV
	w0XHyqo/sg+JLbkt3YSmTq+0xcLw8NPKcEBit4VrWijGyARXXgEKgY+wwsetFzKDW3Msv/
	/dYbsMM0gV4a4Iz+hKUdOZVxvWlWq8I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796137692;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gj+jozYrTzzF5qs/vUxwXgYeGkeqmEb0VemseM0j9zA=;
	b=mpNnvnCFRtkxKcsOiKJR/Tsqs70mzmG0CwK16/G6xy5bbG30y+ld0pwrNsjqq0fcSqGKIU
	k2D/GQsQQYAHLTLL3vHVEXxh4dedSCnQCA3daufIkLzRWNU+XORv2R5S1tJEEe/PxT0Hc8
	P94XVAxKOiDfDPXCiW8T+XXEQhlkvJ4=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=YRrDXrRV;
	spf=pass (imf28.hostedemail.com: domain of 32uIOawoKCDsgqelrdeqlkdlldib.Zljifkru-jjhsXZh.lod@flex--jthoughton.bounces.google.com designates 209.85.215.200 as permitted sender) smtp.mailfrom=32uIOawoKCDsgqelrdeqlkdlldib.Zljifkru-jjhsXZh.lod@flex--jthoughton.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdb91e288d7so9338437a12.3
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 07:08:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796137691; x=1796742491; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gj+jozYrTzzF5qs/vUxwXgYeGkeqmEb0VemseM0j9zA=;
        b=YRrDXrRVtvR3gHpXoP9XKx5dYD6hpgaK3HHKwaJDJDAlDDtIsPdxqyXHLRfAqQoxY+
         kgRv292yeleo1n6DzmsP4W1UaHduA1z7bPACQFvfxUo82sYIUwNoJe0KFmgC7APKhHGB
         PyF0DTDPW/Su3tjUjKsDm+ez2jn0YaHKZwuBEScYbfBWgm+9rIPCuDRMDEp0z+hcl7uC
         m7iGOHZHRKe3oyTpx0W9dl8rfiFp4OV4y2kUVCB833umdb0TLsFrMTiUsveD0EQTz5Lj
         s6I727Ki4/tzhiUcS75wQkqBoj2Q115LjDKf2vazLDD1GzeRhqtVV2nSADS2qRyMq60e
         MEEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137691; x=1796742491;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gj+jozYrTzzF5qs/vUxwXgYeGkeqmEb0VemseM0j9zA=;
        b=EQv/7baBfANaTLyDpJ8Luo/Kh0/QnR7zYHFyGTFqocRo/QjyOzUjkjUWEP2yPxsk8v
         jR/F6MNEI5QQSsMelSvWDkBxypUYHQtMPqLqc3GDTR5bTWcbJHoDHq0ZXHDSdEHM+fnM
         bIGaF0q0OG9cHSR71ZFd3QVYP9KKtIJuKISQk0S1rGm+6Iu0c2J18M9Wc82Y52pok2PR
         1fYDfhMOv8zBO5gTdVwLZLDc5sMQ0yzYSfQjc6wJxOa+E1RH7u0+loBqhyLXUVOIhZKu
         /RX1gNITkQxG+jqzdXP+i8k88YXugsJ9EIGTa110MVAgmqZEruO38IWXt9z7vGUvj+O+
         d9HA==
X-Forwarded-Encrypted: i=1; AL+hErEh8jHC3JFKtgc1l8Gtp2yLtvjc3FpzwrBB2nWS0UM1TBe2y69SelJFribJTcWiXNpRp99QN4oUmQ==@kvack.org
X-Gm-Message-State: APuU4Z/OvhhA6SdRYmCA0u1KRIiar0P8vFIvkm/laFjoKsR1RCdT0dGb
	hoJXTvkEj45SLbN5Hl6ilIDaRDNoggEjEffRRi/dJULdMR9udH6/xrHJCfn9D7Px0U5uqSIvJeE
	6VfUUENmzGZuIROjkFZg4UQ==
X-Received: from pgak15.prod.google.com ([2002:a05:6a02:674f:b0:cc7:9d5b:c2ac])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:8210:b0:3e2:6b5a:fea3 with SMTP id adf61e73a8af0-4014d456becmr42486957637.71.1796137690665;
 Tue, 01 Dec 2026 07:08:10 -0800 (PST)
Date: Tue,  1 Dec 2026 15:07:45 +0000
In-Reply-To: <20261201150801.2239894-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261201150801.2239894-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201150801.2239894-4-jthoughton@google.com>
Subject: [PATCH v4 03/18] hugetlb_vmemmap: Leave pages partially HVOed upon
 restore failure
From: James Houghton <jthoughton@google.com>
To: Will Deacon <will@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Andrew Morton <akpm@linux-foundation.org>
Cc: Kefeng Wang <wangkefeng.wang@huawei.com>, Nikos Nikoleris <nikos.nikoleris@arm.com>, 
	Linu Cherian <linu.cherian@arm.com>, Mark Rutland <mark.rutland@arm.com>, 
	David Hildenbrand <david@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, 
	Nanyong Sun <sunnanyong@huawei.com>, Yu Zhao <yuzhao@google.com>, 
	Frank van der Linden <fvdl@google.com>, David Rientjes <rientjes@google.com>, 
	James Houghton <jthoughton@google.com>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 30A8DC0017
X-Rspam-User:
X-Stat-Signature: y351wn1j64jb9ukpekozz8hxthqogbi7
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796137692-416205
X-HE-Meta: U2FsdGVkX1+OFhhyF3vu9IJ+6rQ8yT3dIy0m8gRLskriVsfJphvAnTNw/3t78APT4t7v+B9HSkDVHymH44iW1y/iJ4yjH2S18ioulnpYwCxuUMUkb6+Y8okcPdCGycjjZmO0kPzdvARHMP7ygKmlFxteqGT4y2ImIgwqY3ERChzkQIdgldQISV4p8/mcT3OZmqPVsk+3x5/O2aoiwmEPbFS7QO7veB2zRsdn6dc3QTYW+a4kIRjHMdq3vOo8ZHNUO63bm00ZOKrJINgZxBpcovhJ6sdHyMV/yA6QxyI5dG/GY67zm+xh01f8F9FE3RRrtT2SLtbjDp+Ai43uzvVNQbQe38xn5enY/eGNvqyRHYSZE+2x2l3MUwoVe3R++w1xpGgUVoMipkwWJQQAaHGXU6zy80K9R1i56rONaeINGpt9eouVlT7iguXLLSF3g/LrsyKI0DcXDQGpy++MttgMxWno1t13cETD/cU1aAw7JBUW6zPqvFr1F0xU5uKWtyEk3LYM5NoT92BLqDJItlnBEgOKqHT9N4tLKQgaPa/3o8c/46wpNtXfHhXORt1RIV5V9aaJBELMY+dzBgdo1D3Cr2ZJFd4MO8L0/bbTnIJRXuZpNn3l1GtbjmvtsmvHh4yJbr5NwPuk6rpfkUwXm3Mv9LIt7r575dcCwve8gJdBqWF7WAR6f8CauxZyaHfLS3Lj8UuXrP7ub5EqbqeWhWqzeUEJDpKBxmArE0UT9lvPmdHXB+NImasFWWKwbejG8pXbjfQ5G9H4thmRsvhIbKgExMx6+MuqucyUQnIDvemsi4ihetQQLIKCOX+SxNGL566jL00PJoWVtRlCYr2J+92jigOqMRX0ocOADGuO++ZIIudy0QctpLwQ6hkqoCXrtRivw6ouAkL3HMHKxH/f61FCEGZ1bwITDyumh+s90pF/VWAv8i6GC9hu0pm1vxrGPRUyc2h96FXmVF4rDsSxFle
 K1hgqlAq
 5YlaPOdKqCSGNpg0DHH+Xb9cwA2ShIXY00ozNLVdDbBa1oLF0BAFuZI+KYuXBiwL5wCLKst2l9jU5ChJqV4zNJSaf3w1Wtoj1GlXB5S9Vhq7xfVPZZAs6x73S4cY6HZCh0QLP46ePRG8JpkQevrJqc7ChT+oOrXATykW1+XRS0bb5lttzQFrJDoAvgmhWVvyIf6fQBxSFVTYTXT0hYrdeb7xACsl6OCh0Qd5V54NuJTiN4HfXqMIYeTtX910hIZPByGQHKsmnXP8cZ1xfC+tGnu4qG9Ug2ohW8dKtmzRxn8yQa8URi+sbPy0ioa3etCJ8vKifkbfv8aRvQEbzdVPvtf1NWq7WUgVkEXWMbpZNhLJwf/eWGBA8llAg0yVzAgYWRpwePBA26avB2S2AlA7neU41YKyBV+E8IR2YHNyeYUVnFpZUdnI7LVl4vsGK0CdY044AuBJjF+VMuvgFlSnS6yTUa8Gyl5F1Acu36gZZoFtskARFYMWyDQcU0ZMafhJc1Q+lCxTe7rK6YIgYhiuUpBk4qufjGU/r0Pss1pC1L8vHPoAoaYSTENf2dAPM0BUoGsWLGqNQyMEEC8uyFBn8v5SFBYjJtBWf8dJFx6WPWnxTY2bksjD4hUfbhPCtdcGytHeRrdRXwkdM8SZm6X7RymqNHiPWb2hdl8ohci6dQCzFr+tQ83WVMEKcn2MdgvC22Je1EvTLrP9XvOspTW5R0YzsksPJK9lDpRlaifuHPViWW8xLxvZbLpnRlIg7bjL5XCW2Mar42YIntwdst8xw6bxRcuig+LB8AMrEcCsX89yunQ6xytbpIef0jwb4Uv0Aicy0DiVkj+k+FKkhj+e77RjeYZeVEaOS3AhF
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When vmemmap_optimize_folio() fails partway through, it rolls back the
PTEs it has already remapped with vmemmap_restore_range(). Right now it
is assumed that this rollback will not fail; that is, if we fail to fully
optimize a folio, it is assumed that restoring the folio's vmemmap is
guaranteed to succeed.

Although vmemmap restoration may never fail in practice, properly handle
such failure cases now. This will leave folios in a partially HVOed
state. In a follow-up patch, failure certainly becomes possible.

In the event we end up with partially-HVOed folios, make sure to:
  1. Leave the HVO page flag in place. vmemmap_optimize_folio() now
     returns VMEMMAP_REMAP_INCOMPLETE in this case.
  2. Free any replacement vmemmap pages that vmemmap_restore_folio()
     did not consume.

Because a folio may now be only partially optimized, vmemmap_restore_pte()
only restores PTEs that still map the shared tail page (as returned by
folio_vmemmap_shared_tail_page()), instead of warning about PTEs that
map anything else.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 mm/hugetlb_vmemmap.c | 34 ++++++++++++++++++++++++++++------
 1 file changed, 28 insertions(+), 6 deletions(-)

diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index a4727558cc57..deafbe9b8141 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -276,12 +276,22 @@ static int vmemmap_restore_pte(pte_t *pte, unsigned long addr,
 {
 	const struct page *page = (const struct page *)addr;
 	const struct folio *folio = page_folio(page);
-	struct page *src = pte_page(ptep_get(pte)), *dst;
+	struct page *src = pte_page(ptep_get(pte)), *dst, *tail;
 
 	if (unlikely(!vmemmap_optimizable_pfn(page_to_pfn(page), folio_order(folio))))
 		return 0;
 
-	VM_WARN_ON_ONCE(folio_vmemmap_shared_tail_page(folio) != src);
+	tail = folio_vmemmap_shared_tail_page(folio);
+	if (WARN_ON_ONCE(!tail))
+		return -EINVAL;
+
+	/*
+	 * The folio may be only partially optimized, so restore only PTEs
+	 * currently pointing at the shared tail page.
+	 */
+	if (src != tail)
+		return 0;
+
 	dst = vmemmap_dup_page_from_list(src, walk->vmemmap_pages);
 	set_pte_at(&init_mm, addr, pte, mk_pte(dst, PAGE_KERNEL));
 
@@ -327,6 +337,7 @@ static int vmemmap_pteify_folio(const struct folio *folio, unsigned long flags)
 	return vmemmap_remap_range(start, end, &walk);
 }
 
+#define VMEMMAP_REMAP_INCOMPLETE 1
 /**
  * vmemmap_optimize_folio - optimize the vmemmap backing of a folio
  * @folio:	folio whose vmemmap pages should be optimized.
@@ -342,7 +353,8 @@ static int vmemmap_pteify_folio(const struct folio *folio, unsigned long flags)
  * Note: The caller must hold vmemmap_remap_rwsem. If TLB flushing is deferred,
  * the lock must remain held until the final TLB flush.
  *
- * Return: %0 on success, negative error code otherwise.
+ * Return: %0 on success, VMEMMAP_REMAP_INCOMPLETE if the folio is incompletely
+ *         optimized, negative error code otherwise.
  */
 static int vmemmap_optimize_folio(const struct folio *folio,
 		struct list_head *vmemmap_pages, unsigned long flags)
@@ -374,7 +386,8 @@ static int vmemmap_optimize_folio(const struct folio *folio,
 		return ret;
 
 	end = start + walk.nr_walked * PAGE_SIZE;
-	vmemmap_restore_range(start, end, vmemmap_pages, 0);
+	if (vmemmap_restore_range(start, end, vmemmap_pages, 0))
+		return VMEMMAP_REMAP_INCOMPLETE;
 
 	return ret;
 }
@@ -404,7 +417,12 @@ static int vmemmap_restore_folio(const struct folio *folio, unsigned long flags)
 		return ret;
 
 	guard(rwsem_read)(&vmemmap_remap_rwsem);
-	return vmemmap_restore_range(start, end, &vmemmap_pages, flags);
+	ret = vmemmap_restore_range(start, end, &vmemmap_pages, flags);
+
+	/* Not all pages may have been consumed */
+	free_vmemmap_page_list(&vmemmap_pages);
+
+	return ret;
 }
 
 static bool vmemmap_optimize_enabled = IS_ENABLED(CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP_DEFAULT_ON);
@@ -528,7 +546,11 @@ static int __hugetlb_vmemmap_optimize_folio(const struct hstate *h,
 	 */
 	folio_set_hugetlb_vmemmap_optimized(folio);
 	ret = vmemmap_optimize_folio(folio, vmemmap_pages, flags);
-	if (ret)
+	/*
+	 * If ret == VMEMMAP_REMAP_INCOMPLETE, the folio might be partially
+	 * HVOed. Leave the HVO page folio flag in place.
+	 */
+	if (ret < 0)
 		folio_clear_hugetlb_vmemmap_optimized(folio);
 
 	return ret;
-- 
2.56.1.839.g22a8290db9-goog


