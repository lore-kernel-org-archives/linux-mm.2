Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F2EF5606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 22:01:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O/w0zp/9
Received: by kanga.kvack.org (Postfix)
	id 4413F6B05BC; Thu,  3 Dec 2026 17:00:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 418FA6B05BD; Thu,  3 Dec 2026 17:00:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2DF226B05BE; Thu,  3 Dec 2026 17:00:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id AFDA06B05BC
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:00:34 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 2223EC0187
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:00:34 +0000 (UTC)
X-FDA: 85504041588.08.1D796B6
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	by imf10.hostedemail.com (Postfix) with ESMTP id 539D3C001B
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:00:32 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="O/w0zp/9";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf10.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.128.174 as permitted sender) smtp.mailfrom=nphamcs@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796335232;
	b=j74xYV73X8B0muHeLBww6LMMnu4+1C3hlEnnSf8BY2hGu2itMFfMbcJKZUrgvxVQ1Kc4zm
	jg/80IWoPK+sKuC+pjudSR7BNYlbyvYn0earAZ6T78JtlLxLAmzVKdW6cPvvy2XB5W7exd
	houShFRg3sTDQg0Juyad+GBREQzs2zY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796335232;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9QziVl0DHREswV71XXjMx+nXZdHtqEnzs1vJvu2U7Tw=;
	b=DUWOYo8oWAgNFxTVbHe4eVbD4ab7lRdsfPJiFn3fqL58w0iD3mu4IoIjCodoi3+LB0E7e0
	YkkvaWIS5JtpGny5lXsKDx4teoLLEqjbhsMeWzcazIxG8j6rYf14BwfOtedeS1+/3ZWmcT
	Y4q5utPZKpSm2R1ePpA7TrmFsOH1vJQ=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="O/w0zp/9";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf10.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.128.174 as permitted sender) smtp.mailfrom=nphamcs@gmail.com
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b4ea3c5afaso2209527b3.1
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 14:00:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796335231; x=1796940031; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9QziVl0DHREswV71XXjMx+nXZdHtqEnzs1vJvu2U7Tw=;
        b=O/w0zp/9SYu9DATKVXQFL8z8ibapgd8xEP/Q6G5ZXw8pQUGRRsFFd2VRSCwRbrtF6u
         02YG2QBuCoVoOjIQvnCqOIxNLGqCxYEUpxvZF4uWkFOyGH0wyXhrRl/h+fe/Y+bGAxsU
         jTdlyD2dz0C+uTGV+XBVKI8vDZl4QaAGVr+QVqao4bJoBVy5vcFiQwWjAi3muYMss048
         bB4TxmF9CEbBzarTCxu7lFyF3ShS6HfMV74LvfBeRfD3b0foF0GsxQCB1fyQ5uocHFoV
         jInlRXaG0PHFhJYl0fDswKMC0fkocKq7iqAQLj8GYmuQCau5fCLEMrWphPaHJPKgXlyJ
         2oAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796335231; x=1796940031;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9QziVl0DHREswV71XXjMx+nXZdHtqEnzs1vJvu2U7Tw=;
        b=qpqa2E3SCMQfIewdcJqaq4cdBIoSHoCQa1vDXJwkCDVQV3Q0od0zGmWHIHK8lE3188
         kYoZWhS8GZrPCSEV+g5d7cpHEvmiPJ7VyYJzACn35XxjjOFTLTGXtHtDjVlkcFWGdrXQ
         2y2d9Fe/mYnWk65osR7ZHy9LI3S9v9tzIWdqnJXgZ2or5+IgpMrOTVyLP0FDaWyKRsaN
         A7pi2RvurDleBL8xG83xX+f0yMv9f2+K6zB4K2WIsTGSJkNiyp4mKr3pYrwoZxwslNK1
         vGTrQXLjAE3UcSBXONNovXpjgfUN8drE2W/yW50SFt3vVccfCM62sCTD+uOv2xGODMXn
         GCLA==
X-Gm-Message-State: APuU4Z8Y/099yhRI8tiHWh01gXI9zwXXOxT1XipgyzPTqcg7ZhpZ4YeU
	a8kJEwHbbYilWf/n6PUwqh2WhLT+l/JX4x6BY9NpS8T4UE8mSdz2h8fF8KV/gXRo
X-Gm-Gg: AZFdTZdeCBjdDJbLtEGi545ho8ASDbkbmxA3dUULe5ihgOQf5MrJzeSx5mx2PvHIQPa
	54qpsCJXXQF/6i2419rvQ81KfyI9zIan4EWOJuTiVZdUJLaxWXW3cJP7vwD9qduNtFlgxdUcwxu
	CuzEN0lgtGTX+0XdAYeENimK3p94IoMK/RnJVSGyz3sF1d2AX5DSo2qB6wPX3B1yyXOgUthxH8y
	b2fgHNsxDFRwo562mQEVNESe4oxJr44RPqq7e4SB6GQZSBnkEAGE57XBz875/jpn28XgQ1zsuz0
	zKsNlmrvls5ppCynxDFDY1vsUGVjqpLhttMuWlrHcYouov5VJL9ucrVZplAAONoNcaQubVXwyxJ
	fQEt//xVmJ1J3/ByBlAwhvxtzcHy5HzgJ2moqgVOZ9Ff6RDXnKU3GlZy1pGiqrFC3OvGi/3EO1X
	FCSXE/YZr9Pd35q5XJ+212vE8E+wbh58KyCFytWoBLuUJd6F/2bGCHZSXymBATRSjd7lPLryoJI
	3rRMe5ijD58OSydjqSleewLcWVkuqZ2EZeTtlScrR61dMVFwcQU9oLd+PwD9LX3UlZ3hHN/90jo
	WSTNn841AKWtM3Jclsp0zxyH1BOZKRRgL0sqfemMGLW4T4CXpgykucyFPOziH5Y5+tOvE71E3vG
	byLx2wMrQwQ/AhIlvQfYRqTw4NfHz3PLmSk0l2A==
X-Received: by 2002:a05:690c:c90:b0:8b4:ddd4:d554 with SMTP id 00721157ae682-8b660d7fd8bmr1035067b3.65.1796335231354;
        Thu, 03 Dec 2026 14:00:31 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:42::])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d846besm1018007b3.25.2026.12.03.14.00.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 14:00:30 -0800 (PST)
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
Subject: [PATCH v7 10/20] mm, swap: write back vswap zswap entries to physical swap
Date: Thu,  3 Dec 2026 14:00:00 -0800
Message-ID: <20261203220010.1302207-11-nphamcs@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261203220010.1302207-1-nphamcs@gmail.com>
References: <20261203220010.1302207-1-nphamcs@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam10
X-Rspam-User:
X-Stat-Signature: 3qszdtah4f1nwc7xbazmd71wpusdbu1h
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 539D3C001B
X-HE-Tag: 1796335232-205487
X-HE-Meta: U2FsdGVkX1/y4Z0RqS7+UNZtz4yKq34jmm0hIUgneoDoGCsAlafoeKBS/tIVsC2wzaQ5jM0E2qKIJIp9R19ShYsSTfAI3q3HrGAOe6ubSGYRGZ46LqHKS3jpGEeJGng1yHbf3pwWd9RyeQiH4gD5JtvC1owrAgx914Xjss7UOBhA3FVTt4QUDzfZBx/RLKzWS6B9HwAKXZJ4kmCh6jUwoE4BLjT7oFoqXQfY/XUhVo2pvxtJewZQ0k82GKDmdp7JSmzLNSyl0AHNJmFc4DGQ9rgsxFWEwyeuM5E8z/sof7eH/nUX+UGVTRYb8wHJBnoZ+ocZNPgBI8Ib283YO2jqRwMuPxW04wyBm8tbqoJH7ATU8J8PamXECbaVUPa/yJuA7xTcQqcYNGPFZ7uiHU+xOsizfcOGug/8kUcMNcwj10gLeGxjFpma1xd0pIGU6fTtu8El0O1jSpXgAi4dobAYX7Lbm6HDup85nogzzFZM6n71DN/XMdoruG+o09SoFmFkbdWoOQlWAi03R6v8oZsJiZYYCOkc1+T0dO88mcPrUJA1xi6OW9UmY9JiWW3g/ib+KqusgQsx8HK/RuHuILQ+zJhKUWV//pVo2yteoO3G0JG0SirHVv+OF6MuaiYPYkxTxuflz2ljW8DDjcZG8YFUk2KVwsim33FEyyntH0q7VYDOld2txKWHv4WY1ODoBMnQWlFJPh04vKJLRI/kRifMS57FUPas5xsNZE4mMP9cCqI3eR9FhbRiqPLh6GQreil8jQFOiW+ecb3R7TjiopN1GnTBpWPV+AKfUZsY0NqbYKpsCUQkF2NfpawIv2xVeKcro43AHc/YL0qswXozIoVXYcuKF+bP4ZB1q3bUF/vj6OZe2ugeooGpOJKC2kWDmTGfKI2mSEIjU/E12SuXZawFeGoZay6wxS9iHKxKZDAdRO7DRsKmLbZGF1jdLdzxnGrd/AzwUSm1QzoNBSYx11S
 /Sb1q//t
 Xj6elx17vXEpy+JmadZitKC3TlpZVpuzhy4KxTGjM7ZuK6FOOnQTAnkMlB5RA4yhJBqxdGeD+jRvMBxQAp9e36O7KtweL80D+7VU5AlhL/LK65AR0Qqo866C9bSgUVtT3EwwmYNqJYnN/DD4y8gVS/mApUZslCol7rjBVpGdRIE4xsSMBislYOkIH1Ptrf0TBzZ8JZKdXfqoNq7NcSYrtBLCle028A+58VWkLV4ZVFfJx1ML5Uw+EoQQYiqYgWPGu5/toml6o15b/UXxIlfdrLKfAFrrah2lcvsc+kj8o1pI8CKMUPj5/37OcjiEoV9u/YJ/Pdmy1ON17koU1G23RdlNxi8XN42uqxFO+PexvujBxZZpFGyP7WHJyig1IJBpfxPPqi75A1vCYe6LpNk38xslsPez0Nr9ayawZsLwx0MCm8JJx+vJd/pgnO9KqoaJFWcQsxNrh0at2vPynAdmxsyWiBn3v66jf8w+SrlVfbg+Dozy6/B3tWf42sHMLMbMiljpPpZIWPEPwXolHeJKpTA6FGZwLrOvblulQOaol52KiMs6Q7TiGzrs1Ks3UN0d44DA8TOXGGDtJpR2ehcb/xVVXKtGjSqk9hWv32UL0tSsAy0C1G5SKnJpmM9w0FKgDtQlCsRfBTxCg5ARVWh7I9MwSHsY/mv95Sijohh8JOycFddk9y//iTfeLPV46xs4q2UoOwvSUIjHbbBouo9hKrS0w5A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add support for writing back zswap-backed vswap entries to physical
swap. The mechanism mirrors the existing zswap writeback path, except
the backing physical slot is allocated on demand at writeback time
rather than already being pinned by the PTE.

Zswap shrinker only skips vswap entries when we're out of physical swap
space.

A temporary swapcache folio takes the slot's v1 memsw charge. If
writeback fails, restore the charge and owner of referenced slots under
the cluster lock before removing the folio from swapcache. Keep its
resident charge until the final put.

Link: https://lore.kernel.org/all/sashiko-outbox-181080@kernel.org/
Signed-off-by: Nhat Pham <nphamcs@gmail.com>
---
 include/linux/memcontrol.h |  6 ++++
 mm/memcontrol.c            | 44 +++++++++++++++++++++++
 mm/swap.h                  |  5 +++
 mm/swap_state.c            | 26 ++++++++++----
 mm/zswap.c                 | 71 ++++++++++++++++++++++++++------------
 5 files changed, 123 insertions(+), 29 deletions(-)

diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
index e20183a9c834..338406969510 100644
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ -1999,6 +1999,7 @@ static inline void mem_cgroup_exit_user_fault(void)
 
 void __memcg1_swapout(struct folio *folio, struct swap_cluster_info *ci);
 void memcg1_swapin(struct folio *folio);
+void memcg1_swapin_abort(struct folio *folio, struct swap_cluster_info *ci);
 
 #else
 
@@ -2010,6 +2011,11 @@ static inline void __memcg1_swapout(struct folio *folio,
 static inline void memcg1_swapin(struct folio *folio)
 {
 }
+
+static inline void memcg1_swapin_abort(struct folio *folio,
+		struct swap_cluster_info *ci)
+{
+}
 #endif
 
 #endif /* _LINUX_MEMCONTROL_H */
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index a3d065c594bc..978c47ad4b93 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -6040,6 +6040,50 @@ int __init mem_cgroup_init(void)
 }
 
 #ifdef CONFIG_SWAP
+#ifdef CONFIG_MEMCG_V1
+/*
+ * memcg1_swapin() moved the slot charge to this temporary folio. Restore
+ * referenced slots before an aborted read drops the folio. The caller must
+ * remove it from swapcache before releasing the cluster lock.
+ */
+void memcg1_swapin_abort(struct folio *folio, struct swap_cluster_info *ci)
+{
+	unsigned int start = swp_cluster_offset(folio->swap);
+	unsigned int end = start + folio_nr_pages(folio);
+	unsigned int i, nr = 0;
+	struct mem_cgroup *memcg;
+	struct obj_cgroup *objcg;
+	unsigned short id;
+
+	if (mem_cgroup_disabled() || !do_memsw_account())
+		return;
+
+	lockdep_assert_held(&ci->lock);
+	for (i = start; i < end; i++)
+		if (__swp_tb_get_count(__swap_table_get(ci, i)))
+			nr++;
+	if (!nr)
+		return;
+
+	objcg = folio_objcg(folio);
+	VM_WARN_ON_ONCE_FOLIO(!objcg, folio);
+	if (!objcg)
+		return;
+
+	guard(rcu)();
+	memcg = obj_cgroup_memcg(objcg);
+	id = mem_cgroup_private_id_get(memcg, nr);
+	memcg = obj_cgroup_memcg(obj_cgroup_from_private_id(id));
+	if (!mem_cgroup_private_id_is_root(id))
+		page_counter_charge(&memcg->memsw, nr);
+	mod_memcg_state(memcg, MEMCG_SWAP, nr);
+
+	for (i = start; i < end; i++)
+		if (__swp_tb_get_count(__swap_table_get(ci, i)))
+			__swap_cgroup_set(ci, i, 1, id);
+}
+#endif
+
 /**
  * __mem_cgroup_try_charge_swap - try charging swap space for a folio
  * @folio: folio being added to swap
diff --git a/mm/swap.h b/mm/swap.h
index 018250b814bb..0d87de6eaddf 100644
--- a/mm/swap.h
+++ b/mm/swap.h
@@ -377,6 +377,7 @@ bool swap_cache_has_folio(swp_entry_t entry);
 struct folio *swap_cache_get_folio(swp_entry_t entry);
 void *swap_cache_get_shadow(swp_entry_t entry);
 void swap_cache_del_folio(struct folio *folio);
+void swap_cache_del_folio_rollback(struct folio *folio);
 struct folio *__swap_cache_alloc_folio(swp_entry_t target_entry, gfp_t gfp_mask,
 				       unsigned long orders, struct vm_fault *vmf,
 				       struct mempolicy *mpol, pgoff_t ilx);
@@ -556,6 +557,10 @@ static inline void swap_cache_del_folio(struct folio *folio)
 {
 }
 
+static inline void swap_cache_del_folio_rollback(struct folio *folio)
+{
+}
+
 static inline void __swap_cache_del_folio(struct swap_cluster_info *ci,
 		struct folio *folio, swp_entry_t entry, void *shadow,
 		bool swapout)
diff --git a/mm/swap_state.c b/mm/swap_state.c
index ee3d8fa5c1f3..f7df517cf66a 100644
--- a/mm/swap_state.c
+++ b/mm/swap_state.c
@@ -374,6 +374,20 @@ void __swap_cache_del_folio(struct swap_cluster_info *ci, struct folio *folio,
 	__swap_cache_do_del_folio(ci, folio, entry, shadow);
 }
 
+static void swap_cache_del_folio_common(struct folio *folio, bool rollback)
+{
+	struct swap_cluster_info *ci;
+	swp_entry_t entry = folio->swap;
+
+	ci = swap_cluster_lock(__swap_entry_to_info(entry), swp_offset(entry));
+	if (rollback)
+		memcg1_swapin_abort(folio, ci);
+	__swap_cache_del_folio(ci, folio, entry, NULL, false);
+	swap_cluster_unlock(ci);
+
+	folio_ref_sub(folio, folio_nr_pages(folio));
+}
+
 /**
  * swap_cache_del_folio - Removes a folio from the swap cache.
  * @folio: The folio.
@@ -386,14 +400,12 @@ void __swap_cache_del_folio(struct swap_cluster_info *ci, struct folio *folio,
  */
 void swap_cache_del_folio(struct folio *folio)
 {
-	struct swap_cluster_info *ci;
-	swp_entry_t entry = folio->swap;
-
-	ci = swap_cluster_lock(__swap_entry_to_info(entry), swp_offset(entry));
-	__swap_cache_del_folio(ci, folio, entry, NULL, false);
-	swap_cluster_unlock(ci);
+	swap_cache_del_folio_common(folio, false);
+}
 
-	folio_ref_sub(folio, folio_nr_pages(folio));
+void swap_cache_del_folio_rollback(struct folio *folio)
+{
+	swap_cache_del_folio_common(folio, true);
 }
 
 /**
diff --git a/mm/zswap.c b/mm/zswap.c
index 25d4c3f7785a..54b4ddcf7d73 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -1101,11 +1101,12 @@ static int zswap_writeback_entry(struct swap_io_ctx *ctx,
 				 struct zswap_entry *entry,
 				 swp_entry_t swpentry)
 {
-	struct xarray *tree;
 	pgoff_t offset = swp_offset(swpentry);
 	struct folio *folio;
 	struct mempolicy *mpol;
 	struct swap_info_struct *si;
+	swp_entry_t phys = {};
+	bool is_vswap;
 	int ret = 0;
 
 	/* try to allocate swap cache folio */
@@ -1113,12 +1114,7 @@ static int zswap_writeback_entry(struct swap_io_ctx *ctx,
 	if (IS_ERR_OR_NULL(si))
 		return -ENOENT;
 
-	/* Vswap entries have no physical backing to write to. */
-	if (swap_is_vswap(si)) {
-		put_swap_device(si);
-		return -EINVAL;
-	}
-
+	is_vswap = swap_is_vswap(si);
 	mpol = get_task_policy(current);
 	folio = __swap_cache_alloc_folio(swpentry, GFP_KERNEL, BIT(0), NULL, mpol,
 					 NO_INTERLEAVE_INDEX);
@@ -1139,24 +1135,44 @@ static int zswap_writeback_entry(struct swap_io_ctx *ctx,
 	/*
 	 * folio is locked, and the swapcache is now secured against
 	 * concurrent swapping to and from the slot, and concurrent
-	 * swapoff so we can safely dereference the zswap tree here.
+	 * swapoff so we can safely dereference the zswap tree (or vswap
+	 * vtable) here.
 	 * Verify that the swap entry hasn't been invalidated and recycled
 	 * behind our backs, to avoid overwriting a new swap folio with
 	 * old compressed data. Only when this is successful can the entry
 	 * be dereferenced.
 	 */
-	tree = swap_zswap_tree(swpentry);
-	if (entry != xa_load(tree, offset)) {
+	if (entry != zswap_entry_load(swpentry)) {
 		ret = -ENOMEM;
 		goto err;
 	}
 
+	if (is_vswap) {
+		/*
+		 * Allocate physical backing before decompress so a failure
+		 * wastes no work.
+		 */
+		phys = folio_realloc_swap(folio);
+		if (!phys.val) {
+			ret = -ENOMEM;
+			goto err;
+		}
+	}
+
 	if (!zswap_decompress(entry, folio)) {
 		ret = -EIO;
+		/*
+		 * The phys allocation above took the entry out of the vtable.
+		 * Restore the zswap entry to the vtable, which also frees the
+		 * allocated physical swap space.
+		 */
+		if (is_vswap)
+			vswap_zswap_store(swpentry, entry);
 		goto err;
 	}
 
-	xa_erase(tree, offset);
+	if (!is_vswap)
+		xa_erase(swap_zswap_tree(swpentry), offset);
 
 	count_vm_event(ZSWPWB);
 	if (entry->objcg)
@@ -1183,12 +1199,15 @@ static int zswap_writeback_entry(struct swap_io_ctx *ctx,
 	folio_put(folio);
 
 	/* start writeback */
-	__swap_writeout(ctx, folio, folio->swap);
+	if (is_vswap)
+		__swap_writeout(ctx, folio, phys);
+	else
+		__swap_writeout(ctx, folio, folio->swap);
 
 	return 0;
 
 err:
-	swap_cache_del_folio(folio);
+	swap_cache_del_folio_rollback(folio);
 	folio_unlock(folio);
 	folio_put(folio);
 	return ret;
@@ -1197,6 +1216,17 @@ static int zswap_writeback_entry(struct swap_io_ctx *ctx,
 /*********************************
 * shrinker functions
 **********************************/
+/*
+ * With vswap disabled, all zswap entries use directly mapped physical swap
+ * entries. With vswap enabled, such entries are rare.
+ *
+ * A zswap-backed vswap entry needs physical swap capacity for writeback.
+ */
+static bool zswap_writeback_possible(void)
+{
+	return !vswap_is_enabled() || get_nr_swap_pages() > 0;
+}
+
 /*
  * The dynamic shrinker is modulated by the following factors:
  *
@@ -1342,7 +1372,7 @@ static unsigned long zswap_shrinker_count(struct shrinker *shrinker,
 	if (!zswap_shrinker_enabled || !mem_cgroup_zswap_writeback_enabled(memcg))
 		return 0;
 
-	if (vswap_is_enabled())
+	if (!zswap_writeback_possible())
 		return 0;
 
 	/*
@@ -1428,7 +1458,8 @@ static struct shrinker *zswap_alloc_shrinker(void)
  * were scanned but none could be written back, or -ENOENT if @memcg has
  * writeback disabled, is a zombie cgroup, or has empty zswap LRUs.
  *
- * Also returns -ENOENT when vswap is enabled.
+ * Also returns -ENOENT when vswap is enabled and there is no physical
+ * swap to write back to.
  */
 static int shrink_memcg(struct mem_cgroup *memcg)
 {
@@ -1439,7 +1470,7 @@ static int shrink_memcg(struct mem_cgroup *memcg)
 	if (!mem_cgroup_zswap_writeback_enabled(memcg))
 		return -ENOENT;
 
-	if (vswap_is_enabled())
+	if (!zswap_writeback_possible())
 		return -ENOENT;
 
 	/*
@@ -1474,11 +1505,7 @@ static void shrink_worker(struct work_struct *w)
 	int ret, failures = 0, attempts = 0;
 	unsigned long thr;
 
-	/*
-	 * When vswap is enabled, zswap entries are almost all vswap backed,
-	 * with no slot to write back to.
-	 */
-	if (vswap_is_enabled())
+	if (!zswap_writeback_possible())
 		return;
 
 	/* Reclaim down to the accept threshold */
@@ -1559,7 +1586,7 @@ static void shrink_worker(struct work_struct *w)
 			break;
 resched:
 		cond_resched();
-	} while (zswap_total_pages() > thr);
+	} while (zswap_total_pages() > thr && zswap_writeback_possible());
 }
 
 /*********************************
-- 
2.53.1-Meta


