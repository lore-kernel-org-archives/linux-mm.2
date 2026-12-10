Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3B6C8606A327
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 10:34:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=pVYQDP74
Received: by kanga.kvack.org (Postfix)
	id 4140E6B0783; Thu, 10 Dec 2026 05:34:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3C4BD6B0784; Thu, 10 Dec 2026 05:34:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2B28F6B0785; Thu, 10 Dec 2026 05:34:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E36336B0783
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 05:34:11 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 88102A827E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 10:34:11 +0000 (UTC)
X-FDA: 85527713502.21.38ED85C
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	by imf26.hostedemail.com (Postfix) with ESMTP id 7D4A1140003
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 10:34:09 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=lists.scylladb.com header.s=google header.b=pVYQDP74;
	dmarc=pass (policy=none) header.from=lists.scylladb.com;
	spf=pass (imf26.hostedemail.com: domain of avi@scylladb.com designates 209.85.221.44 as permitted sender) smtp.mailfrom=avi@scylladb.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796898849;
	b=o80h3FVxwJCzVNw2rw07+By5IISuu0xOGcmojzqGmNODeRkwztTmcB67eRNVqiLRZ9aFIh
	VXpPRXx9yi7aD1l8BSjSFwsJNBRSQK8ao6dTSVs0JuRFCu/BEhg/u6XVAGQSbKDwp2xnlu
	ulHeRdHITuVtVqGJ0cToZ4wiyL1TzrI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796898849;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+8+0fso1oIG2XiHmPdTXTVwyhqpe8AcsUcad2z5QSrY=;
	b=ZdH+nueluib9tM1XwIARa8tj3avcDtQcyUkTy4yMQN7DeFwpV5+8g/yzXS8ejDK/H8YTtw
	42zgUUors41k95CYa+Lp4zbG2GlwWLKppmNm1gJkocd8f2jhPVSTYr0924nMcilKcEnGvb
	wEYRH4gX01yuNeXfmzg//kQ0Id2aHe8=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=lists.scylladb.com header.s=google header.b=pVYQDP74;
	dmarc=pass (policy=none) header.from=lists.scylladb.com;
	spf=pass (imf26.hostedemail.com: domain of avi@scylladb.com designates 209.85.221.44 as permitted sender) smtp.mailfrom=avi@scylladb.com
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so1354325f8f.3
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:34:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lists.scylladb.com; s=google; t=1796898848; x=1797503648; darn=kvack.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+8+0fso1oIG2XiHmPdTXTVwyhqpe8AcsUcad2z5QSrY=;
        b=pVYQDP74yGXS0uNZkeTsTkej/YDYBv8cxQRdHPokMpM5TNeT9twkLLLiFvBrm/3T42
         ijct3wA7T1tjzRphY4h7rDQHbTdeNAuAWcIjKeKkhwMZ3XIRzyDJR+eSeLeVQ6LWthP6
         u0ZpQkimwbX9o3zRCs3ewJH1i27dZTX+xQWKi6XPOy27tEYWsXl+xb2FWZY7RUNsHRyp
         uKGJQpbT1DDjwMyUVdBz/3E+gqANj/E3svI+00s5y7Bsy5qafsYSFVNxoOJc/ecU9mYX
         p8+bdlKa5Ewwc86tl78P3s8J94Bj9wG7MrW03Muw8vDnt0c2L91OzS/PjTza4dIBvtTL
         YCkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898848; x=1797503648;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+8+0fso1oIG2XiHmPdTXTVwyhqpe8AcsUcad2z5QSrY=;
        b=l30983KucdYhpwHzc9g3DsXvdM/uKPoHYhunYfZqUSOM2Tza/C7kJAXf153vIgoMoS
         sZxgyz6GdLTYBbn8ZO27aijmuph8LYgYfn59N31O8F0qkbhqHsqsi0PgxLbN0bNzVzHQ
         ZeV/46rSkkyxkFBgnqqe5SDG5lgBwFZBrW32To6v66+CyVj0OZUOCTPU6pRfMMSwpfxj
         P1Z/6t7s+JE4syviPMZf7fnvwpk3Veod/JhxrWcdyL5nrtPNRejFQ6Hf1DIwjtN+KErd
         mBD5ea2JxOe9VhW2LfjeWrnSoGbE9F08BV5mDPjq3S7UVLkMBxid29PCrj5zRt4omd/Z
         qUGA==
X-Gm-Message-State: AB4q+uGo5JbLDgmWBNWmQ6yQdfsx6ZbL59em2QfRles88Sx9ZCZ0M18e
	Q8NqkpnBjaaiW5T+uOYhzmQGv1hL7qAQvuH7uNWPxoflDqlVxX/tAVuJVHxrRjt8Ka8=
X-Gm-Gg: AZFdTZcDzNR+GOXQA4Gcf5M69PyQHeb/YK705FBT2xtVFt7dkcuzdmCezjpkp4IhAsZ
	aDE2LfR7Gof3YBv3EORyLJBCCQU/EslVSfh65JxypKDz8cCMh5HegTNSOpm2VRGEjDRCgoUreLz
	KwVOrZk4IDKKtwpCEjG/q38+EZq2bmCW5Ly3w1xE+zCiJ/nAeISzyOo3yF9j6P0z6CfKRyUK1Pz
	i18EmkUFnqHN0d0o+ej7fkrPONclqE5RvhOxP7G+9Fe5rRMEtvUDd51WwoTd0iYxp/DQW1MsMAB
	7sEZV/eaK3remQvW9el+YnzRf2g1JpyCye33lab3UezJuy+bgndxojPaiRiPsHoMC3ATJgr3P+S
	QWqlRikcRENWLofybKJ5pY55vU4wwqT0UYQI5+Jkfi7rqz3TeFH1epLcny/8S2lPy/77WpVmWgb
	QtFa9XzjSoNQ9u1Y8gY20BcOQUp3Dq++MUjBW3dUz8DBP/PPeK6z/drsXJecfMg4Dotho6Rsgkw
	y5GgeQE/QP8SLXn2URIWDiN3cDDeQGO7zD3JPA2oCGQfY+J4WKxBfCnbnHtnBHB3R7vR7+Qdljn
	rATgoAVKKqol8HDAso7K9ezODTPF2A42oofFuEFGPbd/0FTKZQfpKsa+Be97PPQ=
X-Received: by 2002:a05:6000:4310:b0:4a6:bc53:2466 with SMTP id ffacd0b85a97d-4e0487985demr9167340f8f.16.1796898848085;
        Thu, 10 Dec 2026 02:34:08 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac6:3a92:194b::285:9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298aa4cfsm12300281f8f.44.2026.12.10.02.34.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:34:07 -0800 (PST)
From: Avi Kivity <avi@lists.scylladb.com>
Date: Thu, 10 Dec 2026 12:33:57 +0200
Subject: [PATCH v3 1/2] mm/page_alloc: add release_cma_pageblocks()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-kho-runtime-disable-v3-1-8ea70b1b94a6@scylladb.com>
References: <20261210-kho-runtime-disable-v3-0-8ea70b1b94a6@scylladb.com>
In-Reply-To: <20261210-kho-runtime-disable-v3-0-8ea70b1b94a6@scylladb.com>
To: linux-mm@kvack.org, kexec@lists.infradead.org, 
 Alexander Graf <graf@amazon.com>, Pratyush Yadav <pratyush@kernel.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Pasha Tatashin <tatashin@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, 
 Oscar Salvador <osalvador@suse.de>, linux-cxl@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Avi Kivity <avi@scylladb.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796898843; l=6730;
 i=avi@scylladb.com; s=20261207; h=from:subject:message-id;
 bh=XdweJgXpBJBd+i/cZ6oQOx3L1Wvm+ekJ5sYXFhjTBiw=;
 b=UyqHp9oX7m5tpCtcOCTAclIyJ4h3prA8Hxne9dyycPfmF2Joun2UwW+0pptsicUQwttK7/VVE
 SkDsBSqh8a5DOVNPo2gQ7VmL0sZMkTa0DrGCcWxy3AVpfrIh9WpwPqz
X-Developer-Key: i=avi@scylladb.com; a=ed25519;
 pk=2K+yhJKeAwIimoqtYsyAFF0oL6AXRvX+aWeqM6IjA8g=
X-Stat-Signature: kcqf7suwiwuyo88ticzd5jted56wiu61
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 7D4A1140003
X-HE-Tag: 1796898849-879765
X-HE-Meta: U2FsdGVkX1/63KzB5xs5Qyt8xl6Tso+y+zt/h70mQL+Kj1e5+uxxCUPQTDwba7ZCvmbE3DX8MQDOZsBMOREQXRBcrC4EwEmy01LSG7VvG0hbrYQe1/EY1+tcAmW7LxwqzVNGCVZ2/ep0Sern5+0WvzjPJCoeekAFXwd4jSZypnDsPaR9lRLlDip82UAiMRzH5+we830OKBoZr2TLSYiZ+CnHLM7X3VIYGMAMDqT5nverZbmsFIunfsBw6zN4/MUEk6t5L06ypX32VF0Y6wsWegpJyZwSp4O6OI434ah3qREr+73N7R47ugnUqls5IsFsVkQ4T+/Ti1h7Jiaoj5WIvEVvtv18S/x31pT40QO5YpdYzY11B41e39nFdQUxjoKKbmMnDMREap74b8VOzLy0nJ667A9O7zu4qUZQa5WWkKcZ9Vu7O+YIU7IWdWvJTOayC+b3A7pgRGWV14GwRdeO69ANPCt6OxstpQHy1lt76MKanmGK9U0+Wam7kjWdbyGhjpg07asexmDnxZB84QbXEihBPfrLPtQ614NyRH3gvlDdoI/fxbBomcbCJvrtsVFYpfVi6qe3O3wZG/EFTSrajpLkrInOz7XtiuXxJr18LslybsTHG/gb4rPsKXg/NvL3HbUaQ8SvYwD9EbexWqmFhNSo8ww245ULVdUJCZWPRN0uGOcHSVQMMMUZQj3iESywlJbQ9/VrCdOAqasbTHTUo3h3r02sBoWLW5hz3DGCfLalx2jAsdoNcjtl6ea6vSlfqPK8ufr1tGHdEq2yhVcfWR0cbLkqNMjljuPaifZdbvnQ5D1C1jTw91zaxXxCjiRfkMrF5K/ImOg7HcUNx4Pm7/jV10n3CHjDMYMNbRyAjzTbkw2Te1asWoGS4cpLFJ5qzs/yvRJrfqAqGhVTMrb5508UJtXwj4v0Ktsyi5D7DkXSo84ugvpTQKqfhyTliWkGnhAo0HB8bY+RwOT9Wmm
 cFcyR3B4
 HBleETgwun9bv6rzvnEdggpD5mKyZfM2C2lM9jt9JdZfsWD9z6MR1w39NtRxhFTuOccjblNUHjxnf63MLFrhuFaCNSKDzTm7LgaUH2+ki7rsav3nf7frbMC/FSalXa/WQEs4c558L/JVXGto0mTTbOSe6Y8A6LOUTI0DDBnYxDEda65W/SwLyQl6cbX1T48Hqf8Isu+QmlAI2+VmTFVEpjpCHPTw5IhbfGtb+U5TX3L6wl7H3dbGaFA+40dFjTAdA6BDWU3itfrMg/aLgQoUBYVbxAvNYTEclKVsU4G7V38Czv0pOQV6+EltsPohW+Tt8hziyVuJRFfflhXPSdr4Jxr0ZM9AVrenvEFsxTxKe4huaUYBsHBMdgD8FiFR9zpvnx4GVzpq1evn8vyLD3phyh90AFobzdTsI8gGY5RFVJdUD8otOsq/Ks357eDwsbHvvKPjE7rKbcj52LLIZ48ACElfSslo837djrltkCYpqw7+dBDEnIwRtvWpCEM6Zo5UYXRJFT57C7QoT4Y6D6YX0RLWdBYguQsq24XwozRXxterwSu/zWjxSy9K1TIMPxCY7/DxsTpE9AasjYjUQyWj7my/xQLxHF2WvJRGkhh1QKvjJcTDlj2rUwn0kMM1S5NGcXA44H9v1kR0fKF196W4Tv5qS+NZxD8Mi/1K4zBNXuRPXErqB9RsWaMY+meuRESAtOS3GadHGwTCTe6J9Pw3colKje/RVyJydnxa+hm2vgcpcipUSzC+CAdTTkO7bic3b4KWLcOuXiKN7I4fDulUWSGNMtHFfHkvgkgTU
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

Since free buddies can span several pageblocks, all pageblocks of a
MAX_PAGE_ORDER chunk that belong to a zone are converted under a single
hold of its zone->lock; buddies never straddle zones, so the lock is
switched when the zone changes. Isolated pageblocks only get their
migratetype updated: their free pages sit on the isolate free list and are
moved to the new migratetype on unisolation. Offline pageblocks and
pageblocks that straddle a zone boundary are skipped, and memory hotplug
is held off while converting.

zone->cma_pages could only change during boot so far. Update it with
WRITE_ONCE() and have auto_movable_stats_account_zone() read it once.

The range must not belong to a CMA area managed by mm/cma.c. The number
of pages converted is returned, so that the caller can adjust
totalcma_pages, which it accounted the range in.

Signed-off-by: Avi Kivity <avi@scylladb.com>
---
 mm/memory_hotplug.c |  9 ++++--
 mm/mm_init.h        |  2 ++
 mm/page_alloc.c     | 92 +++++++++++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 100 insertions(+), 3 deletions(-)

diff --git a/mm/memory_hotplug.c b/mm/memory_hotplug.c
index b9f02bc6ed0d2..83266da20bd77 100644
--- a/mm/memory_hotplug.c
+++ b/mm/memory_hotplug.c
@@ -788,14 +788,17 @@ static void auto_movable_stats_account_zone(struct auto_movable_stats *stats,
 	} else {
 		stats->kernel_early_pages += zone->present_early_pages;
 #ifdef CONFIG_CMA
 		/*
 		 * CMA pages (never on hotplugged memory) behave like
-		 * ZONE_MOVABLE.
+		 * ZONE_MOVABLE. They can be released concurrently by
+		 * release_cma_pageblocks(), so read them only once.
 		 */
-		stats->movable_pages += zone->cma_pages;
-		stats->kernel_early_pages -= zone->cma_pages;
+		unsigned long cma_pages = READ_ONCE(zone->cma_pages);
+
+		stats->movable_pages += cma_pages;
+		stats->kernel_early_pages -= cma_pages;
 #endif /* CONFIG_CMA */
 	}
 }
 struct auto_movable_group_stats {
 	unsigned long movable_pages;
diff --git a/mm/mm_init.h b/mm/mm_init.h
index 0034e37dbabd6..0be00150d261b 100644
--- a/mm/mm_init.h
+++ b/mm/mm_init.h
@@ -40,10 +40,12 @@ struct zone *pfn_to_zone(unsigned long pfn, int nid);
 void init_cma_reserved_pageblock(struct page *page);
 #endif
 
 #ifdef CONFIG_CMA
 void init_cma_pageblock(struct page *page);
+unsigned long release_cma_pageblocks(unsigned long start_pfn,
+				     unsigned long end_pfn);
 #else
 static inline void init_cma_pageblock(struct page *page)
 {
 }
 #endif
diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 2fef4092c913c..c6a500a2dc198 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -2050,10 +2050,102 @@ static int move_freepages_block(struct zone *zone, struct page *page,
 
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
+ * Pageblocks that are not MIGRATE_CMA, not online, or that straddle a zone
+ * boundary are skipped.
+ *
+ * The range must not belong to a CMA area managed by mm/cma.c. Adjusting
+ * totalcma_pages is left to the caller.
+ *
+ * Return: the number of pages whose pageblocks were converted.
+ */
+unsigned long release_cma_pageblocks(unsigned long start_pfn,
+				     unsigned long end_pfn)
+{
+	unsigned long chunk, pfn, flags, released = 0;
+	struct zone *zone = NULL;
+	int new_mt;
+
+	if (WARN_ON_ONCE(!IS_ALIGNED(start_pfn | end_pfn, MAX_ORDER_NR_PAGES)))
+		return 0;
+
+	get_online_mems();
+	/* Read under mem_hotplug_lock, which build_all_zonelists() runs under. */
+	new_mt = page_group_by_mobility_disabled ? MIGRATE_UNMOVABLE :
+						   MIGRATE_MOVABLE;
+	/*
+	 * Free buddies can span several pageblocks up to MAX_PAGE_ORDER, so
+	 * convert all pageblocks of a MAX_PAGE_ORDER chunk that belong to a
+	 * zone under a single hold of its zone->lock, to never expose a buddy
+	 * that straddles pageblocks of different migratetypes. Buddies never
+	 * straddle zones, so the lock can be switched when the zone changes.
+	 */
+	for (chunk = start_pfn; chunk < end_pfn; chunk += MAX_ORDER_NR_PAGES) {
+		for (pfn = chunk; pfn < chunk + MAX_ORDER_NR_PAGES;
+		     pfn += pageblock_nr_pages) {
+			struct page *page = pfn_to_online_page(pfn);
+
+			if (!page)
+				continue;
+
+			if (page_zone(page) != zone) {
+				if (zone)
+					spin_unlock_irqrestore(&zone->lock, flags);
+				zone = page_zone(page);
+				spin_lock_irqsave(&zone->lock, flags);
+			}
+
+			if (__get_pfnblock_flags_mask(page, pfn,
+					PAGEBLOCK_MIGRATETYPE_MASK) != MIGRATE_CMA)
+				continue;
+			/*
+			 * Only zone->lock of the pageblock's first page is held;
+			 * leave a pageblock that straddles into another zone as
+			 * it is, like move_freepages_block() would.
+			 */
+			if (!zone_spans_pfn(zone, pageblock_end_pfn(pfn) - 1))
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
+			} else if (WARN_ON_ONCE(move_freepages_block(zone, page,
+						MIGRATE_CMA, new_mt) < 0)) {
+				continue;
+			}
+			WRITE_ONCE(zone->cma_pages,
+				   zone->cma_pages - pageblock_nr_pages);
+			released += pageblock_nr_pages;
+		}
+		if (zone) {
+			spin_unlock_irqrestore(&zone->lock, flags);
+			zone = NULL;
+		}
+		cond_resched();
+	}
+	put_online_mems();
+
+	return released;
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


