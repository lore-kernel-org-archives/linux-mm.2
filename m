Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5A938606A32F
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 21:29:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BS5rJhZT
Received: by kanga.kvack.org (Postfix)
	id 34A5D6B05BE; Tue,  8 Dec 2026 16:28:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 321306B05BF; Tue,  8 Dec 2026 16:28:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 237256B05C0; Tue,  8 Dec 2026 16:28:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 006616B05BE
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 16:28:57 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 8DC8EC0250
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:28:57 +0000 (UTC)
X-FDA: 85522105914.28.EBCAE26
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id 86E05180003
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:28:55 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BS5rJhZT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of mason@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=mason@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796765335;
	b=q5DykOHx9D0cdFbDun2csxQmZQq8V2sc3gNinT8NLS822QmOy/xIFsPbJ0DfZa4o6YHIqZ
	m5FpZ36/OR/2XTvEYX+VvM+eVb3Tu9DiAmWcwAq/+0Eq3QMQMORicPaoT+NQTz+vjJV+KK
	oAL4wA5TzUXrqlBYjI/GMlrIM/AKNLM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796765335;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rrsbTQsiR5rVBMbx0MneY2rLsiQDYHKvUGFNxAOV90I=;
	b=r2MBBh0xZEZzRIoBwsx3BBIakHSHi4QZEh+SMzKWV5hBbUEb9NbED6woJ2SEiRx1Bq23HR
	4z3I1O+S8mTcF1QdeAnSP4uwYi9Li1fbKO2RGRxNa6eYs6/YATyDC/YpO0Jkw2VsR0obLO
	lr25VFim5NLEQnXC2kYz7Q0P7zKCBH8=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BS5rJhZT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of mason@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=mason@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2671F62681;
	Tue,  8 Dec 2026 21:28:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BD221F00A18;
	Tue,  8 Dec 2026 21:28:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796765334;
	bh=rrsbTQsiR5rVBMbx0MneY2rLsiQDYHKvUGFNxAOV90I=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=BS5rJhZTWxDDy59VyFdirW3lscGu6UL3FAyApx9kLA6GXx/bg1fPL85i8FvJlVxIM
	 0eOY5usAtK9kVswgMW7qgnRiC4IdxTnsmwHiQsYadT3vFeGEB0iEpBnAZ+6TZPVsV1
	 IXvS0WOqhYPaC2GlpFOHOXCW8M35IDuQ9IWoYi+Jkh2vok3ZgfBbG887+CBKRS6p+U
	 0jp1selWDi8U0+MSRJMY7NMRTRKHEya27jKBPZoNneH/51mgeSuV6UnRRROxbtKFhN
	 IAGXhwKpoEs27rWicW2kn8qYXAsqgR3/Vgfi9lNQzFm+aIYKcOVsnioHL6Lh3d16p7
	 3OC+ajUfprUrw==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id D6963780043;
	Tue,  8 Dec 2026 16:28:53 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Tue, 08 Dec 2026 16:28:53 -0500
X-ME-Sender: <xms:lXYYa88llSzbq56Hj9Xg1KO5MCmawnOGwOZZYqciU-kqL9JGWX2pNg>
    <xme:lXYYa_jm2zOQmNn_7WhwmUB3LFCpMSP3ePAc9L5X8AL17e-beWTOcDxXPVdgxDYPT
    3iWrrezD0fPOpfW8c_BIj-V9rJSl75_tyojr0MBrh8NGs0UV88dOVs>
X-ME-Proxy-Cause: dmFkZTGTGvKXT5llskpu9+++uWaRiaHMh0+hzOKgs917Ia7xhr2i0cWJEcZ3ZJr/Bpjh6P
    u9teW/TBwxGGNeixBK4h/zMf+mFHfVqEQa6MW8Vt2yaeD40xjE06QFQULRwKKMB/SAHLw1
    7iM3WL1UPMuMZMfZbDqaE77V9Bpg4RcANN0MYkcBvokMVaacCafAM+mwV37DAg0JuRijsC
    mMMVcxLfc3WXyMWHTS5aFcNu6pdWSWZvewzR54tELNd8g7CrfnO2UkFx8QbKEGgSMnwHHh
    e2A1wcnjbeQFFKldj0/F8j+o/85psKRwObH0PHeAkuHPPAvEN+ZH8evOzv6Jq+8asH4tA6
    dDqvNOPxk1S4ESH1DMoXcrLUKr2qimr7ZF4ACFlrKfU0Rwg+muh3nVxwX+8PKLEWSaaIJj
    gPxiHcy4Crk2FaeagQgJGtVsT3j8xH0rvv8e45hPhi0ZI9t0EbDl5dR2pwGn3DtRZ0H3R3
    0zke065ehV8z5P9KVrrTvt2u2d4zg/jMlSElU9bEKbOscv1d7+6SuvPZ9zlVH9/ZctMgv5
    QFc+fZdX/xrtnROCjlZl0zyzqEvln23JquibwGFukIk/tq8VLy+o99CUtLwrrZ8l42nThG
    50aaUmnGnTbB+t4G5rQvtQ+xbbmt819mwjaJk3P6Brmx5YZXHPChKL6OlmFg
X-ME-Proxy: <xmx:lXYYazLUIt353aN5RYmbMDAH6Sz2zz2DTSxDJttz2FGVSuG3BQnzpw>
    <xmx:lXYYa35OBK5SPGgz3GuFXY-QwBXqwG4S39_JKrwRUCwQq-wvzYCsRw>
    <xmx:lXYYa0nPR8TlenMUR6k4noaTQtNGv8fllGZOA0J2TuZpGVTrV8BjHQ>
    <xmx:lXYYa0RuucET64gAkpj3PJFTPl_WRQlsDV11zev58pznkggi98jeIg>
    <xmx:lXYYa5hNh44gXPhk9-Ul4_3wgvn-5rwj66L-oLxM9iQrRtg9tgRhtX3f>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 8F522F60088; Tue,  8 Dec 2026 16:28:53 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: A62GmMU3vmcs
Date: Tue, 08 Dec 2026 16:28:33 -0500
From: "Chris Mason" <mason@kernel.org>
To: brauner@kernel.org, oleg@redhat.com, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: "Felix Kuehling" <Felix.Kuehling@amd.com>,
 "Rik van Riel" <riel@surriel.com>, amd-gfx@lists.freedesktop.org,
 akpm@linux-foundation.org, peterz@infradead.org, mingo@redhat.com,
 kees@kernel.org, tj@kernel.org, bsingharora@gmail.com, eddyz87@gmail.com,
 memxor@gmail.com, yonghong.song@linux.dev, martin.lau@linux.dev,
 song@kernel.org, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, jason.wessel@windriver.com, danielt@kernel.org,
 dianders@chromium.org, kgdb-bugreport@lists.sourceforge.net,
 sched-ext@lists.linux.dev, linux-mm@kvack.org
Message-Id: <20261208195337.14861-7-mason@kernel.org>
In-Reply-To: <20261208195337.14861-1-mason@kernel.org>
References: <20261208195337.14861-1-mason@kernel.org>
Subject: [PATCH bpf-next v4 6/7] bpf: add bpf_task_real_parent()
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Stat-Signature: crh3w9zfrpsch5mp3gkix3u84y48r788
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 86E05180003
X-HE-Tag: 1796765335-601974
X-HE-Meta: U2FsdGVkX1/ZtgzLsaamGWagqANJBAtr8cfRYBL0K7ENo3naPNBdBh9006iFlUq0slG1jCiGySiGvWkJuFPoALhJWkEzEGKmgpTBVD3L/ql51lbUepDZQfBLMQXFQC3522UVKBjBi5rIZTCbyzv75jkP1TwsXd29P5bGoORzPvqW4jM5QGbReMZOGh5IdY+Jlv9xee3O4NUheIt51wj3znu77mV1w02ka81BnVRdSkeU9Pe8kM0y9udzT4VjNa3QuzyIxxZAtiAHHZhosRgEVldDhbC6I3EsvLFp5Yx8/9erewUDgz8mNGnUvGH+3XwZvP5ytGgyy2ymfPOrz8WzOcjSFUzgotXB02eVqTeTCejMd9Y6O3ButWJbFxvTy+qWRMyhHofHmzwksuuJ5mFXwEhROo1CJsysD7LgsLmJhD0BVRw7A4rl9g9nxhBIyiPTS4lu+J4HZqVFA86sU0rkuI6Plr75t+drbLb4j12iO3CkClO+ZSr2qHU9NtgsLf4WSghyPgk8rL8h8zLn0DqJSJmjyvpnU5pry8ldqvHSXxWkSN3BcUE0rfcoCEBByLjRPiVyfxF/1GtB13y/8qQfgfa6czWQGRpKwERgvsHvpR3jHeVvPyBN8Sh5WPFKDkcIZRXsuqCEA05ltKn4uJFPM1qhWOiDSzg/7EHRbvUyLEGol0BVJNhmCGsPxn0KNTr09LFc80CQxH5YAv3ZhCSy5NbWm/QLxBuccnPZ4iM78mq8MofWW1GCnab4kzrtqDWZB6DhgnWkQ2dfjVw1H+sZMTPR3qMkDNYCcRSQDLaHm0Ge6Rkijuur/bmR48utlWvtnRHxURi+d9idevdQZoX1PBAv1ighieT+MqVSFFnqOyWxQ5XOtGWl9LOhiHDBJ9QL5oEGOE2B3c+dQTd8QQD2yFSEPzPheMkfO9CirBp2+OLY1vLfcxn8zACttVWjqIDbBEODv28VzNo8Wx9Erl5
 xpr/mOoH
 a5ru6IKlOz0Z5gZImSV4Mhnkj7Bx66O4CYUwz5F4TJ8R8l1BCIVc1dDQtF1LOclfrKKMgoAwShXHnIPyQCrCr8U84FXKss5A1PM6g4xl3Bvs2g/xThLHSGiXPw7LTk7kElvfVXgrzWQ4NZkxb6FfsRSmULj21XqfDJqt7AX6AzlSk1dUxt3Pf0KhUaKDq3JUcoCJ8mTlM5rg93TIm9CYN22CTmciHmzMoS1B1f+MMQuu6yFjeo9J6JucYBhybbZUPhRYTrskHBdqaOCFyUB/dZB0mJvpEawUlqB6mAHrA9yqaJ1nC3vRFdH+YQ8jbcTaFfhhscLCp3BsRM/YLxrXtWoXDxv7emJK2vXupaMT0ou/ic+WsMxIP6LWARyA4AKcMR+YxoUCdOOVh6e9IXPPRxcAwCINf28DOcoWH2dqojvGW8gcTOT027083QqMpwI4ApAso8NmvrnBpJ103ox07MnRBLZHjYzAxcNDHYBo4lYhr68vE0junRMUPg0r8lnBbZmYUz9XRicofoEB5ehmJB1y1WQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A task's real_parent can be a stale pointer once the task has been
reaped, or while it is still being forked. BPF programs that follow it
cause a use-after-free.

Add a kfunc that returns NULL instead, so that programs have a safe way
to get the parent. Nothing changes for programs that read real_parent
themselves.

The kfunc looks at rcu_users to see if fork has set the parent yet, so
copy_process() now sets that with a release.

Signed-off-by: Chris Mason <mason@kernel.org>
---
 kernel/bpf/helpers.c | 18 ++++++++++++++++++
 kernel/fork.c        |  4 +++-
 2 files changed, 21 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
index 1b88725ee2729..af452e8294938 100644
--- a/kernel/bpf/helpers.c
+++ b/kernel/bpf/helpers.c
@@ -3131,6 +3131,23 @@ __bpf_kfunc struct task_struct *bpf_task_from_pid(s32 pid)
 	return p;
 }
 
+/**
+ * bpf_task_real_parent - Get the parent of a task. This takes no reference, so
+ * the parent is only valid until the end of the program's RCU read-side critical
+ * section. NULL is returned if the task has been reaped, if fork hasn't set its
+ * parent yet, and for init_task.
+ * @p: The task whose parent is being returned.
+ */
+__bpf_kfunc struct task_struct *bpf_task_real_parent(struct task_struct *p)
+{
+	guard(rcu)();
+	/* copy_process() sets real_parent before rcu_users. */
+	if (!pid_alive(p) || !refcount_read(&p->rcu_users))
+		return NULL;
+	smp_acquire__after_ctrl_dep();
+	return rcu_dereference(p->real_parent);
+}
+
 /**
  * bpf_task_from_vpid - Find a struct task_struct from its vpid by looking it up
  * in the pid namespace of the current task. If a task is returned, it must
@@ -5455,6 +5472,7 @@ BTF_ID_FLAGS(func, bpf_call_rcu_tasks_trace, KF_IMPLICIT_ARGS)
 BTF_ID_FLAGS(func, bpf_dynptr_from_file)
 BTF_ID_FLAGS(func, bpf_dynptr_file_discard, KF_RELEASE)
 BTF_ID_FLAGS(func, bpf_timer_cancel_async)
+BTF_ID_FLAGS(func, bpf_task_real_parent, KF_RCU | KF_RCU_PROTECTED | KF_RET_NULL)
 BTF_KFUNCS_END(common_btf_ids)
 
 static const struct btf_kfunc_id_set common_kfunc_set = {
diff --git a/kernel/fork.c b/kernel/fork.c
index 23f1022189d67..005ac26662050 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -2523,8 +2523,10 @@ __latent_entropy struct task_struct *copy_process(
 	/*
 	 * One for the user space visible state that goes away when reaped.
 	 * One for the scheduler.
+	 *
+	 * The release pairs with bpf_task_real_parent().
 	 */
-	refcount_set(&p->rcu_users, 2);
+	refcount_set_release(&p->rcu_users, 2);
 
 	/*
 	 * Copy seccomp details explicitly here, in case they were changed


