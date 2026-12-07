Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4765E606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 19:05:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=OQXC+c5o
Received: by kanga.kvack.org (Postfix)
	id 95C496B05C1; Mon,  7 Dec 2026 14:05:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 933426B05C2; Mon,  7 Dec 2026 14:05:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7FB5D6B05C3; Mon,  7 Dec 2026 14:05:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3C52D6B05C1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:05:15 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id C85D1140992
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:05:14 +0000 (UTC)
X-FDA: 85518114948.29.FB58ACB
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	by imf11.hostedemail.com (Postfix) with ESMTP id E428640014
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:05:12 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=OQXC+c5o;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf11.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.43 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796670313;
	b=CDp18LWPBWl9PccP6Jaq3UrPsxZVus6ypQ1ro5C7wGmWhYmOb9viOlvrJc4dEpcMdM2HTV
	QWbZVI49TGT3YCtpf6LpnnLgA+tSzLvoscz4zxRBOtLpOft1Fqmq9DJBa5wt/v4A7F3UTM
	XEzzqvfYHctbVSWAMIxQ4aH7UJpZhlA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796670313;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nG0L/zGaBXLpRvYTfU0ENbMkZxDS4ZZq9CcYhxzjfXI=;
	b=Ev3bqsDmaUrlxNZQBIa8NtymHbf1XpqhnpNJSN8o59cgPRLsnOi/Z4F3JuG47ziN7jSJw1
	977V68VlJEY2a4yY0bh9midVgM3OGlhQEe65xt8iu0fTCFpVwYocsCum+74EbYnEcjN2uc
	BTy+rfRsdlCH07JDMSb73HVb17sX7o8=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=OQXC+c5o;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf11.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.43 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-67921b515a7so3468630d50.2
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 11:05:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796670312; x=1797275112; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nG0L/zGaBXLpRvYTfU0ENbMkZxDS4ZZq9CcYhxzjfXI=;
        b=OQXC+c5o7GlBD7TEHLh7z3LwY0sLQiL5idTVkim3vnWpkqrorhpE83Fon+Vlx/DRmT
         fxsCqx6QFjm3d+jDDP3ES9p6eaa7lxdyjfIUwb6w5YLmqljQic9gGxuf7YtQtHXymyrV
         pjTI0t/Ium8uUyzkHjWYR27LmmAN/8ZPUwX8Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670312; x=1797275112;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nG0L/zGaBXLpRvYTfU0ENbMkZxDS4ZZq9CcYhxzjfXI=;
        b=f9Kc7EVjBVV9gefPayGFjPuxvKOn3uEgkSC4MK8yJ8kf5oSbk87Nvu9+vtKDe4/xQG
         RmREUHFdxWxcmjiXHNuwk7d6fIIhqEdjV5Jllp1ZG/rJYMwxvE/GlYtTunbfC/7spA9A
         pzWPCeo3ShxONNkdr3Yzf0n4gwrXCgCBLsXLclBCu6GMexQlIAblNjIYO2cb1ihhJYZM
         BrarFLOzZzG30256KHWW+89NIPldnfct6swSJEBV2n2CkbcexUIT655K97snuCcJoPAF
         g0T0weQC9QwKHIqi2hUuLovS9xQklOA2A8LDFnVXrplFwgO5pEarkUyDn8nVN5liuR0M
         At5Q==
X-Forwarded-Encrypted: i=1; AL+hErH8xaRvJZ2uHnTitaWTyteJs7iqTuhLNOIRL3nogYuhm1hrV3yqfq+2RI/BokdlGVGKeIGyazmbOw==@kvack.org
X-Gm-Message-State: AB4q+uF6VFr7UxL7qz7f7GQPWM1HgH5kAl1rkM91r6zTSP1QQrxVnTJo
	Jjy+cp7AReDcKmOdPOM9XeRASgW1ztBbZc0hJ1vz8B8q+kIQJ+nPhwxQ4NoCgo5Xb1Y=
X-Gm-Gg: AZFdTZdt+DT+7KX4tvH2nN2oPhbw75t7/WsAJW3fHqfmImqQQgdasfNYw34f9q9O2vj
	x5pYwzCBVUdqDYypyktqyNHLJHr3GLQ1UJkiinYwzBOO32L1mF4frTgCiVQ93iliaB4F+kd5S6G
	/SaMPsOgAyJIRp6//jUIMI053ylZzkBXNUwpKh/5DF2Rze1JjVYOPYdM/JibqiEBl3MFACuMtJR
	otgcs04zKGqZiNtjw0b0i4ivKiB8B7OStN8RvLHBfUn4r003pgzrTln4hWJ+V70DCSaIyQlKftF
	p5PRuSwX4uFAeTvaHapT7tAlXp7mVPK4JSTK73o5WEJVt7knXebKjuAHhxU7u0P5r+bbinTqUe/
	D/vyk2kttyDpfE0SiJ5d9ehj8dfj4pU3xASuIfsCuAKWHMlMaIVLz8c5JzkxCUpMpo2HSn/XH6U
	/wxVFmaR03tp2/9WrT9o9Ws6fup/yqy2Vjf/S4GU9kW5UTC3WV8OpONJ9cBWbql/nxl+LI0zKg5
	qrmGKl/tULxW5MdCrfVRgbC1oZTX5FRHiTEbRYvhRBQjKxcIFSs7F5qQg9yz5nLDc7jwigZwYhJ
	Eiomz1umfeAnz7Z9Zj5QRCSs/jBmb2Tpu6l7eeRqxUD6mRZo6vhDuvTnLW7RbSjJyE2Dr0rCf6Y
	dBHF6mYUQ9avJl9IwLHvMG0m3nRR83lKsvFfZYO4SA1NoPNjvR9irDYo2M4NSPBIHd8VUwYrNAY
	YJ6dAcmEIVAeLxFCpju1s2+kJy/Ouij3scZWtkDoZ2RhUGm4jJ5+A2IgkM7J+3Z4RIa7PA0gi0/
	vXLVsNouKeZOeOF038dMnE=
X-Received: by 2002:a05:690e:440d:b0:67e:a0b4:eff0 with SMTP id 956f58d0204a3-67f7248135bmr3526430d50.108.1796670311870;
        Mon, 07 Dec 2026 11:05:11 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd0779asm4650989d50.13.2026.12.07.11.05.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:05:11 -0800 (PST)
Date: Mon, 07 Dec 2026 11:05:09 -0800
Message-ID: <3cc982520a64babca03cbeb8588bb6eb32ef9336.1796670031.git.chris@chrisdown.name>
In-Reply-To: <cover.1796670031.git.chris@chrisdown.name>
References: <cover.1796670031.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 3/4] memcg: cache whole pages in the per-CPU objcg stock
To: Johannes Weiner <hannes@cmpxchg.org>,
    Michal Hocko <mhocko@kernel.org>,
    Roman Gushchin <roman.gushchin@linux.dev>,
    Shakeel Butt <shakeel.butt@linux.dev>,
    Andrew Morton <akpm@linux-foundation.org>
Cc: Tejun Heo <tj@kernel.org>,
    =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
    Muchun Song <muchun.song@linux.dev>,
    Harry Yoo <harry@kernel.org>,
    Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    cgroups@vger.kernel.org,
    linux-mm@kvack.org,
    linux-kselftest@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    Joshua Hahn <joshua.hahnjy@gmail.com>,
    Vlastimil Babka <vbabka@kernel.org>,
    kernel-team@meta.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: zixufbwgk7us64r76s9ok3td5ppzqzu8
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: E428640014
X-HE-Tag: 1796670312-414982
X-HE-Meta: U2FsdGVkX18RLjvCwPkrWryANXUbaKxufG1zJEjTNpKREc69hKmF10U89da3Ur2djPka9Z1jcnDwHtpBokBOuKM91bWkmyxIe3q3dhEsPqhC0IOkiFszSNLxI77z1T7+HlSUxz8CUNG9StCDgqC4DE4ZgBHV7t/d7qRwbLW9V28sKQzzCAvGDaHPBL07wcaKFuR+1Nbn9dMdmaP1oZAxTPetqTcD3ARvuw59IMUTDuSGr16fyPI21Ym8V5HF3YuLz+n0q/XpEgPGVA3+rCmYRKhbaqDzpOhw+0Nk1y6FjYsmdOuRCzdQkTC7HAxd8aPd8KUiLaEcqGXRJGvDeUwRQUXz5BS+lTvqStRhjeCUaUSKb29sOwjIH6lwUkchVFB9MMxUX5I5Qj953TDva9B1lHs9YExmMJ0f2uKnI7es174G/DJpgP9sxpG0GgMdUVYjfCKvuEPp04ssIuiU+5hSwcnjsctpn6dKI3O88KSC5GXD/VebQA4WOt6AnMC5zzVka0Gsy/162zQA4jyTuWXN1An/Gw8tyxyojMi8B/i82zc2CUu1cXBJhpIAPB9HnU4tIKzQzfFSNqPuPHUtMX30KWo0WgrKRUpxg1fGDmTiLoUcNd5yTOhsqAjuxG69kFcsH/XPiI7CFY4L6afpLI8qGbpRkbWXuzyyZ7S81CGlrdvOMXhvSDek2V7o1IKpXUzrOOW+opM3ONgFwP1ayk7qzYaSPI7pA7nQe9nHuKruX4Ma0d53xwY5/oqIMVXvhqzcuY5N/HL2FOPxQ1F3WCwejLD8calJofLfNB0cqIonzFCEY4nIqrl9c+g5X3A58cRXxpAsT3fdpekdkugyHR0+iTvtqrsQlIjkDEUjp10Y5uF4xQeBLOe86YQ32xVHR6HjYdlHFO+wCs6VaDiwJmROUUxj3WBZpI73w6F8BunWszU+KDes/Zpi2ZcCUFAknPvk9ePHt/5augnsjsFRJvK
 7mn5LGAX
 kIvxeFGYAPs5YGn2UyaTgcdOZiN6GPcE9qn1Rk6yIbKMTBo/Cc79pSBg0ewXunJaFHAFR5FoZJDJCjLz0Z/KTOerA53lYOpUqKpFNZxygjqNLi0r9YY91Gg6AjbDCf4k+luHMaQfORLjcPDHJRLVnQo7Fy6M0Kljr4CcZKnuiL5Pz72h6u7RQHzquROaPBOE6EDAoVmz6BDowWLajSeAyYbP0G2lL0QQKAPUmjLIKKfOfBf5UDUAOtSkMoufCKZGFszHMOQCBfIMv1txK6cmqjPh9SsIHxwvWeMHSA8fzsxy1TGGjGvTTl3eW9dNWSFaXeLyv19L4PNiscShDI5Ix9r7hJmVVHbUbLboeFHVoTaWlIL7c0SZY4jDB53ulsmVhzKzw83mZ0KQ9MJkXKrc/jo3dzmQzkIM9pKaZXj/o6vP7769Xt3PQPCjnubKL3BQnizlrtP0Zv4gbUngpUiiCDR1vIUDFyBXey231dlxlf8mQbX5wYzt4hO4NGq/quBpN2cea4KHWToyro7wz9Ca4BRKf1PlKEAWF+gCFbtUom2ZfNG7XPJC/EK1tk9DzD1oaEvnPi111Axwdb4oFU96L41EqfHUrpyHBqFDb0kzJYfa9GUG9GgAfZClG/lDD51tNuBk7z6WGCtMuMka4cgZtQCgY/XmVzhxIL+v3jMC5h9UQVh1HGhm1TqKDxsOfuHfskGwQFaf/uCbaTIE/03EItBegyg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The per-CPU objcg stock holds less than a page of charge per slot. When
a slot is short, kmalloc() charges a page and leaves the unused charge
in the slot, and kfree() can then push it over the limit and uncharge
the page again. A loop can therefore unfortunately hit both slow paths
on every iteration. The same limit also unfortunately makes whole kmem
page charges bypass the stock.

To improve this, let's let slots keep whole pages and drop
allow_uncharge, and trim to 16 pages when a slot goes over 32. That
would constitute half the charge stock's per-slot limit, and be enough
to cycle all 16 pages of a default pipe through one slot once the next
patch uses the stock for kmem pages. Cached pages then stay charged and
count towards MEMCG_KMEM.

Offlining a memcg reparents its objcgs before draining the stocks.
__refill_obj_stock() checks percpu_ref_is_dying() under the stock lock
and uncharges whole pages for dying objcgs. Otherwise a refill after the
drain could leave those pages charged to the parent.

The drain scan also runs without the stock lock. If a refill sees the
objcg as live before offlining kills its percpu ref, the scan can then
pass that CPU before the refill updates nr_pages[]. This can leave up to
32 pages per slot charged to the parent, so to avoid this let's have the
drain scan also look for whole pages on dying objcgs so a later drain
can pick them up after reparenting.

In the same setup as in the previous patch, kmalloc() and kfree() pairs
take the following times in ns:

                                             before   after
    2048 bytes, straddling a page             82-98   40-44
    2048 bytes, other runs                    40-47   40-44
    256 bytes, not straddling                  40.8    40.9

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/memcontrol.c | 99 +++++++++++++++++++++++++++++--------------------
 1 file changed, 58 insertions(+), 41 deletions(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index b2bbc1c0fef8..fb766ef066e4 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -2125,15 +2125,19 @@ static DEFINE_PER_CPU_ALIGNED(struct memcg_stock_pcp, memcg_stock) = {
 
 /*
  * NR_OBJ_STOCK is sized so the entire hot path of obj_stock_pcp
- * (lock, accounting metadata, nr_bytes[] and cached[]) fits within a
- * single 64-byte cache line on non-debug 64-bit builds. With 5 slots:
+ * (lock, accounting metadata, nr_bytes[], nr_pages[] and cached[]) fits
+ * within a single 64-byte cache line on non-debug 64-bit builds. With 5
+ * slots:
  *   lock(1) + index(1) + node_id(2) + slab stats(4) + nr_bytes(10)
- *   + pad(6) + cached(40) == 64 bytes.
+ *   + nr_pages(5) + pad(1) + cached(40) == 64 bytes.
  * A CPU can thus consume/refill/account against five different objcgs
  * (typically per-node variants of the same memcg) while incurring at
  * most one cache miss on the stock.
  */
 #define NR_OBJ_STOCK 5
+
+#define OBJ_STOCK_PAGES_LOW	(MEMCG_CHARGE_BATCH / 4)
+#define OBJ_STOCK_PAGES_HIGH	(MEMCG_CHARGE_BATCH / 2)
 struct obj_stock_pcp {
 	local_trylock_t lock;
 	int8_t index;
@@ -2150,6 +2154,7 @@ struct obj_stock_pcp {
 #else
 	uint16_t nr_bytes[NR_OBJ_STOCK];
 #endif
+	uint8_t nr_pages[NR_OBJ_STOCK];
 	struct obj_cgroup *cached[NR_OBJ_STOCK];
 
 	struct work_struct work;
@@ -3462,6 +3467,7 @@ static bool __consume_obj_stock(struct obj_cgroup *objcg,
 				struct obj_stock_pcp *stock,
 				unsigned int nr_bytes)
 {
+	unsigned int nr_pages;
 	int i;
 
 	for (i = 0; i < NR_OBJ_STOCK; ++i) {
@@ -3471,7 +3477,15 @@ static bool __consume_obj_stock(struct obj_cgroup *objcg,
 			stock->nr_bytes[i] -= nr_bytes;
 			return true;
 		}
-		return false;
+
+		nr_pages = DIV_ROUND_UP(nr_bytes - stock->nr_bytes[i], PAGE_SIZE);
+		if (stock->nr_pages[i] < nr_pages)
+			return false;
+
+		WRITE_ONCE(stock->nr_pages[i], stock->nr_pages[i] - nr_pages);
+		stock->nr_bytes[i] = stock->nr_bytes[i] +
+				     (nr_pages << PAGE_SHIFT) - nr_bytes;
+		return true;
 	}
 
 	return false;
@@ -3525,20 +3539,18 @@ static void drain_obj_stock_slot(struct obj_stock_pcp *stock, int i)
 	if (!old)
 		return;
 
-	if (stock->nr_bytes[i]) {
-		unsigned int nr_pages = stock->nr_bytes[i] >> PAGE_SHIFT;
-		unsigned int nr_bytes = stock->nr_bytes[i] & (PAGE_SIZE - 1);
-
-		if (nr_pages) {
-			struct mem_cgroup *memcg;
+	if (stock->nr_pages[i]) {
+		struct mem_cgroup *memcg;
 
-			memcg = get_mem_cgroup_from_objcg(old);
+		memcg = get_mem_cgroup_from_objcg(old);
 
-			memcg_uncharge_kmem(memcg, nr_pages);
+		memcg_uncharge_kmem(memcg, stock->nr_pages[i]);
 
-			css_put(&memcg->css);
-		}
+		css_put(&memcg->css);
+		WRITE_ONCE(stock->nr_pages[i], 0);
+	}
 
+	if (stock->nr_bytes[i]) {
 		/*
 		 * The leftover is flushed to the centralized per-memcg value.
 		 * On the next attempt to refill obj stock it will be moved
@@ -3549,7 +3561,7 @@ static void drain_obj_stock_slot(struct obj_stock_pcp *stock, int i)
 		 * limit enforcement accuracy and potential CPU contention,
 		 * so it might be changed in the future.
 		 */
-		atomic_add(nr_bytes, &old->nr_charged_bytes);
+		atomic_add(stock->nr_bytes[i], &old->nr_charged_bytes);
 		stock->nr_bytes[i] = 0;
 	}
 
@@ -3582,6 +3594,12 @@ static bool obj_stock_flush_required(struct obj_stock_pcp *stock,
 		objcg = READ_ONCE(stock->cached[i]);
 		if (!objcg)
 			continue;
+		/* a refill racing with offline drain can leave pages */
+		if (READ_ONCE(stock->nr_pages[i]) &&
+		    percpu_ref_is_dying(&objcg->refcnt)) {
+			flush = true;
+			break;
+		}
 		memcg = obj_cgroup_memcg(objcg);
 		if (memcg && mem_cgroup_is_descendant(memcg, root_memcg)) {
 			flush = true;
@@ -3595,8 +3613,7 @@ static bool obj_stock_flush_required(struct obj_stock_pcp *stock,
 
 static void __refill_obj_stock(struct obj_cgroup *objcg,
 			       struct obj_stock_pcp *stock,
-			       unsigned int nr_bytes,
-			       bool allow_uncharge)
+			       unsigned int nr_bytes)
 {
 	unsigned int nr_pages = 0;
 	unsigned int stock_nr_bytes;
@@ -3635,26 +3652,34 @@ static void __refill_obj_stock(struct obj_cgroup *objcg,
 		}
 		obj_cgroup_get(objcg);
 		/*
-		 * Keep the xchg result in the unsigned int local; storing
-		 * it directly into stock->nr_bytes[slot] (uint16_t) would
-		 * silently truncate values >= U16_MAX and bypass the flush
-		 * guard below, leaking page-counter charges.
+		 * Keep the xchg result in the unsigned int local, since
+		 * stock->nr_bytes[slot] only has room for what is left of it
+		 * once the whole pages are taken out below.
 		 */
 		stock_nr_bytes = atomic_read(&objcg->nr_charged_bytes)
 				? atomic_xchg(&objcg->nr_charged_bytes, 0) : 0;
 		WRITE_ONCE(stock->cached[slot], objcg);
-
-		allow_uncharge = true;	/* Allow uncharge when objcg changes */
 	} else {
 		stock_nr_bytes = stock->nr_bytes[slot];
 	}
 
 	stock_nr_bytes += nr_bytes;
 
-	if ((allow_uncharge && (stock_nr_bytes > PAGE_SIZE)) ||
-	    stock_nr_bytes > U16_MAX) {
-		nr_pages = stock_nr_bytes >> PAGE_SHIFT;
+	if (stock_nr_bytes >= PAGE_SIZE) {
+		unsigned int stock_nr_pages = stock->nr_pages[slot] +
+					      (stock_nr_bytes >> PAGE_SHIFT);
+
+		BUILD_BUG_ON(OBJ_STOCK_PAGES_HIGH > U8_MAX);
+
 		stock_nr_bytes &= (PAGE_SIZE - 1);
+		if (unlikely(percpu_ref_is_dying(&objcg->refcnt))) {
+			nr_pages = stock_nr_pages;
+			stock_nr_pages = 0;
+		} else if (unlikely(stock_nr_pages > OBJ_STOCK_PAGES_HIGH)) {
+			nr_pages = stock_nr_pages - OBJ_STOCK_PAGES_LOW;
+			stock_nr_pages = OBJ_STOCK_PAGES_LOW;
+		}
+		WRITE_ONCE(stock->nr_pages[slot], stock_nr_pages);
 	}
 	stock->nr_bytes[slot] = stock_nr_bytes;
 
@@ -3663,12 +3688,10 @@ out:
 		obj_cgroup_uncharge_pages(objcg, nr_pages);
 }
 
-static void refill_obj_stock(struct obj_cgroup *objcg,
-			     unsigned int nr_bytes,
-			     bool allow_uncharge)
+static void refill_obj_stock(struct obj_cgroup *objcg, unsigned int nr_bytes)
 {
 	struct obj_stock_pcp *stock = trylock_stock();
-	__refill_obj_stock(objcg, stock, nr_bytes, allow_uncharge);
+	__refill_obj_stock(objcg, stock, nr_bytes);
 	unlock_stock(stock);
 }
 
@@ -3709,24 +3732,18 @@ int obj_cgroup_charge(struct obj_cgroup *objcg, gfp_t gfp, size_t size)
 	 * to allow one less page from being charged, but we can't rely
 	 * on the pre-charged bytes not being changed outside of
 	 * consume_obj_stock() or refill_obj_stock(). So ignore those
-	 * pre-charged bytes as well when charging pages. To avoid a
-	 * page uncharge right after a page charge, we set the
-	 * allow_uncharge flag to false when calling refill_obj_stock()
-	 * to temporarily allow the pre-charged bytes to exceed the page
-	 * size limit. The maximum reachable value of the pre-charged
-	 * bytes is (sizeof(object) + PAGE_SIZE - 2) if there is no data
-	 * race.
+	 * pre-charged bytes as well when charging pages.
 	 */
 	ret = __obj_cgroup_charge(objcg, gfp, size, &remainder);
 	if (!ret && remainder)
-		refill_obj_stock(objcg, remainder, false);
+		refill_obj_stock(objcg, remainder);
 
 	return ret;
 }
 
 void obj_cgroup_uncharge(struct obj_cgroup *objcg, size_t size)
 {
-	refill_obj_stock(objcg, size, true);
+	refill_obj_stock(objcg, size);
 }
 
 static inline size_t obj_full_size(struct kmem_cache *s)
@@ -3813,7 +3830,7 @@ bool __memcg_slab_post_alloc_hook(struct kmem_cache *s, struct list_lru *lru,
 				return false;
 			stock = trylock_stock();
 			if (remainder)
-				__refill_obj_stock(objcg, stock, remainder, false);
+				__refill_obj_stock(objcg, stock, remainder);
 		}
 		__account_obj_stock(objcg, stock, obj_size,
 				    slab_pgdat(slab), cache_vmstat_idx(s));
@@ -3850,7 +3867,7 @@ void __memcg_slab_free_hook(struct kmem_cache *s, struct slab *slab,
 		slab_obj_ext_set_objcg(slab, obj_ext, NULL);
 
 		stock = trylock_stock();
-		__refill_obj_stock(objcg, stock, obj_size, true);
+		__refill_obj_stock(objcg, stock, obj_size);
 		__account_obj_stock(objcg, stock, -obj_size,
 				    slab_pgdat(slab), cache_vmstat_idx(s));
 		unlock_stock(stock);
-- 
2.56.1


