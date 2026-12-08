Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 205FF60A2629
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 19:25:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dL7OkqSO
Received: by kanga.kvack.org (Postfix)
	id 1775C6B05B1; Tue,  8 Dec 2026 14:25:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 128746B05B2; Tue,  8 Dec 2026 14:25:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 017446B05B3; Tue,  8 Dec 2026 14:25:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 8311E6B05B1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:25:40 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id F2C511601C6
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 19:25:39 +0000 (UTC)
X-FDA: 85521795198.20.BF283E5
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf26.hostedemail.com (Postfix) with ESMTP id D3F23140004
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 19:25:37 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dL7OkqSO;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf26.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796757938;
	b=aRfrzFNLqVkrEIHWNUzv+DFY4Yhb8rUewavnuKKzUExFofuVi2o5lMWJMOKLcdxeXFuqfU
	lHbftcDiorPVjq77aPNKVJpjt239MMDyywlEfIXQw812bIKLCU4gGNKfHFOMvA5CvGaNqp
	9CC8vS8WxUCDLHhgSQu1jOR7xZ9WU20=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796757938;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=NFUoA5+NspbFql5CaWrlSgYWlgzV+Xcu+xu9ckIPjIU=;
	b=BcGF3XDfPa3ygz07zzlzNGQ6lauzyHLQjSiVGUv5namBWuZiUMRfVMxdP6H/vSK8p31DbD
	fYe/Dqz14eaYvGnCkuKpc5QEc84MTqvjZdRKMJnsBN8ZWGaFhiLB7JU4W4Zo94AnkWEM4F
	1cBKTr2Ewx68XngaPvFP3IIXk6wAPMU=
ARC-Authentication-Results: i=2;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dL7OkqSO;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf26.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F39896222C;
	Tue,  8 Dec 2026 19:25:36 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796757936;
	b=x6GZCIUuM0D3G8nfm68qkwbCmDlLjYcYwjJECtdAy/13etePWr2Y2n0mCDVYQuq1dqe2
	 XvV6aaEBmmMijZKV7VY+Z+RoNrqs7+PX6G5T3NvaZ1oDsBRrD2nf2s3yr1h+oNmY8u/+3
	 8oXiwSW1pK7NZTKE2LQ38d1jH70mmrAYuxUHRcacmGrbFoSmRiV7Srwhzu+dlPxUxgys4
	 hNomfYrI+hNa/LMrsh+6VGhq2KYXzuKC5q2Y6EumXcObuBaU7EEt+RManEHCdjfUteZkY
	 uMp1RVBUiqRbVbpC7K/oqQPLriSbO9TTVsMqwoAuUv1662hzER1hnub0skoJeK1f2HA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796757936;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=NFUoA5+NspbFql5CaWrlSgYWlgzV+Xcu+xu9ckIPjIU=;
	b=HCwP2ACLBSMYL6sISrDei+n6FKYB2OwmiWzKhTFJwBrmj45nt/BWJ4ghsrnwrZSWd7Rw
	 ntTsmzHklCSifNL3pkqPg4IuwcnfC603rsSAjyx5T7wV1O17P80FXrBQyf9SOCNXxig51
	 Yl5YxJuBHEm+QJWNAV3s14tSFDiubt6oufsL/jFHch9LMKNXOP0URIeuydVO8onMvWN9J
	 E3rfRAaC8L+lF36FD7iqx8rwVv+fhZ4l1uEmKZ5R90GNe2iiH7h68NZmmBesotiW3c9Ii
	 hLH69PioaefFmCpSePjB3ybFR8BgyMeKtGFnR+AgrDTkqjGBSLcKilDKr1DsWmsZHSw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C008A1F0092B;
	Tue,  8 Dec 2026 19:25:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796757936;
	bh=NFUoA5+NspbFql5CaWrlSgYWlgzV+Xcu+xu9ckIPjIU=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=dL7OkqSOUq4qJQMqL99WPX33WwDeDh05vLykypYOkUHl8QwSW3NpryBGBI5LRsD3p
	 k88rkwaDaydKdGhVqKfYc5QT13aKV0G0cfT4Msu51RTMu/c6GIPWgZAY+HpXfoD3pv
	 ZkxHEg3lHQ/eJyFoSVKezbDSZqtkRvM/BQWPt0ke2bgAiS0tPbg05JyoXNPzzXU2/Y
	 bssDLyTAS/7l5GqeKl8bGv2R6eiVZtDM/nK9FdMCyB7uGVqR6v26wqmN8atP7s61eG
	 fcANRC/nUlM8tUn+1C2F9pn3bDheC1U/LwBqZh32tFbE7FdobeJIrrb4dTqF6YBhbU
	 VmMVywQHyeXNg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3DBCB514F5;
	Tue,  8 Dec 2026 19:25:35 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Subject: [PATCH RFC 0/9] mm: introduce objcg map to lift the 64K memcg
 limit and shrink swap metadata
Date: Wed, 09 Dec 2026 03:25:17 +0800
Message-Id: <20261209-b4-objcg-map-v1-0-a896dc7ca970@tencent.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwMT3SQT3fykrOR03dzEAl1LMzMzy0QDUwszQzMloJaCotS0zAqwcdF
 KQW7OSrEQweLSpKzU5BKQQUq1tQC73oJYdQAAAA==
X-Change-ID: 20261204-b4-objcg-map-96669a058616
To: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
 Harry Yoo <harry@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
 Matthew Wilcox <willy@infradead.org>, Chris Li <chrisl@kernel.org>, 
 Kairui Song <kasong@tencent.com>, Kemeng Shi <shikemeng@huaweicloud.com>, 
 Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>, 
 Barry Song <baohua@kernel.org>, Youngjun Park <youngjun.park@lge.com>, 
 Jan Kara <jack@suse.cz>, David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Wei Xu <weixugc@google.com>, Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: linux-kernel@vger.kernel.org, cgroups@vger.kernel.org, 
 linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, 
 Michal Hocko <mhocko@suse.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796757933; l=9136;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=vEvoNXbKQgVN+eWyb0+hmtglSjKo/J5z3YYDoeBlIB4=;
 b=eLd5I9mRddX3D9WiidFlLA02j4TwAcswEnIY37ofx8zq+edDjd9X0696N9Rj29Ffn+wm2hsEf
 iQ/jodjBzZxAnE84B+v0FNy53vYkHw7QyVjol1PlJ2zJc9XRdPotXpK
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
X-Rspam-User:
X-Rspamd-Queue-Id: D3F23140004
X-Rspamd-Server: rspam03
X-Stat-Signature: yc3se1j3tcob1tc4b5ot38nokhwikmb1
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796757937-772252
X-HE-Meta: U2FsdGVkX1/llF/sW5xihCthsIJHcdT92w91G++/t+169vzeyuLi/wwca2RT4+fX2xdSekZA28cdZavD+feGYi6ifKYUGSnmauMSquNXhD/jO5HGCcsxe993L6DJ/kGaH/gsSPdjuM586JPXZIB1pgPl+HlDb6rsVmJnnKf7VV9yUV1yuw5VFxf+J2huKELD1ikAtO4M2jDkVPtxuz0GDEoSzv9Fd3omCs5Cwpbl0EcfaoLClngMBcme9qE6a4lziKbWlnxJ1Q7WwSZdMnuPT5hQvBwltFNDa0AK+dvLcYNiKmzyk3VdjmoVj9ryMQBUogWCFBa4BU4i7nfL3z0vqkLwZ9HGVWIVnxNjGedUmZ8zpRBn5WjEvHuj6b9Dv7YeQxSNs3rjmhOgWcmRpGYnrgirLtOGrPDH/SVFqg7/mOu6w71Bg5/VORCqN/NnhQfqaew+Br3aSPS7eV/FTdcAoPQz6hqucCnzPn67LZb58G59A5sxYR0L1HzK9SxQUJJoxrgfE4KpfA/v7ob5A8BCa97iEDfLjwwZlLEUxfyaKVwlZwtS7txY0+gYpzoEVQAbTnMQKs1LSKSp+yIDv47mGHHulJUHQIAqgpJAlWHSP3a/25eWsYmCK0J7e04h9UpqdeIS8VQcSpMcBNtMg1vUkCj+8H4+lfrJ+ijhWSnwx28hNuusk8oaITJFoYCZebLRL6F4YYrJCAGY6dX2xNUCYeiHhONm09VQTG+GnJsBKx5CUcCwsjNC5yAJqyeCFmPmEFgFRY4doLsya7rS5xxfqm13ZLUlvnCBhmGsF5A0ZYVQ/cO9LUOpsuZTOl09zfKxW+GfKpOlpSgeTgvDInxJRddkgZbSlEBANlkCAh/px5dYknFC9m7/PiYRKtGGfD+y3ZjEUry/MLMQiLaaFTbovNFZpSp9t68p1u2xOfwBIYgquLUszmGfxGgviN/IxfvEvjpuVfgo5za0zXQ47/e
 Xy87Cyb6
 IM22yVQ4WpKQ0+6rjUjCBp6IcpZLElYtADr5Njivq/12MVPpiwdyNhyIfsVJs3VCBNXbNrS//RwjH1F3svrjBmF6e9yKrOyCOJb/pcyuFl7+jCu9zRMIKWieybgSUJV7yKs/uteZZKqSYJEHHjjR5kDdeEH0q1FlQfs1Mj+MVKDxjPSdSLe8CF6jWO/97SBtHao3Ujm+kuu7hkCi1FQHuQ9vo2ZOhK5TOSSgamrdL7U6gy0zAkK/5I4FIj1MW6+psrofG+E/GXjiFrhkQgE9QfICKTGX3F5xXjqxYuLe4boheh6k3S74b4Xqr9nUpr7Ujg1rL/1lb7j74FM0CgiGuKn+fMvyHt3M5tiR8ksH9wCyPRKtgpEOgeJrSaYMpqnIMUkw1rFaRFlSRoOaUj3drwBgIbLSHsB8Qdjp6ZRXJ9/wNo20JNye0dBqfQ5FdRyadjVP3KfHap/MPTzeSxG7T9MZaYZ/V+31fgSPFI696HybCgtokSlhs/YElFtc0A75zmT5EjG8bJUDcwJWMY2Sc2TK2hF3ErwBpe327A7U1Nmz/rfF1MWSe0pHb11Y/7gpMtJrkZGZZ7YpImgfe3e3NsmpX+/9WWIjiHD4XehfyT2MW4h5g1Yetkl8N/BzBPu0t6lH4VMvPrKt087aQYrej8yWFuc+l31tPdLlEnpcy1yH1NP/045lRx6M/jWfjIzk/S1HgVwJf6st+7aqGPcaFjBy9KBtHx7qkM3pKak4441vxh98fl7pCIaETZg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series introduces a per-container objcg ownership map (objcg_map),
killing several birds with one stone.

1. Shrinks swap metadata from 10 bytes to ~8.20 bytes/slot in the common
   case (96 B per 512-slot cluster vs the 1 KiB swap_memcg_table),
   cutting swap slab SUnreclaim by 55.5%.

2. Lifts the 64K memcg-per-machine limit and fixes memcg creation
   failures when swapped-out shmem or anon pages pin dying 16-bit memcg
   IDs until the ID space runs dry, no more -EBUSY, we can have >64K
   memcg now.

   Verified with 67,000 swap-pinned memcgs, whereas baseline fails with
   -EBUSY at 65,496.

3. Frees up to 26 hard-coded bits wasted in every workingset shadow
   (16-bit memcg ID + up to 10-bit node ID), giving 61-bit file / 56-bit
   anon timestamps on 64-bit and removing bucket_order coarsening.

4. Deletes the private memcg ID space.

5. Memory usage is lower in optimal cases, keeps end-to-end throughput
   neutral or slightly better (kbuild -1.2% real time, Valkey +0.8%
   plain GET / +1.4% BGSAVE GET RPS), while speeding up 8-cgroup swap
   (-2.3% in / -5.4% out real time), and 1,000-cgroup churn (-5.8% real
   time) by avoiding private-ID XArray lookups and per-page ID refcounts.

Unlike my previous attempt [1], eviction memcg and owner memcg are
kept completely separate, preserving existing refault and cgroup semantics
(aside from the single-page root edge case noted below). This also kills
the 64K memcg limitation and improves performance, so it is generic
infrastructure.

This also enables the combination of refault distance with MGLRU's gen
number, as now we have enough bits in shadow to store many more info
now, which is also the planned next step [2].

The main tradeoff is if a xa_node or swap cluster is shared by many
cgroups, the memory usage will be higher. And xa_node is a little bit
larger by default. It should be under control, and could be shrinked
later, see the sections below.

Design overview (See patch 1 for more detail)
---------------------------------------------

Page cache shadow entries and swap slots both need to track a memory
cgroup reference (for refault evaluation and swap ownership). Today
that requires a dedicated 16-bit private memcg ID table per swap cluster
plus up to 26 bits packed into every shadow entry (memcg ID and node
ID), causing all the limitations above. Replacing that swap table
naively with an array of memcg pointers would cost 8 bytes per slot.

Instead of storing this info per slot, each fixed-size container embeds
a single 8-byte tagged __rcu pointer (map->head in struct objcg_map) that
chains a set of nodes (each node also holds a pointer to the next) in
one of four states:

- Empty (NULL): zero allocation, can be the head or end of the chain.
  When set as the head, the container has no objcg owner.
- Inline default node (__OBJCG_MAP_DEFAULT): a struct obj_cgroup pointer
  tagged and stored inline, can be the head or end of the chain. When
  set as the head, the container is owned solely by this objcg. When
  set as the end of the chain, any slot without an owner in a preceding
  node falls back to this objcg.
- Bitmap node (struct objcg_map_node): an objcg pointer and a flexible
  bitmap. Each set bit indicates that the corresponding slot in the
  container is owned by that objcg.
- Flat pointer array (__OBJCG_MAP_ARRAY, struct objcg_map_array):
  best-effort O(1) fallback promoted once a chain reaches a certain
  length (max(8, nbits / 32)), since an overly long chain wastes memory
  and lookup efficiency compared to a plain array.

Depending on the tail terminator, objcg_map supports sparse mode (NULL
tail, used by swap clusters needing per-slot presence) and default-owner
mode (seeded via objcg_map_set_default(), used by xa_nodes with external
occupancy tracking and teardown on nr_values == 0).

Performance and memory results
------------------------------

Measured on aarch64 (12 vCPU, 2 GiB RAM, 8 GiB zram) using alternating
fresh-boot A/B pairs (5 pairs for microbenchmarks, 2 pairs ABBA for
Valkey and kbuild), average result:

- Memory (4 GiB swap, 2,048 clusters):
  - kmalloc-1k (swap_memcg_table): +2,048 kB -> 0 kB (-100.0%, 5/5)
  - kmalloc-96 (objcg_map_node):   0 kB      -> +196 kB
  - Net SUnreclaim delta:          +3,265 kB -> +1,454 kB (-55.5%, 5/5)
  - Struct sizes: struct obj_cgroup shrinks to 48 B, and struct
    mem_cgroup drops private_id and private_id_objcg.

- Microbenchmarks (swap & shadow, measuring real time):
  - 8-cgroup swap:        in -2.3%, out -5.4%
  - 1,000-cgroup churn:   224.7 -> 211.7 us/cg (-5.8%)

- Valkey (2.4 GB dataset in 2 GB RAM + 8 GB zram):
  - Plain GET (median):  583.3k -> 587.7k RPS (+0.8%)
  - BGSAVE GET (median): 415.3k -> 421.1k RPS (+1.4%, p99 3.68 -> 3.18ms)
  - 2.4 GB RDB load:     3.33s  -> 3.75s (one 4.18s outlier vs 3.32s)

- Build kernel (-j12 tinyconfig in a 512M memcg, 5 builds average):
  Before: 44.43s
  After:  43.91s (-1.2%)

Performance stays neutral to slightly better, while cutting swap slab
memory usage significantly.

Potential side effects and todo (and why they are under control)
----------------------------------------------------------------

- While shrinking struct obj_cgroup to 48 bytes, struct xa_node grows by
  8 bytes (576 -> 584 B under CONFIG_MEMCG). This can likely be reclaimed
  in follow-up work by unioning fields not needed together, avoiding the
  extra space for non-page-cache XArrays, or removing deprecated fields.
- Heavily shared containers: if many cgroups interleave slots in one
  xa_node or swap cluster, a chain would degrade linearly in both time
  and space. Promoting to __OBJCG_MAP_ARRAY caps lookup latency at O(1)
  and worst-case memory at 544 B per xa_node (kmalloc-1k) / 4,128 B per
  swap cluster (kmalloc-8k), which seems a reasonable ceiling when many
  cgroups actively share a single container.
- Allocation failure (-ENOMEM): __swap_cgroup_set() rolls back cleanly
  and returns -ENOMEM so swap charging can undo the slot. Array
  promotion uses GFP_NOWAIT | __GFP_NORETRY | __GFP_NOMEMALLOC and falls
  back to prepending a small chain node (40 B for xa_node, 96 B for
  swap) on failure. Only if that also fails is a shadow dropped to NULL
  or an empty placeholder rather than misattributed.
- Single-page root entries: a lone order-0 page-cache shadow at index 0
  stored directly in xa_head (no xa_node) is kept without an owner.
  This can be handled in a follow-up version without growing struct
  inode/xarray by reusing mapping->host's existing slab obj_cgroup (or
  something else?) when it matches the eviction objcg, flagged by a
  shadow bit or falling back to a height-1 xa_node on mismatch.
- The SHADOW_VALID_SHIFT part may also be dropped later by tweaking
  swap table a bit.

Link: https://lore.kernel.org/linux-mm/20260220-swap-table-p4-v1-0-104795d19815@tencent.com/ [1]
Link: https://lore.kernel.org/all/CAMgjq7Deg+VT8SuGArC-BFF43E2_tKbrvsf=pbdaJBR3RAqp8Q@mail.gmail.com/ [2]
---
Kairui Song (9):
      mm/memcontrol: introduce objcg map
      mm/memcontrol: record the NUMA node of each obj_cgroup
      lib/xarray: track per-slot objcg owners
      mm/swap: replace the per-cluster memcg id table with objcg_map
      mm/workingset: hand the eviction objcg to the shadow container
      mm/swap: keep an exception objcg_map for shadow eviction cgroups
      mm/filemap: skip retrieving shadow when __GFP_WRITE is set
      mm/workingset: drop the memcg ID and node ID from shadow entries
      mm/memcontrol: remove the private memcg ID space

 MAINTAINERS                            |   3 +
 include/linux/memcontrol.h             |  96 +++++----
 include/linux/objcg_map.h              | 238 ++++++++++++++++++++++
 include/linux/pagemap.h                |   6 +-
 include/linux/swap.h                   |   8 +-
 include/linux/xarray.h                 |  66 ++++++
 lib/xarray.c                           |  31 +++
 mm/Makefile                            |   2 +-
 mm/filemap.c                           |  67 +++---
 mm/internal.h                          |  53 ++++-
 mm/memcontrol-v1.c                     |  28 ++-
 mm/memcontrol-v1.h                     |   7 -
 mm/memcontrol.c                        | 199 ++----------------
 mm/objcg_map.c                         | 362 +++++++++++++++++++++++++++++++++
 mm/swap.h                              |  22 +-
 mm/swap_state.c                        | 148 +++++++++-----
 mm/swap_table.h                        |  78 ++-----
 mm/swapfile.c                          |  54 ++---
 mm/vmscan.c                            |  11 +-
 mm/workingset.c                        | 232 +++++++++++----------
 tools/testing/shared/linux/objcg_map.h |   2 +
 tools/testing/shared/shared.mk         |   1 +
 22 files changed, 1168 insertions(+), 546 deletions(-)
---
base-commit: 6e088131615932d9434d443b97ec29084b5e96c5
change-id: 20261204-b4-objcg-map-96669a058616

Best regards,
--  
Kairui Song <kasong@tencent.com>



