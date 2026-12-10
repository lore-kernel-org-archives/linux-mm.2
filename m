Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0E19D606A329
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 12:22:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=HQ3pRw6s
Received: by kanga.kvack.org (Postfix)
	id 687CC6B07FF; Thu, 10 Dec 2026 07:22:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 65F846B0801; Thu, 10 Dec 2026 07:22:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 574736B0802; Thu, 10 Dec 2026 07:22:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 2069C6B07FF
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:22:50 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id C6C0A406E7
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:22:44 +0000 (UTC)
X-FDA: 85527987048.08.293C192
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	by imf14.hostedemail.com (Postfix) with ESMTP id D9E6F100010
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:22:42 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=lists.scylladb.com header.s=google header.b=HQ3pRw6s;
	dmarc=pass (policy=none) header.from=lists.scylladb.com;
	spf=pass (imf14.hostedemail.com: domain of avi@scylladb.com designates 209.85.128.47 as permitted sender) smtp.mailfrom=avi@scylladb.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796905363;
	b=cEkomIu3fjOMj3UPyu2J+c5qqhUXjBPYXvMXgeUxRymkzzao165oo/kKWmfiK0exfVPf/H
	3UJaJZosGXq+UXHnnwtiey2/lcO/9M9OqVeTZ9qs4C0f1gnvL+IX/Qqpy+mrfJQEt4gjJu
	slq6pNL4O/FXdnRZJoVlcaJB2XujcoU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796905363;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FnR/rrpCz029etEFVOc6a9szzFQ6mc1PUEjAoTCTMXU=;
	b=S5qnyhaeWoIoTJbTMGeyhaXl7Iv3Hx87g9zcX3XLUtXdF5qCpzHzDxT23zsoSwjRndDEgx
	pqNKCwbiYb8Bbsn908d5QuTqhjywyNoe9swsn2SqdbFmnopF/Wfn8J9l4hetT3pz9c0I7T
	i6uXDS7CBnoDb0xVpzWy5+z4gQ6j28w=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=lists.scylladb.com header.s=google header.b=HQ3pRw6s;
	dmarc=pass (policy=none) header.from=lists.scylladb.com;
	spf=pass (imf14.hostedemail.com: domain of avi@scylladb.com designates 209.85.128.47 as permitted sender) smtp.mailfrom=avi@scylladb.com
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so15637885e9.2
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:22:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lists.scylladb.com; s=google; t=1796905361; x=1797510161; darn=kvack.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FnR/rrpCz029etEFVOc6a9szzFQ6mc1PUEjAoTCTMXU=;
        b=HQ3pRw6sAiQWMVA7K45F5WWBausUxn3mATedggdq1LbPo6btf3S5uPda7NbRI3AePQ
         ssVFvtW2KP1seRy0xbzh/ot1RvzmtN4pkCjt/oEvagvsJlrV5Fry+AiP4nNk/g/NRzx7
         uRgtVjIgD8d8v8IOWUnl1hu++a142okPnggYXt/Cral2G36B0/5KdLafgIC38Gt12mFj
         tJVsjwOxgW1At2AAkLkhi8j6GCZYmg3BwgamksnDkqzvpB8jK5e0wSFuVdXMXRTc118a
         rucPqZnYMTzPOJkKUR2EePJermPkWJUmTcsoMZ2mQkcWygsNj9XwV8EyuxLxZJqBBala
         /ipQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796905361; x=1797510161;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FnR/rrpCz029etEFVOc6a9szzFQ6mc1PUEjAoTCTMXU=;
        b=DyW80r/2czFnaT38hNQ1t36xABA7VcjqFZqsLH3lghIRozAip/1aA7Nlbv9W7gnkBp
         k0ssBbyu3PHtUiNMSldN9H3OKHJXYHmFj/aUHIDum0crjvYA8hRl/1TM6AfGgsTb4dQw
         jjEYhtXr19Of1tdiSYLjQivGrajKqvkkrtXWV96u2brEn48XFHsfe2tmBBPEyBoptmQe
         bGjoMolVaPOADBOpUQjX7i9G8POqSLdifiCr/8/ihqCSr20F4bY7XgrDF3eRZJElUK57
         opJTc7PhbCsSxP0eGyYVCY76wqZhHWCPnjEOPLG7UpD1B3nb26xUPdFhwvXELjPUj2hf
         Zsfg==
X-Gm-Message-State: APuU4Z/Uq6H9rFfwwcF8W6WLFSBcNR0U++olneKE4P9CbqFVFvATAJPe
	H4bqeC9ORww3KKzx9zmYAOMiat8088Hb73iuT3Q4+pNQ7qaX2VNoviEgOS0GRamDKJU=
X-Gm-Gg: AZFdTZcoZJIa7yDkIT9LrD9/UtJuj089NirTMYLjbWoc3li3AjLWsy2pdf/wVCSyj0r
	em03KLg/1w7Q9dE0dskUR2qGpwJvODVLnXZPh7y5HFeWGd4H2NG6DGA3IAAVjdYo6jWerObUsW2
	lNbrY+BLJBGLyjw2cIhiG/8Z8K/pI8Q57m2dWdKSQOSsrB6coF/qEk6HgMLY1u+iQ6KPuHaKgOw
	O3dPae9QeG/pystERaqQo0tTNqRDj2tJXjDnPMqA9JlhICPK9IN5thkgKmT6fm3bfKBq79xxmKv
	pC4jWfjimwZ9DmKEdR90sZIB18iKQHZiI5qNChTFzZ/TRbXVJkZZ6Z6oHZ6+rHMhoSY3hLcILgt
	Lml8lgxyWHPRUCa+lf3glZs5IZdyUTNK/IUN3JrlctEG04x2mSA61n1JvPsbwVtykXsqXDmci9N
	T4lPbAJi8DZ8d3cE65b/lelIsHyvU9d5p6zBbh/ZckLnTdw++9yk96XWm64XXoibXsnLCHFPUpp
	0ibhceNlZaBUJOPBKrcYiJU6AXJzL3yV2OLzY+rPfWIeelSwwnGILQTGslAl/W6YMp9DumLTcIw
	zpw4cO2IbZc59P6AurYKHGc3p/evmV3kTXsfmWNCynNgy7iUt2cEjlVx1zmLvAo=
X-Received: by 2002:a05:600c:8b10:b0:4a3:59c9:a754 with SMTP id 5b1f17b1804b1-4bc0ed294d9mr111775005e9.22.1796905361434;
        Thu, 10 Dec 2026 04:22:41 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac6:3a92:194b::285:9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4551dasm60943505e9.1.2026.12.10.04.22.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:22:41 -0800 (PST)
From: Avi Kivity <avi@lists.scylladb.com>
Date: Thu, 10 Dec 2026 14:22:27 +0200
Subject: [PATCH v4 1/2] mm/page_alloc: add cma_pageblocks handles
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-kho-runtime-disable-v4-1-1cd6fb99a347@scylladb.com>
References: <20261210-kho-runtime-disable-v4-0-1cd6fb99a347@scylladb.com>
In-Reply-To: <20261210-kho-runtime-disable-v4-0-1cd6fb99a347@scylladb.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796905356; l=11122;
 i=avi@scylladb.com; s=20261207; h=from:subject:message-id;
 bh=LzDi/AX2pKtKMvKSfbDNOTH2dsMf/cVC8v4aKkNjYak=;
 b=5L7Z4xv2pzEVNEqm5gHhdKF6DVsVw1ld6QEOt1qEqtF/cf2G3/tlmsMgcQEuhUTRvU4FIVsTX
 L/CauQTbmE3BErlYzd7CRmc1DWN+iFTwF2zvI0UbscC/X+w/mBoALcd
X-Developer-Key: i=avi@scylladb.com; a=ed25519;
 pk=2K+yhJKeAwIimoqtYsyAFF0oL6AXRvX+aWeqM6IjA8g=
X-Rspamd-Queue-Id: D9E6F100010
X-Stat-Signature: 5xp68p5m87x5b7ywebqj6e9wcbpbchjz
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796905362-559006
X-HE-Meta: U2FsdGVkX1/3qkTQxJDzrI0R38TS9ZJIoqdFGAYzAxK7jifQZq7eyz+t7AhC7mNNYvK/LOWUEaSsErbDz7wZTT84cRh+42gYjBN9Lk8iF3D34OAXWSLOAsWmyASvVus61I3YlbteYy1853AhZEp9OVKGsRjpilUof/JXWk3M6WJEofwGHk+mkECIROp1jAdR8b7J2M9NsZolrkSBVazwh+dJNZYZD716BidpF4QMaKrj2X8zeXDNHkZe1mdC7EGcI2gAMTmEkEMDusBlIvELl56OyEfytJTZNSFffTRpS8Mhjh4y4pQ+TwgfA1fZINi1+RruShi3BpGYqMr2IKBEVOx22RGo5a2Nca9dCiqYjFFy/F6XDlZ+6na2vwEmR/1gHi9Iju1ZcuxPMFURu7djQLdVFzBf3v1KoYx7XSCmZetujrTdtf3CnERwbqMvH0TTbXh2JecLenlvs8KbckV317gr72MT7r89/uopQLXlDERNjCg+V8U0qXYYFqkO/QS0Km0Ewt8+6A4vTsCgfcKHO984UoOU4+a8URzpNymMwfmx0hlUNLhxWS0Hi8UtCUr9Pjjd4bxwixJUvRw3mU2ENyzKD1njWfNpLmNXyT0C7u6l9UIA/4OfDdRiZ3gkbVhvQlKCQICgsltZBlHqqMgQjf1g+o6TKVAlfZcIA0gAVFEkbWCiTKMZLstwrvgsLe6887BckHX0YARVgGGd76O45y2pWMavioElXOFhCtw0puNS+TJbJuLK3FH0uGx+Fap0Jm9qvunjaxAZoaWmZysnGleQKiSHyxrx0eplujzUyP7fTqabk/W3gKesBYjIphZ8peV4ZhnVPNptZ+dJnINzUU+4FTovQmJYcNSx1sw+m3fI0I45B4t0FHBXkijQ686kunUmuax7jSficg1WNJ445gC/q1hhx4tcLYa1vu9uZJCX8a8jzzy/S9bGH/t2chSi1vpBES6OqKLmIiROln5
 eYX4hxGN
 yY7fzGHW0Ui1+BKL7NNnO56/fdnJ9dsiyzlpuzoFW9RsiQY5CawTVoEFFR+NAU95r9eljuewItum36I8l/ippfrQYG+VEIEGtGQF+Hc27k0gN8tgM7CvqmfNR0lT53v97jvSSvA8z/bpaRGnA3aStFVE9ABLNYwvPAk5YGM9ecbTA9YNNnMMFQ8iM9vLd3qyHGYYIwOzU2xtpWYvqVbidyECxmeEx1CIHOKtb2bAAeJf6NV8ozKwbGebyQ5yLQQfUZOh41Y6gOgBMoNsMBtlOLhhDd7DEMBHjJTWypHKuPwldzOHMEhsVgwRMFzrbgvwfqqNMLik5kSU29hQG0g9Z5LgYmZD7ZhS3Fru4xbGpjpQ+F8M4zURWC0jNxStmMb4kbB4RGdpyTHc97lTqw+ac0PCaCMiGYOyy/LZTwRCA8BpuTMltDfXTqn/EERRplSszZSCWOav49UhpBRJMeAhb9mNdEdsL/7o3/KhxQ6luxRzosZtExJ9CId3EXAohdTIs5w4B9vIq8woyg/clMNaXJcwpvQvYu8s93IJsBCmQpRePvBqdFJN0sdyOJgid2vd/dsW7vAqNmYcLP2gFJchgTYmrTDmwTh4fiJcvyEPzPnYN/BeFY79kp8RkYa6y3z/haM5wGJSGKKTkxp4OW7Ee6EvJaF7tLChTTafzvxQAQRxXEHGXPXP0UbKg8eoDbnl7d2DqIjf+io3huFGhHUZxVLJk7/lR/TTJdNNfF+12UJWucRm0lue64MnHBeXbKukRjgmBeMpD679Dd6lLANKenmmub+C4sHIWf1h2
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Avi Kivity <avi@scylladb.com>

KHO hands its bootmem areas to the page allocator as MIGRATE_CMA
pageblocks, so that they only ever hold movable allocations. It frees them
with init_cma_reserved_pageblock() and accounts them in totalcma_pages
itself; after a KHO boot, where the memory map is initialized with these
pageblocks already MIGRATE_CMA, it walks them to account them in
zone->cma_pages and totalcma_pages. There is no way to give the memory
back to general use when kexec handover is not needed.

Add struct cma_pageblocks, a handle to such a range that is set up and
torn down by the page allocator:

- cma_pageblocks_init_reserved() frees a memblock-reserved range as
  MIGRATE_CMA and accounts it.
- cma_pageblocks_claim() accounts a range whose pageblocks were made
  MIGRATE_CMA when the memory map was initialized.
- cma_pageblocks_release() converts the pageblocks back to
  MIGRATE_MOVABLE and undoes the accounting. Free pages are moved to the
  movable free lists; allocated pages stay in place and are freed as
  movable later.

Both take a MAX_ORDER_NR_PAGES aligned range and leave its pageblocks
that belong to CMA areas managed by mm/cma.c to mm/cma.c: after a KHO
boot, CMA areas reserved at boot can end up inside the bootmem areas.

Free buddies can span several pageblocks up to MAX_PAGE_ORDER, so a
range is released in MAX_PAGE_ORDER chunks, each converted under a
single hold of zone->lock. Which chunks can be released is decided when
the handle is created: those that lie within a single zone and do not
intersect a CMA area. Other chunks stay MIGRATE_CMA and accounted. On
release, offline chunks are skipped and memory hotplug is held off.
Isolated pageblocks only get their migratetype updated: their free pages
sit on the isolate free list and are moved to the new migratetype on
unisolation.

zone->cma_pages could only change during boot so far. Update it with
WRITE_ONCE() and have auto_movable_stats_account_zone() read it once.

Signed-off-by: Avi Kivity <avi@scylladb.com>
---
 mm/memory_hotplug.c |   9 ++-
 mm/mm_init.h        |   7 ++
 mm/page_alloc.c     | 195 ++++++++++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 208 insertions(+), 3 deletions(-)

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
index 0034e37dbabd6..8bd65532d6627 100644
--- a/mm/mm_init.h
+++ b/mm/mm_init.h
@@ -40,10 +40,17 @@ struct zone *pfn_to_zone(unsigned long pfn, int nid);
 void init_cma_reserved_pageblock(struct page *page);
 #endif
 
 #ifdef CONFIG_CMA
 void init_cma_pageblock(struct page *page);
+
+struct cma_pageblocks;
+struct cma_pageblocks *cma_pageblocks_init_reserved(unsigned long start_pfn,
+						   unsigned long nr_pages);
+struct cma_pageblocks *cma_pageblocks_claim(unsigned long start_pfn,
+					    unsigned long nr_pages);
+unsigned long cma_pageblocks_release(struct cma_pageblocks *cpb);
 #else
 static inline void init_cma_pageblock(struct page *page)
 {
 }
 #endif
diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 2fef4092c913c..84d4ef1549fb0 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -31,10 +31,11 @@
 #include <linux/sysctl.h>
 #include <linux/cpu.h>
 #include <linux/cpuset.h>
 #include <linux/folio_batch.h>
 #include <linux/memory_hotplug.h>
+#include <linux/cma.h>
 #include <linux/nodemask.h>
 #include <linux/vmstat.h>
 #include <linux/fault-inject.h>
 #include <linux/compaction.h>
 #include <linux/crash_dump.h>
@@ -2050,10 +2051,204 @@ static int move_freepages_block(struct zone *zone, struct page *page,
 
 	return res;
 
 }
 
+#ifdef CONFIG_CMA
+/*
+ * A range of MIGRATE_CMA pageblocks that only ever holds movable
+ * allocations, set up at boot and owned by the page allocator.
+ *
+ * Pageblocks of the range that belong to CMA areas managed by mm/cma.c are
+ * left to mm/cma.c. Free buddies can span several pageblocks up to
+ * MAX_PAGE_ORDER, so the range is released in MAX_PAGE_ORDER chunks;
+ * @releasable records the chunks that lie within a single zone and do not
+ * intersect a CMA area.
+ */
+struct cma_pageblocks {
+	unsigned long start_pfn;
+	unsigned long nr_chunks;
+	unsigned long releasable[];
+};
+
+struct cma_pfn_range {
+	unsigned long pfn;
+	unsigned long nr_pages;
+};
+
+static int __init cma_area_intersects(struct cma *cma, void *data)
+{
+	struct cma_pfn_range *range = data;
+
+	return cma_intersects(cma, PFN_PHYS(range->pfn),
+			      PFN_PHYS(range->pfn + range->nr_pages) - 1);
+}
+
+static bool __init cma_areas_intersect(unsigned long pfn,
+				       unsigned long nr_pages)
+{
+	struct cma_pfn_range range = { .pfn = pfn, .nr_pages = nr_pages };
+
+	return cma_for_each_area(cma_area_intersects, &range);
+}
+
+static struct cma_pageblocks *__init cma_pageblocks_init(unsigned long start_pfn,
+							 unsigned long nr_pages,
+							 bool free)
+{
+	unsigned long i, pfn, nr_chunks = nr_pages / MAX_ORDER_NR_PAGES;
+	struct cma_pageblocks *cpb = NULL;
+
+	if (!WARN_ON_ONCE(!IS_ALIGNED(start_pfn | nr_pages, MAX_ORDER_NR_PAGES)))
+		cpb = kzalloc(struct_size(cpb, releasable,
+					  BITS_TO_LONGS(nr_chunks)),
+			      GFP_KERNEL);
+
+	for (pfn = start_pfn; pfn < start_pfn + nr_pages;
+	     pfn += pageblock_nr_pages) {
+		struct page *page = pfn_to_page(pfn);
+
+		/* Pageblocks of CMA areas are set up by mm/cma.c. */
+		if (cma_areas_intersect(pfn, pageblock_nr_pages))
+			continue;
+
+		if (free)
+			init_cma_reserved_pageblock(page);
+		else
+			page_zone(page)->cma_pages += pageblock_nr_pages;
+		totalcma_pages += pageblock_nr_pages;
+	}
+
+	if (!cpb)
+		return NULL;
+
+	cpb->start_pfn = start_pfn;
+	cpb->nr_chunks = nr_chunks;
+	for (i = 0; i < nr_chunks; i++) {
+		pfn = start_pfn + i * MAX_ORDER_NR_PAGES;
+		if (!pfn_range_intersects_zones(NUMA_NO_NODE, pfn,
+						MAX_ORDER_NR_PAGES) &&
+		    !cma_areas_intersect(pfn, MAX_ORDER_NR_PAGES))
+			__set_bit(i, cpb->releasable);
+	}
+	return cpb;
+}
+
+/**
+ * cma_pageblocks_init_reserved - hand reserved memory to the page allocator
+ *				  as MIGRATE_CMA
+ * @start_pfn: first pfn of the range, aligned to MAX_ORDER_NR_PAGES
+ * @nr_pages: size of the range, a multiple of MAX_ORDER_NR_PAGES
+ *
+ * Free a memblock-reserved range to the page allocator as MIGRATE_CMA, so
+ * that it only holds movable allocations, and account it in totalcma_pages.
+ *
+ * Return: a handle that can be passed to cma_pageblocks_release(), or NULL
+ * if the range was freed but cannot be released later.
+ */
+struct cma_pageblocks *__init cma_pageblocks_init_reserved(unsigned long start_pfn,
+							   unsigned long nr_pages)
+{
+	return cma_pageblocks_init(start_pfn, nr_pages, true);
+}
+
+/**
+ * cma_pageblocks_claim - take over MIGRATE_CMA pageblocks set up at boot
+ * @start_pfn: first pfn of the range, aligned to MAX_ORDER_NR_PAGES
+ * @nr_pages: size of the range, a multiple of MAX_ORDER_NR_PAGES
+ *
+ * Account a range whose pageblocks were made MIGRATE_CMA when the memory
+ * map was initialized in zone->cma_pages and totalcma_pages.
+ *
+ * Return: a handle that can be passed to cma_pageblocks_release(), or NULL
+ * if the range cannot be released later.
+ */
+struct cma_pageblocks *__init cma_pageblocks_claim(unsigned long start_pfn,
+						   unsigned long nr_pages)
+{
+	return cma_pageblocks_init(start_pfn, nr_pages, false);
+}
+
+/**
+ * cma_pageblocks_release - convert a range of MIGRATE_CMA pageblocks to
+ *			    MIGRATE_MOVABLE
+ * @cpb: handle returned by cma_pageblocks_init_reserved() or
+ *	 cma_pageblocks_claim(), freed by this function
+ *
+ * Give the pageblocks that were set up as MIGRATE_CMA back to the page
+ * allocator for general use. Free pages are moved to the movable free lists;
+ * allocated pages stay where they are and will be freed as movable.
+ * Pageblocks that are offline, or that could not be released safely when
+ * the range was set up, stay MIGRATE_CMA.
+ *
+ * Return: the number of pages converted.
+ */
+unsigned long cma_pageblocks_release(struct cma_pageblocks *cpb)
+{
+	unsigned long i, pfn, flags, released = 0;
+	int new_mt;
+
+	if (!cpb)
+		return 0;
+
+	get_online_mems();
+	/* Read under mem_hotplug_lock, which build_all_zonelists() runs under. */
+	new_mt = page_group_by_mobility_disabled ? MIGRATE_UNMOVABLE :
+						   MIGRATE_MOVABLE;
+
+	for_each_set_bit(i, cpb->releasable, cpb->nr_chunks) {
+		unsigned long chunk = cpb->start_pfn + i * MAX_ORDER_NR_PAGES;
+		/* A MAX_PAGE_ORDER chunk is never larger than a section. */
+		struct page *page = pfn_to_online_page(chunk);
+		struct zone *zone;
+
+		if (!page)
+			continue;
+
+		/*
+		 * Convert the whole chunk under a single hold of zone->lock,
+		 * so that no free buddy ever straddles pageblocks of
+		 * different migratetypes. The chunk lies within this zone.
+		 */
+		zone = page_zone(page);
+		spin_lock_irqsave(&zone->lock, flags);
+		for (pfn = chunk; pfn < chunk + MAX_ORDER_NR_PAGES;
+		     pfn += pageblock_nr_pages) {
+			page = pfn_to_page(pfn);
+
+			/* Re-onlined memory is not necessarily MIGRATE_CMA. */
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
+			} else if (WARN_ON_ONCE(move_freepages_block(zone, page,
+						MIGRATE_CMA, new_mt) < 0)) {
+				continue;
+			}
+			WRITE_ONCE(zone->cma_pages,
+				   zone->cma_pages - pageblock_nr_pages);
+			released += pageblock_nr_pages;
+		}
+		spin_unlock_irqrestore(&zone->lock, flags);
+		cond_resched();
+	}
+	put_online_mems();
+
+	WRITE_ONCE(totalcma_pages, totalcma_pages - released);
+	kfree(cpb);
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


