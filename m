Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 27996606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 07:31:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pEfkajab
Received: by kanga.kvack.org (Postfix)
	id 3D1AD6B05B4; Wed, 30 Dec 2026 02:31:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 382016B05B5; Wed, 30 Dec 2026 02:31:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2981F6B05B6; Wed, 30 Dec 2026 02:31:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 083876B05B4
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 02:31:49 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 7FD9DA86A9
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 07:31:49 +0000 (UTC)
X-FDA: 85599829938.21.1864843
Received: from out-88.mta1.migadu.com (out-88.mta1.migadu.com [95.215.58.88])
	by imf03.hostedemail.com (Postfix) with ESMTP id 8155420005
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 07:31:47 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=pEfkajab;
	spf=pass (imf03.hostedemail.com: domain of hui.zhu@linux.dev designates 95.215.58.88 as permitted sender) smtp.mailfrom=hui.zhu@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798615908;
	b=SVps3Qc4slSWRJBqOiFM4jlv8IWisZ4onH1/rdEQl8KbCEEc9ffCfjDnVPuFDgYMS5haTE
	/Iz9WZB2KXvYEheUN/28yehd19Pg0MJyGSxmhUXMWNzAh/5SM5k6JAXFLGu0qqrcq55SZ/
	02Ohf+8t+fwwOJa9tUHg8RZuEaopuo8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798615908;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=fzgRZ/HO5if+lAZCtTsrLJ7xphKXjUostqOnzoLZTWk=;
	b=p9zSsLMgwWfXBHWiyDbUrV0ZfLQhWTsKhB1PUWKRqqmBAN8ri0GX3pBoEYs2pbGX6df8jE
	RAPTl61Jkia8vsZga5Wrd7q0WzqF7qCDI1rS5hTciLkl3UlEnHA7TPNe8Z+Em2kvlI88uh
	zarsx8VMdutr17Jn829DEmPOuw0We8I=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=pEfkajab;
	spf=pass (imf03.hostedemail.com: domain of hui.zhu@linux.dev designates 95.215.58.88 as permitted sender) smtp.mailfrom=hui.zhu@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=zunW30a7llX/a3IheJq8JBkDXpima8r67cnTgxUkz2w=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798615904; v=1; x=1799220704;
 b=pEfkajab71JVBcMs2KGoukbBNnA3wCtkP9ySWtKNc5CGxqo79/hPGg7HPP5BJhYgkjWkfSXj
 JW17tUDmvDbw+9U8hCGocUpBmJefXZ3riADEnOoXLbSXex0AMW8qNHJxt6OWvcCATHqKnbftD0l
 8UI81cPyfM3gjid4yjdSYI4c=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 5a9e9490c5666017;
	Wed, 30 Dec 2026 07:31:44 +0000
X-Mizu-Trace-ID: 5a9e9490c5666017
X-Migadu-Flow: FLOW_OUT
From: "Hui Zhu" <hui.zhu@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>,
	Kairui Song <kasong@tencent.com>,
	Barry Song <baohua@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	linux-mm@kvack.org
Cc: Hui Zhu <zhuhui@kylinos.cn>
Subject: [PATCH v2] mm: vmscan: fix overflow in proportional reclaim protection
Date: Wed, 30 Dec 2026 15:31:35 +0800
Message-ID: <20261230073135.92372-1-hui.zhu@linux.dev>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: g7ryzwbdhkj66ujtyukqf85baqojq8pe
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 8155420005
X-Rspamd-Server: rspam01
X-HE-Tag: 1798615907-619804
X-HE-Meta: U2FsdGVkX1/5FHUnRaly+x8ycA6/vodCHXbtxbLiUneLxoNmwndN6hRrx7/5y4pt78vSdeuKgV1m9udz3dbDehpWle36nXadFy9i9RwdmxJkXDccudDUfLMjnfqj+UgvOgZSb3KLXaF2woTWHgEDI1F/ehZ4k0hfrIHejuqWY3aGO0LJEC31Hm93UiYPCDMKpbWUbKUWHuVf5cgjYWFIut9xkzWb6vWGx/wGPPGCvOhn8GgNDUjUnDNOufQIx/W0xktVnoTzO+IdilOVx3d1ejkau0OA+eSbeLxzpgTdI50QLmdIo3ksWOoM17kluCFcCia+6NCNSx0ZnYJApIrXDKOi2VX55hc02uqvy1MkP40sIhQfUDmVIXZDRF3rrrIxSD6JSBxscsMGeb/PgPLFzmhF3ofYAb42tzY1ZYej0/iQRMdyN1r3WQ5yRwOl8dnLjwkSS/qpdJyaqzkv/9G9Ds3LvbJhm02ej67iB7J0VmcdfRQ2f32udYjn531ApyEfM1UKMLhhfNLz4YFCGWjh8KjZnrD7W/+el9BEBWcQLXeC0aKRWXrtQqWRpoKtNetjzW6FvP+G3kY48jk7xxCvmHZCpFOA2Ex/YofaPdD1RulwS3gwkUphZmHG8ZVw2S+hvA19rZ94jJOui2pjymOTrvKAT21QcKX6IOXibBj1Q7eZ6NRfei7dJpqqbnlQfeX+PkqLbRRI34qD6uuKuOwZWnH2P1KVUOrKGtuAqSnl3K2rJdZAtqpUMTI2QN2GccvB1m5MdnQHGVSZfYSH6XLy/Vm+yOA/73ZxKhDoi8vhOh8aoEOkYClKfS0rDbGpOYEnLLwub22ryU7jU95rCKdqqwrV97/+zpMkZC+lPaqQLgaCjbBfhM8Hdyv7eVMVp6SbGY56HiOC8AfCTHDv2v4bErSqAriwUfA+kSxqz2/Qdsv9G1zRQ79LyXhN5skOAU95Dd3Qx5IOoyGQOUyRid+
 F0OXSpfJ
 Wj2n2iFjYk/5DR/4yKM+P0GT0W0wDMMNbgbfYImviuFwhYgx1CDteofnB1a1/kEdt4u1rF7qhr6peUOpjgUqY3ZUfY8aeg2EfNyWDbqSBMf3jCyfaEisLYU7npEF3SigLRexn6N4QHjih8hj7lUx0NUNvRbL+wczWw/PUAcFC+Tk7n++YL5xTGjyiiF3c9w+J4lybVV3EoWB9+FhpHoNCiLQ2rLsp8MNiO36ky0bMMSEpSLpq5eWyAjRSpHq0z0YAlitC0U04VNfZAXwoCuT0oVwzS88hy4iET2JdX+pqVg5p1Jmtni51u8gx9izOfWF173L5QOJEeswi4FcxQi53NmRcGdIu6Az7VDQc2nOlHYhLrKme3PkWwxnkOcFeW9g6N3or2vpBu7VOKQqooc4aiqhuEcDr3UqOiEZyNqmkgBkO9nqcCU9iTz801Fp/8o7fWFA6t01tpu95gPAvKXTfoxObHg==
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

The userspace-visible effect is that on 32-bit kernels a cgroup which is
above its memory.low or memory.min can be reclaimed harder than its
protection calls for, up to the pressure an unprotected cgroup gets.

Use div64_ul() so the multiplication is carried out in u64 while the
division stays native.  Since protection <= usage, the deduction never
exceeds scan and the result still fits in unsigned long.  On 64-bit
kernels this generates the same code as the original expression.

Fixes: 9783aa9917f8 ("mm, memcg: proportional memory.{low,min} reclaim")
Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>
Acked-by: Qi Zheng <qi.zheng@linux.dev>
Reviewed-by: Barry Song <baohua@kernel.org>
Suggested-by: Andrew Morton <akpm@linux-foundation.org>
---
Changelog:
v2:
Use div64_ul((u64)scan * protection, usage + 1) so 64-bit code
generation stays unchanged, and add the worst-case userspace-visible
runtime effect to the changelog.(Andrew Morton)

 mm/vmscan.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index bd966d911f04..b2bd22250724 100644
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
@@ -3003,7 +3004,7 @@ static unsigned long apply_proportional_protection(struct mem_cgroup *memcg,
 		/* Avoid TOCTOU with earlier protection check */
 		usage = max(usage, protection);
 
-		scan -= scan * protection / (usage + 1);
+		scan -= div64_ul((u64)scan * protection, usage + 1);
 
 		/*
 		 * Minimally target SWAP_CLUSTER_MAX pages to keep
-- 
2.53.0


