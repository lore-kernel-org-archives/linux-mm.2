Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D49D2606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 07:04:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GpVPQ/+l
Received: by kanga.kvack.org (Postfix)
	id D3DE76B00EF; Thu, 24 Dec 2026 02:04:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CEE996B05B0; Thu, 24 Dec 2026 02:04:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C040B6B05B2; Thu, 24 Dec 2026 02:04:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6AC156B00EF
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 02:04:51 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id AE656A8A48
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 07:04:50 +0000 (UTC)
X-FDA: 85577989140.10.CE0F921
Received: from out-88.mta0.migadu.com (out-88.mta0.migadu.com [91.218.175.88])
	by imf29.hostedemail.com (Postfix) with ESMTP id 32B34120015
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 07:04:45 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="GpVPQ/+l";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf29.hostedemail.com: domain of hui.zhu@linux.dev designates 91.218.175.88 as permitted sender) smtp.mailfrom=hui.zhu@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798095889;
	b=YTKMztWyM4QvWBlh0A5lpCxSJm9mWTzrWikQnl8O+44tUDOPeGqxSZnhtnCvm/JDFUKOLq
	YsWxSNk91IR+LCnQsaXzcg4aFJDPxCjEt+1ADdGOJhoJvP9UD3UG4pOMVIvR4CtCZtruc/
	gWuRZkoEzQDXUJgGZ1Te8v3g9FEoMS8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798095889;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=6LiRR/pJrUOsSi0lipOaswsfG3OVJRuhECnMbpzpW5I=;
	b=XVeH3OIftHconcNstE5ffLwbR6OioaU4PuUnCM0DN+nywPOUU9zu+1B3CbFKiLhS5G+ajp
	8iE8EW9sKu5ngEGGw99LTqWa9I5pq1bhC4efIws4bz0D/xwypxWhrxeJtS2XMMye1iN0bb
	evhzVt0PVl8pyQMRE7ur+uVQiCLRQvs=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="GpVPQ/+l";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf29.hostedemail.com: domain of hui.zhu@linux.dev designates 91.218.175.88 as permitted sender) smtp.mailfrom=hui.zhu@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=9wX596DmDtb90ZpGA6Unf66Pl7Zyt30PJINQe/jk4Wo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798095883; v=1; x=1798700683;
 b=GpVPQ/+lcj93P6RAlYfFEIIG1hHojmqVgMvZcOiUPp06rQ0OMcI8Ia61IIrf2jbxg/LPhEFH
 xR0oQ5JpPXNfHXT7GBwpwe8CnktoqUNmMg5MZfR6e88jAJwNSkaUn/EvPs4qhiq60Pj+G6Sh5hB
 CIZnPaL+54KnzQUn/oDIyDYM=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id aeb34678822c8b5b;
	Thu, 24 Dec 2026 07:04:43 +0000
X-Mizu-Trace-ID: aeb34678822c8b5b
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
Subject: [PATCH] mm: vmscan: fix overflow in proportional reclaim protection
Date: Thu, 24 Dec 2026 15:04:23 +0800
Message-ID: <20261224070423.55586-1-hui.zhu@linux.dev>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 32B34120015
X-Stat-Signature: nxmow38xh5si1ra7jnmw9nn4bzudyfoa
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798095885-399365
X-HE-Meta: U2FsdGVkX19E0/LZLFPK/Fw77eXuzKRZuLctUL7xd9RnoPm9X3D9XP74pn5Gm8S/nQbESbrxsig6NFVvwYAW8qUBI9+XTEG8GOnv/+wycybaHEaclOrLTWK2xIp6gwDYSOz02mec+KMO+jefglqpyO0MqVzE++szXd2iqlWBPw0fjRW/osu9GBVXL7VHcOoneMrVi3nwDDRxUuWmweqHnQ0IkMPhYuts+D5LJQj/lYFRtbwGwLX+H+5nDALg+u7GbtOoTKsNozQerTUa7MxDcLnCks+/4QUvXJysIUIQVf4okJVhDaJISG363BhlVOtgzUw0iBcoJceXFQPVi8e5kao0IEOMFxQhgO9NdYCH8ZR/s9cBgk565l9WEBwPevtIPRX3ROtwvP5jIksIqEgxyCaNlfxz0ypxI17UY1m4miYbjZI3E8ZLlP5XLmpdBnM4WGtX+Q5ZbsgIhZ1Y4y5xDW+q1DW1hHD7SCj1glsr8m+YbFDnsfIyr4zhbYYR4rE0133SCIVTSJfE6Bhit0MmQ4x6/JLL4DYp4dR/jdYSoZ1FUWVU80Ws1Biy6Z2ZL7CinTSxfRINIj4o2KdGppHTe73gu4D71e/bvB8Uff1RnPlp/Y14fYQu0hIkM9YVknlHJyrEWL2DtLgUFWhtJtbXtFw/XN4P8WPEGBljHETKV4z+ZLqZpD5r5bLOSDyQ5nd++gMo2MvowVFpM1MRZrnTl6KVPqbCN8dqqG5dn5zxGTF21QwjE5Voii7w7Q42Sk7QxiElofe00tUPwJk9clmdVcErsxJjYCP2Ymeg6xG7YZMQWWoej4N67zfnYeWlZTc5t/XpnVIQQYUga9ur20+EgtZJN5s1p4UG7jgFTX4HkZIvI1ZYW+V5yEsCz6ZRNathJy6SsxcOuxb7Qf66jq8cTSEnZQIktoUm2jcXEZNoZ5mhbX7E4UhpggNuDLkjr5ZK9o7Rt9o5u8Vh8vT0z58
 fZfy+oSy
 GMlZPaaGukY7TEcj5b+H3+tQ2xJrPH6UcFS4Xnt1aYCI7Ztz30zFN0DxxhrnPdW49DHJgQSfLQPEwRvEx04Dma9AZ9/K7MBUj/NkNMQZjX8keIEfDA8rtrGElVW6fDeqPSYYDWzVfXNcSbp4HMFotj1wS1Xz5hE9vXoiZNbnBaXTCLKm0YwyNb8yL9K/YoPNA+FrbeXIElDZCZFc1zvAsJFBF+rThX2Cy66890Xw0HBX1nBZUqj8K4CpUVCSAhIy07vWTz+I6f5E9aw3g2MUiSNSCPiEO7u+uUYS2QCjlpF0/8yS3kq+vj9C9EXto8QFE7lGRviw923bfZjyEbTEltiYHuZV7UNJxEKDCuybO62XdOfcIbEDQFdmOEO7FYgyCfKhFODdDyDpr9fNC2/1uF4ueUQ==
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
Acked-by: Qi Zheng <qi.zheng@linux.dev>
Reviewed-by: Barry Song <baohua@kernel.org>
---
 mm/vmscan.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 6dd70ee19225..87420b887715 100644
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
@@ -2847,7 +2848,7 @@ static unsigned long apply_proportional_protection(struct mem_cgroup *memcg,
 		/* Avoid TOCTOU with earlier protection check */
 		usage = max(usage, protection);
 
-		scan -= scan * protection / (usage + 1);
+		scan -= mul_u64_u64_div_u64(scan, protection, usage + 1);
 
 		/*
 		 * Minimally target SWAP_CLUSTER_MAX pages to keep
-- 
2.53.0


