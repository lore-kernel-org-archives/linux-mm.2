Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5377A606A32D
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 04:21:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kDRjukML
Received: by kanga.kvack.org (Postfix)
	id ADA2D6B05B3; Fri, 18 Dec 2026 23:21:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AB2616B05B4; Fri, 18 Dec 2026 23:21:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9A0DE6B05B5; Fri, 18 Dec 2026 23:21:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1231F6B05B3
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 23:21:56 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 5FBF1140AD2
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 04:21:55 +0000 (UTC)
X-FDA: 85559434590.30.C6CC112
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id 3E8822000E
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 04:21:53 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kDRjukML;
	spf=pass (imf03.hostedemail.com: domain of devnull+arijit.desai.crusoe.ai@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+arijit.desai.crusoe.ai@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797654113;
	b=8WTvj6iCs/BRlEY2l6ZWS2lTOIIfItB3SMxux+1Dj7DsLjnc4etitDpO4CFHFAGIQkQB0T
	E27QC0D+HSrMO4VGllApemK4p9zCvoKpxiOcDixliD9QWbJYrNykjhSMec8mJgJP5nboye
	gU3J2yEBePe8YgGecGp9eh/nCo3lj4g=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797654113;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=MD+j75fqqrG8rGhs4+nNcTJZKoJLEHrtnBEXmaIY+j4=;
	b=FJoVN1JA3UglL0Ve2nl9gNhFYxK0gSBBUkzTagdcSPGlk8/CNBXIgjWpxDJa+5w53DJAAX
	2uTg16+yM+85IQfBXm66HKojo1NaBr/txedSsj7DLI0fjXuygvI8X44QmQFoh4PHEgahm1
	IL7fsJBcgjozLz81IQXbkTew0m42G9g=
ARC-Authentication-Results: i=2;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kDRjukML;
	spf=pass (imf03.hostedemail.com: domain of devnull+arijit.desai.crusoe.ai@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+arijit.desai.crusoe.ai@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1C63344EB8;
	Sat, 19 Dec 2026 04:21:52 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797654112;
	b=yorZjaqpRQ8fU0wvBi/kh/qjLzk1G7Y0ixIcNCFkiK2P2tqm/ZN7nM26EKs7xRMHEox4
	 AqZvVSLnUg8gSgJEFb/Ab0nR7OSPDCTnILjKBk702skP2noN9zf6XM4Kc1hUbMusl6O0i
	 Vo+RwS3cPrqWo/6MIS87bm/TqglD/viUZQ+nZBlL61y+UWCg/M8YSfN5mMoOnYL/xYyNR
	 SzrRcQiaIvRZREey67jclrvEDE46p2flTcxtOUherteb6iMyRxXiIV8LsmU74PJTNuTO/
	 qknAJrS/zHPPp5FJ37Hx/PXauMcaIwB8ssWyaKcwmW/3QbcD+0YydiCCesN1jFoFChQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797654112;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=MD+j75fqqrG8rGhs4+nNcTJZKoJLEHrtnBEXmaIY+j4=;
	b=DGgJzBEFa8SFFGDpb7eEGdr0dXg3BQgj5jAHCtN2mFhdchiVOggjD16BKDS93OCQm3yo
	 1dRVBjk/dhDLSBD4RbwpCbgT9yTfwAyj2/MsL2g5vAGGI0TGwdBU1zGr7Xsy3D9BWJPSk
	 jCsxi/MwCU1wU0umTeQmfZpeDTQmlrMWTdjZryp/L3gO0WT2cpC9mlGq7Z6eHYCWr7LZP
	 orOMI5dGMy3ZVXeyz/Q+88Qb1YolH08q6g33ZvvYr/RMPcIvzx0J+Lm6mxG68okbN7jTQ
	 0Wqo8hoBCk407IgljgoOKOefQbz9RPbO42NM9UgzIsRPxoHPemhYvC5DP9ttUbOCsdw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 593BC1F000D9;
	Sat, 19 Dec 2026 04:21:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797654111;
	bh=MD+j75fqqrG8rGhs4+nNcTJZKoJLEHrtnBEXmaIY+j4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=kDRjukMLMVL8Hv8xSLTFqikBkM8ISNj//RxdPxb3Sx6YA6t9bggOpkaZy68bIqwkY
	 oN3gCIkl7+JNbbvWJJKm1vVu0PJHqzdLChl05y/m4syC/LJkUAR8FARJ/O8maWS6tU
	 1LoTBcs5gee4rNlRg6z6TpGsvhFpH/PaS44/Q8oOu0e7hbfK1lMQQ5tBYQIDnI3lEE
	 jplkpc7LsTvAfN3w5PEQiJ+NEFTKMPdLI6tOgy51dkzCm6wppgM46AJCRFj6Po/G/R
	 o7s9wxkcnQvsETzO1cjlFdGwT8+r3yCQjjJv/b8pslDX5IEG/wXegr+WvBonXqepQx
	 Ecdwpp47skWmQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 81F16556B7;
	Sat, 19 Dec 2026 04:21:50 +0000 (UTC)
From: Arijit Desai via B4 Relay <devnull+arijit.desai.crusoe.ai@kernel.org>
Subject: [PATCH RFC 0/2] mm: count repeated pageout swap-ins in memory PSI
 under MGLRU
Date: Sat, 19 Dec 2026 04:21:39 +0000
Message-Id: <20261219-psi6-2p-v1-0-4b87777e7d23@crusoe.ai>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAFMGJmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0NL3YLiTDNdowJd02TLVBODRLOklFRDJaDqgqLUtMwKsEnRSkFuzkq
 xEMHi0qSs1OQSkBlKtbUADAaFC3AAAAA=
X-Change-ID: 20261219-psi6-2p-5c9e40a6bde1
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
 Baoquan He <baoquan.he@linux.dev>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Pedro Falcato <pfalcato@suse.de>
Cc: Aveline Noir <jm5905938@gmail.com>, Kairui Song <kasong@tencent.com>, 
 Johannes Weiner <hannes@cmpxchg.org>, Yu Zhao <yuzhao@google.com>, 
 SeongJae Park <sj@kernel.org>, Yuanchu Xie <yuanchu@google.com>, 
 Axel Rasmussen <axelrasmussen@google.com>, Barry Song <baohua@kernel.org>, 
 Suren Baghdasaryan <surenb@google.com>, damon@lists.linux.dev, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 Arijit Desai <arijit.desai@crusoe.ai>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797654110; l=3494;
 i=arijit.desai@crusoe.ai; s=20261130; h=from:subject:message-id;
 bh=ZSOysMvL9rfG6L3nRco2RkAufkdBO7ue+irWXc0HAi0=;
 b=uf56R6Wwqul/qTOMdb4BTpJgaY6YBD7yTICnevJ33StaZZnt953iJFBIkyhDzCoN1JKFV1jQZ
 IEa+XCqB4O7D2JlqbA8VIROb3cpxfJKsvagoRpQa94gzunKsGrThJ8U
X-Developer-Key: i=arijit.desai@crusoe.ai; a=ed25519;
 pk=fhZ7RksdC2CoJKc9JE6T3wo7VKQBq4PybPWqWa0K248=
X-Endpoint-Received: by B4 Relay for arijit.desai@crusoe.ai/20261130 with
 auth_id=1704
X-Original-From: Arijit Desai <arijit.desai@crusoe.ai>
Reply-To: arijit.desai@crusoe.ai
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 3E8822000E
X-Stat-Signature: xh7psfk6oh9c8j8zphuh5azgr63px6co
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797654113-587651
X-HE-Meta: U2FsdGVkX1/yq03L9dR/Yik6ld3y/kg9FxnDjg5y7s8EBPRT6Sd5WjO3vdVtalr1m4mFE7T3A9pqTpA8OpSw6CGT79Tsgwgx3qf7dxwrzybIz+Ig4QZWWFuUgPKqz8Bxjkp7omf3HhYFNhbKlvWERiHMNKSIs5Pfqca05ihbnEtWZ9L8k7LA02ZJgV9yI8uWtgQGSWrmu/WFbqex23ZIDLJNJrjQiabHAFcdXBz4hQh7kfxlvGPN4w6Vf9bIM1WweyExbUv0kmPg8Bx0M12HmKOR1O4EemB/ef5uZe5JHJaC3ysRn29Ru33c6jwIxvLQDf+UshhytCI2W0hBe83xs06/MUez/I4fj64GAc1xasRUlf+iwAl+1XUmd9I7/nRqWFFUDoSkixd/PJTXcWDi6mppXeostpa8CwT9pHSez5ZyUJGyflngdtNs3MG7pYfjISiac3Jsq6zpcBuBhvHS5gDOFyEYal1SnVp0pU9UzeMMa7UHgnUPsGgokjhlzZsn2xcVyPn84Mze0U0JFzStkqZCyM6WFjUcucCv8qEubJZbLfeJLE207emEFyx5Rtnpet+jixScFHwLlhd4hkmnjER4t58uQSeXr40fUjcVd8wZ4jPjuDyIxro7+6ZgqPtuqOQ0uyOxGPLwccQvPLuzR/vPxDCIV4Po6WwXOmvUafTmbVUMsgUT3BibISb6xzSjJI1Je/EVbVcEvomqm+ZBXvKORC8Cv8pQ/7njtk6aFMQW0H+l59fqUaLd69weGRUxMtA4WjjUuTrvL2bC/gftQNBVCWZdcSeCH1QXTj/yQfKHhOy4ot3juafmS9ZV+WJphLtjpZ2Fn2pbkU64oCkTFj/cMTz8iWTASUfDZRkbkJjf8JPYMraYW0Z1fd277P8ZVv9iSGFGwyPsW7qtBdWAPh9amzOrg983P1stCk8Aag+5+8lB+OULrFQP3R40eMSXb/S+10GIp0kttDZ/dHu
 KeIjlyKS
 tbvPhuuG8DFx6PuCTd13HC22egmIUU2CMS9majYLgksARN1II1zlQNdnlDtlwDAKYQHpgxJOZR5zsxL9seCA8dCJSW6wCs/8Haxci6BkF4eNhr7KV56/dHtTutopHyFLPstvIb0Nd04FidIVW1ueIow7ks5yHwIEVmacYramYzr/h3XEdpbO7Od0cuqADe3ZBuBjC3BjjuhFkQ0WSIvuGJqXTPreAvDk9+L3dRFDnA6o1JGBVBKpMyu+IgxwEE1oXOvawKXUTsJvqpz4/L2MXhr05EenEE7cxsgK7fjEqomFb4gQuUlhoe3IOVLv/WGsWRd81pH7EFCMA34y0L4Ew3abqqRdSGfck4MPLzJRzQ00ZOwi+LvlvvFyvrOp8bonBDFKzonJWGIRPUKccd964bfNp++V57rdqtc/OkFM0RB3Om6Kd6De9+pcW5IbvpBhfu5hsOMOChVhWgjnY4enVU8y2YnEr6qbpv+6UMeKd7C32m0p9GS/byyqZ0UVqpgrHvb90nly7bHQfXhelYpJSwGm6HMWAndf8njv6n3xmxMMkjkaTXs6PlVI8+SJfjwEB0EMxzmPNSrdHMrQRyrSAN6EDOtGso8+snwpO8trSwPPXfIPOFjXKE/a+E80TmvOizVjaGzCwWYRUE0Wpc+3iNT1jvGOYK4zDvdhaNbaFH2GpeU9t7wf8tSb1/Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a page is paged out again and again by MADV_PAGEOUT or DAMOS
pageout, the classic LRU counts its second and later swap-ins in
memory PSI.  MGLRU counts none of them.  So a DAMOS quota goal on
some_mem_psi_us never fires under MGLRU, and PSI-based controllers
do not see the pressure.

This series makes MGLRU behave like the classic LRU here: the first
swap-in is not counted, later ones are.  It is based on mm-unstable
with MGLRU-FG v9.

  1. mm/damon/paddr: keep the workingset classification on pageout.
     A fixup for FG v9: DAMOS paddr pageout cleared the workingset
     bit that MADV_PAGEOUT keeps.  Both now share one helper.

  2. mm/mglru: count repeated pageout swap-ins in memory PSI.
     A recently refaulted anon folio with no refs gets one ref, much
     as the classic LRU activates recent refaults; this swap-in is
     not counted.  At the next pageout, that ref keeps the workingset
     classification, so the next swap-in is counted.

Results (16-vCPU VMs, 62 GiB RAM, 16 GiB swap file, zswap off)

wsprobe: page out a 256 MiB slice of a 4 GiB working set, touch it
again, 3 rounds.  PSI coverage = PSI time / swap-in wait time
(~0.45 means fully counted):

      path            MGLRU base   MGLRU + series   classic
      madvise         0/0/0        0/.46/.47        0/.47/.49
      madvise (read)  -            0/.49/.48        -
      DAMOS vaddr     0/0/0        0/.47/.49        0/.48/.44
      DAMOS paddr     0/0/0        .48/.48/.49      .48/.44/.41
      DAMON_RECLAIM   0/0/0        .16/.34/.48      .37/.43/.46

DAMOS paddr counts round 1 on both LRUs because it keeps paging out
the slice while the workload uses it.

Redis (10 GiB data set, memtier at ~64k ops/s, DAMOS vaddr with a
quota goal on some_mem_psi_us):

                      MGLRU base   MGLRU + series (2 runs)
      PSI             0 ms         1.1-1.3 s
      swap-ins        542k         23k-76k
      paged out       104 GiB      1.4-3.1 GiB
      worst p99       0.86 ms      0.47-0.59 ms

Normal reclaim without DAMON (anon sweep in an 8 GiB cgroup, 9 runs
per kernel): no difference.  Both kernels are bimodal (~1,000 s or
~1,850 s per run).  A file-backed sweep is unchanged.

Rejected alternatives:
  - Counting the refaulting swap-in itself: counts the first swap-in.
  - Keeping workingset only for young folios: a read-only refault
    lands in the oldest generation, so Redis stayed at PSI ~0.
  - Crediting only faults that read the page: swap readahead serves
    about 7 of 8 swap-ins, so almost nothing is counted.

Open questions:
  - Patch 2 also gives a ref to readahead neighbours the task may
    never touch.  The classic LRU goes further and activates them.
    Is one ref acceptable?
  - If the LRU ages between pageout and refault, neither LRU counts
    the swap-in.  That is the shared recency rule, not this series.

---
Arijit Desai (2):
      mm/damon/paddr: keep the workingset classification on pageout
      mm/mglru: count repeated pageout swap-ins in memory PSI

 include/linux/mm_inline.h | 29 +++++++++++++++++++++++++++++
 mm/damon/paddr.c          | 11 +++++++++--
 mm/madvise.c              | 18 ++----------------
 mm/workingset.c           |  7 +++++++
 4 files changed, 47 insertions(+), 18 deletions(-)
---
base-commit: 0e0e2f5d12322892964a2717c1b63ab239d6ec71
change-id: 20261219-psi6-2p-5c9e40a6bde1

Best regards,
--  
Arijit Desai <arijit.desai@crusoe.ai>



