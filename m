Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D3D83606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 22:08:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GelhGnCQ
Received: by kanga.kvack.org (Postfix)
	id A6CBD6B05D5; Thu,  3 Dec 2026 17:08:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A1C836B05D6; Thu,  3 Dec 2026 17:08:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9338C6B05D7; Thu,  3 Dec 2026 17:08:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 5328F6B05D5
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:08:13 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id AC987C01A9
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:08:12 +0000 (UTC)
X-FDA: 85504060824.02.24BAA7B
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	by imf23.hostedemail.com (Postfix) with ESMTP id D1B0914000C
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:08:10 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=GelhGnCQ;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf23.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.219.51 as permitted sender) smtp.mailfrom=nphamcs@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796335690;
	b=j0tw1sr0rIRk4USoOjZuQWzN9PN61sLo4CeSgfaGuIjQKOdDdzoT7APQEMRVLShiryNd2J
	WmYTFwRIu4niqq+dU6pyGCZRtaupGufTuq55ZPJ7OOwhSqDwtlAIoOkQcITAE6ETKPdi7s
	y/SYzXgz13pWEgInZLUs1V8UHNvkFxg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796335690;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=l6zeNXTMbyCiiD2/6BWQJdeA4mv+QfqItXPI8r0Po2I=;
	b=M3yK0ZeAV03gHXny3AbxLa09Rsm+s0yUXyneTM1aDlaQ0rh0vSeygU0ZavTmyEk9xQJR0Q
	QROlPtnqWCTcRDtPjzF4/giFcPv+/ceEKYYfiVpjB66BMHwqBQecMk7BbnQTnN0yA4KOoJ
	dOwd2GL2z0FvK+8OvKfQfeXhZlqHJ+8=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=GelhGnCQ;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf23.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.219.51 as permitted sender) smtp.mailfrom=nphamcs@gmail.com
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-92123971d1bso3057356d6.1
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 14:08:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796335690; x=1796940490; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l6zeNXTMbyCiiD2/6BWQJdeA4mv+QfqItXPI8r0Po2I=;
        b=GelhGnCQ2rMjdHwaHyUxO+3Qkd5jBH+25zxRDJz4lQ9q56vEaEW0JZWhb26mCqhUNK
         UKpt2o9WxgLnmRTL2PkEnylPZU3jKIRn8ynKGTyC63LL94yYWydCQKYpEcsSTIBLzd8d
         jkG3xVYexI5ugT+iHcmhvdoJmfZ5+cwkMYcZqUcjwsSTK24TtwWiSPR4lt/RtlaZpbDg
         qsLyMatacxz8pJjuooKj50oGs+s9H9jwIgGvaoo/+jeQDFEei34oc1UV0V47JZqLfLFf
         40qGAxyWK1d4AM1Tun0UEDe7/vnBOI54Gsi5AwB/X3t/odi4maI1ngdpZUxrjrieEdLD
         EcnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796335690; x=1796940490;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l6zeNXTMbyCiiD2/6BWQJdeA4mv+QfqItXPI8r0Po2I=;
        b=ncZNhAs3PvG/JlSjZatBZsf1lIuElnlWk9MOOjL4rWqihfJL/r/xp1hlk13ZAcnsQc
         4SLPYamTUGwRbwbY0hA76pKT9oxZyZ/aGWsxLicZm0ODlC4kfaMwv+m3tUN/TcMKNN+k
         NqPK3Ckg7R8bb4DySRCSoBUv/05yvdndOuWHJoV5bKM6uErlc0fz2MEEOvNRg2+guAFh
         4fa6xGpUBLy6J0zDSTPbF5rMVk8LnY8g9FgmdD6i0ksn3yxz9mwmgNm63ZEhcADihrXX
         LU29K4xyIOKooQDgtpU6f+DYu895p/VD9JvK9hZcYotUb0iHV154TMTMX1TWm/drLjzT
         jChQ==
X-Gm-Message-State: APuU4Z/hm7sVKuL/AUNWg3SjnmWoFKYlZi3xhPvzTwDDO2OvJNAX1u0o
	zQVn6K4tLUrP3zQSgQ4Rfg64CzhX/fY/AApxRz8QgEbG4j5Yq4TM+LIBVSs2nFlX
X-Gm-Gg: AZFdTZdGhb9BEu5Ib6BejJBoguQ2pN6b0ENCllCkBxFJtGnO8efZrzi5nEkj5KfmVjL
	u5Tt+4S6KuXkweS8IUVkYV8tyE+os7tzjMeQeaRIQ0x+Q9dkWK6IyrP6UYilJ99d8mjzxvla/23
	6JUJzbi1Morhj/M4b9sKClXufvzAJ2GwMYgYfkDLgzWa9icamRg5sl0ucruVJZv57U0DEfl4Gu7
	yI+GA+UwLV8las8BksVV3HlGEPp0p2Au2xev0ZS2hl3XONLs6+5usKkH7Rn9JxHYU203Z2b0mlv
	g3i00hh0KjoCjajk/IaxsUMG4BnCDkcI3gdJmDESElJsSduaMjzwzeqdfnHoU6MyTWTL0iEAX8K
	/jIYCZ3YinswR4G4d21FufGY5pwXfUv/yRnQm/TxwL6iJu1oLEI5B/rwLkv107eKrE1El/59UlS
	UAVw1wTieeA1gZN2oeVcG4lv3bhXAnLGeY2hMRaZ5Bcwb9VyA8ihmOxRV7hoYzH3O+MwpKKAyh/
	44V8ww0S1G8Jr2P8oP9a9b99P2jmumEWqQ+Uhag/4p1iEpJ/q18dEcEKsy4qZ0ZoDCf3i0pQCyE
	5xS8n+bHzqXW02AM3BAT9CBbktYo+jgI8xJQ3DFt8B9guoKYU1rhaVKkVVz6ml5dQF1qzh0syQC
	2KBVO492J5OeIC1AuIcwMuo/Y/ddWI5SR35e8
X-Received: by 2002:a05:690c:4885:b0:8b3:1f74:c59d with SMTP id 00721157ae682-8b660e13888mr1652007b3.48.1796335229638;
        Thu, 03 Dec 2026 14:00:29 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:9::])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660dfde4dsm957967b3.40.2026.12.03.14.00.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 14:00:28 -0800 (PST)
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
Subject: [PATCH v7 09/20] mm, swap: enable THP swapin for vswap entries
Date: Thu,  3 Dec 2026 13:59:59 -0800
Message-ID: <20261203220010.1302207-10-nphamcs@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261203220010.1302207-1-nphamcs@gmail.com>
References: <20261203220010.1302207-1-nphamcs@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: D1B0914000C
X-Stat-Signature: dwr9iffo3ohmaneftkghdzzmptaynn8e
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796335690-384714
X-HE-Meta: U2FsdGVkX1/2h0zRrrfvcre74D1d4Am2LJ3vf2MYRCSHJoNMtOYYpSgG4BXduVFlY5kyItOhe4E2lklAye5M/GQKKUicQm0oKo3L4wGWxRz95GvRIPF7EC9Jas1gYIda7W1yM/pQfzIPE8yDrXpS3Dl5ZiaftuASQ0QEGqBBV5LlBFCiqYgHyceSxU50EN24PVDzNwyBOhj53MMsSthDct6htzwdq+2TUglOYJTYSuBlsa0MBzZT0luAXs5+MlZtM+WAaGe0/jzFQoO2ADsm/sQ/v20YMDf/VJTHVJoS36pvwLx4UbsK09LyfJsa4RLezZoZ6J1b1+0Wpww5w1g7HEaHFlPkPZUjkpvpSu2+MuDF7bCyYMK06xUBnD4m/7hP+HMSA4OwNqisYHRp50fk19cYWQOqAerpQKcpShK7WnxhD7XY9BXrEhxViHqwSfc42Ha7kPiyqU8PqFDi5tkhyVG4jgNKqcOlsCC9FOuZymFC5tZvwW00R2c/zIvEQHz7VDZ+BbdXm9lP/dlA014PwzBMkUs4RFxWXZahpGal+jaVs2L76g6KJGi0NroW+VXq7i0CZjDYY2T5RWlnUCwQ5Ru2o+c5W8iOuAPmCWB7kYicMGrrIZuQRvR4Wx2SP0Jcem8Xx3v450AWTq5pZiXp7vU2mJBB9vlEVrbuVXKHSS/wZkJRHQYrvOvxI2ExDiVagheo0RP6F1zFotUGfHGQfZqBCPdqXIa5x8nxexaBNMZ+LklBV2iRIHTKBfh76MtUXonfjwhvQeQ6Vt29OBCXJuBLuTENX0Wa5qDvMeLF0dipn3MBdYgmRcEBbzwkS0WpBYmDTSLbYMeh6iNfZKe2+sz91FjbJnpw6uPCjHoR/wbk54ShwtC1EAfMFmggrRxOf/KotKCy9g4nmGVdi6ftw+kqEv2FFTQYjRWlMih9/KyVoqbCqOlgOuQW+2P1zQtPEiDxLSYXi9UxuedSx7w
 ZtvxxAc8
 lP23W1o0ScJCsR5GobXHNjdLnrzLB90GYwwK5TDJEyfIb0eeiYPCy9o/kf6Dzs3cefhz4q2ZabG5j3ZE8u/gNnPm7qCQZ4V49oTAASgMytBLiWy9sguaQwGDFgR+mXk0SwHAa+cfEJesTOhUla+FX1ZyQqMYsYxqBiIfOnssBU+jRF5ZSj1S4SI5WzdIw7s32T3KgmolmtuZEQLwhnNw4bX7kIwmtyfDyW+fu+WAKVtFCJpEX6dVJAH16mA3H/Fn1X+tCyjcUQo1XM0SAstq8BO9NGZOCCylH5Ad3bsBoZ//bIG2IZ98uciNPDBkVpODMP+DVTLU7hhFbCVzaXFQ5Mnv1u+3iy2IsjJev3JWVK425IlaxFkTQWEQowhoztZKi/O2x3iQea111lrpvZ7KxA4jbn/xCDS+IDIWuCbv06o6i5N7PO2iStIjvkmx9nKQ5tfkZ8j+LpOAv7JEe3mfB8yinu9umbQCOFR0u6wzg1+6iF5QFxJjiXCzx66oTih937cJGTDXi3qL1EKTgYgJ/0X1n/cJ2NIhcnDjDSnlACVsrLIGlu/zV7S3tQdwQXL8ox143crx7dUjY/x2NCLYuo5KaJK+EagR1BxheDdtfVsvsR1AQkVSUey8MDlyIeMSZk7Q0OzDTzlQV6e9ZYtwn4m8lp34u8Dt+DiSetilOK7FcSs47e/fmtTjIKcMAjZkUDMg2MMf6qcfSEvvXGnLFAJ5d9g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Swap a large anon folio back in as a unit when its vswap entries share a
contiguous run of physical swap slots on a synchronous IO device,
instead of always falling back to order-0 faults.

A zswap-backed or mixed-backing batch is still refused, and the fault
retries at a smaller order. Limit the order mask to one swap cluster.

Require block-device backing: adjacent regular-file slots can cover
different extents, while a large folio is read with one bio.

Link: https://lore.kernel.org/all/sashiko-outbox-181079@kernel.org/
Signed-off-by: Nhat Pham <nphamcs@gmail.com>
---
 mm/memory.c     | 10 ++++++----
 mm/swap_state.c | 38 ++++++++++++++++++++++++++++++--------
 mm/zswap.c      |  6 +++++-
 3 files changed, 41 insertions(+), 13 deletions(-)

diff --git a/mm/memory.c b/mm/memory.c
index 3eb1841530bb..ae9d5e69622f 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -4924,9 +4924,10 @@ static unsigned long thp_swapin_suitable_orders(struct swap_info_struct *si,
 	 * lack handling for such cases, so fallback to swapping in order-0
 	 * folio.
 	 *
-	 * THP swapin for vswap is not supported yet either.
+	 * Vswap entries are checked later, under the cluster lock in
+	 * __swap_cache_add_check().
 	 */
-	if (is_vswap_entry(entry) || !zswap_never_enabled())
+	if (!is_vswap_entry(entry) && !zswap_never_enabled())
 		return 0;
 
 	/*
@@ -4934,7 +4935,7 @@ static unsigned long thp_swapin_suitable_orders(struct swap_info_struct *si,
 	 * is read with one bio. The flag is set in swapon() and stays, so the
 	 * race is benign.
 	 */
-	if (!data_race(si->flags & SWP_BLKDEV))
+	if (!is_vswap_entry(entry) && !data_race(si->flags & SWP_BLKDEV))
 		return 0;
 
 	/*
@@ -5250,7 +5251,8 @@ vm_fault_t do_swap_page(struct vm_fault *vmf)
 	 * large folio is fully applicable before use.
 	 */
 	if (!swap_cache_folio_mappable(folio, nr_pages)) {
-		swap_cache_del_folio(folio);
+		if (!is_vswap_entry(entry) || !folio_test_dirty(folio))
+			swap_cache_del_folio(folio);
 		goto out_nomap;
 	}
 
diff --git a/mm/swap_state.c b/mm/swap_state.c
index ae41730bc806..ee3d8fa5c1f3 100644
--- a/mm/swap_state.c
+++ b/mm/swap_state.c
@@ -174,6 +174,9 @@ static int __swap_cache_add_check(struct swap_cluster_info *ci,
 	unsigned int ci_off, ci_end;
 	unsigned long old_tb;
 	bool is_zero;
+	struct swap_cluster_info_dynamic *ci_dyn;
+	enum vswap_backing_type type;
+	int ret;
 
 	lockdep_assert_held(&ci->lock);
 
@@ -207,11 +210,29 @@ static int __swap_cache_add_check(struct swap_cluster_info *ci,
 		return 0;
 
 	/*
-	 * Reject a vswap batch so __swap_cache_alloc_folio falls back to
-	 * order 0.
+	 * For a vswap entry batch, reject if the backing is not THP-amenable
+	 * (e.g. uniformly ZSWAP, or mixed). The order-fallback loop in
+	 * __swap_cache_alloc_folio will retry with a smaller order on -EBUSY.
 	 */
-	if (is_vswap_entry(targ_entry))
-		return -EBUSY;
+	if (is_vswap_entry(targ_entry)) {
+		ci_dyn = container_of(ci, struct swap_cluster_info_dynamic, ci);
+		ret = __vswap_check_backing(ci_dyn, round_down(ci_off, nr),
+					    nr, &type);
+		if (ret != nr || type == VSWAP_ZSWAP)
+			return -EBUSY;
+		if (type == VSWAP_SWAPFILE) {
+			struct swap_info_struct *si;
+			swp_entry_t phys;
+			unsigned long vt;
+
+			vt = __vtable_get(ci_dyn, round_down(ci_off, nr));
+			phys = vtable_to_phys(vt);
+			si = __swap_entry_to_info(phys);
+			/* Swapfile extents can end inside a large folio. */
+			if (!data_race(si->flags & SWP_BLKDEV))
+				return -EBUSY;
+		}
+	}
 
 	is_zero = __swap_table_test_zero(ci, ci_off);
 	ci_off = round_down(ci_off, nr);
@@ -560,12 +581,13 @@ struct folio *__swap_cache_alloc_folio(swp_entry_t targ_entry, gfp_t gfp,
 	int order, err;
 	struct folio *ret;
 
-	order = highest_order(orders);
-
-	/* orders must be non-zero, and must not exceed cluster size. */
-	if (WARN_ON_ONCE(!orders || (1UL << order) > SWAPFILE_CLUSTER))
+	/* A swapcache folio cannot span multiple swap clusters. */
+	orders &= GENMASK(ilog2(SWAPFILE_CLUSTER), 0);
+	if (WARN_ON_ONCE(!orders))
 		return ERR_PTR(-EINVAL);
 
+	order = highest_order(orders);
+
 	do {
 		ret = __swap_cache_alloc(targ_entry, gfp, order,
 					 vmf, mpol, ilx);
diff --git a/mm/zswap.c b/mm/zswap.c
index be68ffa1f554..25d4c3f7785a 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -1801,9 +1801,13 @@ int zswap_load(struct folio *folio)
 	 * range on the backing device, so scan the range rather than rejecting
 	 * it outright. The caller has pinned every slot, so zswap cannot start
 	 * a store or a writeback into the range while we look.
+	 *
+	 * A vswap batch is checked when the folio enters the swap cache, and
+	 * its backing cannot change after that.
 	 */
 	if (folio_test_large(folio)) {
-		if (WARN_ON_ONCE(zswap_is_present(swp,
+		if (WARN_ON_ONCE(!swap_is_vswap(si) &&
+				 zswap_is_present(swp,
 						  folio_nr_pages(folio)))) {
 			folio_unlock(folio);
 			return -EIO;
-- 
2.53.1-Meta


