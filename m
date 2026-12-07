Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1330E606A68A
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 15:36:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=IpsqeThp
Received: by kanga.kvack.org (Postfix)
	id 33DD86B05E6; Mon,  7 Dec 2026 10:36:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 32D416B05E8; Mon,  7 Dec 2026 10:36:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1B6086B05E9; Mon,  7 Dec 2026 10:36:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 8B3316B05E6
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:36:17 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 24A381C4485
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:36:17 +0000 (UTC)
X-FDA: 85517588394.17.2D570A7
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	by imf24.hostedemail.com (Postfix) with ESMTP id 345AB180010
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:36:15 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=lists.scylladb.com header.s=google header.b=IpsqeThp;
	dmarc=pass (policy=none) header.from=lists.scylladb.com;
	spf=pass (imf24.hostedemail.com: domain of avi@scylladb.com designates 209.85.128.51 as permitted sender) smtp.mailfrom=avi@scylladb.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796657775;
	b=EjbPUYN06zEsrrhmpvNLXSheSC6O2+h4ugN/FhCrm3df4yIACP83iEhPU8NJwXWunO67y0
	oWXtSlMg64ZqobrKVhtA7YdHlLBb7U6mQ8oqgKNk5qZHas41jk1ZXyRfrnULMSzHaBffhi
	d2zLLqGwhsc4gBoqIYblf4eT45I5cTs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796657775;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gGEj1W8/VULU+C3pxnrwXTGnmh2/ZRqvN9M7fIbCewg=;
	b=OB6BkJV2mistt5tGVqCScEfR0SkRtbO99AtUpdl/5yU/ZXACsPeSoeD8BcJtMj5x+iVDhC
	0kEz6jxXl30zUN/FxZ/KBjl4Hz+k6u/KcxgGeZVAwJghKhiMN1F89FaF9ImMO/IqbRIh1s
	Otxfyd/ovxgp7sjkLPofmIyVRuBJfEY=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=lists.scylladb.com header.s=google header.b=IpsqeThp;
	dmarc=pass (policy=none) header.from=lists.scylladb.com;
	spf=pass (imf24.hostedemail.com: domain of avi@scylladb.com designates 209.85.128.51 as permitted sender) smtp.mailfrom=avi@scylladb.com
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb55cda775so21611905e9.0
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 07:36:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lists.scylladb.com; s=google; t=1796657774; x=1797262574; darn=kvack.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gGEj1W8/VULU+C3pxnrwXTGnmh2/ZRqvN9M7fIbCewg=;
        b=IpsqeThpUf8OhW9ntICoHR2346gcTDxa3zbrtOJLeu9OwWYphczVrNkszXBFBw6A78
         kYkoVjGy5NNR6Pa7IKlxpqYOkonesjydiApoTyPEbCco8HFrnd5WeecPJzYI5CxnWjTK
         4nZDPKbozBN20aaxT4qgT4B4WJMrh2x+0BX1aCZXWkWu3ZYb8id2ImvFjBK41SwaXBKC
         TwDSBlJKHuq69G/g4vlL8MTtuiIlOuM9Uz3/ZJhqdFWi74r6X12DU2fzK85N6lu6HF3P
         H4jKXf+drj0HWgdau8Utr4U4vo2zbodRWr/l152qEyE+Jz6h4o04q5vlynjKTdGlxWXw
         sr8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657774; x=1797262574;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gGEj1W8/VULU+C3pxnrwXTGnmh2/ZRqvN9M7fIbCewg=;
        b=y9HbxDw9QWPlBmNAcpEu79I6XbeWVfPzYZjyQ6gTENq0hHeJ8weIGq/X06BE0Cw5L6
         KCizSuBEAz9xdzR4O4OZPDldu5cdBZWVUzhiviBccKhUxHc6dpeoXL2/XXLqLmBNqpvg
         9EmWz9Qi14c0Q4Yui12b78RT3hxZEbKkAiX4tNvY/5XQDnJUspe1pA28VjiNHmw/atQO
         so0OKbB5RUdJNEQ5Gts90mBr7Fi8mhS0oJlYK7mFCt6El7MbDvUu/Gl1nqOlSsQyuZVn
         IIwBCqoEO3B2rYlC2oddloDuW0Ya+1+bakNWnSoNdbdy/RvvCFQTcU/IQH7e+tp3iUlC
         HX/A==
X-Gm-Message-State: APuU4Z9llg35bgSRvyam6Aqwqq3A42/4wZt1KV1m0594c4yYiSH0kvQE
	L9gG+9mIIvl+KcF1djgbdBbQR85B4epEImuC39GwDrSjHgSCaME8KoQRXqXqI8tKL4I=
X-Gm-Gg: AZFdTZc/LoH1rmaGqa3e1jbMU7S33ecKX99To1abypFYi3j4fEYz4OJeJDFnG+vv5Ma
	SZgsY74enZf0vsfvZO9FpQS3l6CrBhzxRFbkLDh64yDvWfW+UpAn2gpL174y/lYcID3tRaPtOuI
	2u6pjSMoMWURwW/vv2vuibqzb9S84kU3SOar0Kv4fStTkdWbdyWdLlIgm9Rt45S9T+57hjtmx5y
	PJ0AdISm6KxO0dxrN0icqAv9cSYJK9sjXn+Wf8ydxkNfDsVnEdECC2qd8KeoazObdHNEOkv9rWh
	KruAv7hkxjrzxHDn1F/AlnlJWFFFcWTCZhbVGWzf+g9Bpp3Z4kJKplNHLbUFVfgHbiISimLfTS3
	HcQIepITgqWlghI6pHKVnE1YLf7ev9/0+HQJ8M09ct8JSorbSyqAeYuiVrUu0+wRmxXxareWUG9
	/XHpQdA60x+UIbrEjzbTHsIjaQPlJk0CVZVh5igbtbJerTjR1pKoCTJr6m1qLkBSWTtFYZtzh8+
	OTHU8O4TLyA4glYwGIMFk1Hs9JaC/xQS4xdsmzV8prha+4JRMdtH46PiBm6yDFv0/fFQ14bkTI5
	h4/vRT6IeqSCi2YHZsfiaXCwZcbFDTm79iFV+YbvIwCdsElhcGZ85TGzybDn7+k=
X-Received: by 2002:a05:600d:82d1:b0:4a1:c6f5:2450 with SMTP id 5b1f17b1804b1-4bbeb8c45a9mr264776735e9.17.1796657773629;
        Mon, 07 Dec 2026 07:36:13 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac6:3a92:194b::285:8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17ee1fbsm127814355e9.4.2026.12.07.07.36.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:36:13 -0800 (PST)
From: Avi Kivity <avi@lists.scylladb.com>
Date: Mon, 07 Dec 2026 17:35:51 +0200
Subject: [PATCH v2 1/2] mm/page_alloc: add release_cma_pageblocks()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-kho-runtime-disable-v2-1-6cd810c34767@scylladb.com>
References: <20261207-kho-runtime-disable-v2-0-6cd810c34767@scylladb.com>
In-Reply-To: <20261207-kho-runtime-disable-v2-0-6cd810c34767@scylladb.com>
To: linux-mm@kvack.org, kexec@lists.infradead.org, 
 Alexander Graf <graf@amazon.com>, Pratyush Yadav <pratyush@kernel.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: David Hildenbrand <david@kernel.org>, 
 Oscar Salvador <osalvador@suse.de>, linux-cxl@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Avi Kivity <avi@scylladb.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796657768; l=6400;
 i=avi@scylladb.com; s=20261207; h=from:subject:message-id;
 bh=GADHCxg27XDQgw3o1dsYirRq4ftOM9pfXP0nIb9CNrg=;
 b=LrfAVsva2NkqNps9ovrW6Szv5vpG6wU2nujmbltYd26T47yhxZ3kJSArHz+Mk2viNkTg5Niat
 YNm9E+3fjXLAugEuOFFf8d4R+0XLtycesiqSaTqzd4oCGz88H3jnihJ
X-Developer-Key: i=avi@scylladb.com; a=ed25519;
 pk=2K+yhJKeAwIimoqtYsyAFF0oL6AXRvX+aWeqM6IjA8g=
X-Stat-Signature: yf6q4rpd7xgusiyobtdbxcfaz5fn7w3k
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 345AB180010
X-Rspamd-Server: rspam07
X-HE-Tag: 1796657775-403737
X-HE-Meta: U2FsdGVkX188YQhrmYYrx26SITqBcH0gaH1tgdCT3U3gYjks5FF4DzLbDPamFANahBlECZ84Z/wA7KItEul2yZWFaMTIieNIhlU3b034NXER8OsEq4jFIXV0/XJyt8T2Y+DbE3wL5f2jheFTTDclqk1y+xSjAtDpkDSNPHD8uRcch1GxCipumDkU0fVzVA6HutF/wciRtbywsJYQL3jXw0OIzlYFetFHSX7QP2kxp4QMy+O5hArwSyPiDQFKZ2Q/OkLHG3hb8O0heo6EhYMFcq+IxAu5h9qs9r02J6dO5FWns+ZzlSuDI/pjKAGGOMnWBdyt53CSucy9w94l83OQzvUgYJhXtxcMbUEm4oPjJb9AmpS3DR5pJ3o/Fk+fgnAebWWoapqS7uPL8kvdc93uijKfDxBuLtaBwj9d3YU3X04kFc+k8BlNRVF8h/OJijLPqldmRBfzd62Zdw847rSwEs7TG/DgUIyva2lr9mrswoaXNy1u8SD5k+vl+o4Wl2gHW8TL0Vtg7+3oE4Rw/XfRECw8ZIDEvMrMPejIywpE4sSaVq5zht5hWdf/W/jvM59/mk4jv657m/tuQxW2I2MtMwW2/B4Y0HD+Izjh6lIVo/3GftKrjGep2o4uzuX1x2oszzzoPS0drHnD5JIGt1AGiaaSQ6lW0a47PdGugmbmQDmDkPoqyOKVM9o0Y3/f7g+pK0M5TzcjLnoVmVRWSJY8B5Cli2xQQ5DKPpe2tKKzrIgdIBToEq5/UrUSLSJLk4oRwOz4SYaTTG7VYNwR6u4ZYwaoKGeUKOprgja8iX1XWrGV6LAUjs+UUhCfvnhlMk5NPNMOTW7R9YlvPXK5vcey7yBgZnuGn9i+iCZ2AFUpBGgtSIzxteI3Ju+zhZngGqBuHoBZvYj7PMFHM6RgZi2ds/EExzczROypCMchUPLZQ9SKepc5QG6CcKz+sEcYLdXm8q4rmSYYPnlAEY3GjEj
 +n8ZTnRK
 wNe7Aj2t/kjcK6CWCCz1l0HzISEhnCpJeA+rYs8CD9Hvuws/UXNa7ttkoCiu0q3pRi/DmT/PIbmi8zsPBsuEEudG541IX5WU1G91B2qvC3+2JGvcmwUD5pXFn7Cmni3E3DvjRQVaiGj6i7Tq/PBjWaxrxtdBXgylryceH3O22Tm3bIZeeMKJ3q9RyuIJLJbeH5KUxQi6tXDlFtag+Q8ImH2OC1qPrICTM8tTzl4Bga8KyAr3OExWFkA0Q76jX1xceVuiFBwf8xo5TpDEU+T4CoJKJ5DashKdempUx/631ujIJLtTWWES1cYDgEhT6/hcX/bPQpSS8GbANJYUC5t68a5a/9IeKCErUg0lRmiq+dLx6WUB9kc+mHXz/2kQNBVarIM0d3gqGbEq0PPIkTkRQf6w5tCfQgzeivxsk9NZ4NsT0PzUG5EsyLuFFhBNfIHE30bhqii79YNw9LspRJTu9bmm0P7jrkiIqoVMwhtk1vhyQkjBjrUQDeFbyVvb0mqK1PVSVuUhkE+xJR4MQhy2NnO32dyL+9HLqEcerhhj2IbnVhNXq5dx28XiSzf25Sm+y+ItFNZ5nJO/B8kNqeWDq1W6UmuW3TiNqiViZFLAAQ8YwCEpUtyn11Akgr87zCNXJACrjv1A4CgEd8wjtvmeEbqZYG4HgRhPwD7O/h0CEx+R9jVc8/8rkBrUJ1lf3ChyNMiN1u4vGb1IXBd2KUNY/r2p0TmY+LWmigDxAQD4K2r0uRThaZ94MdxOuFR+A4ihXjjk4O7ae5jzRTneDzgdwwNY0Tg==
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

The range must not belong to a CMA area managed by mm/cma.c.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Avi Kivity <avi@scylladb.com>
---
 mm/memory_hotplug.c |  9 ++++--
 mm/mm_init.h        |  1 +
 mm/page_alloc.c     | 85 +++++++++++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 92 insertions(+), 3 deletions(-)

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
index 2fef4092c913c..c104a10416f9a 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -2050,10 +2050,95 @@ static int move_freepages_block(struct zone *zone, struct page *page,
 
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
+ * The range must not belong to a CMA area managed by mm/cma.c.
+ */
+void release_cma_pageblocks(unsigned long start_pfn, unsigned long end_pfn)
+{
+	unsigned long chunk, pfn, flags;
+	struct zone *zone = NULL;
+	int new_mt;
+
+	if (WARN_ON_ONCE(!IS_ALIGNED(start_pfn | end_pfn, MAX_ORDER_NR_PAGES)))
+		return;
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
+		}
+		if (zone) {
+			spin_unlock_irqrestore(&zone->lock, flags);
+			zone = NULL;
+		}
+		cond_resched();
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


