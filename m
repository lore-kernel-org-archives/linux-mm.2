Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 77008606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 04:18:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G2QEJzhK
Received: by kanga.kvack.org (Postfix)
	id 504416B05B1; Tue, 15 Dec 2026 23:18:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4AD6A6B05B2; Tue, 15 Dec 2026 23:18:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 375416B05B3; Tue, 15 Dec 2026 23:18:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id F38CA6B05B1
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 23:18:11 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 868771C42F7
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 04:18:11 +0000 (UTC)
X-FDA: 85548538782.22.39D78CE
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	by imf16.hostedemail.com (Postfix) with ESMTP id B4AB7180004
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 04:18:09 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=G2QEJzhK;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf16.hostedemail.com: domain of chenwandun1@gmail.com designates 74.125.227.131 as permitted sender) smtp.mailfrom=chenwandun1@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797394689;
	b=r+ELpVKYHNcCLBlx2JRh0F8d9DdLeTPX9KQKssR9heQrUKCQDlmzDD5r/bsfBZNzFDzypp
	rtqP7XhO9Qmd/SmdtVZww2D+1VNGQaVQCP2XA2ioJaubfz5QHSDZebDYsbSlxU6Ujlk483
	pn6RMjTv8XjcdytwQ7okiAVgkvY7mV0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797394689;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5f9hCRtNiNmHKxL6DAP53nnVeLOLJxdgXzbEqkbUarQ=;
	b=Q2MPeaMO/8kZcUdMmKIK2pQfufwHBzqOJYbtcn2YqzO6vf5rFbp3O1EiDqd2LJJrM59ZCg
	Q4FEBeNb3JnBbWceZgpg1sv895oaeIKdUaZkL+sDkRv+EVuKQi45/i4yWwgoy7cB00oyzh
	f1ohxeyDF1tSMUzm4eza/9Cd8VCRzFA=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=G2QEJzhK;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf16.hostedemail.com: domain of chenwandun1@gmail.com designates 74.125.227.131 as permitted sender) smtp.mailfrom=chenwandun1@gmail.com
Received: by mail-pj2-f3.google.com with SMTP id 98e67ed59e1d1-3b52896ae66so877520a91.1
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:18:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797394688; x=1797999488; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5f9hCRtNiNmHKxL6DAP53nnVeLOLJxdgXzbEqkbUarQ=;
        b=G2QEJzhKykriLq7bJ3ZQpSDg+opDOBDmVAgK+1btudxpHcyRSTG8mgsIcaxvCU5gWc
         h3UMU7XFyckPkL2mQP+kU75Sa5L7Kpfq6Ln+XRnYaY3fRtdwyn234zR5XJ9yAij29ZfI
         rw/ZdlSAZIoY8vqMoqNpaqXVUpnAYRKXI3DKnthXgTHzul1y2/rWSj2waCIxR2Y7+01p
         blwaK7RhigjmhKG3vR+a31fCmgycwQ7U6AaBfM2U5xvkcRvt8zN9CPW1GgdIRsAeJveB
         5KyruR6/BKEJvtKUmipLV9JtoAYBFvt1nwx1wWBvNmNrT1iK3VCZlb9Mrf4VkThIPG5Q
         EezA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797394688; x=1797999488;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5f9hCRtNiNmHKxL6DAP53nnVeLOLJxdgXzbEqkbUarQ=;
        b=FjOZMuDO9abohwZzWA/yx8Tahid9vsg7XaxvSNkDU13WismPFPwa3vcV+RpsrweM6+
         CVpOyt0U3SHD6khA8FeG904GYVHcA0H78iyTD7B979Uta3Xy+S6dYAYS09YMPKE9wSRM
         vB9alnjdmh1ANxBotn1OMmJWzBzQeHdrHmw6YRGpTg+WMn7avep0Fvi1akoysKctD8Wn
         Bjj7aXjJrA7oY//QVnZWUConnWMGXJhzXO1qg1WlFcZ6iKiKuHksF6nAqeFGB70d3LrH
         J84GIc2cy/uTByXMlUm63Do3BXVpI0SJyUdUx6RTuIJ5NpmAAJPHEqsBUdtWvFiWq44e
         BIKA==
X-Forwarded-Encrypted: i=1; AL+hErGPAIaR+O7m0pd38s84GEY+jT51cgpiu+oaIOaouyB3BxvI/F4QqpGzxrudbUcc+s7ctAyjFllE0A==@kvack.org
X-Gm-Message-State: AB4q+uGbjWYtJ24zlwM9cr/+1Dwq12xfASUWnmaNAfo7lKPQZOhdFFrX
	W+Gmumf21IYI/yCTT+oNUiKxhOS1oTUnbJmxYGZFG65aCtLY2gJCCnpo
X-Gm-Gg: AZFdTZeVpT2Eg8W5pWg8hDHD8Jk/GdmTGhmiWSalKb5tPrjEo8t9Ke5906TzVNo2GSH
	Wu2Jz5I/CqIJS9LFc7lDY7vmql7eKXBn8ketvZQjCS0mvNvBDf0Dasug88rIP0D79zIgjlMynDq
	L585t2N5OM7yhhZKJPu/NWCeG20Tn7rl+ww9s3XGt3V0oiuwS6JaHzjCdKtzguNZqnnfoEipVRN
	eXO72gxCMuaEMWMsfzcx3uk0jhlaZHVCAspND/7phqqu4aW1E2yzoj4cy3X/KfHMnfTxwE7/Qnf
	dC3gqVX62xoLwNPKOKpj5y0cMk0aiQroCv3Qis1WHLCD/9mRgp/cncKxy2GvWUlS5WxwVBGvHoC
	MsknePgDEX1NDMz+Yp4YJF8fRA9Q8izN65EXGHIh2q/9WNNmOyaYaR50ubQHzO+N9uySiqZj5Jo
	N8Qz+S/Dxj2lcQfK60GaN5XyNrfMD+Ak1n3h1gykCrqpbXC31G0mfnwczX3dcIp5mzP/4WaxY3O
	zm2AeCtlYGNyTsnJXYJ5ScYdgRohzH/DurvE/dKt+ymGZIy4WE+vVQzwR0R6PpOWRwBnA+zk9xl
	YxpxDxzzdGwcDmYgAGQBUhoTYV+I6ZCDqcLwzHp84UcPpncsQGS8H+y62lMq3H8=
X-Received: by 2002:a17:90b:4e86:b0:3b3:c04e:4b74 with SMTP id 98e67ed59e1d1-3b94c96dda4mr781327a91.15.1797394688475;
        Tue, 15 Dec 2026 20:18:08 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b95e36sm7146489a91.4.2026.12.15.20.17.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 20:18:07 -0800 (PST)
From: Wandun Chen <chenwandun1@gmail.com>
To: david@kernel.org,
	vbabka@kernel.org,
	rostedt@goodmis.org,
	hannes@cmpxchg.org,
	akpm@linux-foundation.org,
	ljs@kernel.org,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	hughd@google.com,
	Alexander.Krabler@kuka.com
Cc: liam@infradead.org,
	rppt@kernel.org,
	mhocko@suse.com,
	mingo@redhat.com,
	peterz@infradead.org,
	juri.lelli@redhat.com,
	vincent.guittot@linaro.org,
	dietmar.eggemann@arm.com,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	surenb@google.com,
	brendan.jackman@linux.dev,
	ziy@nvidia.com,
	matthew.brost@intel.com,
	joshua.hahnjy@gmail.com,
	byungchul@sk.com,
	gourry@gourry.net,
	apopple@nvidia.com,
	shakeel.butt@linux.dev,
	pfalcato@suse.de,
	jannh@google.com,
	riel@surriel.com,
	harry@kernel.org,
	lance.yang@linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev
Subject: [PATCH v3 1/3] mm/compaction: prepare a per-task context to detect compaction
Date: Wed, 16 Dec 2026 12:17:23 +0800
Message-ID: <20261216041725.3378564-2-chenwandun1@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216041725.3378564-1-chenwandun1@gmail.com>
References: <20261216041725.3378564-1-chenwandun1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 3gwtb6iebpm6gzjowrka4gir5t41596h
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: B4AB7180004
X-HE-Tag: 1797394689-271618
X-HE-Meta: U2FsdGVkX19V9wT3NB/gUApMqlArJfVU0IidTW4wQrQKw052sWiA3/xe2XH5aWndiNEfWJ7+MP2Mn77gc4CYkF7iuvWiL7+VNVpoGygJdD28G4doJMb8LfPn3ZHWtiDi1otp3k8foNqA8fYzM1aP0DlNR+Aofn+5UJPd1C6SHthwuWdCxxj/4ziJav46sSQnr9L67JmA4ugR+vFVazHEtMu0ElvnWfTziu6839Nx4z0cP17eovjKQXjREmmHpl+RC9rQqrN5BFkuSm6NbrhYyxWTlKcw6mhghAKIqRITu0oRvyx4EDqxjdNLH3XXa9qRzMZEigEwtQwScmTKwYzEX1MXzZX0dUVh3LvlisJWR3yolg7+frgryTJWNCdcfvF08XUVbCjHbgM7hjW09cbT04iMZczQLyZEV9VtUgVtcRoePDDn0SdnfWfa7+o+aOxszLQzYrsE4U6UFUwDECX7a9xOjWLggKmB/iUZfntPKoT45xWZONF8RpIE0ZDHRXrEsfTE2b+rvUlm6YmrF90mqqdFQ08YwWtEcV6gtNgn/3+n/F6oeksRwy1CbVimg4yvqRcVSyjCiXSI4QYhkuZ5zrFBGUTI+TH1QirkS91h0+s03QMhzc1r50ySjNBIvREy9QobGGIf1uR4Zd6+Hj74ZRUFHj6vdVoyIwy6SPaw10BaGc0pEA/umQSX6UgehWStmPpZDGFDfPh7jStcqfVxuyoX6yS/ETcwv2yETNwwcjjyfQozliE50Nbx+4+h3hd08MtVWvOYwZfKHGeHIPqkhYxpcI/kaITbMrH2/IKtmCzzsXjnMDn22emfOjPqUiAhn5eo9CI+D2S6M54/tXqVOwzspyJAOeYAa/JNVWV+2c188XgWWP0NGOyGPmT7nAlCdluMJbS93xh9EqviftPGdb8/vai0ZGSfvJ4TC88GJY+BhT4u0dKd41UXS4NAlv94ENUa1f8V0IkiolTfI/N
 97Vu/lPV
 1vMWK+gTHJR/6STKMOKkpq09ABaQOMxT5OUsB2RBR9pN0EMBe+GqWgiFP/g9dEFixzCPw+vmuqB+plXll6tYRD8t50ZLuqejvIBXoMn06xc5jO08u5LqLWH/90FUfVFWukhJSv28ibomO9wGByvvF9pCyryYjl/2dnSjuEHqKmlL3itJ8Jw8VA9qQCirTMyRvz5jVVI4eYwWz9lSzynzzQKntn7xSYDzfuTI68HSfAruZ+RMTTofMeRMG1ZuCZ2kxCU7zhqGKfEjIP4ouRguhsDchh2JHuwm4jyQhES6LqBM0AiVZ7zHm8TF5PgCmpSY2mnkcjfXtGgMUBsZT0ECCcKX6a3LzzgeksGA5xcV+KSkJJDgCZUAQCvJ/qXjGXo9PPknjukBifXxewpcQaXF5/cltbi4lVCPNEufrmxeqjLy9L1u4Ton7sLgPS9ifRw0zopbVCj6ThXrnGXh/wxn3mCkgg+5eVBIhiF1VUMdA9bZrA92b+Ob4Ler61tmSXcuUvLbALFp368LGIzD4IwKeJh5mVWNMTZfak2/5nVI2cW65ggBoAdNA6FVku/ePs5UAgGRRr7eb4CsI4sQxV3icSNBLauRwz0HQCRBnApECpMaxl+67na5+YGiMAu/dPNcuFE7mHPWlY3YMt8LKNlVtOsaOUe5SAV4deLFDYrCw/svP91OgkEohNGvZVkys3E5QK77C5L9Yk27qHRn+Ht/txc+XKUBcksngfOZlc1MYHQJuAfQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wandun Chen <chenwandun@lixiang.com>

Add a per-task compaction_context field to indicate whether the task is
running compaction. To avoid growing task_struct, it reuses the
capture_control slot and keeps the capture functionality by having struct
compaction_context carry the capture pointer.

A non-NULL task->compaction_context indicates the task is in compaction;
if its capture pointer is non-NULL as well, the task is in direct
compaction.

With compact_unevictable_allowed=0, compaction can still select folios
for migration if they have lost their mlock state while still mapped in
a locked VMA, or if their PG_mlocked flag has not been set yet when
compaction isolates them, so they are mistakenly considered compactable.
A follow-up change skips these folios when compact_unevictable_allowed=0
(the default in RT), and needs to know whether the current task is running
compaction.

The reason why not use MR_COMPACTION is: migrate_pages_batch() can split
large folios during compaction. The split path calls try_to_migrate() to
install migration entries for mapped anonymous folios. Propagating
MR_COMPACTION to that call would couple the split APIs to a
migration-specific parameter.

Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
---
 include/linux/sched.h |  4 ++--
 kernel/sched/core.c   |  2 +-
 mm/compaction.c       |  5 +++++
 mm/internal.h         | 41 ++++++++++++++++++++++++++++++++++-------
 mm/page_alloc.c       | 13 +++++++++----
 5 files changed, 51 insertions(+), 14 deletions(-)

diff --git a/include/linux/sched.h b/include/linux/sched.h
index e4f6323d7855..be65033c638a 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -62,8 +62,8 @@ struct blk_plug;
 struct bpf_local_storage;
 struct bpf_run_ctx;
 struct bpf_net_context;
-struct capture_control;
 struct cfs_rq;
+struct compaction_context;
 struct fs_struct;
 struct io_context;
 struct io_uring_task;
@@ -1328,7 +1328,7 @@ struct task_struct {
 	struct io_context		*io_context;
 
 #ifdef CONFIG_COMPACTION
-	struct capture_control		*capture_control;
+	struct compaction_context	*compaction_context;
 #endif
 	/* Ptrace state: */
 	unsigned long			ptrace_message;
diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 8f5e15af3c4e..344b14a6e4bb 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -4709,7 +4709,7 @@ static void __sched_fork(u64 clone_flags, struct task_struct *p)
 #endif
 
 #ifdef CONFIG_COMPACTION
-	p->capture_control = NULL;
+	p->compaction_context = NULL;
 #endif
 	init_numa_balancing(clone_flags, p);
 	p->wake_entry.u_flags = CSD_TYPE_TTWU;
diff --git a/mm/compaction.c b/mm/compaction.c
index f1b2060eb201..883d1102057a 100644
--- a/mm/compaction.c
+++ b/mm/compaction.c
@@ -2568,6 +2568,7 @@ compact_zone(struct compact_control *cc, struct capture_control *capc)
 	const bool sync = cc->mode != MIGRATE_ASYNC;
 	bool update_cached;
 	unsigned int nr_succeeded = 0, nr_migratepages;
+	struct compaction_context ctx = {};
 	int order;
 
 	/*
@@ -2594,6 +2595,8 @@ compact_zone(struct compact_control *cc, struct capture_control *capc)
 			return ret;
 	}
 
+	compaction_context_enter(&ctx);
+
 	/*
 	 * Clear pageblock skip if there were failures recently and compaction
 	 * is about to be retried after being deferred.
@@ -2794,6 +2797,8 @@ compact_zone(struct compact_control *cc, struct capture_control *capc)
 
 	VM_BUG_ON(!list_empty(&cc->migratepages));
 
+	compaction_context_exit(&ctx);
+
 	return ret;
 }
 
diff --git a/mm/internal.h b/mm/internal.h
index de48d84ab65c..3cb66ab63bbc 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -897,6 +897,16 @@ struct compact_control {
 	bool alloc_contig;		/* alloc_contig_range allocation */
 };
 
+unsigned long
+isolate_freepages_range(struct compact_control *cc,
+			unsigned long start_pfn, unsigned long end_pfn);
+int
+isolate_migratepages_range(struct compact_control *cc,
+			   unsigned long low_pfn, unsigned long end_pfn);
+
+#endif /* CONFIG_COMPACTION || CONFIG_CMA */
+
+#ifdef CONFIG_COMPACTION
 /*
  * Used in direct compaction when a page should be taken from the freelists
  * immediately when one is created during the free path.
@@ -914,14 +924,31 @@ struct capture_control {
 	struct page *page;
 };
 
-unsigned long
-isolate_freepages_range(struct compact_control *cc,
-			unsigned long start_pfn, unsigned long end_pfn);
-int
-isolate_migratepages_range(struct compact_control *cc,
-			   unsigned long low_pfn, unsigned long end_pfn);
+struct compaction_context {
+	struct capture_control *capture;
+};
 
-#endif /* CONFIG_COMPACTION || CONFIG_CMA */
+static inline void compaction_context_enter(struct compaction_context *ctx)
+{
+	struct compaction_context *cur_ctx = current->compaction_context;
+
+	barrier();
+	if (!cur_ctx)
+		WRITE_ONCE(current->compaction_context, ctx);
+	else if (ctx->capture)
+		WRITE_ONCE(cur_ctx->capture, ctx->capture);
+}
+
+static inline void compaction_context_exit(struct compaction_context *ctx)
+{
+	struct compaction_context *cur_ctx = current->compaction_context;
+
+	if (cur_ctx == ctx)
+		WRITE_ONCE(current->compaction_context, NULL);
+	else if (ctx->capture)
+		WRITE_ONCE(cur_ctx->capture, NULL);
+}
+#endif
 
 struct cma;
 
diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 2fef4092c913..6e9be6f9fc0d 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -715,7 +715,12 @@ static inline void set_buddy_order(struct page *page, unsigned int order)
 #ifdef CONFIG_COMPACTION
 static inline struct capture_control *task_capc(struct zone *zone)
 {
-	struct capture_control *capc = current->capture_control;
+	struct compaction_context *ctx = current->compaction_context;
+	struct capture_control *capc;
+
+	if (!ctx)
+		return NULL;
+	capc = ctx->capture;
 
 	return unlikely(capc) &&
 		!(current->flags & PF_KTHREAD) &&
@@ -4176,6 +4181,7 @@ __alloc_pages_direct_compact(gfp_t gfp_mask, unsigned int order,
 		.page = NULL,
 	};
 	int compact_order = ac->reclaim_compact_order;
+	struct compaction_context ctx = { .capture = &capc };
 
 	if (!compact_order)
 		return NULL;
@@ -4190,8 +4196,7 @@ __alloc_pages_direct_compact(gfp_t gfp_mask, unsigned int order,
 	 * capture control, in case we are interrupted and the interrupt handler
 	 * frees a page.
 	 */
-	barrier();
-	WRITE_ONCE(current->capture_control, &capc);
+	compaction_context_enter(&ctx);
 
 	*compact_result = try_to_compact_pages(gfp_mask, compact_order,
 					       alloc_flags, ac, prio, &capc);
@@ -4201,7 +4206,7 @@ __alloc_pages_direct_compact(gfp_t gfp_mask, unsigned int order,
 	 * page pointer, otherwise an interrupt could free and capture a page
 	 * and we would leak it.
 	 */
-	WRITE_ONCE(current->capture_control, NULL);
+	compaction_context_exit(&ctx);
 	page = READ_ONCE(capc.page);
 
 	/*
-- 
2.43.0


