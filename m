Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 094EA60A260C
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 20:53:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JPkrGVRP
Received: by kanga.kvack.org (Postfix)
	id BBBA96B05B2; Tue, 15 Dec 2026 15:53:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B6C946B05B3; Tue, 15 Dec 2026 15:53:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A82766B05B4; Tue, 15 Dec 2026 15:53:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 7531B6B05B2
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 15:53:47 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id D25F8C084B
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:53:46 +0000 (UTC)
X-FDA: 85547418852.19.EB26898
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf17.hostedemail.com (Postfix) with ESMTP id 2719440014
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:53:44 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JPkrGVRP;
	spf=pass (imf17.hostedemail.com: domain of tj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797368025;
	b=cJR7AN/NRrv75XiicoZZCZ3ISJWBbF4vrFvL0bUknxcCighJapeIQkkfLOaeQYnyscHrak
	Y2ycsKll96V0jlqP1lVXPW4qw+FBq/15XSYIyiZTi0OcbO7PtG+6hrYM1FHeMJMHwrGWis
	qBRJj7ZPgjO6TpoRFgfyMaMVmRCRuCI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797368025;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FH4UbBuTkbRu+RX9OGIWVPieGJJKRk8zBYbOzIPxkaA=;
	b=oKugnFOgWEx48NcQtl+tA2Vjr8Q3+DXVBRomDmgL8RT1eJqaufT5S2VLrQp2WBaCHlIwo7
	yfjn0+RMBVCTHm78sYe4LyeNK18pi42HCy77qRfuhBAV1Xw6Mxj5ZZSkUEzajzkSnACRoO
	bYzW2DhAGRsLTGve3aSvBrv8Hrgas40=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JPkrGVRP;
	spf=pass (imf17.hostedemail.com: domain of tj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6EDDA457E5;
	Tue, 15 Dec 2026 20:53:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 272471F01569;
	Tue, 15 Dec 2026 20:53:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797368024;
	bh=FH4UbBuTkbRu+RX9OGIWVPieGJJKRk8zBYbOzIPxkaA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JPkrGVRPJt0Ra3yoFdCZFHpfzaaSW9jcJme8dMoBfyjzD9X/Kopyqi5E1wPIXgelB
	 2BzcejpkDEe6ZFDOQQv0Vr6vjMDUB63JxD12FNEBHiEhli52hHNafUoUtz5p7KLWm1
	 8DDqY06Q5+hZihKPdEPAidN+Z+a8fqdK7rtSAossrObyKSqzTp2RPISAiOLeLkbHqf
	 ToWx4Nxh9Q2eV1/Ezd2Ul7LeM5jVT6KqU2xDUvhHPdDWVjRE0Ekp5iW+IEEZnJDLLX
	 cp4Lb7++8pYUbDP5BK3fLzY1aA6LueykGujR8hNW1YDba10ZMzxP8UWHMND4w6z7x5
	 k8LiE5/UZV7/A==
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
	Zhan Xusheng <zhanxusheng1024@gmail.com>,
	Tejun Heo <tj@kernel.org>
Subject: [PATCH 01/13] sched/signal: Add helpers for using signal_struct to refer to a process
Date: Tue, 15 Dec 2026 10:53:30 -1000
Message-ID: <20261215205342.1042564-2-tj@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215205342.1042564-1-tj@kernel.org>
References: <20261215205342.1042564-1-tj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: b8ohkm5uysyyrnewyo1jqxbjpjkkzt9p
X-Rspam-User:
X-Rspamd-Queue-Id: 2719440014
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797368024-697385
X-HE-Meta: U2FsdGVkX1+rQl8BIcPbi5oziksecvNDK2+LP1CHralL1OjR+ja2VXYVMml8YKDbI8i6fpTEla58f458HgsrzIfTkDqa8czdu6lhi/6wXaOn4q15a1teduIZD9vWk0l76xemtpe+cWvMQELa9rbgq8u0ZIy7l0dovFLxZt2Wr2zGjub7rLH/crukrbdZl7OSC9DQ1QwAsaOroQtdCi9huxCYLGyeb8HPk5ygD9dNCHVxyDDk5x+cNDspkwZj6FIwSRIAAGcbWPpN6OSkyEHNCkHI7M2nvHnFmzrXY9zT9gIjWgmuwhfWtLhmVoN0doDJz3XDH4G1VSAcVvdIlCNpPt+fPxCnzCihZkyn5NqcWSbwOaRSFLOkFOdPy2YW1opToszoE2abq++lTLcltu6DbLVNjg8P8l8zRCBZC21MkuWyCMXNiRjMG/0GcSZXSoe6oIrkpzW8YsmCIBqyHMg2fIVDSBYyEsVP19P0d7uQilsZj8YzpntUI/Ot9kh47pDqpHQKqP0NAuYJlJ2BjKs1WMqU/VKSvrOScrIdhsRr9EAuaoMri3zL1w7N2QWGFcSfKP6bJmk6PsWfs61Kb3Y6TKo9i7NEZUH3eYK0QGBX8SpSpKUDrFhOA9/fAh/dR4vmR7wl8CbU3RunSIsrM8NxRMoJTqhuSnQ1WW4vTrkD8oR3h/M9yO0+7Z59fsqJEZKQGNe4SeRKuJjKeWx7tLxv8kPA5afpQyEdnxD5vk46kfe9Xhg7RAZRUDtDn2N+aEVAaA/ZyeB/dDcbvGFsvvQin8KYUSI7NzfUC/57g0G3LGtkF7IUFY0wApmMkIhRFge95eckIGRI6VVGdAXDPB3uIhLBxAdySCj37D9wlbo+L9zdTbVWQw2o0NNgCpx7IpJcxQPJpXYjeNGoYKQSp9TYxRxcxpOf/DbXmk3wcfPsBNInEHg3qo60dyD0Bn3oMB/dfBARoM8VhK2twdqwhHR
 +pPNLGDc
 A1QC9xRPEbizvPS4YMncvYgSGOSlkdrgUZ2z3Slc8Omw52vIewa4PAkQghuHR7A9ebCgTGEC7KQrcRAO9/8QI8zWIiBviiCHvhmGIKhGfy6rC+ZB8vVrM9HzeTPyiVlj8lmfDPO3GxvFAqs1+HuYiDWy645ABrBstx+HgwknrMvXEYG2gqxxFSxXq4yO2qOKI+Vi0w/IqHa8nWuxWs9QpRY9GEGvlnt3B7ltLQ+0HSQIQvmYR6BiSITm8j2W3m/kRCYc3LrjkM9+mYMxgxZ9DfDFPsJ5D4HN0H0ahiqBbI+gl1Hfi9EdumNCcYpPmon3AUvVKA204SH64gbie/JOPinNmLFlaHfabB6U+RIjRMdN65hZ51O1ztYww7MktQjwgQJq+TqeZuRnJxFXXotAte9F95GzOzfdIXwkwDHBwe6aOFfnG0F43uamjWacGJv0r/OG3os4xUl0GsfJGJzuY8Ee1r7wn1nlxthml4Ih+MhvduxUoQEJQdXWxSad5kJXeVf5tKriEUypGdeNdpMAW3XgXT7kkyO7I+jP4/W9LOmHTftE=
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

v2: Use get_pid_task() in signal_get_leader() (Oleg).

Signed-off-by: Tejun Heo <tj@kernel.org>
Acked-by: Oleg Nesterov <oleg@redhat.com>
Tested-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
---
 include/linux/sched/signal.h | 19 +++++++++++++++++++
 kernel/fork.c                |  2 +-
 2 files changed, 20 insertions(+), 1 deletion(-)

diff --git a/include/linux/sched/signal.h b/include/linux/sched/signal.h
index 0adb51ab1542..8804580416ad 100644
--- a/include/linux/sched/signal.h
+++ b/include/linux/sched/signal.h
@@ -740,6 +740,25 @@ static inline int get_nr_threads(struct task_struct *task)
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
+	return get_pid_task(sig->pids[PIDTYPE_TGID], PIDTYPE_TGID);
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


