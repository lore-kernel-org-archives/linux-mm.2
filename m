Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0E75B606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 05:38:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HRq9di/e
Received: by kanga.kvack.org (Postfix)
	id 741586B05B6; Tue,  1 Dec 2026 00:37:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 709F56B05B9; Tue,  1 Dec 2026 00:37:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5D03A6B05BA; Tue,  1 Dec 2026 00:37:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id F00D16B05B7
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 00:37:34 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 45B99120D68
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 05:37:34 +0000 (UTC)
X-FDA: 85494306828.22.D66028A
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	by imf19.hostedemail.com (Postfix) with ESMTP id 79CC31A0009
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 05:37:32 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="HRq9di/e";
	spf=pass (imf19.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.45 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796103452;
	b=PuPUJEk/tiS2Jl5JuSOhhnKa7LHNueCyHO8UGxk2HodQq3ZGyUkI/nSmbzqWjqG2Q59kkp
	xN3llvgyZkn7T2QMo7kSlRVGuHad5a6ASVPQv7PatmGXuJhGrbeVmmmJXCpQhIjE3wEQ32
	0Rwtv1l6swnwOCb8oFNlm/C0z5x4Vvc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796103452;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QLZsy5fgvQq6I8m/oBwq/qlOxMxDl7sG1jdOXiVmGDY=;
	b=0PGVKTHZ8kdRDT9G/dt7cKT4xGRjOKzNahvtEGE691qvW9l0dqryN/BIE2vDRn9XIL8QuP
	Ea7UPoh3Fd3vrDvzv0SJ9H2IbMKyIw9tfM5/1HlKiCuEa6XZeXIK+osgdhCzBEOWPO9xeg
	/NyY2PPSSXXwi+4s5q5Cag0oFXxdVFo=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="HRq9di/e";
	spf=pass (imf19.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.45 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1a2af4c8d00so14331c88.0
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 21:37:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796103451; x=1796708251; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QLZsy5fgvQq6I8m/oBwq/qlOxMxDl7sG1jdOXiVmGDY=;
        b=HRq9di/eM+CwisAWI9WXnGhmZCIhAw6ewHnbZwkbnUl5S9makFjir9UewDafst+isT
         Xb6sVicYnxiUnShi7NPTjtsKWbZ6LetoLcbMwwSNU/k1Dt1m7qDPUG6bhYyeOmFu0Z1O
         vnRSjlv9SRINORAc8sCXinZRJZdpnpQ9WULjwWM4zcrHZBJkBNe0iOPnLJH+Ae3nSRMb
         a6hes+4y6VqSuV2u49f3uVw0DLlOYBbcTZByD1/7LZRAUIXgkCm89bRAKntQsmgTkEnC
         WLP0SygtATrT46qKKxwrx/bTSViC5KxEFawmgBi7DeopPZAifnyooxcB+rU3LZwRFunn
         q3NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796103451; x=1796708251;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QLZsy5fgvQq6I8m/oBwq/qlOxMxDl7sG1jdOXiVmGDY=;
        b=A2JiMD5jMREAvrhOUQRTW8fl+00RHcyD8xgFUjFDX+CVKSqk7wW27lO7ofECiICMBD
         r3Sw1dWxMRdo4xr8EHo8irtQ0o0ZPIWMzCslmsdAPvypeNdVrh8DDHsoHzXcB3SQ6auy
         ZNeUp1qZA8jb/U1jFQuVAU9o+byFqr2/5IMtehWZ0RTaKm4VDVFX9XdXNZyxlnnB8Iz4
         ksRW2mZmR9hvsLZyVv2bPBFN6WKDHnAv9uLawUJFToKn4HBdQanN1YIwrHJz2icwHkLj
         C19Q61u8ggdtGz6wBh2xJ/mdf6McD7l+Ezqg45hmDL6xgc1TLIDRLElfEPaFVgNlIoo+
         NRgQ==
X-Forwarded-Encrypted: i=1; AL+hErGxeixuIUatScLSoeZoQn+yDr7KsrP2ftkTvytwznxG9pzIUmfkvIwVD4nuu+WjDhJfAwIW7WrEiQ==@kvack.org
X-Gm-Message-State: APuU4Z/NZByszdOaQI+WSygE3u76UpBa6RAB5bb0tdf5VmGUnwmRoR1B
	n4LtRT63cyjxzRcIp2Y+LfVi7VErYrVXRXYcmQRA1x97JfGUZvmiDKW5
X-Gm-Gg: AZFdTZdNI3T1xE0PPcOUoBgZ0jvQgnsmT9nukd+se6BAdTT+mTZWnMb0w0/vFdafHUq
	xjPOX45DSOlzckl+m6wF2XPoSoeO82UNsY5c4IynyzQ/WBM7ngun14PLSoTAXWif77w1xc8pyM/
	JUNADfLwnC7SArDbCm5EsgV8XHiHnBHDe4PEr1673PssMWFBOjN64uMXRR7WTy2CfQMtMn1JiYp
	OqiuKhOY6rsLZaAF8Kz4+HkZQAe0ApP3DuEmh0vCpttVvqbHySc+o9hnYHfaiBeobqXIGXQkjzJ
	14S+Z5ib0jXqM8wrwuL6XzTB37tYC1y9HZm1W2Al2RSCIKDvxYgeD8KAX6kGheEa5mCwjQyO6Kr
	tWMR9TMq/sTAGUuOs776sscOg2fSoncSGtUPfU0B6UOY9+Kqo9qJPn+b3Xm3Lhd6YSU4ip59kYT
	Pf4oRLJ1G7HMzjofsTXMqamb+h1i5CfavPPvQyK/+UAa1MuEIMH4nOO8mXJ6Klz/B7Qz2bS5AhU
	DHnob7zwCQQgJDThQGR9sXO+7Fz6z/YypHieADfU6Q8Wg31useBhphw+Ritk3F0wS7hdUkdEd/z
	0UoKWwXsTvkmJb+6xSZB4/rsBnyX+vTYMfIhgVN3dbg=
X-Received: by 2002:a05:701b:260e:b0:1a9:c52f:655c with SMTP id a92af1059eb24-1b556900476mr40020517c88.36.1796103451056;
        Mon, 30 Nov 2026 21:37:31 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c3052sm81183292c88.1.2026.11.30.21.37.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 21:37:30 -0800 (PST)
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
To: hannes@cmpxchg.org,
	yosry@kernel.org,
	nphamcs@gmail.com,
	chengming.zhou@linux.dev,
	akpm@linux-foundation.org,
	linux-mm@kvack.org,
	herbert@gondor.apana.org.au,
	davem@davemloft.net,
	linux-crypto@vger.kernel.org,
	kanchanapsridhar2026@gmail.com,
	linux-kernel@vger.kernel.org
Cc: rientjes@google.com,
	willy@infradead.org,
	senozhatsky@chromium.org
Subject: [PATCH v5 6/9] mm: zswap: Obtain folio's wb_enabled status once in zswap_store().
Date: Mon, 30 Nov 2026 21:37:08 -0800
Message-Id: <20261201053711.8090-7-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261201053711.8090-1-kanchanapsridhar2026@gmail.com>
References: <20261201053711.8090-1-kanchanapsridhar2026@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 79CC31A0009
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: eout9q311t8ssyegrkwa87zta3k11dqj
X-HE-Tag: 1796103452-418243
X-HE-Meta: U2FsdGVkX19rwaqJ6EF+lBbr04XkgrWPlk1NX15ca5yZoaWzaaqb2ox/IDlmIiQO1AwqWUZV7UjnwRUGHCd29xq9X4QEbFCOToGEecUG09t9zuor+Cb4flHO6j/gwZghsx3BKXv0c9NtI1ZIDzlqYuToMfJVPRrB5tct/H4ogHmzorYj49/DLWKCOI4VvXGTe7KV9o2BB5xl5R1tfxgYAXopj2oqmhBHbIHwTG3FJXE2X1v6YiWk9tyN3Bq4yXfwgK9hZp6EiXQdumPtncz1d3LPQVSeA8A1PY8ZEZOJBeH4Gpijym66YrbinKBjaSUJ10JF9FWHHQZ/rupj8e3QKsSyNIuhEWp4+2PIgo5ELwd0GKTQkqDBn+daGkr+Yb7uC+PB6p6QnP5gzEiIY+NyXn4HqixTy/8XEqDq5oF8cRa3nu6OqR2X/CZIszXd77sMm20i85e3y0BJtpYPJUx4ed3SdD/RW1tv9KhHzkZ6IVyRfZV0gevrs1StpJRdblgjdFsblMP0ZGKXzBSPUIh0u4TTvb3GE6n1QPgaDsU4vOhO+kY9a9CDzil2M774rMV8PvVncs6Ud1IXGS+xqA5pgiWNPJbg2LXu0fMRLF87nBStwVuSMULJg2ji9jIInEZQcDxTEEAtg6VjVrP/DgGGbg/sSnV5eSp2kqSFAGreL9VNUgSb6z2XYk+mdBz/ezJjUCeaRmlPaPV1eYp0ky/yli088V94yzdqR7wksbCX2EO9TYnrq3/8xsbGWJ4R6os88JwpNNbuq0xSqHU/6QaSFxn53oF/TTHSgIzVovwxOb29lJCi+OXk0t02DkRnZH/dbRJoQjizb56n8T4e+DTZmQAqFDJkkqZ6dEBLWD2WmvGfD1g2IweYdb8kNgv7GIcDxQaO/PQdytGSiben2y6IRbXckEbQK7CUxO0YG1HU48MZuh4/+z3fiM5w7MSMjAKk+pZguCVtDddHbcVJlaS
 B5vwCqV2
 tpMAS+/+igYAPRpQWCgohpMstwnv5/oSx2jikYwhixrS337xAN2dULbH4XrvMLSZLMZaAjkuKXrfic/lCsLFYNyi/cLok2iNF+nSKyC6lT0D8xpxgDri+/3X7e/qSAyVHL5Dp9R0bT5MtEomKv4KiO/acG4Ku9PN/FFDZB0meHWRWoLXXX9jEX0JaBskogFXM92OfnFhtC8wYxS8gA1rpz5hXXuKh8qid3D8+6zgQ9XElce88jXKHzw10b3E0qcClj1KwzYsA4usqxut+Pkqi9ttmp49Is+UJKrmJFrTo1KL9KVPvcg57RP+HNkBQxPTihphIxqRtRusRIZnyG0DCmNc4BssWYhyziXQiKI6l50g1MSEBG28Bc0pnt0KIFBJIJog+mCbzPX8FOFgujTyIpi4XNnPLKqZ0o6yJEPwRCzooM1pG9oH3peUOd78J1YMtVNSNJ7LzCcK5LfsMdL5NJYzretNhzHert9Hkzufh3YvwY6HkT77OMbo8+q2lId1wGTPmkD+NXr2qB3lr47nLtKLDrPNR9qEFQtWh+xKFhuf4dYrI932mwa0rgjgxogQRT2bqr/iShFdS2+HBxns6SEvr4AoSUCzTLVaSpK17yuJuc8YlWfAvHC7SDt0sjnYHJwsdyMRSdiDtWxkK8PLe7D5RB6TZ3VvEuwxlp+T7AQKarMg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Instead of querying mem_cgroup_zswap_writeback_enabled() in each call to
zswap_compress() for large folios, obtain the folio memcg's writeback
enabled status once in zswap_store(), and pass it to zswap_store_page(),
which passes it to zswap_compress(), thus eliminating redundant
computes.

Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 mm/zswap.c | 21 ++++++++++++---------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/mm/zswap.c b/mm/zswap.c
index cdca497ef8db..c0c00696599b 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -890,7 +890,8 @@ static int zswap_cpu_comp_prepare(unsigned int cpu, struct hlist_node *node)
 }
 
 static bool zswap_compress(struct folio *folio, long index,
-			   struct zswap_entry *entry, struct zswap_pool *pool)
+			   struct zswap_entry *entry, struct zswap_pool *pool,
+			   bool wb_enabled)
 {
 	struct zswap_comp_ctx *comp_ctx;
 	struct scatterlist input, output;
@@ -942,12 +943,8 @@ static bool zswap_compress(struct folio *folio, long index,
 	 * to the active LRU list in the case.
 	 */
 	if (comp_ret) {
-		rcu_read_lock();
-		if (!mem_cgroup_zswap_writeback_enabled(folio_memcg(folio))) {
-			rcu_read_unlock();
+		if (!wb_enabled)
 			goto unlock;
-		}
-		rcu_read_unlock();
 		comp_ret = 0;
 		dlen = PAGE_SIZE;
 		dst = kmap_local_folio(folio, index * PAGE_SIZE);
@@ -1532,7 +1529,8 @@ static void shrink_worker(struct work_struct *w)
 
 static bool zswap_store_page(struct folio *folio, long index,
 			     struct obj_cgroup *objcg,
-			     struct zswap_pool *pool)
+			     struct zswap_pool *pool,
+			     bool wb_enabled)
 {
 	swp_entry_t page_swpentry = folio_swap_entry(folio, index);
 	struct zswap_entry *entry, *old;
@@ -1545,7 +1543,7 @@ static bool zswap_store_page(struct folio *folio, long index,
 		return false;
 	}
 
-	if (!zswap_compress(folio, index, entry, pool))
+	if (!zswap_compress(folio, index, entry, pool, wb_enabled))
 		goto compress_failed;
 
 	/*
@@ -1624,6 +1622,7 @@ bool zswap_store(struct folio *folio)
 	struct mem_cgroup *memcg = NULL;
 	struct zswap_pool *pool;
 	bool ret = false;
+	bool wb_enabled;
 	long index;
 
 	VM_WARN_ON_ONCE(!folio_test_locked(folio));
@@ -1658,8 +1657,12 @@ bool zswap_store(struct folio *folio)
 		mem_cgroup_put(memcg);
 	}
 
+	rcu_read_lock();
+	wb_enabled = mem_cgroup_zswap_writeback_enabled(folio_memcg(folio));
+	rcu_read_unlock();
+
 	for (index = 0; index < nr_pages; ++index) {
-		if (!zswap_store_page(folio, index, objcg, pool))
+		if (!zswap_store_page(folio, index, objcg, pool, wb_enabled))
 			goto put_pool;
 	}
 
-- 
2.39.5


