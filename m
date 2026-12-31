Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A044F606A31F
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 01:38:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=0eU8d2Z+
Received: by kanga.kvack.org (Postfix)
	id F3C5B6B05B5; Wed, 30 Dec 2026 20:38:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F12FB6B05B7; Wed, 30 Dec 2026 20:38:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E50236B05B8; Wed, 30 Dec 2026 20:38:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 364F06B05B5
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 20:38:32 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 4DB921201DC
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 01:38:31 +0000 (UTC)
X-FDA: 85602568422.11.8129DFA
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf09.hostedemail.com (Postfix) with ESMTP id B43C6140014
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 01:38:29 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=0eU8d2Z+;
	dmarc=none;
	spf=pass (imf09.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798681109;
	b=SsWkro6BLQ4AjydrXI/BOa5PYffmDMCoS+k4cjnT8kQURNmDabcxdGqWlqfUh1XlltfXur
	FBslH0pywsXgRbVccnPDBn24MDYIbV/CM3n+kmAd2P2c9/lR1DCIXZy0VtSXJAMBke1Tyl
	/gcT07xqWvL+9Soqng20uuYopHExZ9g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798681109;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:in-reply-to:
	 references:references:dkim-signature;
	bh=118AF7fwSsd6wO49GNsna0QiSp+9h8Fw76l1bnOX2jE=;
	b=J1X1kCGSjPXVKWULVfXgHeWkZh/slHiCKRTgP4fCup0wcHjTYEdiEPxIXgz8Srehslfh02
	DRvJ6MdYvuHDHz9T68QY9516Ez6NSlDSe6n0hB9O8Su2WCi94YXFlXIhCRtw6BUmqFOtCi
	JfGvcEZUikX2js53NLQgleW9QNyr728=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=0eU8d2Z+;
	dmarc=none;
	spf=pass (imf09.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 19D02430A0;
	Thu, 31 Dec 2026 01:38:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE9391F000E4;
	Thu, 31 Dec 2026 01:38:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798681109;
	bh=118AF7fwSsd6wO49GNsna0QiSp+9h8Fw76l1bnOX2jE=;
	h=Date:To:Cc:From:In-Reply-To:References:Subject;
	b=0eU8d2Z+OuPKOf6ztqyjuDuEXCIEfnoXkuysXcphaCjEtcQQbZ1MbunSCpjR7lXwm
	 yvuUXYR3kjVOoig5Ut6lmzXYsjZ7pAhT8I5A/ZWtk/DJSXoqsLZHf5XF4ms5aWdUak
	 rmI2kfPOGUilSNzHplWq0R8Lcs0wLx6lIPBZRd5c=
Date: Wed, 30 Dec 2026 17:38:28 -0800
To: Michal Hocko <mhocko@suse.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Andrew Morton <akpm@linux-foundation.org>,
 Robert Kolchmeyer <rkolchmeyer@google.com>,
 Johannes Weiner <hannes@cmpxchg.org>, Shakeel Butt <shakeel.butt@linux.dev>,
 Muchun Song <muchun.song@linux.dev>, Roman Gushchin <roman@kernel.org>,
 Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>
From: Andrew Morton <akpm@linux-foundation.org>
Message-Id: <e0a356c2f0bc4db08483e21f4409601e.3@linux-foundation.org>
In-Reply-To: <e0a356c2f0bc4db08483e21f4409601e.0@linux-foundation.org>
References: <e0a356c2f0bc4db08483e21f4409601e.0@linux-foundation.org>
Subject: [PATCH 3/4] memcg: do not skip draining completely on contention
X-Rspamd-Queue-Id: B43C6140014
X-Stat-Signature: h959jh17kx9ddeub9i7peqq1bj6qar8h
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798681109-836759
X-HE-Meta: U2FsdGVkX1/KCvOCzbtrA4gt/LTL6Fh45qaxYBLCQIMzPZVZiqOYEWUZIBWqWVNt/XBIvavCW2/wbmUmITnxQpkTe5v/iYEyq0l3UPAM/UhJKXTNBV2GiUPKhHw+b5T5bRbXa7eEVyM0p7t5malkvA/NB3uysJh8Uzjqa9s0nBAL95YWecjQgE3YDDxvMSg7AiN5cn5T5+Po9pN35WVWe/EJ+j1BfydbRF7BG/z48r2IkaLreiOADpJgOGAzeNGp1sSVWGn6pgW/0dIeCp3+LLNSVqpVLgLRBrY797ngpHujBROONLK9XiVkmccAjl8sl395q8bN/J4mKPFmBxCfMUW0Ky3bq+yI2ZP6fDRl073aNKyPgqlB7ztyoWQhlcoJDNzXVDwrbWmIBmLzlomtck0xa7IaNMhaGAm4vzQ5c564nLMHJrhr9M1aVVRWhvyABEkAoc2v3qDL8lHtu0VwK4NHybkMv+gK/pikK1o0aS1kNaSUXrZHeBB+59rRn1U6Ae4sQ+YrROZXAHCW0xyQUF0kLu1re1Zd91B4o8a8tPfQ4DEd1FsWfZTqeMrqlHf8+7xLekugh9F2vwUMshQM54Nq3w7FlbzophvbrY3iM26yZQUtSgCbYqOMeVWiEihP6cFeMzakpraWPWLjJP2H9zHlz54D3oFBjl5EwTYpCe3YyINNKsnamin1IdX1Af1X6jv56A+2k1XDsLeHvpHEocI3qznxVIyI1nednUlXvp+8cI0I7K6KQfT7S25vIJlACWngpOUr8s12op6DmOexhDLZZAcSRlPNM4U3T4vq4P5jCXmDReo9gz1A9EAVkAZ19lrnw1KzShB5FbSWJbw+i61I4qiDORIndhlPf7iLzbYfkq+KruSpFFcYHlVhogFrXL4/smL8eqTAgNgcYmnNiPM9LgoBErTAUOj82m5q6ujLRIfd8qbgMnUpRkLLaCftH7UrX7bJeLfZt2O0xbR
 ZSw3Djsa
 CvORkob/qQAQVfvCGI+5k9F4H91s4xQJSQvmm6wguDvKt3AnA2Uu2yF6JzMya3jgpppA60MGrdmvSSpnZ5mh3TXMZK2G8y01mTLvIp31Z5G7Y3inbdFOfhaShnTbVEk5LUBJEDQKpkB4DLFv1pmQnfMKRT6tUJ85O+0VLZqD8788v8wBaqyasJWhZ668rICD6Cq+wqSeM7OaVENb5cjPQD7HrA7Ax+X0GuRp8mjrAaWIlzWveT0GUU/Z17pCtWDKEiAG8MTRmRSBBFWh7GEj8/2qccPgEk5v/XV8VtbiGYZsyTvnpT4WveSMvva9ijsoTbdebpcaSJ1tdKvwXOeGL+FrybdLxZzcJYz7hD2u/84MdlNLx1ugRg0Hj99KgP3aQk+7+WLm1VoIAv9xOwoigOWZrnXMTOrmRHAGixpP1J8jfuG5XIw/eVtlSFoDyJW4xl8PHPdaDQHz4xwExHwH7ATdOPuKS1IjLlGJU3qzqbn6W6nY4xn5SCJDEQO8gvHY8PlWOzcqyBGvRXStI76WoMYWfxSwiFhC/o3XGmcTIrlHRwQ7EjVmnIAACVy0DWO/gsEBGG9EjCBRUxXEVFPvNYJFKmbV7T/TjlRsAWhUjeVEwii3OccVRWIJf0QR3bCcwrSgsAGVY1YnjM/UI9nk4LZ99sJdQnUCtljmyUu8VfpfLh1l9BUeKZIxRn+GinDrgG/c74anxQ//a67P/cX0H+o/ERXBqQrIqTdswnYWyftoAYHw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

From: Michal Hocko <mhocko@suse.com>

since 6d3d6aa22af3 ("mm: memcontrol: remove synchronous stock draining
code") drain_all_stock bails out if there is other caller trying to do
the same. try_charge_memcg and other callers will not try to drain more
than once. If the initial run bailed early while contending caller
ran under an unrelated hierarchy we end up reclaiming or even OOMing
while there are pcp cached charges still lingering.

Fix this by returing early returin from drain_all_stock so that callers
can decide to retry later on.

Link: https://patch.msgid.link/20261230095927.237372-3-mhocko@kernel.org
Fixes: 6d3d6aa22af3 ("mm: memcontrol: remove synchronous stock draining code")
Signed-off-by: Michal Hocko <mhocko@suse.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Andrew Morton <akpm@linux-foundation.org>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Robert Kolchmeyer <rkolchmeyer@google.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Roman Gushchin <roman@kernel.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>

 mm/memcontrol-v1.c |    3 +--
 mm/memcontrol-v1.h |    2 +-
 mm/memcontrol.c    |   16 ++++++++--------
 3 files changed, 10 insertions(+), 11 deletions(-)

--- a/mm/memcontrol.c~memcg-do-not-skip-draining-completely-on-contention
+++ a/mm/memcontrol.c
@@ -2413,14 +2413,15 @@ static bool schedule_drain_work(int cpu,
 /*
  * Drains all per-CPU charge caches for given root_memcg resp. subtree
  * of the hierarchy under it.
+ * Returns false if bailed out due to contention.
  */
-void drain_all_stock(struct mem_cgroup *root_memcg)
+bool drain_all_stock(struct mem_cgroup *root_memcg)
 {
 	int cpu, curcpu;
 
 	/* If someone's already draining, avoid adding running more workers. */
 	if (!mutex_trylock(&percpu_charge_mutex))
-		return;
+		return false;
 	/*
 	 * Notify other cpus that system-wide "drain" is running
 	 * We do not care about races with the cpu hotplug because cpu down
@@ -2457,6 +2458,8 @@ void drain_all_stock(struct mem_cgroup *
 	}
 	migrate_enable();
 	mutex_unlock(&percpu_charge_mutex);
+
+	return true;
 }
 
 static int memcg_hotplug_cpu_dead(unsigned int cpu)
@@ -2911,8 +2914,7 @@ retry:
 	if (mem_cgroup_margin(mem_over_limit) >= nr_pages)
 		goto retry;
 
-	if (!drained) {
-		drain_all_stock(mem_over_limit);
+	if (!drained && drain_all_stock(mem_over_limit)) {
 		drained = true;
 		goto retry;
 	}
@@ -5061,8 +5063,7 @@ static ssize_t memory_high_write(struct
 		if (memcg_is_dying(memcg))
 			break;
 
-		if (!drained) {
-			drain_all_stock(memcg);
+		if (!drained && drain_all_stock(memcg)) {
 			drained = true;
 			continue;
 		}
@@ -5119,8 +5120,7 @@ static ssize_t memory_max_write(struct k
 		if (memcg_is_dying(memcg))
 			break;
 
-		if (!drained) {
-			drain_all_stock(memcg);
+		if (!drained && drain_all_stock(memcg)) {
 			drained = true;
 			continue;
 		}
--- a/mm/memcontrol-v1.c~memcg-do-not-skip-draining-completely-on-contention
+++ a/mm/memcontrol-v1.c
@@ -1457,8 +1457,7 @@ static int mem_cgroup_resize_max(struct
 		if (memcg_is_dying(memcg))
 			break;
 
-		if (!drained) {
-			drain_all_stock(memcg);
+		if (!drained && drain_all_stock(memcg)) {
 			drained = true;
 			continue;
 		}
--- a/mm/memcontrol-v1.h~memcg-do-not-skip-draining-completely-on-contention
+++ a/mm/memcontrol-v1.h
@@ -18,7 +18,7 @@
 	     iter != NULL;				\
 	     iter = mem_cgroup_iter(root, iter, NULL))
 
-void drain_all_stock(struct mem_cgroup *root_memcg);
+bool drain_all_stock(struct mem_cgroup *root_memcg);
 
 int memory_stat_show(struct seq_file *m, void *v);
 
_

