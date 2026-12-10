Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EA176606A325
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 03:11:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=A4NE2Bpg
Received: by kanga.kvack.org (Postfix)
	id 927D66B0663; Wed,  9 Dec 2026 22:11:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9008F6B0665; Wed,  9 Dec 2026 22:11:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 83C7A6B0666; Wed,  9 Dec 2026 22:11:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 2F36E6B0663
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:11:22 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id A0E101A05D8
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:11:21 +0000 (UTC)
X-FDA: 85526597562.25.70FBFA4
Received: from mta0.migadu.com (out-203.mta0.migadu.com [91.218.175.203])
	by imf31.hostedemail.com (Postfix) with ESMTP id BEFF720005
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:11:19 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=A4NE2Bpg;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf31.hostedemail.com: domain of hui.zhu@linux.dev designates 91.218.175.203 as permitted sender) smtp.mailfrom=hui.zhu@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796872280;
	b=MRTvtdvRjcJ8NyJhBDS3NGStEFMGRYNMFKu79HwWqK3WTlzugGsLZ0GbVNrbB7V2981UTx
	YtqhVlmhQ8CCUTwuJIpkZ6tLJvwypnZvqazC+BZRHkeGT+QYPWD6gEKTYs0eOyfmm7gojf
	BM1ALFBgrQXAC2tboySH3hBQauyhAYw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796872280;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OxaQkQHEaTurf2x+CMQjT930MCZfDR7UTyLuPqns6u4=;
	b=nB8PTHt1HXx6ylB+4SZJ6mQ4x7ftBzVkGsQIdwnAzr+mJbbs1iCco49SyG0xmlDc8fbR07
	XuZnr13y5c8SnZhTTx8PhzqxjP1n+ZN2qD2lakhgSBvjoafgtwpH4Bku/usf9JkPdcKp63
	JdV+ljmMAYtSU7K8S8znogI0vYhHld0=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=A4NE2Bpg;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf31.hostedemail.com: domain of hui.zhu@linux.dev designates 91.218.175.203 as permitted sender) smtp.mailfrom=hui.zhu@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=DYZkk2DzTDSQhxYaN998kTwgu47ZAhlP+mnCmL/XzQ8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796872276; v=1; x=1797477076;
 b=A4NE2BpgqL5IwLjPqXXbjtBUtFtP4kkcc9UXUtdua0ndrSa7k9+vOgiHsJ/KaTxmD237+Shg
 29bRPZMu1/Cxi0n0XbbhqCWgBwutexaylSzPDTRqyRjCC2Vvh0qjWOzyy1o6eqLYBturgi11k/c
 q52YZTnCplNE+lrF4G97exQQ=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 1beb6aa5c9397401;
	Thu, 10 Dec 2026 03:11:16 +0000
X-Mizu-Trace-ID: 1beb6aa5c9397401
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
Subject: [PATCH 1/2] mm: vmscan: fix overflow in proportional reclaim protection
Date: Thu, 10 Dec 2026 11:11:17 +0800
Message-ID: <8529630fddf962544d9ad857739c293cc91cc85c.1796872040.git.zhuhui@kylinos.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796872040.git.zhuhui@kylinos.cn>
References: <cover.1796872040.git.zhuhui@kylinos.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: BEFF720005
X-Stat-Signature: u6kornd9yr68h1wcfzz76rgugqsga3ik
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796872279-50675
X-HE-Meta: U2FsdGVkX1/vi6nhs50xDYq5b+D5qd/s8j7TwRqL1PwdHu4HWBobq/MGra3NCNShtM2+0NxDySAlDEcIwVIWx5MbWRSnTdYhXO4CQr6kjlNtbZag6VQygu2jTjeIrV+mUgzM2+Ls7Ujnv4r3Pzz1ORGD3VxQQVz2gDfU9CYJyO9v3G55Wnys3zracaZnpUduHYcavvJnVDLpsbyxUmubMsoSY80wyXGFGeb8dedLydHP4qaL2WXFvglXs6tvm+q+EbcPNP+EwvofH8ydRtobgSHpfcFYHt9pfZBlydk2oNcbnCps+LtXg+S5fhFRGyYkmXfDH6ojOSkenuIhiDCMV5lp9p3ZFvVFDmXsZyFzVEh0iI53KpgdbLORCXCDABjpsnJpRBHUJ0vcpuP2dRz4anU5j/sxJhGSUMMAzvkQ9lJlQ5gv5kRY8yRG2j8fI6H1HAo+Xq552JQwat1ySctXlan+zzKVErX+XeHMDRbCyui5P7b75SzXGgyCXZ4qKDLyYpic4GjHJlrGQQ+LhF6K/GUtON3WvzplrOtUYVI2d2r3/F/TOA4J1oRfiNN26R+nvWJIrLIsk5RSas19E2xFCWZ+Wg5AbpZPhYrl3/Nis4M34+JuGeGJFExWkQphU24K0z6fsyJ2ZzlzWT7cYXpEGysHzeMmJ4lO2qhdink6EM4PxkiMDFFtWiaENbu6teI5cPP7TAqmRyWje5L9FhiM0123WEtZcU4TTK9pZVZldhMa2sHEW4ZfOVIaSq8MXK6nE2kohbGYDoX9PiqJKCXsOycG6lKwu8W6k3bWrsDNuxCumObdtbZAmcuZnteSciI5ucCldYgWxpCIzjb/8WCjEOAyuiiLt5d6r8DxXcg16ZWi6JSCzQUnW2crNKsTxT48YUB6LwAkE7wnyzdc8GPidt6EOhNv0q1TYXHeSaWyhEd8OnIUWim1FF0OvpxutyBiCfDUalmzwpK8N5biTwy
 5kE1mca9
 wTdG+15YsfFZimdNBVdkxXwe0HnDo0DvFbORvC8ggHgjV4UPM/DimgjVGsBzHNO5Dra0iZkBelMTjqupoHWcvNiKXoZHETT4MkMk8lkpri+l6vk7u09j73rxubjtTiz0dwc6ZiyxCO+KOVqQDWRIeD/wCZQmC9r3x+JJTowdcuY1CHvJNn6PWDgfDUBp8NHUCViaeKYqH9FHEnGkUcHCR6aIOyHR7+pHrOXjMJt+XFxptPRW2Z4jDHie/yYaY1Lw//7hfvA96wbPMOIV+ssPBrfmn03SKvtboJgIJbvXx1DYmoOpeBGNmLqzppzBDQv8aH2KZ6Htu4Lm7J8dNkW1KeVPBuOiIZNtYg2avp/VsmTc0L9ncoE6xBnJY5DQ2+UWawQZy6umw+FAH+x14k7XYNPuXvA==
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


