Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9FD61606A32F
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 01:24:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JTYweBZ7
Received: by kanga.kvack.org (Postfix)
	id 8B0386B05B2; Thu, 10 Dec 2026 20:24:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 861A26B05B3; Thu, 10 Dec 2026 20:24:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 776EE6B05B4; Thu, 10 Dec 2026 20:24:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 4C8CC6B05B2
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 20:24:34 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 876471208A7
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 01:24:33 +0000 (UTC)
X-FDA: 85529957226.01.A82F953
Received: from mta0.migadu.com (out-141.mta0.migadu.com [91.218.175.141])
	by imf06.hostedemail.com (Postfix) with ESMTP id 2954618000F
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 01:24:30 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=JTYweBZ7;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf06.hostedemail.com: domain of hongfu.li@linux.dev designates 91.218.175.141 as permitted sender) smtp.mailfrom=hongfu.li@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796952271;
	b=eROmpRNp5rQxkDDwG2T0QSQXxrVtlfDgUbbzdFp9ZY3meCbGA2Fula7A+3ZA0mVJcSppWE
	qv3/b212CRO6GsyT4c/5yEuXnWhSYqDbTbMRNHCI0pJihTKIxWWsBJMMCSyOIbcZGy8Oey
	5VbDQTmkoRDBz//tc5UwAMaRbgn29ME=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796952271;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=6TjXhpwIYFWArmEG97KjuQhtbnUHY+0oxCV33mCpoFo=;
	b=SDCRBv+whE9/MqfSmY0RXkUXKzQx7t5iteQNi2qh8DNu996WGG4FS0ue0rQAed005c8d2C
	BKigm7DB5vi5rrF9rTp5knnArkGEXxprOCo0pa1yKc9ENH3oDKAKoy02xuSUgFC9nt4ieQ
	CQ+ilKls1jMYVPpLnXdm2Kscm3L/ePc=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=JTYweBZ7;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf06.hostedemail.com: domain of hongfu.li@linux.dev designates 91.218.175.141 as permitted sender) smtp.mailfrom=hongfu.li@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=KuoqNquxx4MK3J8AeRxE7swS5d0JxyHG5sqEEI48ZNg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796952269; v=1; x=1797557069;
 b=JTYweBZ73VJTXk6U9ypLEfxKiXiEcRkxcaM0Djd97dVe4j3veDNq/2sbypzgDLQpWXOECAc5
 AR2h0X8L2hgKyQsNnK7aWmyYqLmIx4pIVzCSGwhCcSq3ELRYpVtqZrO965YXf0uX6jNzb6tPln0
 3SAue24qwtoZCzLukWEi0ffU=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id f5866a1049a8d60b;
	Fri, 11 Dec 2026 01:24:29 +0000
X-Mizu-Trace-ID: f5866a1049a8d60b
X-Migadu-Flow: FLOW_OUT
From: Hongfu Li <hongfu.li@linux.dev>
Subject: [PATCH v2 0/4] selftests: cgroup: fix error handling in
 test_memcontrol
Date: Fri, 11 Dec 2026 09:23:58 +0800
Message-Id: <20261211-for-selftests-cgroup-v2-0-2b322c75c4d8@kylinos.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22NQQ6CMBBFr0K6dkxbiAFX3sOwkGEKVdKSTmkkh
 LsL6NLlS/5/bxFMwRKLa7aIQMmy9W4DfcoE9g/XEdh2Y6GlvigtSzA+ANNgInFkwC74aQTCihA
 LU5WGxHYdAxn7PrT3+ss8NU/CuLv2RW85+jAf3aT23S+h5P9EUiChKfK8RV202NDtNQ/WeT6jE
 /W6rh+liURmywAAAA==
X-Change-ID: 20261208-for-selftests-cgroup-ec9ecc4f98fe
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796952262; l=1271;
 i=lihongfu@kylinos.cn; s=20260915; h=from:subject:message-id;
 bh=KuoqNquxx4MK3J8AeRxE7swS5d0JxyHG5sqEEI48ZNg=;
 b=v1PDKVhhzHLL+9zM4VYIS6uNlaMdAysHAwFUowieGBb0ZHpURb8gI1fQc3T+/Kub7Mj2TqIyy
 LcJ0mQH6qvPAB6J57E22xUiCRtR3QPuWzoUT1WVNeHC7CRew1rPoRJ6
X-Developer-Key: i=lihongfu@kylinos.cn; a=ed25519;
 pk=rUpDSpB3neoNZRlGG6dHlFb3RepiJakcev+ucyqaZzw=
X-Stat-Signature: romuhntacm3odin6bqpe8gytda43twyc
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 2954618000F
X-Rspamd-Server: rspam07
X-HE-Tag: 1796952270-422755
X-HE-Meta: U2FsdGVkX18LBaBcwbCG3XItxKDBWbZ6myt8ikc1nzZKWnFwEcYNT7mQq9bFLn05tyin/pptKMHFFCZD2dauze8Aktm4skLrvZQAUsGR4rBSRPOjEmUkfkIIqm/Tmpm2lcchM25128QBBnbpeEcDWrQ3bwfEQkrHhGzFxoJQzJl6SaH3vGNRfBm3d/Wm4pi0xWxHOp1A5aht9h+toWp7wGhbSD3bkIqxMnmAnJE26rmb1J9SE5JQWHVvF4eZgrrCUO8NzV9pg7DCcIu1+JtgyLQqNb4q/stMs3Fm5aSU/TQWaEGqOB3T5t6OsR8DL/vrDRWoGPY0QjfkuiL+uNuK9CXDxfIo8xhoY+YEAsKZWsgFeQudi4+dis9psSSenlH3VET7FJ5tkv4+cHnxPmXV+eeeGbIClFsSvVNLSdm61SKVwU+I+W03LllB5L+a21w0P3jECqUXUQniri+D7BB5Pc+eBxyqp6q9af4yx8iIEbdqC3e0vafJ5Rb5s5C9vAInsfH65lxDWuT/o7fVIykMNcL1YiozKMgjiBw0xWx/nAlLE0UY1691yrjVc/wjlkFNnHItlElkDBm2RnmV45wy+fEorpTYxBSjt0e8if6AZErs6yfWx0GaQPvUPWBn6u4t+o2CPr8rFKpOGb38P0JGhbAPveFAMnUssVQQxey8lKwVewK2cHma8+4sLqs/a74vUcVbNlyvsQPdYRLm+V+ZCdlNd1pCqZc0lpYyGMlZYEP0kuDAmdvWVyvHMxnTSQlQgM5/9XmS5tmvt+wuRscjUrDCpqaVkjZXsR7NvVQplQH2Gg9q2SMdcp5wXEtGyHt0EsWTEsioA60lVzT1jRfvtnEiL+8ALvbZ+NKA6/uMFZpSetpNEu6nFYpmci++Tvb2M+igwLt1xkmGtKFGuqcl9hweo6r/iGqfY8DYw9/+Cg6hhL0sLAt6qkkWrBJQi1yEyjN5xEoV88D5aW9XC48
 3cBES52o
 Z3yOwX8QNMKE4ZIXfWegprvY/1QOlDZ/X1YU7btyt4rg+AqJ/3eLHJ/Sz+AGnvuy+ATwRE5hDQKBs0cxMyPoW0BhOh74BRLIrSHGq0aIvuJ9SX5D4gOw0BDSGepZyQMwucKvfAjzGuaNfbJnuitDbtnLXCOaqGFXBmPlmKSDA3z8C1jUsouvTJ9QJSLdG9vxlycOW+fgJBCCvJnKwz+VbojJyijypznX2oxVE1wTmLQG7YJuGC1wKyYJ//u73a2SZMFZBdvtht9oVzZzph4qgEdSbZ+omlNWLYzEIxJ8gfcZ87tFYzEhOX4hz//m/4G308hy9n6QoEed68td9i27kX72yjsREw7YPcsgoMDBE8FfoC7PPCqBnw9f464Fs5ljDg4TVzZqw60YYCwqPxYHm2bkhIBwjsR9yiyiCnGjIGIA/0rCr+sAK8yOL4NvPHd7HWBSH7n4h8o77QaI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes error-handling bugs in test_memcontrol.c. When a
read or a syscall fails, the error is lost and the test reports a
pass, hangs instead of failing, or fails for the wrong reason. No
test expectation is changed.

Patches:
1/4 keep the 50M charge comparisons signed
2/4 stop sending uninitialized stack memory from tcp_server()
3/4 fail when the initial memory.current read fails
4/4 report failure when socket() fails in tcp_client()

---
Changes in v2:
- Patch 2/4: drop const from the static buffer, which avoids a 1 MiB
  page cache charge to the test memcg on a cold cache.
- Collected Acked-by tags.

---
Hongfu Li (4):
      selftests: cgroup: fix unsigned comparison in the 50M charge checks
      selftests: cgroup: stop sending uninitialized stack memory in tcp_server()
      selftests: cgroup: check the initial memory.current read in tcp_client()
      selftests: cgroup: don't report success when socket() fails in tcp_client()

 tools/testing/selftests/cgroup/test_memcontrol.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)
---
base-commit: 6cce17ffe54a9fdcadbadfd59c00de7ac2cba25d
change-id: 20261208-for-selftests-cgroup-ec9ecc4f98fe

Best regards,
--  
Hongfu Li <lihongfu@kylinos.cn>


