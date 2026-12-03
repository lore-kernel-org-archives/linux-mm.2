Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DA0EC606A6B6
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 22:01:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g+ZyrZQF
Received: by kanga.kvack.org (Postfix)
	id 9E68A6B05BF; Thu,  3 Dec 2026 17:00:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9BE516B05C0; Thu,  3 Dec 2026 17:00:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8ADC86B05C1; Thu,  3 Dec 2026 17:00:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5F0E06B05BF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:00:44 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 598F2A55B6
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:00:43 +0000 (UTC)
X-FDA: 85504041966.04.498A3F6
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	by imf13.hostedemail.com (Postfix) with ESMTP id 8918A20007
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:00:41 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=g+ZyrZQF;
	spf=pass (imf13.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.128.171 as permitted sender) smtp.mailfrom=nphamcs@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796335241;
	b=kQdY2g3l0b4RZ+6B3u1VWPVHu/6Mq1AgMBYeOF5yMMe3RncUB1WoaTXtgNPRlBOenmfsEE
	KF3Cjy+UV/gFHAe77pYyMsQWCiEe1oPCT6+ZURP4xHk6EnEdfbU074IJ3hJOR4R7tRi2Se
	koeTlt/DkW7AJ6gUauxjFxd+v8PuUfE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796335241;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mcLp9JyOWTk9m43m3GAxe2W56iWkpAkSGfC34KOlVLE=;
	b=QM795oSxmijuruSIMPQAilzeGFmg0dKafjq9ZOpXstF6iY7YyRPtAb8OWzNVTLD5svvaer
	njEKbq3L6IkhOCABhwmo9vk5MZ0dqog+W472KfiEZxjVQBjMqvZnMuHQxKKmN3feBiRrQZ
	+ec4EqpZKw5jA7U4KQsl6GNWQY77Aoo=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=g+ZyrZQF;
	spf=pass (imf13.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.128.171 as permitted sender) smtp.mailfrom=nphamcs@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b4fb5d96b3so5353417b3.1
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 14:00:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796335241; x=1796940041; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mcLp9JyOWTk9m43m3GAxe2W56iWkpAkSGfC34KOlVLE=;
        b=g+ZyrZQFH9HhmNTx53kW4ZVfwmZZSTohMkklOaBWVqSM6fVcrQM7SFHNiLc0OqpHDz
         OFgnstEYPCFp6FZRMstYzeqAhvsnBgaAWKHF6RUTvkerOgPEP6fcc1kqTo2wWV1kWwKA
         8kAr5vBIJHhb3YRPasIqwiNf0mMCQvuNIH/T8Kw/1FKJQ5aUsXEfJnovU3yOaWFvN0pt
         7auUJbrSkOuw9owRexzz0JIlUDWPkfdTysYAGhx4ZaafoFGVXh23WlnvTIkYsUatdvj8
         pw4kpR9k5oObT28QTQmv6K1gu7K1IZLyG2hDSV2AZHLlHuPs1Tju2Mvkzn9tvjKRgGua
         YAzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796335241; x=1796940041;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mcLp9JyOWTk9m43m3GAxe2W56iWkpAkSGfC34KOlVLE=;
        b=eYk+nDBkrTMTd32ejaFKtYce4T+xUt9a8GM4gSLHikHYfi7BCc5Lpp8EihNpL2e3BT
         LUJRew/diN5pA4r20qbQ6szibddlv7ReNb8sXHPZjHv3u55T2L2wcA7OaCWrPTXK2Oui
         jVDAvlXm6Map/Py8rOhlOqzuhbc8B0MTH6wJoXl4ojsL3DH89fTsBVj9DWcNB0J95cUu
         l5NwNLDYUfZpD3H2fcU+u2rqb4q1tzlh53f6GyuSrMIo3nRROH2I1VeZDH4m5n3Fwjpx
         Xvxj+fD/ba1dDS1xG6jgnBcRDB/E565fLLi3i3LlOnecVfU7f9r5+p94Z6AK+LUZpWQq
         wP0g==
X-Gm-Message-State: APuU4Z+MLkE8A3Z0DbPUROvFPeyI7NuVzndrJDCeK44jyTBoYV1guJ1S
	VfTpz0RQWgtt/P0aUOMH189tafCKJcyP8w0BCkf4UskuN+9lXpTAF3nSkh91P8KR
X-Gm-Gg: AZFdTZf4CKwQ30vgh05dd7PpMrtHXbnaPxY5jTlkyvKAIBVFiU11MeOY3ci/MsKGd+f
	aWwDmx8sywVrMmR9t7Qs5HJ9mT9KTR952ctXi7ID2/EXOjDEbWAVCyA8uUnHFP91/OLXQMOYS3R
	YzLre3uzwIZo27JxPIAsJ0ZoRm6G1xMdnsljJt1dZHhMkQX8vcYCSB5NZbSNCdtN9NdnAXCXU/W
	ndbo/ynjrIQFDeCEQPAtXpfITuyOGortcBpxBjKU8D+GFQipFuNGMKxhu4Ao1L029FYtJqB9e3f
	6OKa/AbM/lJhOEQzNv882HMAXMYv+fsF7nVQJu+LWukVTbBKD5FCBp+w7Ceyujeo8MGRQ7A5RDY
	XxxzVx48iJdUQsUCgYRoznpH1eDW8zAnx5clIRKw+YIhL4xano0l58qpIWOdRXmzwfsq5FUazXr
	LBbWUqvwjT4drh/8F15sfnwRAOKOrepoYHiQ+IKe4/ITt9DHhhlsjio+iiAXxkcgbYitDfy3/JG
	rcH4z/P6WBphHTXszTPJi9Qjt7xiztIk8JWsRm6mBn1Te5NzqeAsIgKr1wZJ40jwLXCWU8WnG9m
	82qgpnBt61ulQH68B4v58JhxJo3lKt+ho/TsyDHR5XatOEEHUTjU/rI2qEuNbuVxqWIlJ2/laOg
	kzE7CDNqAHjXXISOmYH+KsXkVQWLwHsYOmIax
X-Received: by 2002:a05:690c:498f:b0:8b5:3360:f29f with SMTP id 00721157ae682-8b5f5d182e1mr18895357b3.14.1796335240329;
        Thu, 03 Dec 2026 14:00:40 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:3::])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660e183acsm959807b3.45.2026.12.03.14.00.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 14:00:39 -0800 (PST)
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
Subject: [PATCH v7 15/20] mm, swap: add vmstat and memcg counters for vswap
Date: Thu,  3 Dec 2026 14:00:05 -0800
Message-ID: <20261203220010.1302207-16-nphamcs@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261203220010.1302207-1-nphamcs@gmail.com>
References: <20261203220010.1302207-1-nphamcs@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 8918A20007
X-Stat-Signature: euau91ek1fyisorpfbm8wbshpmt9jewe
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796335241-625210
X-HE-Meta: U2FsdGVkX18LLdcolpZpZsHXafVMzIHryOAozj6l+eWsuDyFcxPTbaOdoZOZDqkTtds43D3EHiHF2VTpZhvKAd2f9xYwoBJ9IS3/AXGswqKXJWm1iBWks1lzbOrLMbXsm0kJivYaY3LNrJownKWDjaZSZUX4FVNqwzeOr0ynx3tJJTyWCw5X457n7pNk9yfW3p/VgcGNlS9OBDpD3sHgdgS4Sf0qn9wtKE43I1gwOVhhDXguBfb7mU+/UK1JXRDPmbchl8qUUxaYjQn7n+ybQ1cJZkA5dWNT6pD/1BSaQnb75gwl6BYe3Fwtuw7dvqJkbuVxReaLsagd2DbwaV9O/AKBN043dYRYbDFJ3CGpUNQk/D+ow4vSBrnD2cH/MfQ9i1pOg7AgQgBA1IIcv3MTnZq1yBsac5jfGtWI9gTeIn6wbFy7araTzztL3SzTfhmVLdPCC6kw5F4TAlrBMs5NOnvxUUao7auNrAJ4jzc1MVR4f4NMCVI7nTrBZzLEgvOK3B9cLhNVb7R19OIDt7fCebSoUSA979lrINdXRq2aDUWV3QoH1BKp742wwA68WmMndbQ2flnKgW/LjsqAszZ32cVpk7q3hsOfd1t5Cm40f7lEe7h0AcOcf4pPMpgOCcpq7Lc/MzxXX1Iu2efknv1yw+FRnuup+lwcX1NaWMIJFtn2fUnlZG0AHoIfX9EY2h3DexpYuS+6G/FnZxHFxMLDYSjbwppJoszFXhSULCO2ul3UjucdKHCTaUyNeUutbb37OB/HP4Cwb0S3enLgSjvUz/iH5g38XoRiDJGh+RjkKNhB9AtoCOjnFTg9M+5R+o4T7WWVhfXhHiC5Fn9wsF3sxBRHiCjdRsqtB9o0yrvf0TMFQUIt4Ez+/wTtHSg5t+ncWvY1ORPxzdZVi+flZb+QeLZ62ruYubjy9BUnWzN2cmv0x1jPy08wPaSo9Mp8DdMuH2ppN9wuEniwCsD84rF
 oMKOc3NZ
 8RsS7zHVXqhWR3biBRSlhmUnvIPPkXbIylQ3tDzvMWiQVdYSbK7y/gQhCOBzTaLuSFFWbB+r2+ncULqkRWzoro2pLaLOHcvNGKeBFDl8o/pGsnjpjgYwGpB7NerHf2ztUWXmlBvqjcuPijKVlTBRYXeNCFONWrp8Sz9DzmvLPRLmnru5dSIixVDoxC2w16pLr49fAD8BbjWNbR4SNlb6UILiO5FVXF46m7q3zR2d8EEQpWpzWQhi0l60UMqy6nzZpvr+iGzRuw2NbJGO66ZOqH2csBGElyhb3vQE09jfAqblJep89nZxAevt37n4eS9JmiJodESLqqcKIJWEiFguV6t+D5Y3+3gvlr8IMa8Vommpuu3c08Ev84ixIwruPfA6qoua0+dfe78euOd5qW3GEPLahlaTqLZnVgTK0HIb43pZ3xQLVERaXLh1DTE2imrfK7UnMEwk3/a6xFC6vuZS+1iVQNhuIjsXQ167v3DTuzeM+R8j6W1T4vUTAJo8pYBF5sIRrYBhdy+nMZhpUaCcrhuPKWiBBrV1r+jjgkDFd021t9EqeN7DQiyrwIPKyoWB1QDRIvlJh56VxwtTnOC2gD7M12LKA2iOR9FoPgWdbHHni3jq2m/LiZGzfbZeRzLxEsoPwP1DiXp03FX7PQf0lY4I1pH7UGu6dJAI9CllQ1XuRdRamtYepzITm0JQRRvebX/feHYAlLalAGk0pP6E+NRxX9ZomjkxpP8YzKH1J3cMSF6v4aFkyXwqr5g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add nr_vswap to /proc/vmstat and vswap to cgroup's memory.stat to report
virtual swap usage.

These counters help diagnose swapping issues. Userspace can also use
vswap as a component of a workload's logical memory footprint when
making policy decisions.

Count cgroup virtual slots while they hold the owner ID. Restore the
statistic with that owner when failed writeback rolls back a swap-in.

Suggested-by: Johannes Weiner <hannes@cmpxchg.org>
Signed-off-by: Nhat Pham <nphamcs@gmail.com>
---
 .../admin-guide/cgroup-v1/memory.rst          |  1 +
 Documentation/admin-guide/cgroup-v2.rst       |  3 +++
 include/linux/memcontrol.h                    |  1 +
 include/linux/swap.h                          | 10 ++++----
 include/linux/vmstat.h                        |  3 +++
 mm/memcontrol-v1.c                            |  5 +++-
 mm/memcontrol.c                               | 24 +++++++++++++++++--
 mm/swapfile.c                                 |  9 +++++--
 mm/vmstat.c                                   |  6 +++++
 9 files changed, 53 insertions(+), 9 deletions(-)

diff --git a/Documentation/admin-guide/cgroup-v1/memory.rst b/Documentation/admin-guide/cgroup-v1/memory.rst
index 7d2a44af52c9..732b379f2612 100644
--- a/Documentation/admin-guide/cgroup-v1/memory.rst
+++ b/Documentation/admin-guide/cgroup-v1/memory.rst
@@ -555,6 +555,7 @@ memory.stat file includes following statistics:
                     cgroup.
     swap            # of bytes of swap usage
     swapcached      # of bytes of swap cached in memory
+    vswap           # of bytes of virtual swap usage
     dirty           # of bytes that are waiting to get written back to the disk.
     writeback       # of bytes of file/anon cache that are queued for syncing to
                     disk.
diff --git a/Documentation/admin-guide/cgroup-v2.rst b/Documentation/admin-guide/cgroup-v2.rst
index cd965ddeaf9e..b17789de7557 100644
--- a/Documentation/admin-guide/cgroup-v2.rst
+++ b/Documentation/admin-guide/cgroup-v2.rst
@@ -1633,6 +1633,9 @@ The following nested keys are defined.
 		against memory usage, and against swap usage when the swap
 		entry has physical backing.
 
+	  vswap
+		Amount of virtual swap usage.
+
 	  anon_thp
 		Amount of memory used in anonymous mappings backed by
 		transparent hugepages
diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
index 338406969510..3b43f20c9005 100644
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ -41,6 +41,7 @@ enum memcg_stat_item {
 	MEMCG_ZSWAP_B,
 	MEMCG_ZSWAPPED,
 	MEMCG_ZSWAP_INCOMP,
+	MEMCG_VSWAP,
 	MEMCG_NR_STAT,
 };
 
diff --git a/include/linux/swap.h b/include/linux/swap.h
index ae2676627b07..ae635d5d0bab 100644
--- a/include/linux/swap.h
+++ b/include/linux/swap.h
@@ -371,6 +371,7 @@ bool current_is_kswapd(void);
 
 #ifdef CONFIG_SWAP
 bool mem_cgroup_can_vswap(struct mem_cgroup *memcg);
+unsigned long vswap_usage_in_pages(void);
 
 int add_swap_extent(struct swap_info_struct *sis, unsigned long start_page,
 		unsigned long nr_pages, sector_t start_block);
@@ -578,13 +579,14 @@ static inline void mem_cgroup_dir_phys_swap_free(unsigned short id,
 	__mem_cgroup_dir_phys_swap_free(id, nr_pages);
 }
 
-void __mem_cgroup_swap_put(unsigned short id, unsigned int nr_pages);
+void __mem_cgroup_swap_put(unsigned short id, unsigned int nr_pages,
+			   bool is_vswap);
 static inline void mem_cgroup_swap_put(unsigned short id,
-				       unsigned int nr_pages)
+				       unsigned int nr_pages, bool is_vswap)
 {
 	if (mem_cgroup_disabled())
 		return;
-	__mem_cgroup_swap_put(id, nr_pages);
+	__mem_cgroup_swap_put(id, nr_pages, is_vswap);
 }
 
 long mem_cgroup_get_folio_swap_margin(const struct folio *folio);
@@ -618,7 +620,7 @@ static inline void mem_cgroup_dir_phys_swap_free(unsigned short id,
 }
 
 static inline void mem_cgroup_swap_put(unsigned short id,
-				       unsigned int nr_pages)
+				       unsigned int nr_pages, bool is_vswap)
 {
 }
 
diff --git a/include/linux/vmstat.h b/include/linux/vmstat.h
index 9df3587a2968..93f0e4a5f076 100644
--- a/include/linux/vmstat.h
+++ b/include/linux/vmstat.h
@@ -33,6 +33,9 @@ enum vm_stat_item {
 	NR_DIRTY_BG_THRESHOLD,
 	NR_MEMMAP_PAGES,	/* page metadata allocated through buddy allocator */
 	NR_MEMMAP_BOOT_PAGES,	/* page metadata allocated through boot allocator */
+#ifdef CONFIG_SWAP
+	NR_VSWAP,		/* pages occupying a virtual swap slot */
+#endif
 	NR_VM_STAT_ITEMS,
 };
 
diff --git a/mm/memcontrol-v1.c b/mm/memcontrol-v1.c
index eb61ab797c38..1a55c168c3eb 100644
--- a/mm/memcontrol-v1.c
+++ b/mm/memcontrol-v1.c
@@ -305,6 +305,7 @@ void __memcg1_swapout(struct folio *folio, struct swap_cluster_info *ci)
 	private_id = mem_cgroup_private_id_get(memcg, nr_entries);
 	nr_swapfile = nr_entries;
 	if (is_vswap_entry(folio->swap)) {
+		mod_memcg_state(memcg, MEMCG_VSWAP, nr_entries);
 		nr_swapfile = 0;
 		ci_dyn = container_of(ci, struct swap_cluster_info_dynamic, ci);
 		for (i = start; i < start + nr_entries; i++)
@@ -399,7 +400,7 @@ void memcg1_swapin(struct folio *folio)
 		return;
 	if (is_vswap) {
 		mem_cgroup_swap_uncharge(id, nr_pages, nr_swapfile);
-		mem_cgroup_swap_put(id, nr_pages);
+		mem_cgroup_swap_put(id, nr_pages, true);
 	} else {
 		mem_cgroup_dir_phys_swap_free(id, nr_pages);
 	}
@@ -1868,6 +1869,7 @@ static const unsigned int memcg1_stats[] = {
 #ifdef CONFIG_SWAP
 	MEMCG_SWAP,
 	NR_SWAPCACHE,
+	MEMCG_VSWAP,
 #endif
 };
 
@@ -1886,6 +1888,7 @@ static const char *const memcg1_stat_names[] = {
 #ifdef CONFIG_SWAP
 	"swap",
 	"swapcached",
+	"vswap",
 #endif
 };
 
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 571f375b2e7f..5811ad3889df 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -458,6 +458,9 @@ static const unsigned int memcg_stat_items[] = {
 	MEMCG_ZSWAP_B,
 	MEMCG_ZSWAPPED,
 	MEMCG_ZSWAP_INCOMP,
+#ifdef CONFIG_SWAP
+	MEMCG_VSWAP,
+#endif
 };
 
 #define NR_MEMCG_NODE_STAT_ITEMS ARRAY_SIZE(memcg_node_stat_items)
@@ -1620,6 +1623,7 @@ static const struct memory_stat memory_stats[] = {
 	{ "file_writeback",		NR_WRITEBACK			},
 #ifdef CONFIG_SWAP
 	{ "swapcached",			NR_SWAPCACHE			},
+	{ "vswap",			MEMCG_VSWAP			},
 #endif
 #ifdef CONFIG_TRANSPARENT_HUGEPAGE
 	{ "anon_thp",			NR_ANON_THPS			},
@@ -6088,6 +6092,8 @@ void memcg1_swapin_abort(struct folio *folio, struct swap_cluster_info *ci)
 		page_counter_charge(&memcg->memsw, nr);
 	if (nr_swapfile)
 		mod_memcg_state(memcg, MEMCG_SWAP, nr_swapfile);
+	if (is_vswap_entry(folio->swap))
+		mod_memcg_state(memcg, MEMCG_VSWAP, nr);
 
 	for (i = start; i < end; i++)
 		if (__swp_tb_get_count(__swap_table_get(ci, i)))
@@ -6110,6 +6116,7 @@ unsigned short __mem_cgroup_swap_get(struct folio *folio)
 	unsigned int nr_pages = folio_nr_pages(folio);
 	struct mem_cgroup *memcg;
 	struct obj_cgroup *objcg;
+	unsigned short id;
 
 	if (do_memsw_account())
 		return 0;
@@ -6126,7 +6133,12 @@ unsigned short __mem_cgroup_swap_get(struct folio *folio)
 		return 0;
 	}
 
-	return mem_cgroup_private_id_get(memcg, nr_pages);
+	id = mem_cgroup_private_id_get(memcg, nr_pages);
+	if (is_vswap_entry(folio->swap)) {
+		memcg = obj_cgroup_memcg(obj_cgroup_from_private_id(id));
+		mod_memcg_state(memcg, MEMCG_VSWAP, nr_pages);
+	}
+	return id;
 }
 
 /**
@@ -6266,10 +6278,18 @@ void __mem_cgroup_swap_uncharge(unsigned short id, unsigned int nr_pages,
  * __mem_cgroup_swap_put - drop the private ID refs taken for swap slots
  * @id: the pinned private ID
  * @nr_pages: number of refs to drop
+ * @is_vswap: release virtual-swap accounting along with the refs
  */
-void __mem_cgroup_swap_put(unsigned short id, unsigned int nr_pages)
+void __mem_cgroup_swap_put(unsigned short id, unsigned int nr_pages,
+			   bool is_vswap)
 {
+	struct mem_cgroup *memcg;
+
 	guard(rcu)();
+	if (is_vswap) {
+		memcg = obj_cgroup_memcg(obj_cgroup_from_private_id(id));
+		mod_memcg_state(memcg, MEMCG_VSWAP, -nr_pages);
+	}
 	mem_cgroup_private_id_put(id, nr_pages);
 }
 
diff --git a/mm/swapfile.c b/mm/swapfile.c
index 30c1eed8adfe..b0865d617512 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -2230,7 +2230,7 @@ int folio_alloc_swap(struct folio *folio)
 	if (memcg_id) {
 		if (!is_vswap_entry(folio->swap) &&
 		    unlikely(mem_cgroup_swap_charge(memcg_id, size))) {
-			mem_cgroup_swap_put(memcg_id, size);
+			mem_cgroup_swap_put(memcg_id, size, false);
 			swap_cache_del_folio(folio);
 		} else {
 			mem_cgroup_swap_record(folio, memcg_id);
@@ -2704,7 +2704,7 @@ static void __swap_cluster_free_phys_backing(struct swap_info_struct *psi,
 static void memcg_swap_free(unsigned short id, unsigned int nr, bool is_vswap)
 {
 	if (is_vswap)
-		mem_cgroup_swap_put(id, nr);
+		mem_cgroup_swap_put(id, nr, true);
 	else
 		mem_cgroup_dir_phys_swap_free(id, nr);
 }
@@ -4989,6 +4989,11 @@ early_param("vswap", early_vswap);
 /* vswap does no IO on its own. */
 static const struct swap_ops vswap_ops = { };
 
+unsigned long vswap_usage_in_pages(void)
+{
+	return vswap_is_enabled() ? swap_usage_in_pages(vswap_si) : 0;
+}
+
 static int vswap_used_get(void *data, u64 *val)
 {
 	*val = swap_usage_in_pages(vswap_si);
diff --git a/mm/vmstat.c b/mm/vmstat.c
index c6beac6be2bc..73fcd38e09d7 100644
--- a/mm/vmstat.c
+++ b/mm/vmstat.c
@@ -1320,6 +1320,9 @@ const char * const vmstat_text[] = {
 	[I(NR_DIRTY_BG_THRESHOLD)]		= "nr_dirty_background_threshold",
 	[I(NR_MEMMAP_PAGES)]			= "nr_memmap_pages",
 	[I(NR_MEMMAP_BOOT_PAGES)]		= "nr_memmap_boot_pages",
+#ifdef CONFIG_SWAP
+	[I(NR_VSWAP)]				= "nr_vswap",
+#endif
 #undef I
 
 #if defined(CONFIG_VM_EVENT_COUNTERS)
@@ -1936,6 +1939,9 @@ static void *vmstat_start(struct seq_file *m, loff_t *pos)
 			    v + NR_DIRTY_THRESHOLD);
 	v[NR_MEMMAP_PAGES] = atomic_long_read(&nr_memmap_pages);
 	v[NR_MEMMAP_BOOT_PAGES] = atomic_long_read(&nr_memmap_boot_pages);
+#ifdef CONFIG_SWAP
+	v[NR_VSWAP] = vswap_usage_in_pages();
+#endif
 	v += NR_VM_STAT_ITEMS;
 
 #ifdef CONFIG_VM_EVENT_COUNTERS
-- 
2.53.1-Meta


