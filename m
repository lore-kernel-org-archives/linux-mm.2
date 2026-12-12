Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CB79B60A2612
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 01:30:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VMABtrDx
Received: by kanga.kvack.org (Postfix)
	id 7D44C6B05B3; Fri, 11 Dec 2026 20:30:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 75D296B05B4; Fri, 11 Dec 2026 20:30:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 64B776B05B5; Fri, 11 Dec 2026 20:30:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 42DA36B05B3
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 20:30:35 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id B2F3F140BA1
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 01:30:34 +0000 (UTC)
X-FDA: 85533601188.29.6160178
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id 0E82D180013
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 01:30:32 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VMABtrDx;
	spf=pass (imf16.hostedemail.com: domain of tj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797039033;
	b=VI+w8SdYJhc7jrC3N6kMdhvzvEzPNhvhqkr5sshkT7F6U4D7flxaNAbktBC7IBXrbSvzEB
	M/TOBXgNhFWeWvFmuzHSAMcT6z/fOrLoeCGyDevXMV+/KBzMkcQMaaQ1s+fifqHlErIdD9
	SOwYI9XErlfVccj2L2b7YNbRgqFUvhI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797039033;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IbCjEsshtB0hSZgKOqpTkI0OPFtOA7Lvp1FQ7VNsoUQ=;
	b=XKpccRMsPwKzZ3uzvb4G5hdSstIGozQETLFPyfA5eBFs/RZeRhk+0Mo0kr4bHAx8UGqY8P
	FnUH3ywWR6JWGkVPmTqkxy9bdBXbPQRNeE1evJ59sVjJMn85tcr04ZEIOFszUNATlHzSmR
	xpm5580rPOjIzgb7bKd6w9CP1ZjaohA=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VMABtrDx;
	spf=pass (imf16.hostedemail.com: domain of tj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C161845C52;
	Sat, 12 Dec 2026 01:30:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D2151F00936;
	Sat, 12 Dec 2026 01:30:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797039030;
	bh=IbCjEsshtB0hSZgKOqpTkI0OPFtOA7Lvp1FQ7VNsoUQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VMABtrDxFfCD7RD38HWNQ6KR8UzLWdfKfXD2E4Bgk2fF3iH1mDjUBLoMCXRa3Vu2b
	 bDZW7BZsgeckha2oDv2PX9X3DrekMZcY2PjbeN2ci3BztyGSbBROGoqdtN0EjbKv9h
	 wMOrjYQAlPOU/EiJdU6QE4Nq+HMcKkhzxEYUT8Z8XueRkQDc9Ccm/6ecLSgLondQAg
	 e/pCeWzQ3GqcH/EQqYVHyUvI7yJFza23X8UEHUJ8SC9LtSVU1ChCirQkFqIKJdE6sF
	 FpV93QQohLnFhyJJoovUiGqEdILmK1FEtPMyJWETo7m0aCtT6w4DPhwWrLdPSBbknh
	 Mp5ONQxKV85aA==
From: Tejun Heo <tj@kernel.org>
To: Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>
Cc: cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	bpf@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Oleg Nesterov <oleg@redhat.com>,
	Zhan Xusheng <zhanxusheng@xiaomi.com>,
	Tejun Heo <tj@kernel.org>
Subject: [PATCH 01/13] sched/signal: Add helpers for using signal_struct to refer to a process
Date: Fri, 11 Dec 2026 15:30:16 -1000
Message-ID: <20261212013028.2105011-2-tj@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212013028.2105011-1-tj@kernel.org>
References: <20261212013028.2105011-1-tj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 0E82D180013
X-Stat-Signature: zmgtrw3bos5buopqdjdc7qbp8h16pynh
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797039032-836059
X-HE-Meta: U2FsdGVkX1/y2NwTZHh9EnNaBcmHkarWQVTtPlRQwH4C0qTgV+PjKCRi5CfdcthkhpF81FW+R9eQugyqtHlGPoUO75FeULO1Wp2KIb3Z787Hg2VpIVX3Jc2uVfYxbuz3TVSUI7Zd8nrNqHE3yGPEzBO7L7OcPP2uY+zjsXAlGiid+AkvL2USap08SI3rdMaLlRxMemzRKzJalHZTjY9owCjmLEP0BOx8Ncxe+9smnZWSJ7An267Eg5nh/ZBPs9enpnM0hXEWAzUFI5Vu9bbsOUnhMFdWdTsrFSjdywAFK+h6g5eQGy+aZVHFXiZ35BNphYZOXVZ2bngmjZkU4HnJDJFuF+VdJUoHEEqdaCbUw/d3gIfWwyVBuyAHJW7r6WjERzGwC+EA1gFm/+D2lQM6Vo9gZy2AtG+MzGghIZZA/NA1dapgvFK1BfWeXuAmJUnFj+QiL/VDPyD+Y757qKHIMUDT2GeP6Zees+xOizMAGqrcUxy0BaBs2PZ+0gmjMuOARPNgXzpMhEAoWMQ8tz67A/9wbdbwNol0yuqy/eU2L8CmWxVK9p424J0qU6U7y98YDlYYVjUJhN6bE0CzH2HhQ0+ykLPL+caAD1PxFv+Q8ChtISbcKOKK+vMQGiPssUCPd8cYt24YoQ+hQrHMaRwqID6QiZoejieP+hCu7rpXAp+meI3Y3bj2heuxzBfswp1kPAL4sSRRlQq+ODZjYAZD75BIEI4003Iqjv+J/zm+Yrogb6eAlmin77FcgZHP+nSI0ZRru/gzc9sO/mksJAkPLUuHP1VvFLxpbJKuT45N/BjmVQ+DWLbQWbslfEYQZhlUGidMXwje6yg/a5btP/wzLzpuW0XbRae5qeQoDfsa4Y6nz9njdeABlw+gQl+fuU5YQnPQjSvejFaMmpEA/Gkabv546V/26rBW43zXYAtp+pf7aFIdKROicLMnSVTtLWrXET/ze56AGQ5Jwc5mUEc
 ANh4n3zU
 h4V+tUr7LpxWxrQ673zOlsQVPkAE2PK6tTDlNbMMAgNfYZn+7+Tw4QUzyUcA07mrDx9H5JB1Nv/yNtCIubOU2AkZ2P/OZL/zZa5P4epx2e3IwobhsBMKizBJQetAGgQWj0ntmv+l1Fg/mJtAhEgdQlKpyJCKOFnF/RbuhSTA6yohcK/uR5G4ODC6eIZabrx1oeR/7msNDFFKZNa4oGViAAgXHQrrH/+ls2l6kJO02AMJOQ39KErxubj60zEkPgMy3dyJaLAcmBpod5auUl1vSI4T9xZgMBRVl5m2NAcxUGYmK+GqTQTDGYnP20Jjmj0grRQn2jYAjvUcWu8XJJHOdrEVo70s3xDhRQJD/SeyfLx0HIsKLxoVZqlltdyNkHLnx23Lt9sJph8MAv0BK7cqTRr0cPgYupXYqinbuu/CtWL5s3alHwR4138YJ96DDCgfsLzRWKryjl8k55djrOrX7zjB5PVQVi/9I2cNODSZESehpyvbd5brKo943mbTX/YtGLl87QCbSnKG2+S7fKaKlt7uU+A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

signal_struct is shared by all threads of a process and lasts as long as the
thread group does, but nothing uses it to refer to a process. Only the tasks
of the thread group hold references on it, put_signal_struct() is static to
fork.c, and there is no way to get from one to the leader.

cgroup is going to track which cgroup a process is in through its
signal_struct and walk the processes of a cgroup through them. Prepare for
it by adding the helpers it needs.

- get_signal_struct() and put_signal_struct(), now available outside fork.c,
  to pin the signal_struct a walk is at.

- signal_get_leader() for the leader with a reference, or NULL if it was
  reaped.

Signed-off-by: Tejun Heo <tj@kernel.org>
Cc: Oleg Nesterov <oleg@redhat.com>
---
 include/linux/sched/signal.h | 25 +++++++++++++++++++++++++
 kernel/fork.c                |  2 +-
 2 files changed, 26 insertions(+), 1 deletion(-)

diff --git a/include/linux/sched/signal.h b/include/linux/sched/signal.h
index 0adb51ab1542..612be9ebd1b5 100644
--- a/include/linux/sched/signal.h
+++ b/include/linux/sched/signal.h
@@ -740,6 +740,31 @@ static inline int get_nr_threads(struct task_struct *task)
 	return task->signal->nr_threads;
 }
 
+/*
+ * A signal_struct can stand for its process. It is shared by all threads of the
+ * process and lasts at least as long as the thread group does.
+ */
+void put_signal_struct(struct signal_struct *sig);
+
+/* the caller must know that @sig has a reference, e.g. from one of its tasks */
+static inline struct signal_struct *get_signal_struct(struct signal_struct *sig)
+{
+	refcount_inc(&sig->sigcnt);
+	return sig;
+}
+
+/* return @sig's leader with a reference, or NULL if it was reaped */
+static inline struct task_struct *signal_get_leader(struct signal_struct *sig)
+{
+	struct task_struct *leader;
+
+	guard(rcu)();
+	leader = pid_task(sig->pids[PIDTYPE_TGID], PIDTYPE_TGID);
+	if (leader)
+		get_task_struct(leader);
+	return leader;
+}
+
 static inline bool thread_group_leader(struct task_struct *p)
 {
 	return p->exit_signal >= 0;
diff --git a/kernel/fork.c b/kernel/fork.c
index 8b108ed37152..674eaa56caf6 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -773,7 +773,7 @@ static inline void free_signal_struct(struct signal_struct *sig)
 	kmem_cache_free(signal_cachep, sig);
 }
 
-static inline void put_signal_struct(struct signal_struct *sig)
+void put_signal_struct(struct signal_struct *sig)
 {
 	if (refcount_dec_and_test(&sig->sigcnt))
 		free_signal_struct(sig);
-- 
2.56.1


