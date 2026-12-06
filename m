Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 78E25606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 14:04:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=FRcuSRoE
Received: by kanga.kvack.org (Postfix)
	id 313BA6B05B4; Sun,  6 Dec 2026 09:03:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 29BE16B05B5; Sun,  6 Dec 2026 09:03:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1D9346B05B6; Sun,  6 Dec 2026 09:03:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 9F5306B05B4
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 09:03:52 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 69737C079E
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 14:03:50 +0000 (UTC)
X-FDA: 85513726620.07.9C89361
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	by imf03.hostedemail.com (Postfix) with ESMTP id 811062001A
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 14:03:48 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=lists.scylladb.com header.s=google header.b=FRcuSRoE;
	dmarc=pass (policy=none) header.from=lists.scylladb.com;
	spf=pass (imf03.hostedemail.com: domain of avi@scylladb.com designates 209.85.128.54 as permitted sender) smtp.mailfrom=avi@scylladb.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796565828;
	b=tkztBBhgDTCFXadpyF/NM1J9tKth3yNq7M7ig1jP8xRxb+FxHRQUEBsXM2ARLy6MMT8D/i
	1F7Cflk/BhnVlRBjkqBy3om2RRKaXaTxqjEVFYlQXPI96DMJDxwZuHIQU9pmDnXYHwOT4R
	uyZMnDYWXPxV3rp9/RrbS86wlEh6wfs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796565828;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TtCJesDPqmyRev+EL7xIpeO1sm4DiBouuO55d840VKc=;
	b=cntW/vpNMnkg2TOV54a6gIa+ISCIdUFKpzmFeslL8UeKviM9ZBk3MgcGUYV5QgJRfliHtj
	CAEqRyUU/Ttr4hEAEQ1OXfFJQyAeeRtfIGhjnwKil55m1aMdT5bF486T1kR+HFqiaGEPMe
	R2YUI61OUVb9XAUU81hm2WLNOe3k9e8=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=lists.scylladb.com header.s=google header.b=FRcuSRoE;
	dmarc=pass (policy=none) header.from=lists.scylladb.com;
	spf=pass (imf03.hostedemail.com: domain of avi@scylladb.com designates 209.85.128.54 as permitted sender) smtp.mailfrom=avi@scylladb.com
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so11655995e9.3
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 06:03:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lists.scylladb.com; s=google; t=1796565827; x=1797170627; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TtCJesDPqmyRev+EL7xIpeO1sm4DiBouuO55d840VKc=;
        b=FRcuSRoE6HOAebgz+OKTT1SXSxaAas43gHv7KTQkt/As1DVgnXcmgSTNvZNVhxziKo
         hnf6ZXmcLZzSrt4rz72QoGD1/kZy/2FOdIMuoYIJmtaeQrK5t0DZ4LLNtMnY6bfpFeie
         Bt8lF5Vu1Iri2sAJvZ1IBpS5smsD23Rnxqv5Tk7X3XID6dSb6CNS6rKJ2u6b80ik2Pq2
         L/Xy7Fd4fBpGc6FssVIU4ZwZI0zNh/TQmm/ape05pV98UFWZBTe/b+yyyzAQLXqItOPN
         Fxv8vAidcT6PybELRTpC7Wz7u9RLW3OCGBV+4zBn4CSRdagVQuW/FK3VWUDAF9ikVbbi
         258Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796565827; x=1797170627;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TtCJesDPqmyRev+EL7xIpeO1sm4DiBouuO55d840VKc=;
        b=yOibacKgdIznwZLCm/hOJ4vORo+jo/Y1dL+4qv/uvMYipN/oCICwylkivbwr8zI6MJ
         hMwMGsS7Vx5w1OE17j0XUx/B0N7dzPS0PX8gMnClbW3B0RMv1c8Hw0q/B2AAQsstxk2k
         DAepFLZH1XUl/fNcYesqVMmQ0nthjFKuHzOlr4CWH6bvrZN7VFYFZXxu44IQNh0fQOTk
         nOuRSKkWX36l84DCI+ewRZcN1crm1rotVUSPulqRGjnB21tlQdm/5t0xT6OoSNZTELEs
         rjjt29Br+TcLwlBnPgHAKCje3CP67qGPX+8ZzKtM29jY6oXDsiOpJg6/3QApgV7cPDPY
         /9KQ==
X-Gm-Message-State: APuU4Z+VcS8hBrN3dRcq9GB+yFKC8b3qNseEDCwmTpFs3gReWIc5HK7K
	7z+alYJs3Q8qBDLkTz7WXFVziY3bZUce2dpLRxyVmqTdMYSTs3VehubnhbsRUfiIYDIv6eddnlL
	y9lzJ
X-Gm-Gg: AZFdTZeVRViP3bvpg5+kejZ8r0lKJa6kRtkKqLoSUAF3hLM6v9X8NgZv/Amxrsi+3dM
	uknBjIg/i/w4YodTMt/7XZ4U8e0r1QxmPTSa+t6o75DQeNq9IC7Rb/eMZTysBrMaIoacnr7bbYA
	vXqZUDavSHUyUOuhqivOedDgPgz6k5YeZWn4F00brXadUhAL2X9MrFXSt+7oFbB6rCrCkvs4uTk
	4B1FcxQKTH4BY2XhFpWPR5rw0ehe8owg6HiHJTbwDYTRuKwzDtRCsE+3w1bJx9GDWPBcbQJUQ2Y
	anyO9iWjW4InTlUtueWFzceNn96WpGWwUtcG97YnXB2nylpjCTL4Ojz4nr32xp07ugThgKYBcf5
	pRwWOVXH+bXDmdhKAiuachcHEbq99xGox3t1fo/BQ7oJQ4s4CxXAVQ8d5GUHwLOW7jeCpwocTjt
	wXumGucnpo/bLjZw5Or3IY1a9uDHAs72n1pOllgUR63MbQZowTXNu+eOsu/SJJvaD3gfI9Tb5uA
	V0Kt2uRbXHt8QLPQ54AYVRp3slFGQ4Fcbzbt7ZBbbzJD5tWEDmh2sdNeW+Ul0pCBkkuat9ZLBsZ
	4eXdVtWcrlsiXCwTn8D9AcREV90Ao0iO6CDgc9HkD6hMMe1Ftb2jjaQu
X-Received: by 2002:a05:600d:82e5:b0:4bb:5c92:ce12 with SMTP id 5b1f17b1804b1-4bbeb8afe06mr154017245e9.17.1796565826997;
        Sun, 06 Dec 2026 06:03:46 -0800 (PST)
Received: from avi.scylladb.com ([2a09:bac6:3a92:194b::285:a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792dasm319992815e9.5.2026.12.06.06.03.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 06:03:46 -0800 (PST)
From: Avi Kivity <avi@lists.scylladb.com>
To: linux-mm@kvack.org,
	kexec@lists.infradead.org,
	Alexander Graf <graf@amazon.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Mike Rapoport <rppt@kernel.org>
Cc: Avi Kivity <avi@scylladb.com>
Subject: [PATCH v1 1/2] mm/page_alloc: add release_cma_pageblocks()
Date: Sun,  6 Dec 2026 16:00:40 +0200
Message-ID: <20261206140340.169986-2-avi@lists.scylladb.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206140340.169986-1-avi@lists.scylladb.com>
References: <20261206140340.169986-1-avi@lists.scylladb.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 58usexqm858tzsx6xdor6ngtyx9j76ms
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 811062001A
X-HE-Tag: 1796565828-91140
X-HE-Meta: U2FsdGVkX18bMalBC2kYTxzUWcpb+D5sqmBfnb2gz5hNpcN6P8cmPGiVk/rfgQvmoa81+cS0dvXthQYvVCFp6/hwBUEucSE7tG6tdZLJ2sJpIpnHaEHHi8mfx4hL80PcOt3OOiL0NZNMBNMA7Bvdu/f2YxbR2l+FWe3V6rr6YOpleEhPuTnS5riWrGZczbQKY2YpZ+/94tBGcFHI9QsDapCv9Flxyvq1q3EG7z/N6IY/8n5NjSlpL23xLOb/Hd2VDckE8CWCynW+63uIq/otGqjQ9V94tZTGn2IM19zQCRC5k9Jgf7hmdlDZhuvtzS1B+KEi47Oejjjf5NwjX/pZXJPP3jdmwkucLNDSoS9b1j4y3OXkSF/BjPuj8FrIBwev1exAOoedqFjxa4KA5Iv/FLRuBngYRk61dgfvpoB95vTuwRSWZeSOqH5+mnSv4r1gA2ttofxjML3UisswrO8K5HXZou67PRieSBPQkpHSLZYVTuUHJfVGQki/Zxt58bGfixVHGNUMketc0op04PeNlHOJsBS6aXVdwhjb93Ds8ZdVXtePVb3ZmO9/J7S2Bt7vSMKsnH+POlKqL8T1Z82iE7AAdjFcqjYg4XvexFrrCSeKicOTTCD+jFgdHX6PY4XT8KGowq/k2poKb/Zm1C3MWUK1XdJ2yVdnYwj/52juDhSX8ndx62DWG5r07T99irlSjjyhgR2wAnBx5cijhC+KMdjXdrtOiTyMgKVzKmpXHX0VAP+zdX5+5bEPjkAL54csffAnUDeYdgNZ6mDasaSfUnDXac1Jw6JF7z8i/zZDxNAZA3yYC1FgOcFUmtiWpp1m+CnjEhIXlxs+HOd/6MuExwlBbGChxB2GFfC0R5I4makw2na+WvsrijhSqWItiMqx4s8HcI6TFa9YZ6BQ4hiB/qXLVz0gw23qHYw6lp4PzyjFKdhGz1RVnisf/C2TnXSDbpYHqr8ddmHttFfe+nV
 YowV9cJg
 sNWguNtVncxTK6CAhvMFkDye6fYGnDSR7z1ldudDLJdPOcStaH0uF1T1iK2oCNABYqbwZf4JBn3VPFBRa6XwcJi2b+m6DQ2Ff+89SsmfwfZxFkNFv0qgEUQU5yJKxKyDFNAumb2TY6RQyPNdCXo/Wf/zRlMlt9ZozRCipZqeJjjoc3CMqPl2TmcpckIC84alroWB6Sc9B3sUeTMjEI93Fbvd71/GoS2myZgGhD6a/eVkqavrUoKvH+N3hNlGqI2I9AVBB4XRoXdiwwUjXFDzWc4EM1Aplh/uUMwAwmdADPOHEtg0apoL5x2RGTToAN6p73D4LATKNpZS7Hg0dXLrIgX9SwuW/FSiTrLte5glLfUKNqCb73mUvkVRIy0imUg7ON03ZIXTuvCmpeZTtPfUV/Tq+OZX8f14fcgQsOo8MtZIImnahrokXEBdDoYWCyPByqoC4wNTTA+NcaudmaK5qBo3GT//g3gliIn3O7r1I6j+zIqjQsM22zDz13AC3jCkW716Dfrv0XVjnCHSPTj20jc/OUT7WR6vqLmMzjFvJH6eH7clXiiye1CXSLefe31NLofs3rdSijhLXmQp+CY0FqXs17SRtuTQ1jCZowvNz6ZKRpiQhXU+wbTYdrjkYsNhTw7w+nXlfvNkw600VrrXtioHVoVD7mNVf5x+cGkGRsyOZa8kfHG8KIJY+2t14uzKYESUCBjvncGN9Q0QTCo2lxp179vw3wrdDUOtHixyjM2hY5TTEmA4P9ftmrulaY5UJZDEDGf/BC1O/HiQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Avi Kivity <avi@scylladb.com>

Pageblocks handed to the page allocator with init_cma_reserved_pageblock()
stay MIGRATE_CMA forever. KHO uses this for its bootmem areas, so that they
only ever hold movable allocations, but it has no way to give that memory
back for general use when kexec handover is not needed.

Add release_cma_pageblocks() to convert a MAX_ORDER_NR_PAGES aligned range
of MIGRATE_CMA pageblocks back to MIGRATE_MOVABLE. Free pages are moved to
the movable free lists and zone->cma_pages is adjusted; allocated pages
stay in place and are freed as movable later.

Since free buddies can span several pageblocks, each MAX_PAGE_ORDER chunk
is converted under a single zone->lock hold. Isolated pageblocks only get
their migratetype updated: their free pages sit on the isolate free list
and are moved to the new migratetype on unisolation. Offline memory is
skipped, and memory hotplug is held off while converting.

The range must not belong to a CMA area managed by mm/cma.c.

Assisted-by: Claude:claude-opus-5-5
---
 mm/mm_init.h    |  1 +
 mm/page_alloc.c | 69 +++++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 70 insertions(+)

diff --git a/mm/mm_init.h b/mm/mm_init.h
index 0034e37dbabd6..685b9a271a5be 100644
--- a/mm/mm_init.h
+++ b/mm/mm_init.h
@@ -40,10 +40,11 @@ struct zone *pfn_to_zone(unsigned long pfn, int nid);
 void init_cma_reserved_pageblock(struct page *page);
 #endif
 
 #ifdef CONFIG_CMA
 void init_cma_pageblock(struct page *page);
+void release_cma_pageblocks(unsigned long start_pfn, unsigned long end_pfn);
 #else
 static inline void init_cma_pageblock(struct page *page)
 {
 }
 #endif
diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 2fef4092c913c..b3180af51d66f 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -2050,10 +2050,79 @@ static int move_freepages_block(struct zone *zone, struct page *page,
 
 	return res;
 
 }
 
+#ifdef CONFIG_CMA
+/**
+ * release_cma_pageblocks - convert MIGRATE_CMA pageblocks to MIGRATE_MOVABLE
+ * @start_pfn: first pfn of the range, aligned to MAX_ORDER_NR_PAGES
+ * @end_pfn: end of the range (exclusive), aligned to MAX_ORDER_NR_PAGES
+ *
+ * Hand pageblocks set up with init_cma_reserved_pageblock() back to the
+ * page allocator for general use. Free pages are moved to the movable free
+ * lists; allocated pages stay where they are and will be freed as movable.
+ * Pageblocks that are not MIGRATE_CMA or not online are skipped.
+ *
+ * The range must not belong to a CMA area managed by mm/cma.c.
+ */
+void release_cma_pageblocks(unsigned long start_pfn, unsigned long end_pfn)
+{
+	int new_mt = page_group_by_mobility_disabled ? MIGRATE_UNMOVABLE :
+						       MIGRATE_MOVABLE;
+	unsigned long chunk, pfn;
+
+	if (WARN_ON_ONCE(!IS_ALIGNED(start_pfn | end_pfn, MAX_ORDER_NR_PAGES)))
+		return;
+
+	get_online_mems();
+	/*
+	 * Free buddies can span several pageblocks up to MAX_PAGE_ORDER, so
+	 * convert a whole MAX_PAGE_ORDER chunk under a single zone->lock
+	 * hold to never expose a buddy that straddles pageblocks of different
+	 * migratetypes.
+	 */
+	for (chunk = start_pfn; chunk < end_pfn; chunk += MAX_ORDER_NR_PAGES) {
+		struct page *page = pfn_to_online_page(chunk);
+		struct zone *zone;
+		unsigned long flags;
+
+		if (!page)
+			continue;
+
+		zone = page_zone(page);
+		spin_lock_irqsave(&zone->lock, flags);
+		for (pfn = chunk; pfn < chunk + MAX_ORDER_NR_PAGES;
+		     pfn += pageblock_nr_pages) {
+			page = pfn_to_page(pfn);
+
+			if (!zone_spans_pfn(zone, pfn) || page_zone(page) != zone)
+				continue;
+			if (__get_pfnblock_flags_mask(page, pfn,
+					PAGEBLOCK_MIGRATETYPE_MASK) != MIGRATE_CMA)
+				continue;
+
+			if (get_pageblock_isolate(page)) {
+				/*
+				 * Free pages sit on the isolate free list and
+				 * will be moved to the pageblock's (new)
+				 * migratetype on unisolation.
+				 */
+				__set_pfnblock_flags_mask(page, pfn, new_mt,
+						PAGEBLOCK_MIGRATETYPE_MASK);
+			} else {
+				move_freepages_block(zone, page, MIGRATE_CMA,
+						     new_mt);
+			}
+			zone->cma_pages -= pageblock_nr_pages;
+		}
+		spin_unlock_irqrestore(&zone->lock, flags);
+	}
+	put_online_mems();
+}
+#endif /* CONFIG_CMA */
+
 #ifdef CONFIG_MEMORY_ISOLATION
 /* Look for a buddy that straddles start_pfn */
 static unsigned long find_large_buddy(unsigned long start_pfn)
 {
 	/*
-- 
2.56.1


