Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E67EC606A32D
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 18:14:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aS7SgzJ0
Received: by kanga.kvack.org (Postfix)
	id 151EF6B05C1; Thu,  3 Dec 2026 13:14:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0B3F86B05C2; Thu,  3 Dec 2026 13:14:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EBD8C6B05C3; Thu,  3 Dec 2026 13:14:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C704A6B05C1
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:14:14 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 4F0CA807D0
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 18:14:14 +0000 (UTC)
X-FDA: 85503471228.25.18ED5BA
Received: from mta1.migadu.com (out-74.mta1.migadu.com [95.215.58.74])
	by imf05.hostedemail.com (Postfix) with ESMTP id 59FE9100004
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 18:14:12 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=aS7SgzJ0;
	spf=pass (imf05.hostedemail.com: domain of baoquan.he@linux.dev designates 95.215.58.74 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796321652;
	b=NtWxeTIytOpJV8QBGtFG9jMFj3/TnPv9jFbKfS1PM5pZrkJvSRGqOriRp3PZilLY1DBUtb
	GmC8k05vnsXbnxejsYTnhM/zF3X/xpYe9UYvVnWHUCyot9rJnQkgddaI2SHeK2tguNmyat
	bdF//rLO6Eqj3KYK0f0fyQsiPY25GK4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796321652;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eLufglTI96b9U21ND4HEL3Td+M7AqI0wuaRq4DQDySQ=;
	b=4R5RI7IIYl+8z0UHBTK+owN1R/3Ota2G6H+chAISGSy5RHdV860QaLFce3QTvRHIhIrFWR
	sL2CXrghTnyHdaq7VceEFffGbjdSjEnh/oKLf4RMZ22rZDKJ2SX27TFWugGD+C4VCcO5XF
	HFudYF1HLVNi9RvKZwCHwpMEguTorF8=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=aS7SgzJ0;
	spf=pass (imf05.hostedemail.com: domain of baoquan.he@linux.dev designates 95.215.58.74 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=MfNayDlzXcJ6KO/SUNrTG3sImrYx0lrFkZZX19HdLd0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796321651; v=1; x=1796926451;
 b=aS7SgzJ0BIwFkrymKGo+z0qXI+VHtnh18NlyA4XwUudbczUqMCK5E0BW63M63jwsQqwDerbf
 4m3gTq8P45pTgGwEsMUxDUFzYJY9UchAy42jAz1Td6LMHIwtvGB3vrV8SXk7wTvRd0EdD2TMLPr
 4t9s4SPMqQsXST0oXUmetLbw=
X-Envelope-To: linux-mm@kvack.org
Received: by mta10.migadu.com with ESMTPS id 60bbc5c15f240694;
	Thu, 03 Dec 2026 18:14:10 +0000
X-Mizu-Trace-ID: 60bbc5c15f240694
X-Migadu-Flow: FLOW_OUT
From: Baoquan He <baoquan.he@linux.dev>
To: linux-mm@kvack.org
Cc: akpm@linux-foundation.org,
	david@kernel.org,
	chrisl@kernel.org,
	kasong@tencent.com,
	hannes@cmpxchg.org,
	corbet@lwn.net,
	yosry@kernel.org,
	nphamcs@gmail.com,
	muchun.song@linux.dev,
	baohua@kernel.org,
	youngjun.park@lge.com,
	hughd@google.com,
	baolin.wang@linux.alibaba.com,
	baoquan.he@linux.dev,
	Baoquan He <hebaoquan@kylinos.cn>
Subject: [PATCH v2 07/32] mm, swap: fall back to disk when zswap refuses an xswap page
Date: Fri,  4 Dec 2026 02:12:54 +0800
Message-ID: <20261203181319.901844-8-baoquan.he@linux.dev>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261203181319.901844-1-baoquan.he@linux.dev>
References: <20261203181319.901844-1-baoquan.he@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-type: text/plain
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: x4spia9zeqwg49yiwqx567sez7osge39
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 59FE9100004
X-Rspam-User:
X-HE-Tag: 1796321652-669746
X-HE-Meta: U2FsdGVkX18cdLwMiUSAqYOn8vU3TI3QMizafI8wzy+aQp656Dx4YlJqoLYYuoSau2aScLtuuOiMf0JzBLuYdKEo3SlSJGKAMxuzK2yehvNaZYqdIkifn4PaHAeY6XQeTae0vhi0z4AachAlKY1VTYZX8V7ddGQNkuwrICj3bWKlf9DDIGT+hZjW7o0XlLtI9NiR14F4FxrGEffGQcZz53+1OSIZMeADMWxh5WbUjdTXMSbrZ26YKjYKq2aDDb4g+lBZd/dtF+XlP1o826QJjYk0soTxDxtDAjc4oDO4vPkZqtdtTf8k41tUOH1wYfhswUhv6tRvqTlyQGpR5iCIPbsuXD6svW76WuO5mt1QLGXh7+HMcbDCChLQ6YGya4hHvvRsVphfMmhn26EJS3XqevlSeGrqqQHKcUL1UWg7+E2L4D8x7W1uqX8e1TlZxxn2t/Y//BrbQJiiEvdSw5o3PfyxCylmto9+XZQaewiIskAws0v2EktwQzH2Y0p8/dN23VslxbkRsBTxRUkXL0T1RKZ4PsOmGRR7gVe7vDfgWmJqBlTYdlLFITgPaFpzmhcpH2ir/B1qPiS+dQmxVb9/TeAiDKJq8DiLmoMhVht0fvPiU61ocj2kSb8WSWUqyxMCovurTcyRWieOlnSb9ZW/2etczq0sdQTsa+3HtcGpZ8WJ/hFhUZy1f9VClzMkbBRZPRz1mYMDPHNxB+1/mUpNmk8++dYW14MihARfORZ1Ap88UPww2F0/Phr2qK0oSP3y81oYt+hPmbiOHtS9+zcKFiYj3mZjbS7nAHIf6dDa74rDzRJEfdccnb8/rO5/FzvWhOviGkJSCJsmXf0TESGd0DMB8hrt5xZtsep+/7BVF8/sipX58EUSU30c7xHhxp3pH0FQbJdUY7fCWhnjR4oJGB3OIv2aiCOIZGgEDUnW3iI9ppieHDcOZNo14qALLUEArnLYSZw8h8HoY13HWOM
 eVcZWvEz
 ioaMaU9/J1Sza1ElT0qK2uOnnZN1D1CJtvOHDO/oHOXOcmcwVe4mjKg6yw5VTEwcYsRW9A+5pQqk36G/mDGUDl9dwlhFabuJT+WHIPhMhW6z0PUji5hWVnpIUNA/Cu9Ps6GxWI14JuMPwrYjsv0JdezUqGFZPAEnKJlBzIE95dr40OUFldy5KXnm9AUts8X/fmbi68AQKctV5E28oKh38xusE5rGjbMm7edCDP4ADvpF5XQqwXsfzxw0VtkzskD2Oa+zZI5yVkKAhfC2Pwi0Zeb4CkQryKorIbfyymc1mnxskL/crRMJ/HK1SJkYCVfXYfulKDJheM5bdfOK2ot3XSKEhZZ1NaAG6FsWjJx15MDSIwUaGD5GMp9SMeAgNuZEXZ5AKd364G6CFJRTnKcncMV3yk3gibCYwSZAM0CFeaKpnPwkHSZoafsvqRWjisHu0tSoT
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Baoquan He <hebaoquan@kylinos.cn>

zswap_store() can refuse a page if the pool may be at its limit, or
the page may not compress well enough. For an xswap device there was
no way to store it, so swap_writeout() put the page back on the LRU.
Under memory pressure that turns into a livelock: reclaim keeps picking
the same page and the pool keeps refusing it.

Now that xswap slots have a physical backend, write the page out
instead. If no backend can be reserved, keep the old behaviour.

Signed-off-by: Baoquan He <hebaoquan@kylinos.cn>
---
 Documentation/admin-guide/mm/zswap.rst | 12 ++++++++++++
 mm/page_io.c                           | 16 +++++++++++++---
 2 files changed, 25 insertions(+), 3 deletions(-)

diff --git a/Documentation/admin-guide/mm/zswap.rst b/Documentation/admin-guide/mm/zswap.rst
index 2464425c783d..3c0b8c59599d 100644
--- a/Documentation/admin-guide/mm/zswap.rst
+++ b/Documentation/admin-guide/mm/zswap.rst
@@ -136,3 +136,15 @@ selected.
 A debugfs interface is provided for various statistic about pool size, number
 of pages stored, same-value filled pages and various counters for the reasons
 pages are rejected.
+
+xswap devices
+-------------
+
+An xswap device is a file-less swap device backed by zswap.  While such a
+device exists, do not disable zswap at runtime (``enabled=0``) or set
+``max_pool_percent`` to 0.  The device would have no backing: pages already
+in zswap can still be read, but new pages cannot be stored.  Destroy the
+xswap devices first.
+
+Writeback needs a real swap device.  Without one, a page that zswap refuses
+stays in memory.
diff --git a/mm/page_io.c b/mm/page_io.c
index 76e8d08961bb..30d46218122b 100644
--- a/mm/page_io.c
+++ b/mm/page_io.c
@@ -259,10 +259,20 @@ int swap_writeout(struct swap_io_ctx *ctx, struct folio *folio)
 	}
 	rcu_read_unlock();
 
-	/* No backing store: keep the folio; ctx->sis is not set yet. */
+	/* An xswap entry has no store of its own: use a physical slot. */
 	if (unlikely(__swap_entry_to_info(folio->swap)->flags & SWP_XSWAP)) {
-		folio_mark_dirty(folio);
-		return AOP_WRITEPAGE_ACTIVATE;
+		swp_entry_t entry = folio->swap;
+		swp_entry_t phys;
+
+		/* The pool refused it: fall back to a real swap device. */
+		phys = xswap_backend_alloc(entry);
+		if (!phys.val) {
+			folio_mark_dirty(folio);
+			return AOP_WRITEPAGE_ACTIVATE;
+		}
+
+		__swap_writeout(ctx, folio, phys);
+		return 0;
 	}
 
 	__swap_writeout(ctx, folio, folio->swap);
-- 
2.54.0


