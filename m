Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C0BAC606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 01:25:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ePedanAP
Received: by kanga.kvack.org (Postfix)
	id CD2116B05B3; Wed,  9 Dec 2026 20:25:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C81DD6B05E9; Wed,  9 Dec 2026 20:25:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B499A6B05EA; Wed,  9 Dec 2026 20:25:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 8B23C6B05B3
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 20:25:58 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 14649405D8
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:25:58 +0000 (UTC)
X-FDA: 85526331996.04.6BB46E2
Received: from mta1.migadu.com (out-11.mta1.migadu.com [95.215.58.11])
	by imf11.hostedemail.com (Postfix) with ESMTP id CC47A4000C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:25:55 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ePedanAP;
	spf=pass (imf11.hostedemail.com: domain of hongfu.li@linux.dev designates 95.215.58.11 as permitted sender) smtp.mailfrom=hongfu.li@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796865956;
	b=vjMgxMOFSSaCzvxAf9KyrgBPJvN+n6JzFIU+S47O6w7hqX+i/oMDhqbcmajFNLrgMhWP5U
	wuJiz8Ha2MQDkHueCMgq3b8m+qRlRQ/yjYZ/goTN+a+Dmujgb/BcXg4pX3bDohthO6bIm9
	J88A8l4M/pB71jfaFTMgcCvPp13PUb8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796865956;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZPN3mGg9gsVbD/k2kyFMEy1L1uT9tshayltfLeBER1E=;
	b=T2IJVgLLszqEfkQToIGNoh+/1aTBV4o8c9rLUFJLOvHrKGaJ4qHHSC8fwS8klN7op5vmGT
	Alb24aM4n3bqb5wr5hhf9hCoPvqftexoIbHD7Ri3Gp7vRyk2yobsgcMR2Ehv4YCMjgomN4
	LWjFT8261b2Mis9VBboNKos4mQI5OeM=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ePedanAP;
	spf=pass (imf11.hostedemail.com: domain of hongfu.li@linux.dev designates 95.215.58.11 as permitted sender) smtp.mailfrom=hongfu.li@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=xBg93fNBUirQs2kxKzRr4ngS5PjlgchltR3yadN5o+U=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796865954; v=1; x=1797470754;
 b=ePedanAPg0lOQt+ZNRXvmu1RscgpOOSw3inl54fbx6bKmqoygzvftDcrQICvDDWSILYFoEAm
 +7loqlzZXtlys1LIjCaDYDEC0zMWChSB0IsT3Owt2ItyE7s5mJ36BQMUq3pZI+QQNUozI6wIpNV
 8q3+KIysTMHk/fFtYHDTRUtw=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 0239bba9a1685259;
	Thu, 10 Dec 2026 01:25:54 +0000
X-Mizu-Trace-ID: 0239bba9a1685259
X-Migadu-Flow: FLOW_OUT
From: Hongfu Li <hongfu.li@linux.dev>
Date: Thu, 10 Dec 2026 09:25:32 +0800
Subject: [PATCH 1/4] selftests: cgroup: fix unsigned comparison in the 50M
 charge checks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-for-selftests-cgroup-v1-1-b433dc24dcbe@kylinos.cn>
References: <20261210-for-selftests-cgroup-v1-0-b433dc24dcbe@kylinos.cn>
In-Reply-To: <20261210-for-selftests-cgroup-v1-0-b433dc24dcbe@kylinos.cn>
To: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
 Tejun Heo <tj@kernel.org>, 
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
 Shuah Khan <shuah@kernel.org>, Mike Rapoport <rppt@linux.vnet.ibm.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Haifeng Xu <haifeng.xu@shopee.com>
Cc: hongfu.li@linux.dev, cgroups@vger.kernel.org, linux-mm@kvack.org, 
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Hongfu Li <lihongfu@kylinos.cn>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796865939; l=1592;
 i=lihongfu@kylinos.cn; s=20260915; h=from:subject:message-id;
 bh=ZjlPVBrVNXG3y4syKeioQMWIuizKlvWzZ2IbGejBMXE=;
 b=uK+W6ozkh6/MMgK40o4O0HJxRIWaIMcAk1lJ5429pyCLWYoLMbX5IqNUojae+q/NUCV4kVfl1
 u4tZr5ao14qDf78iPHqEmKv/Yu/p1zJDukKbzK9DQEL+uWF52oLPNfD
X-Developer-Key: i=lihongfu@kylinos.cn; a=ed25519;
 pk=rUpDSpB3neoNZRlGG6dHlFb3RepiJakcev+ucyqaZzw=
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: CC47A4000C
X-Stat-Signature: idmxizqs3bcybe8nikg43z76c8cbe3c3
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796865955-915463
X-HE-Meta: U2FsdGVkX1+H7R4dTNidF4X5Dm0Y6Tj1+gPeVq8atjyAOqbqaw4ls0t9DZJcw/dkW2CESZrQuPQ6adUeT13ogJ2YNk/TTtRx8ZzF0euwCeIFsgS0LGC52EfSHXEHeHwvBw3aUj4vZBuXSDB6+f8WCMq7EGZDLoae4s7q+vc2jJ+7YSgP8GH/uE/ZX+3bQngwuquLpEPLXcLPMCGNd4Z42j5PGlUvgM3DQvCpzjTRsCMg9oyCD7NhMn/GKMlV5T2azo7NWKSUIN+3jaWF8Tzwu2Fyyykk3E/VePYRVrlOYNFVn69zaZOn+hKgTm5R1tUrrs7wcX8CP2Vq2gXRxI36Fn4qhq+jcrrJGo5piKR1T0wxzCLO5kQNA84Dye+ckzPe2doaAmjEK5sVR/d3OOzHNeiJZqMNN/OV4aZwxTCHSsGaYKwsDUWaU+Is2DGoxw1Vyb2FaTVv2+I91G8H6T71Jm1TPDtDefeSs6k9igrj6Z7vUPvjxNuZxgB5Q/c3HMcpAOEgbjlz6MXlU/pg0YCpIRLvOjPPBHscVLRWPhHvztA5j7fIUdnOqfeF95dfQOG7/vkxjl0OmcZ1KnGU/7+B5zQJFb6t8+ha9j6yo1jx5n45IRIAHdTi53rqQcUpLyTRSyo7iW83/+M2hkD5ufppIFlZzqhht1J3715Yz0SAmFfZ/jEiek3YD/XZUddKHte0T/lGZFh2zgw6lU5I1pRQqIl8+TqhnnqBUBkDDIvTUYZNSCjtNQ/jellDWqPri/wBOczWfepJVcQiQEbo9Z0FQO8TOSJFHaAsSeHnpiyV7D3kx2NzpG0Zqsk/2JA1M5Xtexw4VEBMfawD9p5URLNc9FAne08BegLxX4OWlStPSDpGTOjfXzHv8jFzHWzDOHaQV/LlHEBgpUC5y4WbwDimPSN17ZW6kv3gtBRAp16F16bUpCDYfMcujaQCUuf1iKsRotIlVPF0hMZ78p03NtI
 8gMvWr6b
 upflcnhEHHTLSsq97XEKNCvsqqnqpWEaPqjvS79AD9zEnkvFtebr25T8l32mCRREih7q612/8CT8i9chcMlSDx2vILeMtjAJUb+7KWWezb4O0QXtPQMohI1uDp6vOm79wmlHcOQqcr57hOlF8y3TF2ugOVDHaYN2zBMlJ2xcqb61i6RN/nbEB/ymNf2ojNtMoU0++90vz4T0ZhA/7FwxRYJgNElIDTtanXChMzFv/ziaKPFe5uNBIJYZzCqwAkomjLa7sL/Ay1sQP5iktQtzxrbNTgs6OoNCH8/F61PwCFe/3Y8z5eM0lWkDgTZ5A4ZUXPUeMo1/N88SrB0/IFUo4Bajk4bW/nYAmjn9aItwECDknSJAi4/vBfGlmriwS50qkju/rXNRU0JpOZb/mRAz7P3BjOrCB5YCUq1HW
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Hongfu Li <lihongfu@kylinos.cn>

alloc_anon_50M_check() and alloc_pagecache_50M_check() compare the
signed long value returned by cg_read_long() against size, which is a
size_t. The usual arithmetic conversions turn the comparison into an
unsigned one, so a failed read (cg_read_long() returns -1) is promoted
to ULONG_MAX and the "current < size" check is bypassed. The test then
compares the charge against an invalid value and fails for the wrong
reason.

Keep the comparison signed so a read error takes the cleanup path.

Fixes: 84092dbcf901 ("selftests: cgroup: add memory controller self-tests")
Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>
---
 tools/testing/selftests/cgroup/test_memcontrol.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/cgroup/test_memcontrol.c b/tools/testing/selftests/cgroup/test_memcontrol.c
index bb673012dcf0..e91bd6f452a1 100644
--- a/tools/testing/selftests/cgroup/test_memcontrol.c
+++ b/tools/testing/selftests/cgroup/test_memcontrol.c
@@ -203,7 +203,7 @@ static int alloc_anon_50M_check(const char *cgroup, void *arg)
 		return -1;
 
 	current = cg_read_long(cgroup, "memory.current");
-	if (current < size)
+	if (current < (long)size)
 		goto cleanup;
 
 	if (!values_close(size, current, 3))
@@ -237,7 +237,7 @@ static int alloc_pagecache_50M_check(const char *cgroup, void *arg)
 		goto cleanup;
 
 	current = cg_read_long(cgroup, "memory.current");
-	if (current < size)
+	if (current < (long)size)
 		goto cleanup;
 
 	file = cg_read_key_long(cgroup, "memory.stat", "file ");

-- 
2.54.0


