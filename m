Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 85D07606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 22:07:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SaZG4uJE
Received: by kanga.kvack.org (Postfix)
	id 70EB06B05D2; Thu,  3 Dec 2026 17:07:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6E6256B05D3; Thu,  3 Dec 2026 17:07:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5AD476B05D4; Thu,  3 Dec 2026 17:07:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 285176B05D3
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:07:16 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 084898012C
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:07:15 +0000 (UTC)
X-FDA: 85504058430.14.E6E05AF
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	by imf06.hostedemail.com (Postfix) with ESMTP id 32F8018000F
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:07:13 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=SaZG4uJE;
	spf=pass (imf06.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.222.175 as permitted sender) smtp.mailfrom=nphamcs@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796335633;
	b=QZSnp1STXGtp1oFRddi+7gZdQF+Cr+nLqeLtV5ve8v+3LjDjPm9SN76vWfgcFW3toxloLZ
	BwRSjS/wz+t1GZdJcBB07tcnIBuZ3M9egGG+7m4UwQqUyDJbK1n4qOic3ONmZwiW5XJcdE
	VpT6S0tKY2xlYHIZB0FLGK/qAfoAlUI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796335633;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4VYi0OpZkb0dZxxFCnx7Tvn/EfSBNHpQtHtOCtmoQ0M=;
	b=62MkMIlvAVvwaya+mUNuAyuvmSX4kPvz2wfJ84sP2H4KyHc5zPpcYp03jIcx+bQKrWiPXW
	Q7bWyvUmAS2W59Y2Wmrrq+7xpIKgx9vT8jvuGJXkAt5Xg4B8w9I5s294s/aduEE0Gf88yf
	6j852kQkCVtvynsJfAgvRjv9vn/0gsY=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=SaZG4uJE;
	spf=pass (imf06.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.222.175 as permitted sender) smtp.mailfrom=nphamcs@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-93f2f2edb19so18117385a.0
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 14:07:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796335632; x=1796940432; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4VYi0OpZkb0dZxxFCnx7Tvn/EfSBNHpQtHtOCtmoQ0M=;
        b=SaZG4uJEFO+512jCGJhPwt3Ey/tSZIykywByoIVSy+yzsH27kmYhEEWiJK3qNostAE
         LhsxnZLxClsWubScn7I/f1hT2FDko4/8mYyG4h7/B63OExe2Bu8NUH+9qq6xZhFk7M/v
         141910t/AZXR0mRWSDEFr/2ZTps8uQCQS3P+T0zTHsz3rgw3sMy46919Ki3ehBl0I/8a
         5+iq/Qk9RT3R3A6DEvbRKB3zKs2fNkCooT6S7fKlsE8mg6yla1CWGyRtLiEGN8nfHKqk
         rN1JaZMGEkI4KdtVbeuY3Ctm0HBoWGAqi+/gTiqlI167atzNQH8fu56VnR6dWIj7PA7X
         Uu3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796335632; x=1796940432;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4VYi0OpZkb0dZxxFCnx7Tvn/EfSBNHpQtHtOCtmoQ0M=;
        b=rcEehtDMxsoiy+NuelG2X6KSQafrkz4AY90VUsDYyaDN4C3o0ingaO5fSO40/bVueR
         9mctG0K9hMIrIc5DFBI1z2UqZQRQO/qg/kHcy0TSxV1wtYlSViilTT04tuG0RzL/OrJz
         TdjPijAvC/c322E7qd/FJHAqO+W0bhyDS6hI6rYLV6l2cPeb3ZZyo9+o8qmxr1xLe2xc
         kKzN1vk6Wuu+jsTFAmbobIcsFJbGJNb0hWRD4dqB5pihtgUErjctifqa5843KGWZYOtF
         0cTGcCar0afKmirLiNpidFoKNzcEHefnzanB/poOJP9nlytnmODZ4z7jwm+d/8YTYqvV
         6Skw==
X-Gm-Message-State: APuU4Z/IC8Su5eu2EaWbDknPm2tLy2hVX0WprQzvrPvHmdyB4I1UceUC
	d1E66brsqeA10cUwJ0P++wSeC0qb3UnTnaxr3I3dFz3zM9VqsKknfpgidu4vlhM1
X-Gm-Gg: AZFdTZfCZb4nGU01PHsBLUiPI7wrqNf/UKqXRKxhmJB3BIANOy9FFqlMsfRZ5o5xs4b
	KrkNsEWEmWtHxkHaDcdGPJ3wUHn4mcdHgfnIMLwlkAzwg9FyniOCc2Vp2qSdn4csp/uEx0rqJOT
	l5kDbSLj9IZ1Ai2b1H3GQcGLF1FZ6zrRHZt9cMffnoVp3CLb+iHeArEbwRGq658jYbwJbaFta/5
	xaSgGh/Jt9vGKq6QjyXCKNh4xwrsvPedt5DjPyH/IH6omRBw/kMiM5NoSKqjm3XRuNW17kHBc1m
	roPVeHTs8r78gpzLZMCIcJ3+NtfWPY8sIQaHdGPt7VYb9v9r5rv7AxpSVUibkAmvQqKJHdyfwM1
	9qdybx1zu+hfQpNQ108BXNlxmlgnLPz1eujc5u+t9aLAojLyC2pDmPqGMrAw73j9ttrfMu3D+gn
	5YDWbItfSaFRePmjLXhX3nx5ixtDWk7CfFExc2rGTgYI3QJp3NFdBLD7razX8nk2YtBJfkw3t7x
	kbX1Y3PDjJBsxiKy0B4j3h+PWsUA0bhqSndxBpAkKzOEFAhsdXYg7acgSe65BeCo4WB4B+zezzg
	njRytbkRyUhAHsXqkzjlA75xKRew5RZZfZUBUN/mj5EbhPBrz4cGlg6nRV7GZm+SHj6mfHNYpFp
	iXcJOk81fD5sS/FKfCYRLnVBQ41hcgCU7Zz71Lg==
X-Received: by 2002:a05:690c:28a:b0:8b0:f074:75a0 with SMTP id 00721157ae682-8b660659492mr1371007b3.23.1796335242106;
        Thu, 03 Dec 2026 14:00:42 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:71::])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d93133sm1015867b3.28.2026.12.03.14.00.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 14:00:41 -0800 (PST)
From: Nhat Pham <nphamcs@gmail.com>
To: linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Yosry Ahmed <yosry@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Michal Hocko <mhocko@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Hugh Dickins <hughd@google.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Arnd Bergmann <arnd@arndb.de>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	Marco Elver <elver@google.com>,
	Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	Jeff Layton <jlayton@kernel.org>,
	linux-doc@vger.kernel.org,
	cgroups@vger.kernel.org,
	Tejun Heo <tj@kernel.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>
Subject: [PATCH v7 16/20] mm/swap: make vswap mandatory
Date: Thu,  3 Dec 2026 14:00:06 -0800
Message-ID: <20261203220010.1302207-17-nphamcs@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261203220010.1302207-1-nphamcs@gmail.com>
References: <20261203220010.1302207-1-nphamcs@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 32F8018000F
X-Rspam-User:
X-Stat-Signature: c4wte71o7j3u4347rfgnck5r3ee54pci
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796335632-422290
X-HE-Meta: U2FsdGVkX1/lhynDJAZRyUq6IBj5EHwKU+nrz2PS6F26ih6dUm6OztHmaf4An7OOePFTua9ZRzB+gNaTtufuCAU7Q7XQD14F3xl6sJkBYmPY56L7D1vPTeRDomFZ20rD/eFJ4WlcjqMAnZ7zWBB8IRrRZJb8BOweuQXrzuOtQAlKgd9rNRIr7xXJUQSK1bG92H1OaCWm5eBSgmoYKHH6scQn132rb1pjx4wSodcpBsQkDcMN+NW9lH08IA20PJXY1gq0N+NXLMJ5eeYvxrBwqvDm7k+lisgs9Wz7osfJAGugEQOk5TSfyo/A/11Ya0qkfDY39dEZsbw6qQpKxsnyjyL/S9ygXbQeFel89B+rjmB7lkMFWUsrjen6twtsPmkLqCG1zPp8VQbhmHf+UHS+aEpmDREnNxyrD7om6XKP0umTs+bT2hWqcKenObbJoIeszXsmFPUphgiP7abu2RNM7leBFHGjqh7aj5pE7nRWCGWM/IewjSLIEQZHEGOxiGtmhpH9UgS06pGhU8iIgqCwmNk/yN/0E0DhIZILDeMxi3UQQD3eqHriQACLR1csWPtniiwmV5c1cJOJwVtTQJGGMeU3blBvN4spCZOU4kxEo2onpYvN46YoZs9ACQqqKT6PS7ul8xlSyW8PMtKCXfGmZVcmf2kFHqpb8VKcSeHRIdgGFehy3ExjYSPxTJifbKVj2twQImpib0HMCGteOYKizLfw1jSrC28iB5Zc+vj/CqB8wPXlnwLKXcJSgutWd4DYdlBZwS2NOc45dC9/GkYsKsxPFKlZZ/9+Ev2tXolkrXjGTI4Mqo7oPTA3wcDnHWzt+Ss6xSfHdRxj5VIabOrfnFP/l2xYiJesJgZz5YpYGFot32dF+ySCcIYfn6J0LtZAYrc2P3Cwxcn3iIGIHvNG/wrrZ0edSoMFqeRoguf8qwbqYjImw6FXFB84QPB00m8cb1u1muwtbrOiuLvMDNt
 g9lSVVWJ
 Qdsw9x92easWEzxwm7AlZH3R0thhG0CSz8hs/51YaovClDdcePrDddPhrAMmjH+Njyn36AecBiVGf6rA/8auqXrApCml4n3cbaZ4c68y3LDQrxYsU7n508WjOmKKfwq9/SFgSyqpl67o8DyOCVombxDbySBlIJYhMmBlkARaSdouQiSdTJsv/bYueH67lA+Pf/sZ6UGnazzdzL2D8nbjodRC3v2cMkMGUEM+xqpXj7EV3q7yXoRADOHTgOiw69r3o+xggsWNkJ6IXRn3tudmqusvucjgX/xLHLfMbM+X6rbYRdb9YffRHwb78yGilv2eNiPPfIMcK94FlgvhaR8Qec2alXF91ds4OL8J9kkZfBUmhtnT7SjfJk47XJPL8kNmRfgsr2xVGPOe3kciCA3NGGAY4/RYnstDBvAh96+FTWmF8h6T/t6ZPqry9U5CSCUerks6w6g6SCMiQevBK1nu4ZPJolKwaLY6iH+jpUNxuqkW+o+6UQPhdp5nseJFJjHRVm9puklvAelfYlz2k4h0GVDqWwoM/iom8t1Ur+t8IOc4cKn86s0jaxYK3dBpPHOUtzPI+GIyi+5QxKMbvQeJ51kVQqrwtI1Sz4QzV4+XyH9cT7XG28NxR6WHwvGnZVx6k4oPreIdlH31Q5T1hOzW9CzEf4TpnNt3m0AKFueEYYA/uQAVIiJape1IljoDtQbEbJGXPEmJNPG6IZbihFwWrFg+u1fWBPGbg3EbrpjtJ16E6zz+sbGYnlA187Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Optional vswap uses physical entries directly when a folio cannot use
zswap or virtual slot allocation fails. Give ordinary swapout a virtual
slot even when it needs disk. For folios ineligible for zswap, reserve
disk backing before publishing the entry in a PTE or shmem mapping.
This lets reclaim split a large folio if a physical run is unavailable.
Hibernation continues to reserve physical slots directly.

Initialize the virtual device whenever CONFIG_SWAP is enabled and remove
the separate vswap boot controls, so ordinary swapping can use it with
the default boot settings.

The virtual device now limits reclaim admission and usable swap
capacity for memory commitments. Check the loss of usable swap capacity
when removing a physical device.

Use the physical backing's synchronous I/O flag when choosing shmem
readahead. Preserve the shmem entry's order on a synchronous read so
zram can still read a large folio. Keep base-page reads during physical
swapoff and retain the existing order-zero retry.

Keep shmem's capacity check on active swap areas. Swapoff can
temporarily undercount free slots on other devices.

Signed-off-by: Nhat Pham <nphamcs@gmail.com>
---
 .../admin-guide/kernel-parameters.txt         |   7 --
 include/linux/swap.h                          |  10 +-
 mm/Kconfig                                    |  20 ----
 mm/memcontrol.c                               |  13 --
 mm/shmem.c                                    |  11 +-
 mm/swapfile.c                                 | 113 +++++++++++-------
 mm/util.c                                     |  31 +++--
 mm/vmscan.c                                   |  25 +---
 mm/vswap.h                                    |   7 ++
 mm/zswap.c                                    |   3 -
 10 files changed, 108 insertions(+), 132 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 68b2d751439b..dce9b8f3ae98 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -8421,13 +8421,6 @@ Kernel parameters
 			force		- force vulnerability detection even on
 					  unaffected processors
 
-	vswap=		[MM,EARLY]
-			Route swapouts through the virtual swap layer, which
-			allows zswap and zero-filled pages to be used without
-			a physical swap device.
-			Format: { on | off }
-			Default: on if CONFIG_VSWAP_DEFAULT_ON=y, else off.
-
 	vsyscall=	[X86-64,EARLY]
 			Controls the behavior of vsyscalls (i.e. calls to
 			fixed addresses of 0xffffffffff600x00 from legacy
diff --git a/include/linux/swap.h b/include/linux/swap.h
index ae635d5d0bab..4fe3cabe6a39 100644
--- a/include/linux/swap.h
+++ b/include/linux/swap.h
@@ -370,7 +370,7 @@ extern void __meminit kswapd_stop(int nid);
 bool current_is_kswapd(void);
 
 #ifdef CONFIG_SWAP
-bool mem_cgroup_can_vswap(struct mem_cgroup *memcg);
+bool mem_cgroup_can_swap(struct mem_cgroup *memcg, long nr_pages);
 unsigned long vswap_usage_in_pages(void);
 
 int add_swap_extent(struct swap_info_struct *sis, unsigned long start_page,
@@ -451,7 +451,7 @@ static inline void put_swap_device(struct swap_info_struct *si)
 
 #else /* CONFIG_SWAP */
 static inline void swap_writeback_dropbehind_folio(struct folio *folio) {}
-static inline bool mem_cgroup_can_vswap(struct mem_cgroup *memcg)
+static inline bool mem_cgroup_can_swap(struct mem_cgroup *memcg, long nr_pages)
 {
 	return false;
 }
@@ -591,7 +591,6 @@ static inline void mem_cgroup_swap_put(unsigned short id,
 
 long mem_cgroup_get_folio_swap_margin(const struct folio *folio);
 long mem_cgroup_get_nr_swap_pages(const struct mem_cgroup *memcg);
-bool mem_cgroup_can_swap(struct mem_cgroup *memcg, long nr_pages);
 bool mem_cgroup_swap_full(const struct folio *folio);
 #else
 static inline unsigned short mem_cgroup_swap_get(struct folio *folio)
@@ -634,11 +633,6 @@ static inline long mem_cgroup_get_nr_swap_pages(const struct mem_cgroup *memcg)
 	return get_nr_swap_pages();
 }
 
-static inline bool mem_cgroup_can_swap(struct mem_cgroup *memcg, long nr_pages)
-{
-	return mem_cgroup_can_vswap(memcg) || get_nr_swap_pages() >= nr_pages;
-}
-
 static inline bool mem_cgroup_swap_full(const struct folio *folio)
 {
 	return vm_swap_full();
diff --git a/mm/Kconfig b/mm/Kconfig
index 704d43fcd92b..18925ccb4adc 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -19,26 +19,6 @@ menuconfig SWAP
 	  used to provide more virtual memory than the actual RAM present
 	  in your computer.  If unsure say Y.
 
-config VSWAP_DEFAULT_ON
-	bool "Route swapouts through virtual swap by default"
-	depends on SWAP
-	default n
-	help
-	  Virtual swap allows zswap and zero-filled pages to be used
-	  without swapping on a physical device first, and lets a page
-	  move between zswap and a swapfile without invalidating the page
-	  table entries that refer to it.
-
-	  Swap entries are handed out by a virtual swap device instead of
-	  naming a slot on a real one, so the backing can be chosen and
-	  changed after the entry exists.
-
-	  Say Y to make "vswap=on" the default, routing swapouts through
-	  the virtual swap layer from boot.
-
-	  Say N (default) to leave vswap off unless "vswap=on" is passed
-	  on the kernel command line.
-
 config ZSWAP
 	bool "Compressed cache for swap pages"
 	depends on SWAP
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 5811ad3889df..2a87f33bc56d 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -6326,19 +6326,6 @@ long mem_cgroup_get_folio_swap_margin(const struct folio *folio)
 	return margin;
 }
 
-/**
- * mem_cgroup_can_swap - can @memcg swap out at least @nr_pages more pages?
- * @memcg: the memcg to query
- * @nr_pages: the number of pages the caller wants to swap out
- *
- * Return: true if @memcg can swap out at least @nr_pages more pages.
- */
-bool mem_cgroup_can_swap(struct mem_cgroup *memcg, long nr_pages)
-{
-	return mem_cgroup_can_vswap(memcg) ||
-	       mem_cgroup_get_nr_swap_pages(memcg) >= nr_pages;
-}
-
 bool mem_cgroup_swap_full(const struct folio *folio)
 {
 	struct mem_cgroup *memcg;
diff --git a/mm/shmem.c b/mm/shmem.c
index 5d3695886ecd..a9000a443674 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -1914,8 +1914,7 @@ int shmem_writeout(struct swap_io_ctx *ctx, struct folio *folio,
 	if ((info->flags & SHMEM_F_LOCKED) || sbinfo->noswap)
 		goto redirty;
 
-	/* vswap doesn't contribute to total_swap_pages */
-	if (!total_swap_pages && !(vswap_is_enabled() && zswap_is_enabled()))
+	if (!vswap_is_enabled() || (!total_swap_pages && !zswap_is_enabled()))
 		goto redirty;
 
 	/*
@@ -2609,10 +2608,12 @@ static int shmem_swapin_folio(struct inode *inode, pgoff_t index,
 	/* Look it up and read it in.. */
 	folio = swap_cache_get_folio(swap);
 	if (!folio) {
-		if (vswap_unuse || data_race(si->flags & SWP_SYNCHRONOUS_IO)) {
-			/* Direct swapin skipping swap cache & readahead */
+		if (vswap_unuse ||
+		    swap_entry_backend_has_flag(si, swap, SWP_SYNCHRONOUS_IO)) {
 			folio = shmem_swap_alloc_folio(inode, vmf, index,
-						       swap, vswap_unuse ? 0 : order, gfp);
+						       swap,
+						       vswap_unuse ? 0 : order,
+						       gfp);
 		} else {
 			/* Cached swapin only supports order 0 folio */
 			folio = shmem_swapin_cluster(swap, gfp, info, index);
diff --git a/mm/swapfile.c b/mm/swapfile.c
index b0865d617512..72652a2099e9 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -2062,25 +2062,37 @@ static int swap_dup_entries_cluster(struct swap_info_struct *si,
 	return err;
 }
 
-bool mem_cgroup_can_vswap(struct mem_cgroup *memcg)
+/**
+ * mem_cgroup_can_swap - check backing headroom for ordinary swapout
+ * @memcg: the cgroup to query, or NULL for global reclaim
+ * @nr_pages: the number of pages the caller wants to swap out
+ *
+ * Return: true if compression or physical capacity and quota permit swapout.
+ */
+bool mem_cgroup_can_swap(struct mem_cgroup *memcg, long nr_pages)
 {
-	return vswap_is_enabled() && zswap_is_enabled() &&
-	       (!memcg || mem_cgroup_may_zswap(memcg, false));
+	long nr_swap_pages;
+
+	if (!vswap_is_enabled())
+		return false;
+
+	if (zswap_is_enabled() &&
+	    (!memcg || mem_cgroup_may_zswap(memcg, false)))
+		return true;
+
+	nr_swap_pages = memcg ? mem_cgroup_get_nr_swap_pages(memcg) :
+			       get_nr_swap_pages();
+	return nr_swap_pages >= nr_pages;
 }
 
-static bool folio_may_vswap(struct folio *folio)
+static bool folio_may_zswap(struct folio *folio)
 {
 	struct obj_cgroup *objcg;
 	bool may_zswap;
 
-	if (!vswap_is_enabled() || !zswap_is_enabled())
+	if (!zswap_is_enabled())
 		return false;
 
-	/*
-	 * If zswap will not take the folio, writeout has to find a physical
-	 * slot anyway. We are just incurring indirection overhead
-	 * unnecessarily.
-	 */
 	objcg = get_obj_cgroup_from_folio(folio);
 	may_zswap = !objcg || obj_cgroup_may_zswap(objcg);
 	if (objcg)
@@ -2193,12 +2205,14 @@ int folio_alloc_swap(struct folio *folio)
 	unsigned int order = folio_order(folio);
 	unsigned short memcg_id;
 	unsigned int size = 1 << order;
-	bool may_vswap;
+	bool may_zswap;
 
 	VM_BUG_ON_FOLIO(!folio_test_locked(folio), folio);
 	VM_BUG_ON_FOLIO(!folio_test_uptodate(folio), folio);
 
-	may_vswap = folio_may_vswap(folio);
+	if (!vswap_is_enabled())
+		return -ENOSPC;
+	may_zswap = folio_may_zswap(folio);
 
 	if (order) {
 		/*
@@ -2218,8 +2232,7 @@ int folio_alloc_swap(struct folio *folio)
 		}
 	}
 
-	if (!may_vswap || !vswap_alloc(folio))
-		folio_alloc_phys_swap(folio);
+	vswap_alloc(folio);
 
 	/*
 	 * Need to call this even if allocation failed, for MEMCG_SWAP_FAIL.
@@ -2227,27 +2240,25 @@ int folio_alloc_swap(struct folio *folio)
 	 * folio_realloc_swap() charges it once backing is allocated.
 	 */
 	memcg_id = mem_cgroup_swap_get(folio);
-	if (memcg_id) {
-		if (!is_vswap_entry(folio->swap) &&
-		    unlikely(mem_cgroup_swap_charge(memcg_id, size))) {
-			mem_cgroup_swap_put(memcg_id, size, false);
-			swap_cache_del_folio(folio);
-		} else {
-			mem_cgroup_swap_record(folio, memcg_id);
-		}
-	}
+	if (memcg_id)
+		mem_cgroup_swap_record(folio, memcg_id);
 
 	if (unlikely(!folio_test_swapcache(folio)))
 		goto failed;
 
+	/* Reserve disk-only backing here so large allocation failures can split. */
+	if (!may_zswap && !folio_realloc_swap(folio).val) {
+		swap_cache_del_folio(folio);
+		goto failed;
+	}
+
 	return 0;
 
 failed:
-	if (get_nr_swap_pages() <= 0 && !may_vswap)
+	if (!may_zswap && get_nr_swap_pages() <= 0)
 		return -ENOSPC;
-	if (!may_vswap && mem_cgroup_get_folio_swap_margin(folio) <= 0)
+	if (!may_zswap && mem_cgroup_get_folio_swap_margin(folio) <= 0)
 		return -ENOMEM;
-
 	return order ? -E2BIG : -ENOMEM;
 }
 
@@ -4054,6 +4065,24 @@ static void flush_percpu_swap_cluster(struct swap_info_struct *si)
 }
 
 
+static int swapoff_check_commit(struct swap_info_struct *si)
+{
+	long capacity = vswap_capacity_in_pages();
+	long pages;
+	int ret;
+
+	if (!capacity)
+		return 0;
+	pages = min(total_swap_pages, capacity) -
+		min(total_swap_pages - (long)si->pages, capacity);
+	if (!pages)
+		return 0;
+	ret = security_vm_enough_memory_mm(current->mm, pages);
+	if (!ret)
+		vm_unacct_memory(pages);
+	return ret;
+}
+
 SYSCALL_DEFINE1(swapoff, const char __user *, specialfile)
 {
 	struct swap_info_struct *p = NULL;
@@ -4097,10 +4126,8 @@ SYSCALL_DEFINE1(swapoff, const char __user *, specialfile)
 		goto out_dput;
 	}
 
-	if (!security_vm_enough_memory_mm(current->mm, p->pages))
-		vm_unacct_memory(p->pages);
-	else {
-		err = -ENOMEM;
+	err = swapoff_check_commit(p);
+	if (err) {
 		spin_unlock(&swap_lock);
 		goto out_dput;
 	}
@@ -4978,16 +5005,19 @@ subsys_initcall(swapfile_init);
 struct swap_info_struct *vswap_si;
 DEFINE_STATIC_KEY_FALSE(vswap_key);
 
-static bool vswap_enabled_early __initdata = IS_ENABLED(CONFIG_VSWAP_DEFAULT_ON);
+/* vswap does no IO on its own. */
+static const struct swap_ops vswap_ops = { };
 
-static int __init early_vswap(char *buf)
+long vswap_capacity_in_pages(void)
 {
-	return kstrtobool(buf, &vswap_enabled_early);
-}
-early_param("vswap", early_vswap);
+	struct swap_info_struct *si;
 
-/* vswap does no IO on its own. */
-static const struct swap_ops vswap_ops = { };
+	if (!vswap_is_enabled())
+		return 0;
+	/* Pairs with publication in vswap_init(), before allocation is enabled. */
+	si = smp_load_acquire(&vswap_si);
+	return si->pages;
+}
 
 unsigned long vswap_usage_in_pages(void)
 {
@@ -5016,12 +5046,9 @@ static int __init vswap_init(void)
 	unsigned long maxpages;
 	int err;
 
-	if (!vswap_enabled_early)
-		return 0;
-
 	si = alloc_swap_info();
 	if (IS_ERR(si)) {
-		pr_warn("vswap: alloc_swap_info failed (%ld); vswap disabled, swapout falls back to direct physical swap\n",
+		pr_warn("vswap: alloc_swap_info failed (%ld); ordinary swapping is disabled\n",
 			PTR_ERR(si));
 		return 0;
 	}
@@ -5055,7 +5082,7 @@ static int __init vswap_init(void)
 	enable_swap_info(si);
 	mutex_unlock(&swapon_mutex);
 
-	vswap_si = si;
+	smp_store_release(&vswap_si, si);
 
 	root = debugfs_create_dir("vswap", NULL);
 	debugfs_create_file("used", 0444, root, NULL, &vswap_used_fops);
@@ -5069,7 +5096,7 @@ static int __init vswap_init(void)
 	return 0;
 
 fail:
-	pr_warn("vswap: setup_swap_clusters_info failed (%d); vswap disabled, swapout falls back to direct physical swap\n",
+	pr_warn("vswap: setup_swap_clusters_info failed (%d); ordinary swapping is disabled\n",
 		err);
 	spin_lock(&swap_lock);
 	si->flags = 0;
diff --git a/mm/util.c b/mm/util.c
index 47c4cf7400cf..d0dbe4de593f 100644
--- a/mm/util.c
+++ b/mm/util.c
@@ -924,7 +924,7 @@ unsigned long vm_commit_limit(void)
 	else
 		allowed = ((totalram_pages() - hugetlb_total_pages())
 			   * sysctl_overcommit_ratio / 100);
-	allowed += total_swap_pages;
+	allowed += min(total_swap_pages, vswap_capacity_in_pages());
 
 	return allowed;
 }
@@ -954,6 +954,23 @@ unsigned long vm_memory_committed(void)
 }
 EXPORT_SYMBOL_GPL(vm_memory_committed);
 
+static long vm_overcommit_guess_limit(void)
+{
+	long capacity = vswap_capacity_in_pages();
+	long swap_pages = total_swap_pages;
+
+	/*
+	 * With no physical swap the bound
+	 * would collapse to RAM alone even though zswap can absorb
+	 * more. Compression swap is backed by memory, so budget a 3x
+	 * compression ratio, typical of most workloads. Anything that
+	 * compresses better can use OVERCOMMIT_ALWAYS.
+	 */
+	if (capacity && zswap_is_enabled())
+		swap_pages += 2 * totalram_pages();
+	return totalram_pages() + min(swap_pages, capacity);
+}
+
 /*
  * Check that a process has enough memory to allocate a new virtual
  * mapping. 0 means there is enough memory for the allocation to
@@ -984,17 +1001,7 @@ int __vm_enough_memory(const struct mm_struct *mm, long pages, int cap_sys_admin
 		return 0;
 
 	if (sysctl_overcommit_memory == OVERCOMMIT_GUESS) {
-		allowed = totalram_pages() + total_swap_pages;
-		/*
-		 * Vswap is in neither term, so with no swapfile the bound
-		 * would collapse to RAM alone even though zswap can absorb
-		 * more. Compression swap is backed by memory, so budget a 3x
-		 * compression ratio, typical of most workloads. Anything that
-		 * compresses better can use OVERCOMMIT_ALWAYS.
-		 */
-		if (vswap_is_enabled() && zswap_is_enabled())
-			allowed += 2 * totalram_pages();
-		if (pages > allowed)
+		if (pages > vm_overcommit_guess_limit())
 			goto error;
 		return 0;
 	}
diff --git a/mm/vmscan.c b/mm/vmscan.c
index 77aefadc24f9..42ab70acdf5c 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -299,26 +299,9 @@ static inline bool can_reclaim_anon_pages(struct mem_cgroup *memcg,
 					  int nid,
 					  struct scan_control *sc)
 {
-	if (memcg == NULL) {
-		/*
-		 * For non-memcg reclaim, is there space in any swap device?
-		 * vswap does not contribute to nr_swap_pages. And under
-		 * GFP_NOIO, is there enough swapcached anon to make scanning
-		 * anon worthwhile?
-		 */
-		if ((get_nr_swap_pages() > 0 ||
-		     (vswap_is_enabled() && zswap_is_enabled())) &&
-		    !reclaimable_anon_is_low(memcg, nid, sc))
-			return true;
-	} else {
-		/*
-		 * Is the memcg below its swap limit, and under GFP_NOIO does
-		 * it have enough swapcached anon to make scanning worthwhile?
-		 */
-		if (mem_cgroup_can_swap(memcg, 1) &&
-		    !reclaimable_anon_is_low(memcg, nid, sc))
-			return true;
-	}
+	if (mem_cgroup_can_swap(memcg, 1) &&
+	    !reclaimable_anon_is_low(memcg, nid, sc))
+		return true;
 
 	/*
 	 * The page can not be swapped.
@@ -2754,7 +2737,7 @@ static bool can_age_anon_pages(struct lruvec *lruvec,
 			       struct scan_control *sc)
 {
 	/* Aging the anon LRU is valuable if swap is present: */
-	if (total_swap_pages > 0 || (vswap_is_enabled() && zswap_is_enabled()))
+	if (vswap_is_enabled() && (total_swap_pages > 0 || zswap_is_enabled()))
 		return true;
 
 	/* Also valuable if anon pages can be demoted: */
diff --git a/mm/vswap.h b/mm/vswap.h
index 72b43897faae..c02aa8f6da57 100644
--- a/mm/vswap.h
+++ b/mm/vswap.h
@@ -29,6 +29,8 @@ enum vswap_backing_type {
 #include "swap_table.h"
 DECLARE_STATIC_KEY_FALSE(vswap_key);
 
+long vswap_capacity_in_pages(void);
+
 /*
  * Only true once vswap_init() has published vswap_si, so callers never
  * see the device half built.
@@ -372,6 +374,11 @@ static inline void vswap_cluster_free_vtable(struct swap_cluster_info *ci)
 
 #else /* !CONFIG_SWAP */
 
+static inline long vswap_capacity_in_pages(void)
+{
+	return 0;
+}
+
 static inline bool vswap_is_enabled(void)
 {
 	return false;
diff --git a/mm/zswap.c b/mm/zswap.c
index f1f0fdf3945d..bab1d52aa24c 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -1217,9 +1217,6 @@ static int zswap_writeback_entry(struct swap_io_ctx *ctx,
 * shrinker functions
 **********************************/
 /*
- * With vswap disabled, all zswap entries use directly mapped physical swap
- * entries. With vswap enabled, such entries are rare.
- *
  * A zswap-backed vswap entry needs physical swap capacity for writeback
  * and cgroup swap margin where applicable. @memcg may be NULL to check
  * device capacity alone.
-- 
2.53.1-Meta


