Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 21A18606A31F
	for <linux-mm@archiver.kernel.org>; Fri,  1 Jan 2027 18:01:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jujDpiM+
Received: by kanga.kvack.org (Postfix)
	id ED8586B00EF; Fri,  1 Jan 2027 13:01:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E61ED6B05B1; Fri,  1 Jan 2027 13:01:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D2B8A6B05B2; Fri,  1 Jan 2027 13:01:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id AE1056B00EF
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 13:01:41 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 171DF12046D
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 18:01:41 +0000 (UTC)
X-FDA: 85608674802.07.A9303C7
Received: from out-35.mta1.migadu.com (out-35.mta1.migadu.com [95.215.58.35])
	by imf29.hostedemail.com (Postfix) with ESMTP id DC985120004
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 18:01:38 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=jujDpiM+;
	spf=pass (imf29.hostedemail.com: domain of bradley.morgan@linux.dev designates 95.215.58.35 as permitted sender) smtp.mailfrom=bradley.morgan@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798826499;
	b=dleFjNR/34YfSxRdY/sYyIXzzVCJqUh9+T6RNFJ74slxklwMxWH4xGfGNqdYXDWbsmOO/y
	P8geJ3/ukkntUATniNwr9OcYKa6S7m3h7Tgn0KvkHGl6FLvhC7HMIKy9KUywqzi8VvHkQ+
	LBFfJdyuEuvUSpl5VJ95ZY7Y71ZQqyY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798826499;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=XDZLZs6KcGF4nawwUqrAv72duBXhImF5roqigRH4gjo=;
	b=t03XtIUdvRAzrY4J1F13jIQAClyphaDpb0ou2/eGj1UWieqANRfCLpbX5flfka+BUQfL6b
	C3L73J2ZJDCdTU9wkLmriL51W/GcfvLQVhQpdLPqtvK4ZsMytwEcQHHrjZzeYeRtXk2y4S
	qYDU+ix3vmpaWI+ELIk9QlJCGNP1LwY=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=jujDpiM+;
	spf=pass (imf29.hostedemail.com: domain of bradley.morgan@linux.dev designates 95.215.58.35 as permitted sender) smtp.mailfrom=bradley.morgan@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=zmv7D0SydEYIIhOjb8dpwCEh714XOibFgHSnMGIKnIA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798826495; v=1; x=1799431295;
 b=jujDpiM+MUfMfDRcbyTa9JUVUFZZoKPup96+V6xrPmp8QozWRyh2NYV7fwwu1G2VRHzykOH9
 b9W56fwcr80Z4o1aErmsPpmXNq2n/bT7PIl3lEO+BLNJ7YLrn3vsersuY3K/K50+7wfKi16UP0i
 SnLnr1p4/VCaKWpdQMqlQnTU=
X-Envelope-To: linux-mm@kvack.org
Received: by mta12.migadu.com with ESMTPS id 61ca6f1cd29250a1;
	Fri, 01 Jan 2027 18:01:34 +0000
X-Mizu-Trace-ID: 61ca6f1cd29250a1
X-Migadu-Flow: FLOW_OUT
From: Bradley Morgan <bradley.morgan@linux.dev>
To: Kees Cook <kees@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Mateusz Guzik <mjguzik@gmail.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Bradley Morgan <bradley.morgan@linux.dev>
Subject: [PATCH 1/2] fork: remove the max_threads_suggested argument
Date: Fri,  1 Jan 2027 18:01:31 +0000
Message-ID: <20270101180132.2483710-1-bradley.morgan@linux.dev>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: DC985120004
X-Rspam-User:
X-Stat-Signature: d5544tyhhr39dg1hdm8oky818h6kma7u
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798826498-909598
X-HE-Meta: U2FsdGVkX1/x23DxYicCHVl0Wl0qJjLAKPrpeqxrnedu/omaKY7bAdB6c2pR8ZHdV0v9h/iopXcPvr/Cpr8GYswmP4mmb2SIRfvqqxa346KXmzlvHogyfijQ2gwUVK91EI3XMHKx2VRgZbI1Oc6WSpSQB+uCFyyrt5gdDHjVKF3OhWs9XVp0hLI4AGVXae6+een5DJCOgNTeQG9MHQHuzePop7ydJL18Xt56oX7eVpEhPgpaggj+8WhrO9xLVYX2qv0GsXu1PgNM2Et4lItDVNTSZENQEy9ncK4kjjFa1r/lLpa7KhbZDzGnkP9hQe/Gm0VrdXS7LV1ZOPNhPUT3iU8TLyS4VyrK4tcGi2NtNSQznf51IIcndyOVShm5wjtesxgpe+VuzladmF4bRN0ABa6JTGtkRTU3kr+dqSNp/Jdd/T8GmkTxxoDbGPVCXzgXQL+2PgbkV5PKLp8+7wLcYyZQSsrqlPG+xQ+MHs4f1rnXiSWLNmRiSZX63m+SSXB30abfV/6KpOXyZvV0t2FveZJaGAaPKisBr5HPl2zxZU0KOqs68Sk3qP97GAneUqidmzmHCwVWue7XYaqbclJG1b3Yy4J6ImDebg65pBytXwLS44uLs4HmSi19sox8i5co92fg0xf3wuOQpaVWQVCIuIgH8rgs08rlnOq2ef422Suycbh0x836LyTzVInq6O3HeXvkW5l3DDwaSWSeS/QAhzLIBXpNAijbr/OBJNaMcLXm+ZUTQI3TsZC5/Lk9dCfcOwuTMXsRPVLuxlArcF5+7hIpWAWjIUu3iuEIHjuU49QHXgr/qklRFHJtiIyY6kp+xRiv/lJC2xqjzWMuRjQHfc8ln1oNRIkxb98KxFNsdiXxt0t1DsO3BN8faWRaUM9QF+Ov+9tx/YxSEN6B1BZAgNFHdH1aRoCswa032j/DpupgstH0UjtmNvE71u+xor6REejcDLUXS5pHcllXcqO
 C2zMHZwQ
 TS69KF5X36jKu3jRF5sPYNtXoB1eNlTByvf9cVBhshkie6ZjYNY4i23qVfm5hbEiy8k6leGMjd9gxix2CQbS3IT2Az3ggy42UYGNCZKo3k8A4Qc2YILogppnWBY6WBJFnZEL+jetnue1Iu2+tM33WYKdHth8BisFMrgrXyQfkXL33UIX/6vDXhKN8VEa/+pbAa87go7dRMIoFuhvNBklT2Qadkfkl2hXoN6L2qKvt2ndJMVlGID5jaTTcQypQfUS6aZEbMkRevIiRX6zFZP0a/KaGGE/vgGVMHFXeDkfELqO/rxgFXLtP+7s4MeZ2xHAVWevtsOfUKLNULFtwdl7ra/jPGVoFwMowGJQxtNIDRBytUMheIsU3JxZoW8m6RCOka5fLUPv6d4+OGhkyNd0FfyjRhxSTiWYIJnDDv/zspuvwoSNDXnuquwbiP37z1+IM4hDIlk+fHrGGEpFEoEvmtUnw+SRw9xka7WUZS40Y7VhN7IQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

set_max_threads() only gets called with MAX_THREADS. This is useless
because the max_threads_suggested check is just the same upper bound
clamp_t() already enforces, both are just leftovers from when
sysctl_max_threads() still called set_max_threads(), before
b0f53dbc4bc4c.

Signed-off-by: Bradley Morgan <bradley.morgan@linux.dev>
---
 kernel/fork.c | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/kernel/fork.c b/kernel/fork.c
index 67270eed6609c..00d5595d58a37 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -796,7 +796,7 @@ void __init __weak arch_task_cache_init(void) { }
 /*
  * set_max_threads
  */
-static void __init set_max_threads(unsigned int max_threads_suggested)
+static void __init set_max_threads(void)
 {
 	u64 threads;
 	unsigned long nr_pages = memblock_estimated_nr_free_pages();
@@ -811,9 +811,6 @@ static void __init set_max_threads(unsigned int max_threads_suggested)
 		threads = div64_u64((u64) nr_pages * (u64) PAGE_SIZE,
 				    (u64) THREAD_SIZE * 8UL);
 
-	if (threads > max_threads_suggested)
-		threads = max_threads_suggested;
-
 	max_threads = clamp_t(u64, threads, MIN_THREADS, MAX_THREADS);
 }
 
@@ -857,7 +854,7 @@ void __init fork_init(void)
 	/* do the arch specific task caches init */
 	arch_task_cache_init();
 
-	set_max_threads(MAX_THREADS);
+	set_max_threads();
 
 	init_task.signal->rlim[RLIMIT_NPROC].rlim_cur = max_threads/2;
 	init_task.signal->rlim[RLIMIT_NPROC].rlim_max = max_threads/2;
-- 
2.53.0


