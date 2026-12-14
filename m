Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8C6DA606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 07:59:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ccaTRlQY
Received: by kanga.kvack.org (Postfix)
	id B138C6B05B5; Mon, 14 Dec 2026 02:59:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AEADF6B05B6; Mon, 14 Dec 2026 02:59:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A2AF56B05B7; Mon, 14 Dec 2026 02:59:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 836B56B05B5
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:59:15 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 1BBF240226
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 07:59:15 +0000 (UTC)
X-FDA: 85541838270.09.FC9ED64
Received: from mta1.migadu.com (out-69.mta1.migadu.com [95.215.58.69])
	by imf04.hostedemail.com (Postfix) with ESMTP id 963BA40004
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 07:59:11 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ccaTRlQY;
	spf=pass (imf04.hostedemail.com: domain of hui.zhu@linux.dev designates 95.215.58.69 as permitted sender) smtp.mailfrom=hui.zhu@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797235152;
	b=QMTVN8nJytQOCyKOuZg0mw4qlqDsAEPO3LKTU9H9BjPErjowfZPmMh/rKQFAgrPEF/Ztud
	U3km3u/8ulk5JEi5W7tjkb3lfIu8FVZdoqABNNB8CuZiKAJ6jT5xncpMALYwwmfAcSdp+U
	Ge8kgsxSHbhQ99lMG26zw1/wGaUiEV4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797235152;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OxaQkQHEaTurf2x+CMQjT930MCZfDR7UTyLuPqns6u4=;
	b=heMks1WP3uSsDMjmcGJWxej77IBMF7zD0eYtrn8KsqcytjMyDmYXoqNvFbp7TNSuECFgS4
	l+p88P61Ule+CJ/bEo2WMiB7z95BeJEfE9IHnJoE+Ce9JUfrRnawyUm8wyPAr+6HlI9wVW
	7LbW31riWvYUD+f8TX3iXTtRpKAaMOE=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ccaTRlQY;
	spf=pass (imf04.hostedemail.com: domain of hui.zhu@linux.dev designates 95.215.58.69 as permitted sender) smtp.mailfrom=hui.zhu@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=DYZkk2DzTDSQhxYaN998kTwgu47ZAhlP+mnCmL/XzQ8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797235146; v=1; x=1797839946;
 b=ccaTRlQYpANzgAvH75M/29/tNXFT2ht7AP900veSxh4bVWLrwMCkZxw0GEz/IamI8+vc63a2
 B1xqXPvDDMhWtgkAPPohv5ViUW2dVu8PUU4dweL75solQDx6euZ5KVtnZjFgJg39UQzg3j/k0sB
 couNdIEpQj0RfVYJ/JA2Lpuw=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id f9f5a2187c85de4d;
	Mon, 14 Dec 2026 07:59:06 +0000
X-Mizu-Trace-ID: f9f5a2187c85de4d
X-Migadu-Flow: FLOW_OUT
From: "Hui Zhu" <hui.zhu@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>,
	Kairui Song <kasong@tencent.com>,
	Barry Song <baohua@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Chris Down <chris@chrisdown.name>,
	"Jan Alexander Steffens (heftig)" <heftig@archlinux.org>,
	Steven Barrett <steven@liquorix.net>,
	Oleksandr Natalenko <oleksandr@natalenko.name>,
	Brian Geffon <bgeffon@google.com>,
	linux-mm@kvack.org
Cc: Hui Zhu <zhuhui@kylinos.cn>
Subject: [PATCH v2 1/2] mm: vmscan: fix overflow in proportional reclaim protection
Date: Mon, 14 Dec 2026 15:58:16 +0800
Message-ID: <8529630fddf962544d9ad857739c293cc91cc85c.1797230276.git.zhuhui@kylinos.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797230276.git.zhuhui@kylinos.cn>
References: <cover.1797230276.git.zhuhui@kylinos.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 963BA40004
X-Stat-Signature: ckjt9xjipczpa35854x16ik36z51ncq5
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797235151-934909
X-HE-Meta: U2FsdGVkX19gYQqFbWLMsvUC+JhHGyfYluTAQnT2abDh+3/E+MY09FnowVdSeZScj/KscHMMErsbZihSZM+ChAE+IU1rOwCBuLKEhn3La0fitT1OI4y2sWjuajPHD6ONl0yZAvYUJ9pHdD+TG2yd4shQ5nLft0/lKb70y1OEQcpjhW31Ixg1AtZM7Bq6brr12q/o0M5pZuuS2VYb+vFZC+3GEXs8KTaOvcwVczRPhj08wy0epvplWUZ4gr9cJ+KdoeMthvuxnVnzgbdOSiypdOiP/hPdyiC+er0u6hmW8k6tFzUIJZ2p11v1LR1FPpXLkMxt8TB6fg8Gby5usvNzSAy2j+QwJM87nQLCOQvLOjWQ00eft80cdvwqZjN5ZHfqWCFxE/csBLZoBOJqVIcivy8Tu6lgoZqx23UnrCVdHjzFHx9XMJ3ieErKdu8YnnMWzHfGrc9fEoU8lI7HnIsc3H10kDFmBvO1Xyc/yKE/LWEWDYCKDckfQ8vUsMKIKh5yslhE7pA0DSFTfKiweWvpm7C3reO9dFjXpio8Tl76fzQmgfNPyWN1LcJJJcT0M5QghZt21ioim38b1Ue1ydjiT9GwlKE7hU0XS6N+SLONRQjGpJ4HfdhMGfomlFTpigvXIyb+TTzL4fawckVOCg3Dipkv6sG+RdsOImi6X58JZsETymvj+dIS7mbrLaFDrnp320wxhohtx8IEQrArdTYnS7D3EzGM7MZs6cmHVLCX1ZrTa4KnCXKUHiFbu4uy3KLJjGFN1UD+MtXi15AcCe9sNhqFKEXUGMYchp2CLQgYNBsd5miIksub5RJFmGP5Wzq0TcqkB/cJ8hB/IiyQ8WnuVf4dfeMqh6QECNtApLca3HQH7jE40T7KBh8Jb5DttvgfatHzFGV3kLyZrH35E5NIxy6MnFCDNdz50POv+TG+ZtUJzXQVaO1SzCK1qN04PXXG27CEILjCtk6yMAFLVhw
 um1NNjH8
 DVL7liHk3DkhUhbXl/BOy0iGziRWDWzEqB5a213WwFw2P7Fa9SPfKXtaZL/mn+2iEywkxg0+i90Xk/MCriJN2ZdADG/DlImD7o6t5rAjEvdB8QMeVzKajyEK5Z9yaeeih3IBJmZzGCLOjzXFMZ7sVyKJAPKh92YErT3Z9OwmhWbC7u3MlapJziyCtAACyuNGWsrBneIHRAjzbeVPWvzLtIVaP4tL3FyGN9/moK6/ghgJP8Yu1eKR9sZiAKX2MUj0v9G2Xiqkh8U+CP7boV+d8ci29m0isOfQKA6c8tlAWmx6b1uU46Q8v8nf+HBvBYFOi5HT4u5WyDheghADOUWAvMbzJ/KpQJfdNzl0/FizZ7MN4GBb2EA6sRkoX34f1/cphJttFdkwn25Phd9tAAmb40kVFZw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Hui Zhu <zhuhui@kylinos.cn>

apply_proportional_protection() computes the scan deduction as
scan * protection / (usage + 1) in unsigned long.  On 32-bit kernels the
product wraps once it reaches 2^32, so raising protection can increase
the scan budget instead of lowering it: with scan and usage both 131072
pages, going from 32767 to 32768 pages of protection jumps the pre-shift
budget from 98306 to 131072, while the correct value is 98305.

Use mul_u64_u64_div_u64() to keep the product wide.  Since protection <=
usage, the deduction never exceeds scan and the result still fits in
unsigned long.

Fixes: 9783aa9917f8 ("mm, memcg: proportional memory.{low,min} reclaim")
Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>
---
 mm/vmscan.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index d5dbc4785202..11c430ccc428 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -17,6 +17,7 @@
 #include <linux/module.h>
 #include <linux/gfp.h>
 #include <linux/kernel_stat.h>
+#include <linux/math64.h>
 #include <linux/swap.h>
 #include <linux/pagemap.h>
 #include <linux/init.h>
@@ -2650,7 +2651,7 @@ static unsigned long apply_proportional_protection(struct mem_cgroup *memcg,
 		/* Avoid TOCTOU with earlier protection check */
 		usage = max(usage, protection);
 
-		scan -= scan * protection / (usage + 1);
+		scan -= mul_u64_u64_div_u64(scan, protection, usage + 1);
 
 		/*
 		 * Minimally target SWAP_CLUSTER_MAX pages to keep
-- 
2.53.0


