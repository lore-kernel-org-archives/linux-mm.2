Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4F81C606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 15:59:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fWG6xPl/
Received: by kanga.kvack.org (Postfix)
	id 2BBFB6B00EF; Sat,  5 Dec 2026 10:59:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 26CF06B05B1; Sat,  5 Dec 2026 10:59:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 183336B05B2; Sat,  5 Dec 2026 10:59:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id EAC386B00EF
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 10:59:44 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 7A3BFC04A7
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 15:59:44 +0000 (UTC)
X-FDA: 85510389888.22.5D19A73
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by imf13.hostedemail.com (Postfix) with ESMTP id 4AEAB20009
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 15:59:42 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b="fWG6xPl/";
	spf=pass (imf13.hostedemail.com: domain of oleg@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=oleg@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796486382;
	b=hgfmNproKtfiIOrM7TAvWGdki4d5acnrZsUTeby5eCq5895gYV4AvkR6fkYDXrAD3VQZf2
	Vno5Bf3Oa0IlXH7FqaNPoB7blDyqhD21gbMzIqsLR7BtZQ08LuW1tg1z6oacomKPZt2tti
	98xNajsYtiM9YNv6/pDaf6gTtO74kyY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796486382;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Yb9F2ZfnQS1MtzekUuaW4tEdg8DISywU0ZdWNOJLb/s=;
	b=BkRk1mlAOHEhKukPPZd+kGPUHq1mE6ARK0c876YSRTn6Pklq6j4lks3zuZULbDfpZznD8t
	CFG4ALP29VMz2+WvTp49VComv39OA0Ih62Byqpigqlh/j35KYxCM8kNacLAocmSfxYBPAu
	UV6ETwCGQZ+WFUhkxlsHTULps0uWoW4=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b="fWG6xPl/";
	spf=pass (imf13.hostedemail.com: domain of oleg@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=oleg@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796486381;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Yb9F2ZfnQS1MtzekUuaW4tEdg8DISywU0ZdWNOJLb/s=;
	b=fWG6xPl/FCOGdtfhpK5REsl3dhs0kzbzkzelEOMYz7BFN+TaRX0BnYvZLIYFEUouVLcmvM
	3/XNYgX1jmf+VC/DKHNx/FwaBsxUH3Ham9fWIKtK0GKkUB7uggabu19R0nbwC6plGcMKjK
	wUXoRjIlkJNlIWe2NZ6zWAMYjbcZDqQ=
X-MC-Rep: binary re single
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-609-vFC8RMKVNj-vqmcCOzutqA-1; Sat,
 5 Dec 2026 15:59:35 +0000
X-MC-Unique: vFC8RMKVNj-vqmcCOzutqA-1
X-Mimecast-MFC-AGG-ID: vFC8RMKVNj-vqmcCOzutqA_1796486371
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id D3F4A1955D84;
	Sat,  5 Dec 2026 15:59:30 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id 8FCFE1954193;
	Sat,  5 Dec 2026 15:59:21 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Sat,  5 Dec 2026 16:59:30 +0100 (CET)
Date: Sat, 5 Dec 2026 16:59:20 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Chris Mason <mason@kernel.org>,
	Nickolai Zeldovich <nickolai@csail.mit.edu>
Cc: brauner@kernel.org, ast@kernel.org, daniel@iogearbox.net,
	andrii@kernel.org, bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Felix Kuehling <Felix.Kuehling@amd.com>,
	amd-gfx@lists.freedesktop.org, akpm@linux-foundation.org,
	peterz@infradead.org, mingo@redhat.com, kees@kernel.org,
	viro@zeniv.linux.org.uk, jack@suse.cz, tj@kernel.org,
	hannes@cmpxchg.org, mkoutny@suse.com, bsingharora@gmail.com,
	eddyz87@gmail.com, memxor@gmail.com, yonghong.song@linux.dev,
	martin.lau@linux.dev, song@kernel.org, jolsa@kernel.org,
	emil@etsalapatis.com, ihor.solodrai@linux.dev,
	sched-ext@lists.linux.dev, cgroups@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
Subject: [PATCH] change next_thread() to use list_next_entry_circular()
Message-ID: <axQ02FJTsnV-P6jA@redhat.com>
References: <20261204233428.14861-1-mason@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261204233428.14861-1-mason@kernel.org>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
X-Mimecast-MFC-PROC-ID: bZpnjzym9JYqjFMxvC7OaUUXm-nXRjRyn2MQwBSKOgA_1796486371
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 4AEAB20009
X-Stat-Signature: ie8pasieytd1wjz1yd3m86974j9xh8n3
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796486382-740508
X-HE-Meta: U2FsdGVkX1/X7YLXSNwONuJV6pVA4eXs8bo59ILCVjWXEjoivrNYh8cgOMrGn+s+Oli5gszxijUMx1XtXPrUkiMyNpyjEnH+ykv4SuKPdOjGECn8zV4NICm5dRMMYOsyyzTmot7CgXXGhHz6A2+1TTRI+UkeveKdswsWahIFWbOWEaTEzFgxzv94fU65CGP0+eC01n+405ZcGOoJbHffKynJeXQYpCJjWFhkM5GSKA0GOhRdTCXoz3VNknwVFWw+32vyQ5cykZVXiNe4OUZBNdZytRT7VKaaNoQbLRPPxSA6M6BdwtX6cx4tHJqewtjHSsCMq5xyLyCFMg0B0KJd0kr45Og9053lu8NRX53lggEBZG9gXP4iDwsnZCflmNmFqjUU2yk2Hr74Jy6qHY3LgXiWZHUmeKJtOHFl0S+7lzqpuhrftiHsZEDTgYXqLAbZZ/k9sw6xXTLGXtQ0szqNhTCfV+lg7RXJl8eVTfUp8NUOg8KQj0aJ+RfSEMKiCaR6vWFdNBiPMsQ7+6SALH7vCTYV/T3CDs6Q3l1dM7Zl7XIGM1DGKYlHVzEmOuTsjTBVPNtMfakvCPnV9bpABik8Cr9HaSBMPWqfzdQOtahSsEC8T5vD8nyuRn4tNIJY+HZMuof1Pif55mbpPb8gzD6RDfHdszpRz3RmL2FYFnUBEWKZZ8dmcgudHVdpQaxE5CYPhUz5bPOmhne4RUBf5bDDFURqfVT9JEwDDtO4LUfgb4uwqe6wXMIQ5/HHDXNyxxIqnZ5CIhgqP2soj5Xfgetc2bteBjcs9Hh+4fhK2uQIZpLj6x93C6GuAB90FKwQ52JpUvodhxrW1qn/2sr/k17qiUjaiuDEOnNOcWvhLChxV7Jjmks4g6Tt9pHxFBnKYuXM9RUMyxC+QcxTDH4xEIcUSRsS3m+5u95zNbq5p98BRuQ34/KrT8LVBMRt0jed3fHqpqDngTtFJNQigWEDgh7
 RLCkQgFM
 5Z6BgSDjf+HeGwatIRDFLjkcrwdxOUowO5K6ZOSgCvJPEn+//tI37tyL6MPLYAVbx//SE9aR7MJ61MYqdpOFpMa16pjm8yUvxRP8+Y8e4H29+MaoagiJr/s7KpaDf2ADegnGbGZ89gsaGOjAtb5y9Qy6dYYM3v4SPCcTCJz6EIuZitYUtTJ7qcKqfcw9OAkBcVqjvp3CoprDYlQ27Fu2WQ2pSJLca+jZNZEcXPVYVQzrB5kjiEUYdBtiZTjMuxMGsMrlz3NKLtnE0rgocV4BTzvPMLNJlYUseNjDbZ3u53uQKl3HPsQD7PbKMerUnQ/I56fin50KUckq2EXvJeOX/7v+ekAdGZEJSqWNjXTPBZzrq4X9FOtdzr84s11/L1wDvo4MnRwJW/1jiKgghUwwpDkcreJwcZ4vrVzeUrHyOQ66sLfj26PwtI6/wRP3zhHfxc7p4jRgntQ1LJI0Ehzcso3i0QWcqgOabFD8FRNBIXpaO9dMFGusb0mZqZFyRkcBzafCHuzyAb9xkTCay7BhCC0aL3qALZ8ohOfnv89mfmZ2be333KsJhvTXuDXEQHaHsuuJcsJ46KXDRHCs6AS6MyIkc2iGVDCeQOo/IXrnl7mNfnfojXpWli98xuoDVO2gYfzbSRrDMAtYaMzeVuY3kAl8GaA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Not for inclusion yet. I need to recheck and write a better changelog.
Plus see TODO below. Just to get a review from sashiko at least ;)

The only problem is that list_next_entry_circular() expects
signal->thread_head to be not empty, and as Nickolai Zeldovich
pointed out this is not necessarily true in cgroup code if "leader"
was already reaped. So change cgroup.c to use for_each_thread().

TODO: we actually need an list_next_entry_circular_rcu() which we
don't have yet.

Signed-off-by: Oleg Nesterov <oleg@redhat.com>
---
 include/linux/sched/signal.h |  2 +-
 kernel/cgroup/cgroup.c       | 24 ++++++++++++------------
 2 files changed, 13 insertions(+), 13 deletions(-)

diff --git a/include/linux/sched/signal.h b/include/linux/sched/signal.h
index 0adb51ab1542..85c71db615e3 100644
--- a/include/linux/sched/signal.h
+++ b/include/linux/sched/signal.h
@@ -764,7 +764,7 @@ static inline struct task_struct *__next_thread(struct task_struct *p)
 
 static inline struct task_struct *next_thread(struct task_struct *p)
 {
-	return __next_thread(p) ?: p->group_leader;
+	return list_next_entry_circular(p, &p->signal->thread_head, thread_node);
 }
 
 static inline int thread_group_empty(struct task_struct *p)
diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index b3657e72db99..640af2d4551d 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -3075,12 +3075,12 @@ int cgroup_migrate(struct task_struct *leader, bool threadgroup,
 	 * spin_lock_irq() implies RCU critical section here.
 	 */
 	spin_lock_irq(&css_set_lock);
-	task = leader;
-	do {
-		cgroup_migrate_add_task(task, mgctx);
-		if (!threadgroup)
-			break;
-	} while_each_thread(leader, task);
+	if (threadgroup) {
+		for_each_thread(leader, task)
+			cgroup_migrate_add_task(task, mgctx);
+	} else {
+		cgroup_migrate_add_task(leader, mgctx);
+	}
 	spin_unlock_irq(&css_set_lock);
 
 	return cgroup_migrate_execute(mgctx);
@@ -3103,12 +3103,12 @@ int cgroup_attach_task(struct cgroup *dst_cgrp, struct task_struct *leader,
 
 	/* look up all src csets */
 	spin_lock_irq(&css_set_lock);
-	task = leader;
-	do {
-		cgroup_migrate_add_src(task_css_set(task), dst_cgrp, &mgctx);
-		if (!threadgroup)
-			break;
-	} while_each_thread(leader, task);
+	if (threadgroup) {
+		for_each_thread(leader, task)
+			cgroup_migrate_add_src(task_css_set(task), dst_cgrp, &mgctx);
+	} else {
+		cgroup_migrate_add_src(task_css_set(leader), dst_cgrp, &mgctx);
+	}
 	spin_unlock_irq(&css_set_lock);
 
 	/* prepare dst csets and commit */
-- 
2.55.0



