Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E8EE2606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 16:59:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MyICKC4W
Received: by kanga.kvack.org (Postfix)
	id 7ED906B05B0; Wed, 30 Dec 2026 11:59:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 79C9E6B05B1; Wed, 30 Dec 2026 11:59:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 68A5B6B05B2; Wed, 30 Dec 2026 11:59:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 48B4D6B05B0
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 11:59:38 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id A87A9120171
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 16:59:37 +0000 (UTC)
X-FDA: 85601260794.30.21DA3BA
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id 29FB820010
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 16:59:36 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MyICKC4W;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798649976;
	b=kaW25DGzjCH8TrM9q5Nl3Y9sJ9EDypAYexrs1ErBm4RzjNuQ4WZhC+yhTbcfbYNMu0nxKp
	sgj60nl+VPiRWQHDRSSTFLHOU4BSIeIbCsuoTgJDgIeFdBm3drGdvNnRl1vspqgC4yW1P+
	jLEirUrklwTHdMlYkgQLF3JNBevMlBY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798649976;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=x4G9rWCCMy8buFxcOT/zRpm9PNn5NeYrjwScNQTq5ew=;
	b=LyVYDvYBgtrjYfdsD4fTe4KnryIlYV9NmecElXwwkVoNkGz1d9AYyoJgAohIaYrMP/S6WS
	JojFGuKY/2cAyaVRouXlLct7/NvUM9AlgR5VcxVe6209tCN2MD1wuwSLiJaYDDOqDV6cDN
	DP4qWwI2TUIae4URrqkYdxisO43DEI4=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MyICKC4W;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 63DE460C9F;
	Wed, 30 Dec 2026 16:59:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91D2B1F000CE;
	Wed, 30 Dec 2026 16:59:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798649975;
	bh=x4G9rWCCMy8buFxcOT/zRpm9PNn5NeYrjwScNQTq5ew=;
	h=From:To:Cc:Subject:Date;
	b=MyICKC4WANzjGimhTh1L5NxUG5/BqOVsTPTmxDpWW581gNykUYwnTUp6FTCDK9/Ed
	 Casi0c352tnTLKm46a9MitcIF++CCcsMz6ni4XkvKlasKcga/Rkc8RaBWQgOnFpXy7
	 Mc7ZSM6TMuwlTgJ4Sn779n4GBhpi/lf253BBoBPUyPSM+vhcb5wmNjR5OCU/g3qvbl
	 i50m0fcrr7eMDmVkgZgQ6FlhZh3ueMZ9ake9B45mfe3QrtU+xkUlAfr82K1tZ5IUl4
	 9/wxhJzWpX/wpQJG3uwP+7igGHShaBYVwIarLF8LazEwBgxMrp2QoesXMKVOb5a9yP
	 GZoQYteo+PvFQ==
From: Pasha Tatashin <tatashin@kernel.org>
To: akpm@linux-foundation.org,
	david@kernel.org
Cc: liam@infradead.org,
	linux-mm@kvack.org,
	mhocko@suse.com,
	rppt@kernel.org,
	vbabka@kernel.org
Subject: [PATCH v2] mm/early_ioremap: check the mapping size before counting pages
Date: Wed, 30 Dec 2026 11:59:32 -0500
Message-ID: <20261230165932.3067508-1-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: us875xakbwsseuqc1yxtjfm7o7tonndf
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 29FB820010
X-HE-Tag: 1798649976-686813
X-HE-Meta: U2FsdGVkX1/K2N733a+vA3CjFuBpWlFGX3z3oIdqSmBeuY5VhyJAr+v576QOPcewvTGD0lW+juk7beNySo5DMfRT1c9Vn+Xcvv6JHuBNL6W/zViqUWpEPdXZAh+6sHZOeelHkZKQYlas06xutAahJgJ2XXznOPJxUOzuT4GBRhBusF/3UGldbdEUHX2djMsgPaCd9RISvqKo0FUNh3odTYVL1Tk4Cy1gufQlVc//gg6QOR6WEfubr6gXs3MGFn/AazLse7uxoMxws0IeAwrgud3WB4csb2sXQxLU0mST7UwHAl9XNH7qbDDVtodtfNu+g2Kk8RRWL4LIxO52Z7G3fA7w9JGpq0ZqFe83bwKqBT2XSQoVXzU8KLWmLSZvuGhSLNbmqz3JmhYEgMPI4N3YIW8HGVR/aoMgObbJzf9+OdXWPXppQF52iieTYb4hXulUl+7qCmk1h68YIDndnt01c2NJSkEq31MK7LM4hmHXzMEag39sjzBugV+pzbsNe6gNSVbgAqo40E06wVdnp+okdBB0NeXLZk2lBuk/TTLPa8VbwCA3WNUI2sWSvqKgEXcVv/TQ4f8vBYy6dMQfqmt/MqMiN4+CUW8JG/TVm6qWIIzGdQDYIrym15vJpHrlQnhtUwK6Oi1JKfNtiW4IBciOfGROJxMtshP0+FrfC45oHtJUL6DnP9fyju0Fu7v2Azl3yQbvSgTiEDtlln89K5r0WCWvRWxSdHNUBy5nHMMjFhHb1k7ZyOJe59w0TFbQSzZU0k7qhxaTH8gDRpOHQipiTuchU1USJXkObLUQaUHXUtktLpZdVzLC5Jj0NRwzN6a+qxKDB7yPoE9IozlMxbjbcmQX6oE86eRMIBWZw0SAcwsSqXUFbgl4ExVfEn5nQqQzSvc3lvTt2gcJjV07Gl6GFAatfjrNvBqCavjAHJlX9SPaEAi4vietDRatLnLz0dJG1XCHtkikRRc22q8o2Dz
 b2DUoKSb
 1ftQba7ZQYY30+xht07mIC041M7JqL6Yy3LU6zqjp1XoCr0Qm4tRB5ahsUV/Txyt0D5PC9OXRn1Oc0y5Y3ONVK3ThtxoYfZkJYzhlFEQLhF79q4gjcj0uG1GdV2qc8USehYUqZ+Ht1a66C3YcXGPgqFXn9sW6Vjy+3kelSf44lrQ2Y7mhRRyh226NJmqzcNClBXAAYsU2eQIcgpXR1BokzIFFyNkDRmKvaXN768aMpJKJ4/C02sCzZFX9wENYHqGk3u2n9p2tTqr/OvJ4IXiG5UZ4d4nmq6h01Mp0zZAk/H3vhoKItfwmj6AClJnldFACdCbgIzZ9ddmuzzu22FFCGGwVoS6X4bCGQH/Iej6HYU065zUF2m++hFTMO4QL1Ee7TJ0A7q0FykaOTgj//w90k6xxscGOnR1XUMwghPIdjPgm/3cnYjZVU5eDYwtFJcvjAy6wQtgQGSvVt8FJvZHh3J4LYmuQ1eMTD0wGwSNPw1+KsF63cpVNlb9XpirOEpxbxi0K
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

__early_ioremap() converts the rounded mapping size to an unsigned int
page count before checking whether it fits in a fixmap slot. On a
64-bit kernel with 4 KiB pages, a page-aligned request for 16 TiB plus
one page truncates to one page, and an exact 16 TiB request truncates
to zero. The caller receives a non-NULL pointer with only the first
page, or none at all, mapped.

This is a defensive fix and cannot occur with valid inputs; it only
guards against a buggy caller or corrupted early-boot metadata, such as
a malformed 64-bit length passed from setup_data or the device tree
into kho_populate(). Because __early_ioremap() already checks for
wraparound and oversized mappings, checking the slot limit before
narrowing closes the gap while making the function slightly shorter.

Check the original byte count against the space left in the slot after
accounting for the offset into the first page, reusing MAX_MAP_CHUNK
from copy_from_early_mem(). This bounds both the rounding addition and
the resulting page count.

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
---

Notes:
    Changes in v2:
    - Split out as a standalone patch for the mm tree.
    - Drop the Fixes: tag and clarify that this is a defensive fix (Mike Rapoport).
    - Note that an exact 16 TiB request truncates to zero.
    - Collect Reviewed-by and Tested-by from Chris Down (code unchanged).
    
    v1: https://lore.kernel.org/all/20261224202839.438231-1-tatashin@kernel.org

 mm/early_ioremap.c | 21 ++++++++-------------
 1 file changed, 8 insertions(+), 13 deletions(-)

diff --git a/mm/early_ioremap.c b/mm/early_ioremap.c
index 70d63b7a0c18..1388f051b7b2 100644
--- a/mm/early_ioremap.c
+++ b/mm/early_ioremap.c
@@ -76,6 +76,8 @@ static inline void __init __late_clear_fixmap(enum fixed_addresses idx)
 }
 #endif
 
+#define MAX_MAP_CHUNK	(NR_FIX_BTMAPS << PAGE_SHIFT)
+
 static void __iomem *prev_map[FIX_BTMAPS_SLOTS] __initdata;
 static unsigned long prev_size[FIX_BTMAPS_SLOTS] __initdata;
 static unsigned long slot_virt[FIX_BTMAPS_SLOTS] __initdata;
@@ -136,20 +138,15 @@ __early_ioremap(resource_size_t phys_addr, unsigned long size, pgprot_t prot)
 	if (WARN_ON(!size || last_addr < phys_addr))
 		return NULL;
 
-	prev_size[slot] = size;
-	/*
-	 * Mappings have to be page-aligned
-	 */
+	/* Check the slot limit before rounding up or narrowing the page count. */
 	offset = offset_in_page(phys_addr);
-	phys_addr &= PAGE_MASK;
-	size = PAGE_ALIGN(last_addr + 1) - phys_addr;
+	if (WARN_ON(size > MAX_MAP_CHUNK - offset))
+		return NULL;
 
-	/*
-	 * Mappings have to fit in the FIX_BTMAP area.
-	 */
+	prev_size[slot] = size;
+	phys_addr &= PAGE_MASK;
+	size = PAGE_ALIGN(offset + size);
 	nrpages = size >> PAGE_SHIFT;
-	if (WARN_ON(nrpages > NR_FIX_BTMAPS))
-		return NULL;
 
 	early_ioremap_dbg("%s(%pa, %08lx) [%d] => %08lx + %08lx\n",
 			  __func__, &phys_addr, size, slot, slot_virt[slot], offset);
@@ -255,8 +252,6 @@ early_memremap_prot(resource_size_t phys_addr, unsigned long size,
 }
 #endif
 
-#define MAX_MAP_CHUNK	(NR_FIX_BTMAPS << PAGE_SHIFT)
-
 /*
  * If no empty slot, handle that and return -ENOMEM.
  */

base-commit: 1d13ac1521613f14596217d28de93389b3cd2924

