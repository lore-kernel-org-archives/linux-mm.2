Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B82F1606B5AE
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:06:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bobfP5lA
Received: by kanga.kvack.org (Postfix)
	id 99DC76B05CD; Fri, 11 Dec 2026 02:05:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 927706B05D0; Fri, 11 Dec 2026 02:05:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7A0516B05D2; Fri, 11 Dec 2026 02:05:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3EAC86B05CD
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:05:41 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 8AC04A8120
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:05:35 +0000 (UTC)
X-FDA: 85530816630.27.CD175E1
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id 7848C40005
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:05:33 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bobfP5lA;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796972733;
	b=kaf3fyRxLxWVTVIYKpIkUFHwXUgkI3CGbgpWuioSI0I+hP13IVIzDGt9jaCxgDqzAZWNtR
	0MjgSBoLKJTLXAe0BIGW/YMut1Ckyl0da+xcLGoaWseqCHyDRpv5nuyKlB8V5yEqRJhaDr
	pvXJDen8Lu8bjRVKYNIP8z7b+ZF8pfc=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972733;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pGe1ECcIdI0guoy+IKfJA4lXaACLX8gSkpPFA2rBv6Q=;
	b=WYbpyzSD0P5LVfxp4P7DmdGdto3tEgvUtLVsQVvNXeo1Mjpuzg8WEioAn1YPUPgWysctEH
	Qi9a1TityrrTMRJxBreMuTQt0SaCZRsnevTVJ2FwxTSRM0fdtyJLk1o7BkKNndrkFIluCJ
	TsxrsHTW8MvifNSD5W9gxmqvbrtZN9g=
ARC-Authentication-Results: i=2;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bobfP5lA;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 04DBF6186A;
	Fri, 11 Dec 2026 07:05:33 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972732;
	b=FM1KWKqEDwWwBujeGHlgRF7YYaFoN1FthmDM0WtUclrI4unLnIGPMo0CpCUEWRsyqhpI
	 V7g6PTp3+WDAmbtZfu8lcHAzlth0/yy4I1jM9ADg2XTm6j2YlB+ZoCop2ZNQvEuHzkq9I
	 dQ0J6v2Jdjc2a512UhIO0310HuckINFdDzxn7vhSwt7/r86U1CNHwZAFB94W/0SyvP06D
	 4XtdZunmP8NeNIEuW/asY29lx8CgeTjv/gtW3IXxSmcUish5NG8H999/DkfF5hKuAn3yL
	 WXaw4JpnxFjtzDzweWf0peCpiVnmHVv+ytUII90TuRtp+m35C4Mu6hnsd9qFKIrwcFA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972732;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pGe1ECcIdI0guoy+IKfJA4lXaACLX8gSkpPFA2rBv6Q=;
	b=drDxV4h2rx+FbjNedJFaYGzeRjKRiMW05CXZGrreoNujldEgwnS2UmPysirspHOn6dNy
	 OGCHJxmhnb3H+cjKY517j+191Q/zSB01ubZCLZPaTI3h99eF0OrK58/h+Sx9oqA+f9QaE
	 nB74vcF6vyZx6erZThJT4XLbnpDMlKZocZat3ooznRrYbjGlToRL338jcaunjVLUrqu/j
	 lw6/170qViD1sseET/Jd+5Ppe/IX2NsfEWrwp5TGuWonpWrkqmR7Bh4udsax0ZhI7Lkkw
	 VFwwIWdcSTE4fZjhBykvpEA3gpzb0OuzaQsOojcKK2WLneozOYu4xyPtsazk7vgGz1w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B572E1F00AC9;
	Fri, 11 Dec 2026 07:05:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972732;
	bh=pGe1ECcIdI0guoy+IKfJA4lXaACLX8gSkpPFA2rBv6Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bobfP5lAffKK1xI/Yo6QpLajWLyG+0SWCikZ8Q3jC1GSWCnAcNLzcp90p4lfIyUSS
	 Hn0qOzVxMLCiW+ZTUaWJ9ILKNboeMAKThdFkeVIZceOxJSB24GKlXeSShvEZYCXPF1
	 RGxq8S3oUOFrV0kU3U/1VeD6mGuooEqXeCSMaqn8v2hZsXmGTO/L56uz9sSNerVS1P
	 KDzHVXd4/DXTCvS8NZGgJJlHpPlUaHca3lfYKvfK1W7Es4x8t0CvImDIW3kE0fRArg
	 zFOKXTJ9B3nJPen3QLQAy9caSvxU3UXX0tEpKZ3vFY1uPRY4uZU5tfCdqmsI7NOcEr
	 pVor7JbAuaM5w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2C419525FF;
	Fri, 11 Dec 2026 07:05:23 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:04:56 -0500
Subject: [PATCH v7 10/65] sched/numa: restrict NUMA migration targets to
 common memory
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-private-numa-nodes-v7-10-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
In-Reply-To: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
To: Yury Norov <yury.norov@gmail.com>, 
 Rasmus Villemoes <linux@rasmusvillemoes.dk>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Oscar Salvador <osalvador@suse.de>, Johannes Weiner <hannes@cmpxchg.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Harry Yoo <harry@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
 Johan Hovold <johan@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
 Alistair Popple <apopple@nvidia.com>, SJ Park <sj@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, Kees Cook <kees@kernel.org>, 
 Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Kairui Song <kasong@tencent.com>, 
 Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 David Rientjes <rientjes@google.com>, Len Brown <lenb@kernel.org>, 
 Pavel Machek <pavel@kernel.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Kiryl Shutsemau <kas@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>, 
 Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
 Chris Li <chrisl@kernel.org>, Kemeng Shi <shikemeng@huaweicloud.com>, 
 Nhat Pham <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Waiman Long <longman@redhat.com>, Ridong Chen <ridong.chen@linux.dev>, 
 Tejun Heo <tj@kernel.org>, 
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
 Dave Chinner <david@fromorbit.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, 
 Vishal Verma <vishal.l.verma@intel.com>, Dave Jiang <dave.jiang@intel.com>, 
 Alison Schofield <alison.schofield@intel.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 linux-cxl@vger.kernel.org, linux-doc@vger.kernel.org, 
 driver-core@lists.linux.dev, damon@lists.linux.dev, 
 linux-pm@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 cgroups@vger.kernel.org, nvdimm@lists.linux.dev, 
 linux-kselftest@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972716; l=1044;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=9Z6Lf4blvN+MhTfgkTsgSh46IbP7f9DdJWoSv5FmwUY=;
 b=hxSRoSUqPsJAyLnTSqH66ZCeE0WvTdgIzpifnnRlEPuzaRt0hVL6T331gDKAEzvzWAR4B1akM
 ciFqHIftDzDD/RXyL6/G2C94m006cTdLPLOzOMKwDE9wewoo6RdQIFU
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: tzzugeiqohtnyfmwphrw3begmd7a1o67
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 7848C40005
X-HE-Tag: 1796972733-437019
X-HE-Meta: U2FsdGVkX1+d8vGiJo7KtJ6cDQ7SlkEW3M816da/zmqLrNgNO/LTogwgnd3hmuYfFpeqI5vTjhGoF9KxEZRL0iS8OVzBW2ZSMdFwDmkGa2ge+gbTDBPW7QnHQmom96ErKwFha0R6BSHqRd97QXCkWiL5P20QnZr4fbDe7VWsJDuaUy+6ZzyRfZi3VUc+StfZQdFYn7p49qZebrkaNIKYm85YdsgWbdodVcSnUOz2SnrYv6HFmbPP2enf7n+2I4fci4wNK5cpU4j9u1rebunCdzob2SMuYbA9tLtu66TwXN+k+5fcisCVJ3KkZpyZqUE8LUiERkiE1HnEy8RcvFWH+b7TCgESVfbAu/9ZnZ2OSYmtKDM/AeR9NT0d9vYxsNDd1Y27sukRBt2rd8yx4WamXLLCk4GNT5h9STM5/ZEPwoaXZ601RohaTJ+8U56/1/kjy9bW65oqg5T8Wo0CadDQu9iBdjag2ModtRvC5tcBE5IlxAVOSOlux0scHDhNHT0PqKRB5SBrA/+4jb4dRmFlP1c3fA+do1rOk3FUvOiE7hTrF8A/gil3VjhDYiS1KC2h2FQOZ/i5c9YeH6nkBNkdOI53QxlOX3wkeKEI2ctXFFLM/arETaJkYkyr8G6bCJnND89SxR3OJTEpKOiEh0v738D6cz8H6GlYkF7E2vizaVA+sf/BVTsRuyuUYN38ReY0fc4HGI4ZTLywP03HaT8IIA2uFVcBg+7jFrpeE6UsgQTpeoUElNk0mMAKxAxCJWhjT6Do7r4v5yWxOOuNZaE/kmiEAI3MwUMUOnrIWaiHUJRTib2C6WxxXJpwb1uR+R6UYFhw5rHEpFaHhKzJ4HBaxEgJu+0fNg2JwIpDDrypXseywxopNvKZHl3S1UyMarbQExhfPD3mbUi7KOw2tFFMiazQ2zwxTqnNEAAJlzdRMhiVy6iXNr6WpUANdo6QTa0QunpDUzaMNeFdXS4GQmU
 SKqh4l3H
 ZPZ3fqjkOKJBtJ3FwWsr2Rd7hw/AkLOH7MIF9PV8NWQYU928o/5TKUEBwCtxGE6GBt8Y18xwjXhEfszizUsyT/5y08BOZiiqiYhDuqVTKwclCien8mEZVBoRBZ5SmjtLO1WUZlJZrHr4WHCkEEIX00C/av2ZFcNM7WBIMOub3uR7MXmCoYWs8cPzAtOlLqHbcIgPeBab6nmaE/xY0liGH6tzKEmnaG18BWUPpaPwUIk2kFXWT07J9rOZpyV/nAFy7IfnMFN+wMM2DqqUTYoYrKj3JmV96r+924yaqSb/Fi6WqmVbLJne92wHj8QTyLjtPaP1zuvBYlZ0hhNebDY5ULky4s3kX1Pmm8EJFNIGR0muiAlV56mtiIR+YWkezy6wwpiFMUkEMOebjgt4qobKIQYrKV98oaqxRJf86H04aS3z7Z6AVhVhXyoT3XwQ2uZTqwOec2YOMWi+dw31/YN/Xf8/juMNCP0pOfGcpM5Ndwe4aQFaxxkqOqTXXj3n51ECmyeNKU4hhLanRumE33xkyYPfGC79qTBwib7plS5ofIam0vSD17Q/fK/hu9f1okxZHpS0KvPhxIbEOcZ57+nbcVzv8VYpU16ikYVE9MErQFCvpU+WgB1VNrFr5hX4/19Tl4gbcNQ7WI78y9V+e59EomtK1dFNba4A5mqUVk6mXqOBkPD/xNBeqW/4U8JQevpREW8Bhvm92YJ8wgKQPnVwzx/J4qbcJR6BCocivxxE/5IrA0/b6nQXqK+Fej7cVDyEonQHCIsxNHGD0htQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Gregory Price (Meta)" <gourry@gourry.net>

should_numa_migrate_memory() refuses to migrate folios towards a
memoryless node, since the migration can only fail; see
commit 3fb43636876d ("sched/numa, mm: do not try to migrate memory to
memoryless nodes").

A node outside N_MEMORY_COMMON can have CPUs but has an empty
__GFP_THISNODE zonelist, so a NUMA hinting fault from one of its CPUs
would isolate the folio, fail to allocate the destination and put the
folio back.

Check N_MEMORY_COMMON instead.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 kernel/sched/fair.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 8a55571b9719..bb01b6602411 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -2878,7 +2878,7 @@ bool should_numa_migrate_memory(struct task_struct *p, struct folio *folio,
 	/*
 	 * Cannot migrate to memoryless nodes.
 	 */
-	if (!node_state(dst_nid, N_MEMORY))
+	if (!node_state(dst_nid, N_MEMORY_COMMON))
 		return false;
 
 	/*

-- 
2.56.1



