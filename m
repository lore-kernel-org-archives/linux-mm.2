Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BD5CE606A33A
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 22:00:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g/8GXGYd
Received: by kanga.kvack.org (Postfix)
	id E2C4C6B05BA; Thu,  3 Dec 2026 17:00:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E02896B05BB; Thu,  3 Dec 2026 17:00:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D18886B05BC; Thu,  3 Dec 2026 17:00:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8D9566B05BA
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:00:29 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 7E55514019A
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:00:23 +0000 (UTC)
X-FDA: 85504041126.18.99D7142
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	by imf15.hostedemail.com (Postfix) with ESMTP id 8BDEBA0016
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:00:21 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="g/8GXGYd";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf15.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.128.172 as permitted sender) smtp.mailfrom=nphamcs@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796335221;
	b=iPQWAMFlizkj+Au86szNlL3Vrj70nRupCxiOEx20My+2rZWG8JZNsmEbbcOK3fgS1XhuXn
	BEVM5xa3ZzEGKbiowYAg+qUgPOfcS6lmULRxu+QJj99FKPQAplJbydnEE5E5e6on6G/t8i
	5h9w9AgVY2F9Hn7Xg+cRpX9cGzSLi+w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796335221;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Xu2m9EQvnNuXoUj+o8hs+pPH1MXlfFZTwWe4F6NHtPw=;
	b=6oWtBNdeIuN5PjZuPncP+ajIfofHr3Xl1KqWRlPBgFFh7g1To7vSM8iNWa52yaZzVipXmr
	LY48mTrov0FjhjYFAtTunl42xNS8AO9oqNK4w65JwWDEgk24KPKgeOrwy8xTOlhkBGmWFp
	/cCuGbyLT1Dcy4waRIj4fwS296XvKAM=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="g/8GXGYd";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf15.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.128.172 as permitted sender) smtp.mailfrom=nphamcs@gmail.com
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b4d26094beso2591807b3.1
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 14:00:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796335221; x=1796940021; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xu2m9EQvnNuXoUj+o8hs+pPH1MXlfFZTwWe4F6NHtPw=;
        b=g/8GXGYdr6W1a70tXutqaDQhnDXs/ETABPvjS1ZAusu2MIlhROgvD02Ba+NXFVyKNm
         4DepDLO2EpyzupW57B+P9LCJFCOs9Q8V5klR8jPdwPzICpsmsp52fmoGesdCMFvagvRR
         ki9UAVYlPfmhkguIfzIF+eTuQ892XjjLh/qfdLxucZeDdSvBE3z+qlTcHP7BNIUWTyne
         YaJseFLjrxRaS0QjxEylrrS+zquRmOkLW8kv41NWjdq+k7Ap3ohMsOrHyHrNei2nk8MC
         sX4Qm39YhHj+UExV9gWO3DrEggLRaDyWz/f2R/OBYruqa5pg1e112+T2l4eQgtpM1uf6
         Vslg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796335221; x=1796940021;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xu2m9EQvnNuXoUj+o8hs+pPH1MXlfFZTwWe4F6NHtPw=;
        b=BNn6bBu+bnf7nDuQZ8MUXffVDHbxEGcT2512VKB97+eBM0Rk3xXYPgfSgwI0dpkPnI
         V6jx2+ka3h5/6AAcgNDSiKL/fZxKLSUS/ALQ5IEntIo2+4qH7ghtmHhGJ1ckSD5rA0KF
         iclVoTFOS1P/91odx/UI8qeCpq0RMrYH+xHlLcCR1bmHfQ6t9dRd1692X/AhYMUrSs8i
         pZ8RR13hDpdPbiNqdhrw6ceYChZFp6snEncsG7G9QS12LLbmUGMVIYRsOwxT4VZMGu5V
         fC9zpSf0sQg5UTuCwLlHTmR07zo/KV10122ZlYsQVoxI3SpRuaf7fXgtBdHNNlXnvIsb
         NE1w==
X-Gm-Message-State: APuU4Z9hcqTAZ4U3irycjoKwsxpFQYGQ2ydV3vJ9cYihEl76lJscDfoE
	wWHQ4nfUG1+DWxmldjaBcFufEO41BEHSHxpd0f0z+auGyFDLH1pBwvlODJSp8+uf
X-Gm-Gg: AZFdTZeS3mXXhi5V3n78z8I77EvDPbEgiXGzfidmm2Tir5oLi1xURgUgbTkDOk3eRLz
	2k1H6QQk4gHjwD+pKBfJaaLhiyKuwIX2BlV3xHKrGuCVYzdhwDZumlgOjAH7h2WRXBQkxOj1Ufe
	bhTq7S++mxbvl2Pyb7cvvf/I4S3r0Cras4HatdalkR0VMLqaaamqkcin1gAYOQcJwVu+fXvzbuH
	ON0VpE5iQ/79t03Jzc54a3lly47jVUnj9383y3Hlnz/XQyv5OklUGRaNPK9ytWwlY0ycUeMg77J
	4c+un87Whxs8lcXXrMdOX+HDDrqNqEjxQcCDouHy5iOAyRYDBkGrHc7c3cJUTrsTZiNM6iW5OY5
	0P10KLm1UcEsmQ+ARduRoY0iU9KivFrs0b6LHnScvYNPHujkD8rdRiaz9SQwXfvLcapsQvJJCcJ
	cBNJLA0ea2jaERjg6CU3UbDxv9W/2RCmsK4paaqXPWmmZsjw+zjqvmeeowW/dZ3lbnOqTwBa8hu
	l6pLQJfEDYrCFMvMERBZaVvbe0WtQdiMxo5kUZp5SCM+zoYY+DbiRJI1dl7gdZWt3L1+rOjr5UV
	oHAn03FGtNRR+2Rny40zxBm6dqWBBJEuR9vhvIT92LtRazjbslhR511SUq6V9ZnFK42+v8utxH6
	eBQ0GmyFMHujOEZea1knBJulOBQjHi0WEe8AsmBVolExExW0+i+XfnjxSUA==
X-Received: by 2002:a05:690c:4cbc:b0:8b3:35d2:c49e with SMTP id 00721157ae682-8b660e157d9mr1273117b3.68.1796335220506;
        Thu, 03 Dec 2026 14:00:20 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:d::])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660dfde4dsm956277b3.40.2026.12.03.14.00.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 14:00:19 -0800 (PST)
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
Subject: [PATCH v7 05/20] mm/swap: return physical entries from the swap allocator
Date: Thu,  3 Dec 2026 13:59:55 -0800
Message-ID: <20261203220010.1302207-6-nphamcs@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261203220010.1302207-1-nphamcs@gmail.com>
References: <20261203220010.1302207-1-nphamcs@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 8BDEBA0016
X-Rspamd-Server: rspam11
X-Stat-Signature: 3typ1nicb5ap8yjsa5beiskkt5ys4ggf
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796335221-412433
X-HE-Meta: U2FsdGVkX18aOr5D7zcnjPJhmAFfDQQBadKIcN56tGuba7WsVzTVZn4kBJl2qi2+pTWCo8csnGA8Wuha4XlkzncOrXZuXQtsa/EBCIyInAR67PRCJkP3R/4aS9utFe673bhcSzJf+3Q4e5adNFuVxDxuBjnQodTAou0oTURTW7hhQgtMTc0oPCWzfEJEk/oYcbLKKsh+JhHa9Wy6NLBjJuCbg4tkzAc2FQGxIilZLgoyj+XttVUuMahmSbZPyHKCc0gy3NMWwxHpfnaFaWyv7w9ioX8lN0aegBakKBoW9krARLOr9mXi8tOP7/WuqORMqPTvIJTynaz1plgIwHZfxU8wMc3TgdMlsqp7upa7SboiNIavQywJNIofWNkDbSVQPMOOq2wns/GBfRNIWy495ZMbPZds+zhokb8DsJe/Q/zMUuRTyiICllAFWB/N1hlNmhX86UE9rdeMbB/GFgGIZZHmZpy9iZgNJjljeFvd/3PpK0I5OHRk4HEIt6/qNbZSlf4t0LstLoFTlr5MF3Bc68iZ7BMB09T/m1hxnez2f9jAHu6hw22LZ6wpUA+2hFN47nmRcJTmFSCNmXlu3yolbmOnN2qwxAXoHYLsn0exTc77neAZN+KTn9tNeNiDT/oNV/BsNkbTZIK8lfjKQSK/4xMyvSck0f5Pv5ndyPETdSjBbL2+DlYhayO/8iZy3u/pi9K4R381E5han2eR98nEmYWLGrA3eBeaKIjGGYzdH2O4rDxNMeMopSQQDJJexY96fjUlGCHa+JLyxune2Qi+x41B/tgU/f02lNg2NXrJ971suC0u/GqNQGxTtKhxGwHM71xhHcMY7/xf6Skt5MmvfuVwQ6hxG9AvhBiJca+owwEZvE83Wi8gu+NfCMVm/1jfifuxX9nWqDpNpXov6O1N6JT3R37RtHpwIGEs7AyvWlHn/qWNluPUp03SeYIis5IhXCCQI32gQQC7TEprCOb
 mCIxjnZp
 WjH6hgK5zWpJ4QxItOXeDs9qqkVJWn6UtUdfp6pquZGD4fetd1ynLIqPU3ULSrz7QVAR2VD9BvEsumiaxZWHx58ts/Di88dsmFk2XFqSCKgCsDlqg2j8mOUS6eoekHUZhrfb9afXtYGRCJbR/YrzsAJIAX/vaBEV+nXA4nwOyW3277BFdhgftlfMK3aY/dev1mhAXaZ93TjM5L3daIainDjoDFUh69Vpv0IVYT3NmpozO83H3NtNhLW9E5b7cdkwqFcstYZ5NeP4lRrcoLf/XfuaowTg5wr4yZGgkKggdyEz5gFKzfUEYPp4HUc68Y/RorhnCa3XnYws5+yFxstdR2gmsRD+HQtpJfmucNsFHKpJas0hAkXDbn8hHBBr9Bj4OUuregU9PC8O5po2Wih63goCiWlW+J1wNnjNG0tXGBxwzoxYajBWOVH1nBkTVdS+y+kL2kDON1fooc8qPRTekUBQHfoSTx5iQ3WzT2/7rOjXx7u++7RPo/xxDr0JDt7xPoHCG5kRNsQmVmJ3lm2iY1P9QKBIsSPwu6ikGII4xrqpks14/Y77j47/zAeAVJmHYVjN55M1BORNIgRwSBU+O2NHI0dEgLG7kxz5sPhhsFWsfCEjIxg3oDDIZa1DpP0giv+sJpL8WzoFhxCQK6SKb6ntOu8tkPJe+v+YrLVxH/dQcjsuCbvI+hQOdSA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The physical allocator reports whether the folio entered swapcache.
A folio that already occupies a virtual entry needs the newly allocated
physical entry, so its swapcache state cannot report the allocation result.

Return the allocated entry from the fast and scanning allocation paths.
Share their existing allocation and discard retry in
folio_alloc_phys_swap(), which the native folio_alloc_swap() path calls
immediately.

Keep cache installation inside __swap_cluster_alloc_entries(). The folio
metadata and cache pointer retain their existing publication and locking.

Signed-off-by: Nhat Pham <nphamcs@gmail.com>
---
 mm/swapfile.c | 59 ++++++++++++++++++++++++++++++---------------------
 1 file changed, 35 insertions(+), 24 deletions(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index aa08111bea62..fa315389399b 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -1545,12 +1545,14 @@ static bool get_swap_device_info(struct swap_info_struct *si)
  * Fast path try to get swap entries with specified order from current
  * CPU's swap entry pool (a cluster).
  */
-static bool swap_alloc_fast(struct folio *folio)
+static swp_entry_t swap_alloc_fast(struct folio *folio)
 {
 	unsigned int order = folio_order(folio);
 	struct swap_cluster_info *ci;
 	struct swap_info_struct *si;
-	unsigned int offset;
+	unsigned long offset, found = 0;
+
+	lockdep_assert_held(&this_cpu_ptr(&percpu_swap_cluster)->lock);
 
 	/*
 	 * Once allocated, swap_info_struct will never be completely freed,
@@ -1559,25 +1561,28 @@ static bool swap_alloc_fast(struct folio *folio)
 	si = this_cpu_read(percpu_swap_cluster.si[order]);
 	offset = this_cpu_read(percpu_swap_cluster.offset[order]);
 	if (!si || !offset || !get_swap_device_info(si))
-		return false;
+		return (swp_entry_t){};
 
 	ci = swap_cluster_lock(si, offset);
 	if (ci && cluster_is_usable(ci, order)) {
 		if (cluster_is_empty(ci))
 			offset = cluster_offset(si, ci);
-		alloc_swap_scan_cluster(si, ci, folio, offset);
+		found = alloc_swap_scan_cluster(si, ci, folio, offset);
 	} else if (ci) {
 		swap_cluster_unlock(ci);
 	}
 
 	put_swap_device(si);
-	return folio_test_swapcache(folio);
+	if (found)
+		return swp_entry(si->type, found);
+	return (swp_entry_t){};
 }
 
 /* Rotate the device and switch to a new cluster */
-static void swap_alloc_slow(struct folio *folio)
+static swp_entry_t swap_alloc_slow(struct folio *folio)
 {
 	struct swap_info_struct *si, *next;
+	unsigned long found;
 
 	spin_lock(&swap_avail_lock);
 start_over:
@@ -1586,12 +1591,12 @@ static void swap_alloc_slow(struct folio *folio)
 		plist_requeue(&si->avail_list, &swap_avail_head);
 		spin_unlock(&swap_avail_lock);
 		if (get_swap_device_info(si)) {
-			cluster_alloc_swap_entry(si, folio);
+			found = cluster_alloc_swap_entry(si, folio);
 			put_swap_device(si);
-			if (folio_test_swapcache(folio))
-				return;
+			if (found)
+				return swp_entry(si->type, found);
 			if (folio_test_large(folio))
-				return;
+				return (swp_entry_t){};
 		}
 
 		spin_lock(&swap_avail_lock);
@@ -1609,6 +1614,7 @@ static void swap_alloc_slow(struct folio *folio)
 			goto start_over;
 	}
 	spin_unlock(&swap_avail_lock);
+	return (swp_entry_t){};
 }
 
 /*
@@ -1959,6 +1965,23 @@ static bool vswap_alloc(struct folio *folio)
 	return false;
 }
 
+static swp_entry_t folio_alloc_phys_swap(struct folio *folio)
+{
+	swp_entry_t entry;
+
+again:
+	local_lock(&percpu_swap_cluster.lock);
+	entry = swap_alloc_fast(folio);
+	if (!entry.val)
+		entry = swap_alloc_slow(folio);
+	local_unlock(&percpu_swap_cluster.lock);
+
+	if (!entry.val && !folio_order(folio) && swap_sync_discard())
+		goto again;
+
+	return entry;
+}
+
 /**
  * folio_alloc_swap - allocate swap space for a folio
  * @folio: folio we want to move to swap
@@ -2000,20 +2023,8 @@ int folio_alloc_swap(struct folio *folio)
 		}
 	}
 
-	if (may_vswap && vswap_alloc(folio))
-		goto done;
-
-again:
-	local_lock(&percpu_swap_cluster.lock);
-	if (!swap_alloc_fast(folio))
-		swap_alloc_slow(folio);
-	local_unlock(&percpu_swap_cluster.lock);
-
-done:
-	if (!order && unlikely(!folio_test_swapcache(folio))) {
-		if (swap_sync_discard())
-			goto again;
-	}
+	if (!may_vswap || !vswap_alloc(folio))
+		folio_alloc_phys_swap(folio);
 
 	/* Need to call this even if allocation failed, for MEMCG_SWAP_FAIL. */
 	if (unlikely(mem_cgroup_try_charge_swap(folio))) {
-- 
2.53.1-Meta


