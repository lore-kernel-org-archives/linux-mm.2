Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 026DA606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 04:46:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=e3hEXQ1D
Received: by kanga.kvack.org (Postfix)
	id 018006B05B0; Tue,  8 Dec 2026 23:46:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EE38D6B05B1; Tue,  8 Dec 2026 23:46:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DAA0A6B05B2; Tue,  8 Dec 2026 23:46:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A4A036B05B0
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 23:46:03 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 35271402C7
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:46:03 +0000 (UTC)
X-FDA: 85523207406.10.865670C
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by imf03.hostedemail.com (Postfix) with ESMTP id 62F8920005
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:46:01 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=e3hEXQ1D;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf03.hostedemail.com: domain of 3B90YawgKCIQ01m3mv0lowwotm.kwutqv25-uus3iks.wzo@flex--stevensd.bounces.google.com designates 74.125.82.200 as permitted sender) smtp.mailfrom=3B90YawgKCIQ01m3mv0lowwotm.kwutqv25-uus3iks.wzo@flex--stevensd.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796791561;
	b=FM3qQ88HzMGXuTA68c4b1ih/sO/im/Oc38jwqrvccf+LNI2Rpg1sPFvWHlhIrs6RgRUkn5
	HeZaA917YobbX1GA8KGr78Sg52o978O5N6KOGtLqx3izzAUCgZqaD0hpm5yPQF0s04I2ZT
	MngdpwLUueGlnznCspaCIs18KJhO5Lo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796791561;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=iL28QxCa1ErwbKV4TYhxei+47r3sG5jyWInhIVbBObk=;
	b=zcZbyDMolZ4sIdAyNDzxbNrNlH6IokuZ0aX1eYpSMZ16V9vbNQdR5riCQsDukBDvHw6//Y
	icQtO7V8wES12ZnPiX/xWwdwWQwXjUNPR53B815PEYwdo652pjcduTSyaQIgpX1Xh1FQox
	N8FH3gSVHLDff6AxBa8faIvt449irKU=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=e3hEXQ1D;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf03.hostedemail.com: domain of 3B90YawgKCIQ01m3mv0lowwotm.kwutqv25-uus3iks.wzo@flex--stevensd.bounces.google.com designates 74.125.82.200 as permitted sender) smtp.mailfrom=3B90YawgKCIQ01m3mv0lowwotm.kwutqv25-uus3iks.wzo@flex--stevensd.bounces.google.com
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33713e5e6daso1042780eec.0
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 20:46:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796791560; x=1797396360; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iL28QxCa1ErwbKV4TYhxei+47r3sG5jyWInhIVbBObk=;
        b=e3hEXQ1DvUKGP3Kb5QcvovdCGthGTmqorrWKm45REOiEmm7KnAXk3NCbdAGRk3lTZO
         Fo6NGPeWYmGJPnLpfOaw5yjcw3MJoeTmscqCNd4RYuEvDoh+CwG1yEDZZLR1XbYHfFKQ
         qwwtyQ7I2zXrmtmvr+LrJF5MdIU30crcvZbZloaN8p+wjFyZ2SQt9nHNop1hvTH9Ocs2
         qQdjSn+YQ7rNesJi7rW0ReKbfL6t/P/UDAdR+8LyQnDfDk+ThtQp5t/codQk7sAFcyYD
         v8uRBiDW0UW5Ij15NHypZzegEWwoabGe3JRFVvdcly6o+y2Blk1IezzYVtqu+OIwZh2Z
         K1LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796791560; x=1797396360;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iL28QxCa1ErwbKV4TYhxei+47r3sG5jyWInhIVbBObk=;
        b=Z/VJ8yDoZRmqW9ATNKuZTaTS6igrGPAQzB7BUqhJtciDg/LCwewkjUcEW5OAev2eth
         aYMdYLMdBukquj/2KU5p0FtDKFD7is6asOFXwHERD0p1f/tjDwNUY209RqsHkPyED/2f
         T5SWvuchMvlaMi9KBtnN9kLHd3Dka3S57wV2/7ZcTDFXcaxxaKJ0+8ikw0a6dot2IcSf
         Kw163t3QC6g8OZ1MhGC5DFWlqRyt0h4hRyjXgUWVgKGttxBZ0mGY/VG4vU+pzOvcDP41
         SLr1JZuUpkIhfubNRDA01miaDEQHG6q6dtL89tcZacnDX8EvNdVzJ4MiYu1kvW9opXyF
         +N1A==
X-Forwarded-Encrypted: i=1; AL+hErFU5FJ4bENEXMuqPUKRQCJWxW1N/89E7Uc4i0oq5C/jokIugwgqkJBunvelpWPLP78256xeo+HPYA==@kvack.org
X-Gm-Message-State: APuU4Z8koBRFs9L+K/ZjDsDcI/a8fIgcN393RvCSvaJpmph0s7n1oxxU
	Gbh37VaTo93+45gBD0A8ns521QqAVWY4WxoMbIOs8wTJUN4odI1s2fmENVI+mTyMCnR9uboeHDA
	HrcPpoMH/lbk+CA==
X-Received: from dlak10.prod.google.com ([2002:a05:701b:290a:b0:17d:5c89:d119])
 (user=stevensd job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:701b:450a:10b0:1b5:9d8b:fc85 with SMTP id a92af1059eb24-1b5fe863c6fmr1049034c88.30.1796791559372;
 Tue, 08 Dec 2026 20:45:59 -0800 (PST)
Date: Tue, 08 Dec 2026 20:45:39 -0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAPPcGGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwNz3bTMCt3s4vLEghTd5CQjC8s0c6NEyxRTJaCGgqJUoCzYsOjY2lo ABpzGy1wAAAA=
X-Change-Id: 20261207-fix-kswapd-cb289f72a9d5
X-Developer-Key: i=stevensd@google.com; a=ed25519; pk=a6x5WAonWPYzUFEOtRWCtq5iW7ebZCyVY1OVYcdJ9K8=
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796791557; l=2024;
 i=stevensd@google.com; s=20261208; h=from:subject:message-id;
 bh=AO+uY17K0ux1YAlf+MHAwnTIfvkzuz7imP+v00bwaX8=; b=2ZA9meM27PDkT029mRDhbYjrsWORK3NYFOKsQNcSWbEgZYis3P6tMdvadr3sdeavuaiH+pVYF
 KF0g+x/lkhIB+9mHci6Ex2QFfRSnvZ958fsq1fosRlfXedfqGPPlmvp
X-Mailer: b4 0.14.3
Message-ID: <20261208-fix-kswapd-v1-0-21028518d649@google.com>
Subject: [PATCH 0/3] mm: be less aggressive disabling kswapd
From: David Stevens <stevensd@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org
Cc: Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Michal Hocko <mhocko@kernel.org>, Harry Yoo <harry@kernel.org>, Gregory Price <gourry@gourry.net>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, David Stevens <stevensd@google.com>
Content-Type: text/plain; charset="utf-8"
X-Stat-Signature: 69chho67rj1tyqp6ewhzww9h6rt7sk7b
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 62F8920005
X-HE-Tag: 1796791561-266631
X-HE-Meta: U2FsdGVkX1/u+11dv2nI3MJT/H+ZWZmITRcXCadXM/Cj8frWMDwo4/6mYC7r+H2nLx9W2R2Me3zfm4Yp1nTtszYeAqFE4mIoMM5+wMtJnG+XeuT96Uxgikhs6bZoPc9jC63ZNeWWjRg8F9UqnG/70BgpwX1sUwS+6F03vDv0iYVmOlgQ9oVM6WNEJSdkw+iRl6WQWtvBzXjJs1NSXT3N0RrVLdVIshld7YhSTA8YVHybjcnCaaINb/ZKF4MSvQFW9vqSPkZORINamhNR29vjrBAsdVPJ6gWnr2bhy/62/37nqfc5sr4rQqJSPjJnfEJkyApJemviRqUU1h4NLGOx2okPyuDmuV5LFLY1oFBdgM6JssYeZZBTEsuHGk6HTkRU7Zt0k6Tc63yUirh1/zvO4Jwz/4icpwZtvibrwujiNT7f338yqh43XI59qbxn8VJ3Tdq/FlL7xCffJAiCHEAgSrZCGTvOMyBeI8ZnMx6+fvt9z7AQivxoadZHU0UgJnXa/pzVIQo0nqdA2beFJsnkBWeQkJzSx7PLqYo7zpDP9dWsRVpXvJbHq7ullD7mk9x/vs+jtdBr/qDYITrjEbzTLzpRmOj3lp984evfaAET9ESM2UBI+tE2d0rGEwz5hTUkjJgD+WApg2bPf9UWEFLzU7HjeMhaEtBGz22K5Ujk08ujwXrI19u/rQNOhp1O2qJ92uZwwcPhHGO3jgFqPpZB7LyP9EmjwYMxRnNqoEogHImvbkTiWkH02KOIPa34iFs1Du+kJW++maETCzrfxJMvkyJLe+NTDnXhRkZFLtw7THievt2A1xoaWVJtN4IF/Ij40nj87z1SliMwOFd4CPv1ZcoQkWU8bo5Tg9KIi+SCAoAorzC5IfEhnWiQ6JPLObrUVbeqFEsTSwVBYxR1Gk54dxZ+b/+GLrPbH5qFsbdKhy/acTBPYlwbJg8ow8RtNVkVWVtSdPTxkFtvR2/lCc8
 t53iHSUF
 tz15yH8RAFrwvWxlddsP4p+KFeqTE6oBd8hdAIEPVeuCd0258UC+kZVqDh7pOR0Y5oagvjUYRSuc0ghGFeCdgPMWv69mTbPmg+77oCZVi4KzRFF1hFYEFO3nkdFP1U7h8uGbd8AdDwYFQqsLcfQz4Xxiunhb2Yxon/bsMf1HkPnXDkx2YT7G/zigA96nxP59ZZsPJwyFg0wd0WGExcHjEZIbNBr7udzWI+3hAFHnulQjzTIaO87Lw77JYZCEh2slNkMhaNh+dd6UeCHEjRphXFfwTC9MBELd1A/ZR5CE0TkNoh8QHD7FEvdM9QyeBG1rmc6RDCkjuOkSD4R+rLSSIGea7nltPudRKOTjtM2sH5mKUlgggEdZuNxy/X7+aaSc59uejyCEjE/Gf3LI8G21z/mRnQ4Sb8g34qgqPGR8ACgd3Yw5JTIPMGMiCUmocfgwjfiJAYi8GHE/RC+cMK78J/AZmKZJfi+fr4SqO2P3pZ/SXp+xBOsLTZ12zn0BlVBoYe1hX19kAFUCcyJ+V8mYrS/kW6fwSrsFqzIal0rQ3mNjoRfYIt94rLxHl1KZTfS/fE/eqGVseiqzvXIKbNIp1P4G3FppK6m4l/UWRzZFbr+FSF3rUrf0KzH8mjm+Ohqde4r3aYP9RcbUFb6c/m9nLq4g9AG/crRlLXiefdvLUdHzzbSkMv6R1q8JgACfCFG4e44G8tRtfJLB449WHjaVQ+wGZeRm47LOCafOPVVT64pINKkyjMP7KTeOBjqc8uHnJiT38kC8ZuSYLe3C2x8xJNKTjot6OvQ/6lC63FCnt3P+5Dvs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On v7.0 and later kernels with commit dc9fe9b7056a [1], we observe
kswapd being permanently disabled by a heavy memory pressure workload.

After the changes from [1], reclaim only resets the kswapd failure count
once the node is balanced. Under sustained workloads where the working
set exceeds available memory, kswapd can accumulate failures until it
dies. This is particularly likely with MGLRU, since shrink_node()
only scans the oldest generation in the memcg LRU. That generation may
be nearly empty, in which case shrink_node() may not be able to find any
reclaimable pages. Once kswapd is disabled, system performance suffers
unnecessarily from falling back to only direct reclaim.

This is exacerbated by the fact that freeing pages does not clear the
hopeless state on single node systems. On such systems, kswapd will
effectively be disabled forever, since direct reclaim will not by itself
free enough memory to bring the system from below the min watermark to
above the high watermark. Kswapd will only be re-enabled if we get lucky
and direct reclaim is running at exactly the same time as something else
frees enough memory for pgdat_balanced() to return true.

This series is based on mm-unstable as of 2026-12-08, on commit
6e0881316159 percpu: skip sidelined slot in pcpu_balance_populated()

[1] https://lore.kernel.org/all/20260120024402.387576-1-jiayuan.chen@linux.dev/T/#u

Signed-off-by: David Stevens <stevensd@google.com>
---
David Stevens (3):
      mm/vmscan: add early return to kswapd_try_clear_hopeless
      mm/vmscan: reset kswapd hopeless in root reclaim
      mm: always clear kswapd hopeless when above wmark

 include/linux/mmzone.h |  2 --
 mm/page_alloc.c        | 11 ++++-------
 mm/vmscan.c            | 24 +++++++++++++++---------
 3 files changed, 19 insertions(+), 18 deletions(-)
---
base-commit: 6e088131615932d9434d443b97ec29084b5e96c5
change-id: 20261207-fix-kswapd-cb289f72a9d5

Best regards,
-- 
David Stevens <stevensd@google.com>


