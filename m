Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 175BE606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 06:32:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=DgL9dIbr
Received: by kanga.kvack.org (Postfix)
	id 92EC16B05C5; Wed,  2 Dec 2026 01:32:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8DEA96B05DB; Wed,  2 Dec 2026 01:32:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7CDA16B062A; Wed,  2 Dec 2026 01:32:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4A1EA6B05C5
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 01:32:17 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 3C71C8017E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 06:32:16 +0000 (UTC)
X-FDA: 85498073472.17.811E48A
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	by imf18.hostedemail.com (Postfix) with ESMTP id 5EC6C1C0013
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 06:32:14 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=DgL9dIbr;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf18.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.172 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796193134;
	b=hBReJbqMcRSfxxfApn7vG/zWU1HZpAwPVwEzJLZfnZoruwdVAR9C1v7sbswo+odr3W3Ban
	LkxYkwWZawZWEMEZhgt1BtaATsMzErRfSeP2pv4SEeA7LsT4eMVU8eEkKfYi+EQnXRQ11J
	DW3yVVgmUMwNAjWD24L/5LpcDOWfVko=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796193134;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Gxm4TUtDPr2Tmaanv8CeJf04yN/dUs2nio1wPq819cw=;
	b=2EwgvVHHS2jIBo9yeMbVzOzla+61aO27UhFpb7yRY3cxJZKW1cjCyCijw+Ztz7Jo9S2WxA
	2SROXkz9zRD2yg5bgVHy/2d0uX8H1dLvtNKKOFXrkR/n1OmIwS9IfUNEvJ7GxfIy6FIsNV
	wWSOg7/4HEVFrpQmGVp8xilPwXJ+UKE=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=DgL9dIbr;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf18.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.172 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b30cbfa628so93835797b3.0
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 22:32:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796193133; x=1796797933; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Gxm4TUtDPr2Tmaanv8CeJf04yN/dUs2nio1wPq819cw=;
        b=DgL9dIbrXXDHX4cnmxxSrycRnXfikd9R97iL9FJH++gQZMVACVOxRY0XO2WknuaL7F
         jy8Bpu3hY/RPUYQulxIFa7VeHPnn+Q+B1Y3J4bXr+BjNxK16qn9ZGMQlqCjpali0N9KF
         bhovFa+6PMwV7IdCPWRa/FGSvX6CKnhQHt+wM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796193133; x=1796797933;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gxm4TUtDPr2Tmaanv8CeJf04yN/dUs2nio1wPq819cw=;
        b=HFKMI1TWbE222un4rkJi5We12LaUjjGbLc0Abi3ZRQQt+aocDnA42O8c8o2NNY2xYX
         v3azpO+oABeHsXJMnzj0bvvvNyUMcMAA4lATYAFBFxxjKPntdlo8kkfJiP4gI+4AJx1l
         Y5Qdzw03ZPcnGRx5S+J1xXuEDKF/Pnuas1YLhWmUSCj/tSFdHox4yfs9w4Jo45BRslfl
         IFF7gN3RLVVaQ0hstNHkoREOGIEtEUGIxu4C2qjAv8Ap4DdBeyck2iiLaVKbTlfcp5rE
         OHvdbjzH38QSgCAeAf5ht3puxEvPt4ePrIia5GW3mQJ3gUosa7Y7e0wy3OTGN4KoK0YA
         LhJg==
X-Forwarded-Encrypted: i=1; AL+hErGMSsqZfNUcQA/6ZDmnLJr8hFftfNj/PcxFRtj8HP1lTd8iM9wEJ0kUvXHCpVm/yxLpiSZHzhl4qw==@kvack.org
X-Gm-Message-State: APuU4Z+6LZsWe1nb/qEHpNOBjN9Ac+RPgDcX559iIk/ffCD8lcRNK8hk
	QMfR1/HqwlfRrfmS7f9XmFQ7WHYr1V0Qme8gOw131/x9tshnrN3kbcSloNuvIBjfLK8=
X-Gm-Gg: AZFdTZc7Ga5VRZDxJznnvITih/nWP78UYHESBveokhjZ0y0F5iC5LIUChOvKEAXK/oa
	lXcn/w7TxcQDREm2W9NvPZKvNjbwODzyeKHcKBUW8WZ2fC5BNs6jitr3ke9dqT7FV5ZxUDjNnk6
	dYeUIi7sR0ZjsnzowgNKOaspSrtdutZkpTuFYEoRSBwW+qMKTuo5OaJCm3YaCaH6kNigpnagAFC
	jIw2PYDeRC8nbHNyv/kniFBPWrRgE7iEyIqNEJJs1sS0AgGBGIeeszXQ+zWptZMSx6ll4nBvufm
	caQa0YD76BltQ0IIw+Cbpgg+HXszCUVsUsB+qf//VzaUGzDKJb2+kzyklOyhUsFaIForNGXfe9o
	S+Bygj9MSZ7Hn0+m041yOtAEm8/uL7WKEVUYVhb+JHaF/tmrDaLc67gfl9uLgEDYY75h2DlQVz0
	YiuaBzt02OAt6dC6e521kCuZGC9Q5xIx2qcj1mvF2gTrYGLBUBVK9HEUAd55UoHwkU4SS7/6YJP
	62H6Zbc+i4vrj00w9eLZ5xxVSPhCUE5DKg2YjwZeb7U8K+wi9OZ1WQQK9E8EVPa9AEjpilyYwWx
	V3MpQw4QGNqP0mlPDihxCW+C6TEKe+wcjfuZJLgkv9/l8aas/6hgdWmmJ3aEIPs7fl3L3P/WbIv
	zVTOcZfZZgnsdl5Zic/ayLFiBnLwjj0kiGT5v+7XI7iOsgidPlb98XOloPCr4nh31HXBJZ+1maM
	IxX1VchN8vXlkmvlsYJuhmFIWJdzFXe3GD8PSyMK3aMr6c2tudtJbyLbNEqes2QMUf+bCYR9g2N
	L/XAe2a0KWUwuODtLCS6S0=
X-Received: by 2002:a05:690c:6182:b0:8a0:76e8:c738 with SMTP id 00721157ae682-8b5201f370cmr173902487b3.0.1796193133469;
        Tue, 01 Dec 2026 22:32:13 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5201bb6c7sm153849427b3.6.2026.12.01.22.32.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:32:12 -0800 (PST)
Date: Tue, 01 Dec 2026 22:32:11 -0800
Message-ID: <58bd4ca045b33b71cec8509e893f4ff81e372dc7.1796126791.git.chris@chrisdown.name>
In-Reply-To: <cover.1796126791.git.chris@chrisdown.name>
References: <cover.1796126791.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 2/2] kho: drop the handover if preserved memory can't be
 reserved
To: rppt@kernel.org,
    pasha.tatashin@soleen.com,
    pratyush@kernel.org
Cc: graf@amazon.com,
    kexec@lists.infradead.org,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Queue-Id: 5EC6C1C0013
X-Stat-Signature: 96hzpwza64wuxbxdcwm5utj9sjf1sbbh
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796193134-764613
X-HE-Meta: U2FsdGVkX18oLQMgg/7O7H9Z+por3g6WIjXCy3YdgA+PDqj6YS5Ecy/allaDvhU1IC6sUo2P5KvWg/WyRet/IbkfCCgI3NQtu8WgOm4Jb/0DQFcJ90QnwtuF8BbqDELOwCNTZD/pKdAeqTaGMAC13cbNlMFIQ2OUXm0Eq8OZ3nR9stRJgeShs89suZfDaJk6lUu5Spwe9CvP58Mr8PMzot4xNlWLW37JJYzDzRWjAAmb12ECrWcTKJWbMkDBwoxg1MWBARk5SHpL55JzPKF9vJwdgnHPmRjZaHlOvoRfd6qh40/XXCzglFwQHcTCBlltmeHw1qOjf4Ub6f+62GrGcwd5jdEAM+08f92BvdPSw9xTDI4HtkxkwusQc7LvHudtg9bF/jRvwngZfvMDB72fSUmvqRiUKvotYAr+jBxOoMuxH5+SDgdQXTh3y65YeskI3yuw5eLU5PvJAZ+Bc6tO5jgF6qsEbwz9vmOIXfVSf3aKxg2aShJrrDZwvYnVs2q8NTEVbS9RV0x+X6X7n0OtekNf4Rz5b8ve6jL0wZUiFnr8Q3wL9uQsX8703tz8Vo5Js9GnwyXY16RYV95lFBkP+1kqo0pvZ+luui5LRoeHw5vmoxwbHEa++fRJbKcLqwP+EntC7bbrJdg0KLqP8DzdX7A+dlTYm57n5TXJ/+SvPvqGpW5vdNtOX4YYFRypO+tGxk0T3FhvvIlc+jdZbMfskWK1RCS520yurs4nYEWhCA+jL5+6rwpKsqz9KLKPT5FNKk3gA/EpozFMaKgeM9E/vbbGwOfzMtGa/NvOAXcVfjgO/1kcbwfSyFJGtcV+pDF7NdFIqwKhJdAGJkI+q8gdw389DqcXdC+UcvUcIYboXmowW5J/oKJW5rQUICzViLkWOzGCIsVsOw3Wi0OXOcadmW7f5DdEDd23DNX4yxgmXgeXPPpe8WD6XYVPJV1zGTAXl3aMxkcSEUQOj7kRrAB
 7eQS1RR+
 GrN4KdiMTDM1j3uCvXhRDvH3o4n8CpDqhI0DSLdeaE0FXOjb7L2Ir/omV0q49z2AgDUBhhXYeKt5n7iaLyQTbfT4UCJapzYXnYpGFkMOoCknDX1zhJqivGwyq5gezvBwqgbn0AW6HOwZqG7jRmj3WtnlI7G1AyAEru4L1P2dd5RCKLINSt1AkWxu1eCLRNjj6DTJHbL7q/9GWKThp9s/o9Nb7+YdRXypE6ShZHZ5m5IVZrvBmM6bmEO2hJcJYFS5bmEeAlo64J6PDKVIyM/h126qol/6JW/Ru3y+/SPh6ZWNKEkWl72a3xSWiMeJZc+vUnsSWgHUP6tQIlvshOhRVJIv3TFsw6uT7jEk8qsn0eSjM88F008jhk8430TVJh7UFVxnL5/9l4NRHJMqpmMY56EFfOc5Xjbl+KuZDN//1Mald829jvtlYyw/8bH3/Vro5ILfewW2iPC2vFKU5CbamiXps3bdVQ0wEW7lPi95sr8EnXPvP0wnpLNWkhmmuwoTC7dLvPC7AgMs6zmboiFatIL33W3AY7M9oC5wSP2uvfzc2PQxooiopeTCRB1Sf7KBglV95k7dsvm92myxxNmLO/iOdCUmUc2HkGDwnxRrv+xsmZgWB6TeOLupzJ3RLWy/B1/p86R3a5Z+/MDE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kho_preserved_memory_reserve() reserves each range of preserved memory
in memblock and marks it noinit, but ignores both return values. Either
can fail when memblock has to grow its reserved array and can't find
room for the new one, which is unlikely but possible. The boot then
goes on as if the range were reserved, and two things can follow:

- If the reservation failed, memblock_free_all() hands the range to the
  page allocator with the previous kernel's data still in it, while its
  KHO user still expects to restore it. A memfd preserved through LUO
  can then get back pages that belong to someone else. Oh dear!
- If only the noinit marking failed, the struct pages can be
  initialised later, wiping the KHO magic, so restoring the range fails.

Let's return the error instead. The walk then stops, and
kho_mem_retrieve() logs the failure and drops the handover. The boot
carries on without it. Ranges that the walk had already reserved stay
reserved, since freeing them would need the same array growth that
just failed. The rest of the preserved memory is released like any
other free memory.

reserve_mem= revives its regions from the handover before
mm_core_init(), and relies on the walk to reserve them. They have to
stay reserved when the handover is dropped, so make
reserve_mem_kho_revive() reserve its region itself.

Fixes: fc33e4b44b27 ("kexec: enable KHO support for memory preservation")
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/liveupdate/kho_core.c | 18 +++++++++++++++---
 mm/memblock.c                |  8 ++++++++
 2 files changed, 23 insertions(+), 3 deletions(-)

diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
index 43ecef317cfd..a0429e85132b 100644
--- a/kernel/liveupdate/kho_core.c
+++ b/kernel/liveupdate/kho_core.c
@@ -623,6 +623,7 @@ static int __init kho_preserved_memory_reserve(unsigned long key, void *data)
 	unsigned int order;
 	phys_addr_t phys;
 	u64 sz;
+	int err;
 
 	phys = kho_decode_radix_key(key, &order);
 
@@ -630,8 +631,14 @@ static int __init kho_preserved_memory_reserve(unsigned long key, void *data)
 	page = kho_get_preserved_page(phys, order);
 
 	/* Reserve the memory preserved in KHO in memblock */
-	memblock_reserve(phys, sz);
-	memblock_reserved_mark_noinit(phys, sz);
+	err = memblock_reserve(phys, sz);
+	if (err)
+		return err;
+
+	err = memblock_reserved_mark_noinit(phys, sz);
+	if (err)
+		return err;
+
 	info.magic = KHO_PAGE_MAGIC;
 	info.order = order;
 	page->private = info.page_private;
@@ -1731,13 +1738,18 @@ static void __init kho_mem_retrieve(void)
 	const struct kho_radix_walk_cb cb = {
 		.leaf = kho_preserved_memory_reserve,
 	};
+	int err;
 
-	if (kho_radix_walk_tree(&kho_in.radix_tree, &cb, NULL))
+	err = kho_radix_walk_tree(&kho_in.radix_tree, &cb, NULL);
+	if (err)
 		goto err;
 
 	return;
 
 err:
+	pr_warn("failed to reserve preserved memory: %pe, disabling KHO revival\n",
+		ERR_PTR(err));
+
 	/*
 	 * Failed to initialize preserved memory. Clear FDT and radix so KHO
 	 * users don't treat it as a KHO boot.
diff --git a/mm/memblock.c b/mm/memblock.c
index a450092a80fb..7b29b657a348 100644
--- a/mm/memblock.c
+++ b/mm/memblock.c
@@ -2746,6 +2746,14 @@ static bool __init reserve_mem_kho_revive(const char *name, phys_addr_t size,
 		return false;
 	}
 
+	/* KHO reserves preserved memory, but not if it drops the handover. */
+	err = memblock_reserve(*p_start, size);
+	if (err) {
+		pr_warn("KHO reserve-mem '%s' could not be reserved: %d\n",
+			name, err);
+		return false;
+	}
+
 	reserved_mem_add(*p_start, size, name);
 	pr_info("Revived memory reservation '%s' from KHO\n", name);
 
-- 
2.56.1


