Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 75D27606A331
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 01:53:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t0KKhDXh
Received: by kanga.kvack.org (Postfix)
	id 382106B05C3; Mon, 30 Nov 2026 20:53:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 359846B05C4; Mon, 30 Nov 2026 20:53:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 24A286B05C5; Mon, 30 Nov 2026 20:53:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 0719C6B05C3
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 20:53:51 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 8809E120D0A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 01:53:51 +0000 (UTC)
X-FDA: 85493743062.01.5D5498B
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	by imf01.hostedemail.com (Postfix) with ESMTP id B96364000D
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 01:53:49 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=t0KKhDXh;
	spf=pass (imf01.hostedemail.com: domain of ericcurtin17@gmail.com designates 209.85.128.52 as permitted sender) smtp.mailfrom=ericcurtin17@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796090029;
	b=joACMRTDeJPlqWOspLZBnXJek6FN0FXXs1ilYhsrHceK3WXPTeWqYsWiHJ9qaaWo9sVwQ3
	qOZi/uyOBaxHCQinE2++iKlNijduzklclz+pZ7U9jGAv6SgkoHamAi7Y7MAuWdC+PsJx0k
	tkijignRCCdgFwSgacNrWfl774n/njA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796090029;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=F7HRlWDdlbIYjyPPJNpGsd8duaCBolNp0PAESzGG8k0=;
	b=v7Gya8QN57Mel/c2rxT3G3Fo8lt1cTdqzRHRaaL+z9faaWClZeaHcbio5pF+2u7VqIHh8c
	WpMRWh03JZKCrLZXVGl8kUAtNbuxSKALBtWzPPjwxIKSbvv6tZAHdmJ8Ztxl7VRFEBC5fq
	HjsCMKaVAO2kHrCRlj6voh0l3l7EFCA=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=t0KKhDXh;
	spf=pass (imf01.hostedemail.com: domain of ericcurtin17@gmail.com designates 209.85.128.52 as permitted sender) smtp.mailfrom=ericcurtin17@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb606491faso58196165e9.3
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:53:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796090028; x=1796694828; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F7HRlWDdlbIYjyPPJNpGsd8duaCBolNp0PAESzGG8k0=;
        b=t0KKhDXhWAfxQQlu4g5u/S20W1n+4+Hj6aNzg0EoKkAJq6vJ/5Qjd9upibHWoiL3G3
         fngSTOHbRMOq1isCixiGf9a5UGaYSbXJDb5dNJOhFewb1Vd502uoGcQ3vHA82EQwePaO
         nimHVoGQiXI1pfXbiFZHpFsLOP9sWPzeyUgnNX5AMc/HFYm+HDNcW8ZY/MCEOh+ZfVhV
         md1RtxygzmoqDe5BM/Q+Hi9oU0LvQIJ/mi26UnAPe9sXsEI+1uxptq1YvRNGffKCkkRV
         U1BiDgIMVGzVrG/gbBlx9jAOkGaVZkDdoK+PXOW5GDGdzThSrMHsmlb9+iRyXUEPOosU
         Y5CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090028; x=1796694828;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F7HRlWDdlbIYjyPPJNpGsd8duaCBolNp0PAESzGG8k0=;
        b=vI/8HdeK2Yf+sR4nJN37IR8vL6ViNAOaYEhcqQKL6rMj/ygJXcN7oFuIwHSM0i7wEh
         i95/AB9bb0QTy2o7lBQhX1+zCICr9YtPbIaBvxd7XTrSR/PZcDHyaU3RNyKq5FiFnlDN
         QuBl6yBNktCIxDzkBbdJdEaS/02ddBGrccm5bl42xojLhWCtz3sPTDX17qRJu1Th/C9L
         NsVjBXPjA+VBu/Qy8WCIdIoIReShJdTQtjJ3HYr+IqDKbr763RmZBoWWdExrqQBm6Rlm
         D5dnBIPNvt4vlLJDAo7Mp76IVSKouBsu5T4Ha63AF7F5OQKJLo7dOofkbAAqjrx3AVWy
         dYvQ==
X-Forwarded-Encrypted: i=1; AL+hErFSNq/ozt9aMLNkdL1ZpPSCtfc5NC9NX2WYDqgQJ2xa4U9g6hn2p9DgDVRMmd7Y1yCE3uvcskFtuQ==@kvack.org
X-Gm-Message-State: APuU4Z8pF3iZjqFVsyZVYKUJNzObKY507aNfD73qE8fLHNgOJymwPFh4
	Fq1kZu2GgLXCt5u6S1fYhPwfNE0TSqwYVZIUsp2x2tzP5UQzUPDWyykM
X-Gm-Gg: AZFdTZcVKiAY89IfeDb10qoPKt/viqBWsEsYPMoFgCp+wYQr4LJkdD4qWrhBQw30zfu
	qjRGdveUkiPUk3mfGSlukuT0iXbTzS0+haCMDc2HmWMmoDZ8H4lxawIxZvzFRU2nGEIVNxGiIw/
	dqpSzPoudBOiofNPMIN2lpQZVRp4UEJsVSvRGWyKNOWq5SGwoQo9BhGDUNxdwihxdEy3L+BD8Bs
	BrHe1SJMF7guu1FteTTPSpLLidYR3/2J4uW70SSPDzezl56kN5WIcMSE3VKhaNHqvE9QdxJ6Q27
	OkzGssTTG3tKh5QrdsT5C9ykJoEbUERDP0dvejdaFDYuZtEA7fJCPJlCPh2M/7kwpZ8HAaro/Ue
	WTqVb7kyrK0DU2+EiwJwRbpuGRP0rxfW8/NBmv0+LiVtdegC4nNz2JEeRxlRqcDYqMMFUxuEiSj
	vpLyexDA/g+lGG2ECoWepLDXEp98yspvy+J+9JHAvEsJp10o/u+gvGr0BnefGF0lcvnFgehFOXt
	W5vB4W05W3iTEGk3Rej3uiKwmtxWV4PWpfhmotSUWeg0R5jgw7DclqnstKH1OWjoIhmG23URNxp
	g+2ljuWQbBBJDuSMmawjBzHgIZOaUl7ucRjHrQ==
X-Received: by 2002:a05:600c:8b11:b0:4bb:6871:8f21 with SMTP id 5b1f17b1804b1-4bb88822346mr726386905e9.23.1796090028514;
        Mon, 30 Nov 2026 17:53:48 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.53.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:53:48 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Hugh Dickins <hughd@google.com>,
	David Hildenbrand <david@kernel.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	linux-mm@kvack.org
Subject: [RFC PATCH v2 38/43] mm: Use fixed sizes for shmem str_dup and swap cache PFN bits
Date: Tue,  1 Dec 2026 01:52:10 +0000
Message-ID: <20261201015240.1017259-39-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: B96364000D
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: 5gdrr1dknfa1w833hnuatic7uufazseb
X-HE-Tag: 1796090029-461680
X-HE-Meta: U2FsdGVkX18lLf8eYWhW51j8Xw+T51EiaphtVMxZifT74ZYR25KMUA363vzyQ7lpDUs3fm2CoKbQ9iH4XAph7NkVqgD/hqJ8DQNu9dJ+YXRC92tjTVpc3SwjeMSjoO2ng2skkKECwrKFzBMfnW0ugv+jfe0BDANe3hWggul3qCy/xErRJ/4IyQQK4uwR5wHvCp15iYTSLOXheRADchXWpcabnir9LRF4C+3YOgDjMBTxhI7V3VmZKxHOWKt7ioItN2/nbkEKVtCMN4JaT/vk3HjSbbFOl/zCsFRQ8746zAay1tscUIGEPVZiDHghREBLXUds4wmXNPAHcs875/OFvdD9bcRHq+lJ3Dy4DESWi7h9RxUv7yk/nbq8Rv+h7qDQQpk2PsZVzymE7jSa78T3kq+WdEyN7EsH0HmlS1JGFnihjHAAhTi5RB5UU4YsAS1syiBvUx6qpy55+fVGnmyfG/x1ZFPSYOJ6ZHFgZUZ9N6zEqZcF917juDcJaWrDahtkp75935inG/XGIva2vRTM+3CxyU41absQNTWOLDEwSECHH3WRIpVfxTs6wGnxEFBvczHb4TxbbL+yBYIM6rN4k17jChYInTLwtspXbv+gJZ3B2BuEK6mzfMutgPW2s5tik6w0G0Xo0/vRVjLebYZDAoO7ovYQuUPyXkgGozeLCq2b8XGnRm0xFqPvg+cAS6yZs7hWnlOJb5+iIKsZwZM83lIA6Txza5XlLsg8XfoxQPcurr0x2rr+4NL/gwSqXnE3i9g8U9SPIqpAlCNRQzXhjPJZrL2ztKql5BYyXIJxjE72ssSGKO5wv591IaLK4qD32GkTgQgkCankkAY+1/spnDNA4yt+4kV1C0A9f2D7Jl1RHAeNFfU6YZ54yJz8KOcKbbdW4YlC2hjitejE04tOivVN7yvGoAWMaHLo4oLtEYXP5yjZT7EOaoBr2G0Bh7E/+NlEQKFww6HXZCcz3nB
 VA/OOA/0
 L6UbhzTnVs6jy2v9YX3fLuIWmosCjyHC8t6ZcNvx7nsT72lLfDncvRiGVdt/BJ8+la3nYMSN0pizDYTGZQaA1nuAacvwI9vEDQQlLezL3EzUBcBnnwCXz4mnCt5/N3oW0/nx8BMAkhbn2x2NoUN6wMqyAxLB0sX+rW6Qtd3VQn3mhJUnQtI74BsYN9Oqh0HsmFZb3O5u76oVmTVJytLpX+92vpQwVIVHgHCgli24qAHVf2lDbNGVyUQaNT987mq8iI0OCeUPTR39qaCW40rmDW+2RQZkgfmfxnOstNBH9yaztfwlHOmR5ed2syRokXXMsZoNFq84DZSZpAcyCcu1xpbaGooIaBcK+rUfHHmivtIrWjvi+RgKjeL0xUtD+yWUt4fWH5LtI8Aw0fdcEIwDvbfnyvBUkZ0rjIad5j4/Z9E12PY5ZMdS7iGrAPk3XKpfng1oNueh2KZrh85RYq2unASyCxnp0dgEuWvD8xI+wqNmh39Ootmrp0S0UtWuhI/2XlV5IYCe9WZY0hNiUgK+m6GuQ0/ZMKofYDjKS2X2XStPklmiGu/uVIbYj3fr6HPL/hILcjA2t3pcZz5jMzIcpqceNVaS27cIfQoQjKmJ6yFfzKyduYLWZLw8wi9ngd1B8BNAVfMHG5IufpGKi5aPnjtOkWgCv8sMrZO0jHJG0ZVAWKywX70irDHopLp/BT3xttlXGj96N5OhwVjgaL47xfAYeeFBJtBCxKT5l
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Eric Curtin <eric.curtin@docker.com>

str_dup in mm/shmem.c is a static buffer sized with PAGE_SIZE, and
SWAP_CACHE_PFN_BITS in mm/swap.h is computed from PAGE_SHIFT. Neither is
a compile-time constant with arm64 boot-time page size selection.

Size str_dup as SZ_4K, along with the matching length check in
setup_thp_shmem(), which is large enough for the command line option
that it copies. Compute SWAP_CACHE_PFN_BITS with PAGE_SHIFT_MIN, as the
smallest page size needs the most PFN bits.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit 54043747407a2dc56dcd60bc2b1f29ce193ee804)
---
 mm/shmem.c | 4 ++--
 mm/swap.h  | 7 ++++---
 2 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/mm/shmem.c b/mm/shmem.c
index a5713109c843..757b0906caae 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -5942,7 +5942,7 @@ static int __init setup_transparent_hugepage_tmpfs(char *str)
 }
 __setup("transparent_hugepage_tmpfs=", setup_transparent_hugepage_tmpfs);
 
-static char str_dup[PAGE_SIZE] __initdata;
+static char str_dup[SZ_4K] __initdata;
 static int __init setup_thp_shmem(char *str)
 {
 	char *token, *range, *policy, *subtoken;
@@ -5951,7 +5951,7 @@ static int __init setup_thp_shmem(char *str)
 	int start, end, nr;
 	char *p;
 
-	if (!str || strlen(str) + 1 > PAGE_SIZE)
+	if (!str || strlen(str) + 1 > SZ_4K)
 		goto err;
 	strscpy(str_dup, str);
 
diff --git a/mm/swap.h b/mm/swap.h
index d5bf21f517dc..6dab19c1fac9 100644
--- a/mm/swap.h
+++ b/mm/swap.h
@@ -12,12 +12,13 @@ struct swap_iocb;
 struct swap_memcg_table;
 struct swap_io_ctx;
 
+/* Worst case (most PFN bits) for boot-time page size. */
 #if defined(MAX_POSSIBLE_PHYSMEM_BITS)
-#define SWAP_CACHE_PFN_BITS (MAX_POSSIBLE_PHYSMEM_BITS - PAGE_SHIFT)
+#define SWAP_CACHE_PFN_BITS (MAX_POSSIBLE_PHYSMEM_BITS - PAGE_SHIFT_MIN)
 #elif defined(MAX_PHYSMEM_BITS)
-#define SWAP_CACHE_PFN_BITS (MAX_PHYSMEM_BITS - PAGE_SHIFT)
+#define SWAP_CACHE_PFN_BITS (MAX_PHYSMEM_BITS - PAGE_SHIFT_MIN)
 #else
-#define SWAP_CACHE_PFN_BITS (BITS_PER_LONG - PAGE_SHIFT)
+#define SWAP_CACHE_PFN_BITS (BITS_PER_LONG - PAGE_SHIFT_MIN)
 #endif
 
 /* Swap table marker, 0x1 means shadow, 0x2 means PFN (SWP_TB_PFN_MARK) */

