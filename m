Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 42275606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 01:10:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=tgUSVVGs
Received: by kanga.kvack.org (Postfix)
	id 2ED846B05B8; Tue,  8 Dec 2026 20:10:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2C5636B05B9; Tue,  8 Dec 2026 20:10:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1DA5C6B05BA; Tue,  8 Dec 2026 20:10:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E347C6B05B8
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:10:13 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 63DD51A02A8
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:10:13 +0000 (UTC)
X-FDA: 85522663506.24.228AE61
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	by imf12.hostedemail.com (Postfix) with ESMTP id 631AA4000F
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:10:11 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=tgUSVVGs;
	spf=pass (imf12.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.177 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796778611;
	b=7+Bf6YYXXSB/BGiG5UXZ5QTtLq5kdZ5JGQKuGGaN1ZGXlogTWxlf9EB2ZUd1BY2p7PYk5+
	8q2cAqJGWEMEroyTVh7kOEJ+0i0Nq2N++B9tbPTDqqTF/ftN3R7fk3z5lzYRJBv11oywhn
	K/i+dW6T8XZ4nieIF+oJpcXwFxQG/Ng=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796778611;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vk71ATPco7ngjSLIKXP9JOrfoyvnIYOqN7lL5nG9QMs=;
	b=MYWcqrfcEsA5KLwodQXVV/3Uvbiml+Bus/A8CEqhwVV6QDzCGfJwuyDAlrj/UrhePtdUls
	j7bRcdojdHjkqzG36ZGwkM88UhHuaiHhsw1Z2B7c5fbEjhNhpqvWOOOxgoKRPc2j+T9ED0
	y8rPtrA6s0qhxHlthA0TJa8UIXeVl38=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=tgUSVVGs;
	spf=pass (imf12.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.177 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b5e346b658so5018397b3.3
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 17:10:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796778610; x=1797383410; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vk71ATPco7ngjSLIKXP9JOrfoyvnIYOqN7lL5nG9QMs=;
        b=tgUSVVGsclrHX21qOPVRbMB6i8uFzdCE/PlO3sobSMEmdNUoWK7SlqxeTAj/2cEhpw
         EFW9D2IiuLDVZQN4XNZGPwsfU0Z1vhS8ZJWdDIJdtdtvqfQp8T5ATPxJceNzHbEIxcBb
         lWaYBjoMGR9gIGigxZfvvMXiRI2WfK74b4UR4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796778610; x=1797383410;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vk71ATPco7ngjSLIKXP9JOrfoyvnIYOqN7lL5nG9QMs=;
        b=mVCe+YC5qk8wH5nxKez8vs5mLs+1o3ddleU2nBzuAzzu9EUyN2cZ5gJ+rx50jssOOL
         IjGWUc6NUW7uf9ehR1LD/jfyPkrKPl0VGlkI20f463c35tACI3cJN0b9+NJaNy/xyFOS
         5WUxOoBw/e6RvFmuLokC9/PjVJQZYyZ53/4xIlgeWFBw9IZ+E7eeFDa+CH08cHlWBjev
         yE4d0cCmpP7OZQ3SNhWHlvoAUepQfr4bwM1rqyurB+0xB2KNh6b9PTz8rpsqTtzZnRic
         ve4XyKRty66YnXoK/4rsWQBgbPCFA88djm/rzgG1KkODK/S07FrWnMPO5IzUaeTYBh7J
         eyPA==
X-Forwarded-Encrypted: i=1; AL+hErFwuOZdCBFJ2b9zCm33SipiPKkIlEhGiJXl8JQxDW2gs33bOEc3LPEKDp9Ok5vprDVLCoVj60Nrqw==@kvack.org
X-Gm-Message-State: AB4q+uHsQzWlQj8MqvSZ2lBtaGbO1xRx7voMoCnATFhUX5lV/mB3Bb9c
	LFADY0AzWayxAoKmkhcOFlLehktTvbowVQrvytL1gUPpF6H8IangKEowUkwlLYo5LvU=
X-Gm-Gg: AZFdTZcY8C1GeaBAoSu03K9xgcI3ChuDvBZgfAGAcaf9h5KxLK3b9hBsEsX+KB7NpLT
	Xs5PBamTVw9Cmi+mRJhaZTmcKKFvjtPkBmRlC9Rdy7OFAeWnUNYqf3NwGfj1lf9QCA/RuLCQinw
	scPjg1lfplfIj9AlZSnWGGOuZaDe1usf8kwuone0Z8FDiwLWq6AZ87CrtiKv6bziR18tMnEy+na
	eH7vfDBZ//5x/wFPWoHZILdnxH6XH3xOANGOBLZJEdthuBRz8nBClctUUaucd8g/TQj9zoWx2xA
	FMDXKO/y3tMCi27WbyxXFl89OzHUF3UmRI73tnPosj5moKcCzrYFrhL7ct/m15RY76NvreYKwvC
	iG4JJHzHT9/+OjcpYO27K5vD2XMEY8OnKdt5GvTKLHAP1qt5PR4elcFksL21Y2vxkD7dBznUsiE
	7GwSslzQ/rRBbVb8Gt/P8788toc0OnufmWWItZav5GOBvyfOpOxC3vXi8g0N9BPxSWrjWNhhSHJ
	gcOHvd0op63pOcyayNFCgxvuNIyIqtBNwNvLNeD1M3J87HZbbY0XR6QedfsGC0gRnYxcpvuXqeH
	jy86SAW/5M+GU2+I59V9GhByXl5I0ZYVAtSVu7FICIyCiQ+ngop1e2yEvBYm9RUCAJtrJapyW1H
	OZoIq0Lc1LvK+HAtmzhs2nE776gB4qAnt8dvs8XiBZ5pTbmB7fGA/6MwSLu3mYXi4rujFezArZJ
	Hs1J/0KqorBOdORtvmBQaDUUW/sTNcR3BPbnSITUNVbIjwPU84ZOPdPjGSw3pqlF/ceJHBVN4SY
	nkP4Ni+nFjGipmJAHo=
X-Received: by 2002:a05:690c:e3cb:b0:8b3:3caf:11a with SMTP id 00721157ae682-8b7358b29b7mr5912927b3.4.1796778610215;
        Tue, 08 Dec 2026 17:10:10 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b73670192asm3508837b3.42.2026.12.08.17.10.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:10:09 -0800 (PST)
Date: Tue, 08 Dec 2026 20:10:07 -0500
Message-ID: <070c84d893a085c73515f258fc8db1bad04be3b7.1796765404.git.chris@chrisdown.name>
In-Reply-To: <cover.1796765403.git.chris@chrisdown.name>
References: <cover.1796765403.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 3/4] memcg: cache whole pages in the per-CPU objcg stock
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
    kernel-team@meta.com,
    sashiko-bot@kernel.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 631AA4000F
X-Rspam-User:
X-Stat-Signature: hf3ydywy9r7ji6phui4ccr5to6tnraut
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796778611-223357
X-HE-Meta: U2FsdGVkX18wsv+4+ihl2aDqWiXxPomhEaUwIsfoly5CuPVFPRel45UCuCl/z4b+3JZYAS1ASheH76PWP3NNkRUkwJQZ/6AlTDGgMQH73UkciMzTobbW0dwOsz+GPV1xd5+H7bicCjYdzdiZuU4BU8EkjmSsYE8LNj1JmMJrTvovI+xfOWDN9F4NOMIlD5SNWvADxfIun6PLPpTGgYZsad6+XeLCgbg6aKnBVuONxRpySiiTTogVeVqdkRlD8xCOX320/13jr6E0qjfjWjIpjP4BjNBYawKjrxz1nZ4ItkNhdIv5ts9bSGhtbCRVXpTSd0FQ0pC/T5fjbUT4cpAZ6BNvGHL3oSejh/E5ArX4cr3UznbbfUZnRc8EZ6wixQavPjdTh98XLIfhk2/4kP2FxiuBgmvp0weXucukIXY2GHxIMOUiByFxxEm4IojXQf8pn6DR4tBuYskDP+/fjh9ZPMNblTTcjtZ0J2AxTW3kApAcS+YzEejbK8CkL/Z1l/GJs8Pj8McnZ0jqf3SObaXJ3sz0OpZSuHr3X2tF1uvgucQROm1+T1N/pY1j388gkie0AgcvONoEZDX1RMtsgsRrtcPcOvJdkfYK6oQHP8RRas3RoCgnphLoZNsesTaeUXKQ653U8MwYsWbnCu2I5Y9zPNhSsb/YMwQwjpkIRPjv2dO0c7obEOY0jIimEvUo2Hk+BwMTjwOnvxucOQL9D1g3BxY0zrMYGjceciZjJIP5Z8vZlHjyOQhQnA1fkRM6gJOhl4mC4V42as8xucmqpuRMcs39Oa/8f/dplNqAx+yGanuA1eF4Fs1+qlaOsHAqBy6ca0paqphlZolkcWndvSp5/Tz5dNZatzzNkXm7BM3LMW4StzAFqZBrfHKd+KYHIyLjE5z/wYGLeyyzpVCWJVr3ylAFnpu+3K+8F9rTSiYrXpB38tEyZbGu1FzV1MmLlRCgXKwauFvVBMcBnZr9kxv
 rzJFl4nL
 1mldyVvrcnP5BQp0f901oz/nt4HVfWHeVXOw/vD839LgaIpydLPGvbuXz8MsvgpLyD6ckn9N8PhkD9ivatdLM27qRUqJ9THng4QhYB537Yo5trk8KOfCsMfZu4SXv1eFmHc7TH0Zl/0Bn0i/ObB4ca4+Mclv6LpRsONaLSCJoliPBbhN3zLrtWr/LwQ/Sq2htSk0fb4GdNHY86nkQbMM2AMbahUq4sRqgWpgP7VnJiooA4LMtmyKpYwfTbNZ6jQao64Nou6qCBAx/pMmqj5tPDfYsWAkcngXe3dVKBY38PVprhXdfAukE4q9MNAqRCxPBUD8F1rfxtuRprYeyaZcewinZVSJZhPb2m8JkrrVNY2CmVxOTRPJbEIB0/b1b8Ptref25WFX4cdjDzD3qhePaEvuhdqLjZ5hfSFqbULnzbGLn7Jtuc4CaIO4q6jsYxmZUzUYIqPwHsq3zULxSkUOmEwb2kFbZ9kBTdiL3FtP/B/uFt7Z8Z/e+h4aeocHhlk3IEMDJzE1hCPFC/R2jpd0VPLNj3A5+WIMOitG+zC6YF3QovVcf9X54DEpeKOFGFrjSdceiFn806sSK1U44GJOSRVCLJ1HsS8ywa0jZ5k8WN6eRq3hd2epM8pXsV3kDisYs+Jt7xK479UfR4Fw8Tdns1+kzNGNkMSFrTVOYUEWuiIHvJejRy+SRsiPWU4ixDE6+AlVM1CcKMMXLhgpX0WKXEbRl41plo58vex9yiLSt7mhOGEtZbtB1v1/YbKhVBB8dMqXlP33amJSjaE4=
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

Offlining a memcg reparents its objcgs before draining the stocks, so
obj_cgroup_memcg() returns the parent by then and the descendant check
in the drain scan never selects their slots. Let's have the drain scan
also flush slots with whole pages on dying objcgs, so the offline drain
releases pages cached before offlining. __refill_obj_stock() checks
percpu_ref_is_dying() under the stock lock and uncharges whole pages for
dying objcgs, so a refill after the drain does not leave pages charged
to the parent.

The drain scan runs without the stock lock. If a refill sees the objcg
as live before offlining kills its percpu ref, the scan can then pass
that CPU before the refill updates nr_pages[]. This can leave up to 32
pages per slot charged to the parent until a later drain picks them up
through the same dying check.

In the same setup as in the previous patch, kmalloc() and kfree() pairs
take the following times in ns:

                                             before   after
    2048 bytes, straddling a page             82-98   40-44
    2048 bytes, other runs                    40-47   40-44
    256 bytes, not straddling                  40.8    40.9

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/memcontrol.c | 102 +++++++++++++++++++++++++++++-------------------
 1 file changed, 61 insertions(+), 41 deletions(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index b2bbc1c0fef8..770153e99a48 100644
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
 
@@ -3582,6 +3594,15 @@ static bool obj_stock_flush_required(struct obj_stock_pcp *stock,
 		objcg = READ_ONCE(stock->cached[i]);
 		if (!objcg)
 			continue;
+		/*
+		 * Offlining reparents objcgs before draining, so the memcg
+		 * check below cannot find pages cached for a dying one.
+		 */
+		if (READ_ONCE(stock->nr_pages[i]) &&
+		    percpu_ref_is_dying(&objcg->refcnt)) {
+			flush = true;
+			break;
+		}
 		memcg = obj_cgroup_memcg(objcg);
 		if (memcg && mem_cgroup_is_descendant(memcg, root_memcg)) {
 			flush = true;
@@ -3595,8 +3616,7 @@ static bool obj_stock_flush_required(struct obj_stock_pcp *stock,
 
 static void __refill_obj_stock(struct obj_cgroup *objcg,
 			       struct obj_stock_pcp *stock,
-			       unsigned int nr_bytes,
-			       bool allow_uncharge)
+			       unsigned int nr_bytes)
 {
 	unsigned int nr_pages = 0;
 	unsigned int stock_nr_bytes;
@@ -3635,26 +3655,34 @@ static void __refill_obj_stock(struct obj_cgroup *objcg,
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
 
@@ -3663,12 +3691,10 @@ out:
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
 
@@ -3709,24 +3735,18 @@ int obj_cgroup_charge(struct obj_cgroup *objcg, gfp_t gfp, size_t size)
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
@@ -3813,7 +3833,7 @@ bool __memcg_slab_post_alloc_hook(struct kmem_cache *s, struct list_lru *lru,
 				return false;
 			stock = trylock_stock();
 			if (remainder)
-				__refill_obj_stock(objcg, stock, remainder, false);
+				__refill_obj_stock(objcg, stock, remainder);
 		}
 		__account_obj_stock(objcg, stock, obj_size,
 				    slab_pgdat(slab), cache_vmstat_idx(s));
@@ -3850,7 +3870,7 @@ void __memcg_slab_free_hook(struct kmem_cache *s, struct slab *slab,
 		slab_obj_ext_set_objcg(slab, obj_ext, NULL);
 
 		stock = trylock_stock();
-		__refill_obj_stock(objcg, stock, obj_size, true);
+		__refill_obj_stock(objcg, stock, obj_size);
 		__account_obj_stock(objcg, stock, -obj_size,
 				    slab_pgdat(slab), cache_vmstat_idx(s));
 		unlock_stock(stock);
-- 
2.56.1


