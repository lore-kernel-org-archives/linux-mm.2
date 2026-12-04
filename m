Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A0441606A32F
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 17:39:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cmpxchg.org header.i=@cmpxchg.org header.a=rsa-sha256 header.s=google header.b=kRb3tMdX
Received: by kanga.kvack.org (Postfix)
	id 540CE6B00EF; Fri,  4 Dec 2026 12:39:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4F1396B05B1; Fri,  4 Dec 2026 12:39:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3E1776B05BE; Fri,  4 Dec 2026 12:39:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 11C7C6B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:39:39 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id C889B1A0305
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 17:39:37 +0000 (UTC)
X-FDA: 85507012794.11.28437BA
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	by imf31.hostedemail.com (Postfix) with ESMTP id 8D0B020007
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 17:39:35 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=cmpxchg.org header.s=google header.b=kRb3tMdX;
	dmarc=pass (policy=none) header.from=cmpxchg.org;
	spf=pass (imf31.hostedemail.com: domain of hannes@cmpxchg.org designates 209.85.128.178 as permitted sender) smtp.mailfrom=hannes@cmpxchg.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796405976;
	b=yyKSj0dmEIe3WkBySuckeoJYDnx/YF8yoZzjHem/Iip5oiDVSB/jUhX+tmM527F1eauyFJ
	nxlDo5d0TAUhvdehnLIR+8GRHaU7Fzq1ctKTjwmcRxA1YJBPQchWU/49cn2QTkZwsVpHHp
	iwNd9TomrD0g8IBEluKDJhQYsVHvbDI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796405976;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=TlZWSjtcPH52jQ4z7m8jdDHOGZAMg6/H7YFuBE5Hk7M=;
	b=dj/62OmJ8/Bp3cdygrymnqXqHAFy17rIikHazcRlhOWASwCUAZ/JvPXZKne4XiF9WfeQrI
	6nW/WvM29EuQpsQJS9euiruCkS841E9HQq5Mpojy4QCfCvHthQW8vMGrNnNPNBhxRJZ9//
	947B4idTL5u7ZRRq7cKGgEKLC8WgiYU=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=cmpxchg.org header.s=google header.b=kRb3tMdX;
	dmarc=pass (policy=none) header.from=cmpxchg.org;
	spf=pass (imf31.hostedemail.com: domain of hannes@cmpxchg.org designates 209.85.128.178 as permitted sender) smtp.mailfrom=hannes@cmpxchg.org
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b4dd5cb4f6so9814187b3.2
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 09:39:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cmpxchg.org; s=google; t=1796405974; x=1797010774; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TlZWSjtcPH52jQ4z7m8jdDHOGZAMg6/H7YFuBE5Hk7M=;
        b=kRb3tMdXDz3AI2OEo978WwcV79tetzrPrjXC4MgBU+gcwh08mJx465Z1+qLSdb6lCH
         JqfpoECy8KnNZX8lqWHJbXuoVzhxE8wzKM9Cp1kEKm3VVXCcoRRqTkaBriWH74FzeTP0
         jljq3UJkaj4CQ+NYAKmmg1w8SZ4Yx5hBxnPN+yfROkI/9s91tO0ZeW/2MP30F7YKEU2v
         AM05sfhu/Iyit3Xm4i80CC6aPaMpcwIteTiz3I8zPIWW6QYS/peMp5ylWsCEkeBOUmVu
         +eG2iZFyop9aQQHgxzL6hAVlIfCVzPSklINeUvo6SZqMxToMSjSPL0x4/aEYqjmNQ9x6
         WdjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796405974; x=1797010774;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TlZWSjtcPH52jQ4z7m8jdDHOGZAMg6/H7YFuBE5Hk7M=;
        b=FOIKUCR8yKs7QeViJYrtrv3UcusWHBSc1hyuVPSDAmrb/lzNAoyXX6+KdNWQT5TH23
         sV9LgsZHETS41A2SpFFyKEnzt4IYDoGTkGkoFwMeXQQAlf6xqehmdqN+DSEMl1t7kh+h
         xYz5UwEHy2LS468QgrqY9p6EoyXEH5HOsT2u8LO49gY7EMDmwlwWYBEsznwoTTVq77OU
         HgbwbnYgLkeZIKNFQdVs8lvgYiK5T2j5ZEGt5GSEcQfHyQR3CJrNZ4zPXQudp2WDDtUz
         VbKXk31JwZzUayiG8bHlflW6HC+O12kPYczL8bWpf0EQ46VknHOWTvD9hM0xdR3c4tXA
         uqXA==
X-Forwarded-Encrypted: i=1; AL+hErGpqyNPF2ee0+EXT5qQczPYbhmvIA0/0XuQmIgilKcfFgQjqen8Evz2L4rA0AhmgLkdlq+zxqKb+g==@kvack.org
X-Gm-Message-State: AB4q+uHPlbSCYfTTCOHClPN+MZZZs4UcPtiFJYgwLzwuhZBd7CJ/66Gd
	u4l39Jl6pMAZLPFoQXuejPoEzUVyW9lsgxy43f6+Gl9SPdIMNCSJXBcrnDzcsadA8wI=
X-Gm-Gg: AZFdTZewn0Av1eJrJRO3MSya6tOW3j+w32cwAzPNmnJDijjy/c89lOAzfcXgWUihSkd
	rrDfOZYtI1HwiQXV51SWu0UVQIMX6uW3n5pmXVgeKfD+TUkBbtvFywyM+5qgeudNxAzRFn/W+sk
	NkxXLwXqX3m/GjHkkJ6RLJCF1FgMe6V24dcU7x0Y9DxPEcWfXFPB3iiXmU1dtxjWAIOGiHYyyZr
	EeLn5qm6Hg38eyxBDE6mjBfhNlVrhkZIR0Ch3iy5Zff9RuCS5HtGP0l7djkQWTl0/a7Mjr24vnO
	lcPPoGOgn04VEmkG5/GuUqv1IwyM49AlIxio09UQrFDULDs+SVystqWHc+MeW+itxa3YWQtVdqQ
	ygbeZm70y9dXZcacltbPBY4VqI36iylGgP8bknfjlROL9ADdGWhDdyfxDGs7VKODO+hYglqE3Mj
	sYTspXSo3JTtxkN1PR9+Ivz/D7Cnt/YJL2lupyZtbC+yQl/6/dFwRqKA9UpTrGdMo4Q5yCfdv1X
	K4Bo/JHzE4n1Z3fQQXq+Bce0CU/UKKroHFe9iJasNoCI4r7xEZ0aMdDcpIb9yme34BBIRYXdt3v
	DsaZIrbwLy3++YwZpqbYmAKmwcWY7+xoqIhzl139isWs2Q9k
X-Received: by 2002:a05:690c:586:b0:8b1:88ad:1fce with SMTP id 00721157ae682-8b660d93039mr16786237b3.42.1796405974628;
        Fri, 04 Dec 2026 09:39:34 -0800 (PST)
Received: from localhost ([2605:8600:200:dc6:365a:60ff:fe62:ff29])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b6604050d7sm12609547b3.5.2026.12.04.09.39.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:39:34 -0800 (PST)
From: Johannes Weiner <hannes@cmpxchg.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Chris Mason <mason@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	linux-mm@kvack.org,
	cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Dave Chinner <david@fromorbit.com>,
	Kairui Song <kasong@tencent.com>,
	Muchun Song <muchun.song@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>
Subject: [PATCH 1/2] mm: list_lru: fix XArray node leak at destroy
Date: Fri,  4 Dec 2026 12:39:28 -0500
Message-ID: <20261204173929.2355221-1-hannes@cmpxchg.org>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: s9q1q4kyydu4e9g9bgunspoitqgp9spx
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 8D0B020007
X-HE-Tag: 1796405975-642718
X-HE-Meta: U2FsdGVkX1/LFCvCn0GRo2XyQDE5MYeAzL05r4hD3QVk1rduao27HZKj5D7Y469YffsjFQY4kV0RQ2NebtN94npRH82dqNWRz6B6V6kkULe9VgXyJoeVoyIGXv3ES3wo/N/nRwLAAzQFHpEjWNoPC9P2ygLuweeOkO2CWPcsE173F2rT3Pl4keqLrtg2tBTL6z6QxZ3t/vRl/2GlL1XrFtOD+2wLzFmvzPe/QJPFjZ4qLCcwuGFAtKXv9a1WZRGupjGGUhr/nVIsxYcC7/G2RKEyqP5vKlqqOMMPEj+MloL3/3y6Kz62qorqW6vKVqjYloQHGKbVLGLiN9gQOqSfc4DUc1F2ypVegkwQ8TlZK/BZ+k3BN52QkwvhmHp7k44kk3VjwN3whx4PShBg+9/W4mFsGqRdQXEiCOCwR45CCWZIXluD0D6IQhald8tdCZgN8GoiMxT4i9wxwguah67SGZ69ZKImnu8B1vLCRY/xeehD7hSjCMmBiwlFWO06cTPiDSp6cQ2VQdVCdbsyV3x/lWa/7TnKGxj009rvS0rj6+Fxlcl8ztpVIV1y5utcaVnFr2GVnRhIjMPOhgZ0betKmUeEE969P+e9ewEYYngtwOv0l4GoXDCZ7ygO6EZwSVYpfZIh+7Im1fCBCljZ3Lqx+PdeAzZ0HUV+NV9v/DwrZ5w+qqevJZ1n8fd/HtiRQrABQARc5qHDrFF8Yl94nYQS+fCFSRfGe20fdO5Bic1/sWB8rEmKLe5Y8moH78Gl9Xm4s+SfdV34mmMggmVfetkInxgAgcNDx9hTKg1AGOvtLGVjd8NdKcw3Ms9CNhsJ/Cyp6uSr1cFp97VSlinIfjzP47Uoot3JE/7tOJHfkQEpKvgwZVMY36CxVKADeKluBdMlKOCEKOXTNXtXtRJHcCom6hrtWXIKfi29gTJgBHn+WJTPOiPtpLm7wtfk7Hc6yWP18gPG+cL2ig51AAUgCrJ
 Pg00L1nt
 ciJUe34AgDjQp7Ix3JV4Zvm7Z0IIfxwFLoJ78mLQ2OWUC6vmR4vrcMZX42XfELy3/6DKAiTf577goGPfu0Dwul6uyGzS5Pmn0Zt1bvQcufIG/GkeU8at4AE3zpAT95g5kxsS1701SHmgT5VWT3zYCzUKaxcUK8S2RJKbE8OMjI0+T6G12V0/F0zktJVqXh2jGEXMobU0u1TropgGyXJoA11uK83BmCs79BOdr0oB9T8eWY3Qh4YaFxX3P/aJuaUiHfUR5NgVlgzQFSjyEhO1jM/bDHEX0jIRmAh+bZuu9vYc5aGlcQtmsz01tkuMK9pp4YvcHmskXw0KNtdl4/15DOWIO4hcqfwLBLN5RAN+td+urG5FnkvDvrfc9gPE/4D/2Tqqsag7nayhO8EAwAX49VUFZyGUjfqriciQysQ9jSp9Fs65MzVwGHENsKEgQI2V72fGIMH2AMnX1rQ9vLdHejivl1phxzSp4KULb/ul5DBFwmNe0FtKkaBxPVU4pXLi37lz51xkhpRsi8ZsLraVQd+Nt8lAp5A2tmRwa/R/Dgl3hYw5wWrvJFKBdH+v6SgtArS8m0HsZKn5Tqf0N+fbVGU13Dn4NTSBkzJFHATN9BEmWzpbbWkLg/sMgh1cj9kVZoGgtF8nfL4BIW5ukGbfjOY20fGZ7mZRtU3E7pLXqCbIXrMJuwYwHQg2hDKMsZrYwWiBwldphOuShsww8awgXzO1zUhgOc3co+ShlUwE6B/X0ytOXtER5hq9hNtWOH8R6rHEd
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Mason <mason@kernel.org>

memcg_destroy_list_lru() tears down lru->xa by erasing its entries,
and relies on the XArray to free each node once its last entry is
gone. That is not how an XArray is torn down. A node can exist
without entries, and nothing frees that one; it also keeps the count
of its parent up, so the parent and everything above it stay
allocated as well. The API has xa_destroy() for this: free the
entries, then call it to free the nodes.

Empty nodes come from a store that gave up partway. xas_create()
builds the path to a new index one level at a time, and links each
node into the tree before it allocates the next. If that allocation
fails, the linked node stays. This is by design: once xas_nomem()
has refilled the cache, the retry descends into the node and
completes the path, and later stores reuse it too. But if the retry
cannot allocate either, the store returns -ENOMEM and the node stays
empty. __memcg_list_lru_alloc() gets there with GFP_NOWAIT when the
page cache allocates a node under memory pressure.

The leak is small, a few nodes per list_lru, and shows at umount.

Fix it by calling xa_destroy() once the entries are freed.

Fixes: bbca91cca9a9 ("mm: list_lru: replace linear array with xarray")
Cc: Dave Chinner <david@fromorbit.com>
Cc: Kairui Song <kasong@tencent.com>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Johannes Weiner <hannes@cmpxchg.org>
---
 mm/list_lru.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/mm/list_lru.c b/mm/list_lru.c
index 651983d0bf8b..5d4b660f9fe4 100644
--- a/mm/list_lru.c
+++ b/mm/list_lru.c
@@ -499,6 +499,9 @@ static void memcg_destroy_list_lru(struct list_lru *lru)
 		xas_store(&xas, NULL);
 	}
 	xas_unlock_irq(&xas);
+
+	/* Erasing the entries leaves nodes that never held one; free those too. */
+	xa_destroy(&lru->xa);
 }
 
 static void memcg_reparent_list_lru_one(struct list_lru *lru, int nid,
-- 
2.56.1


