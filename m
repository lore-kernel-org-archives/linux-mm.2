Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3C873606A686
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 21:46:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RYZ5t0c0
Received: by kanga.kvack.org (Postfix)
	id E970A6B05B4; Mon,  7 Dec 2026 16:46:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E48286B05B7; Mon,  7 Dec 2026 16:46:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D373F6B05D1; Mon,  7 Dec 2026 16:46:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id AC3BB6B05B4
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:46:48 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 38855A88E4
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:46:48 +0000 (UTC)
X-FDA: 85518522096.18.5E71594
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id 359F740013
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:46:46 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RYZ5t0c0;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of mason@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=mason@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796680006;
	b=2leAQMW94TzcfSyIHAlcw6YR3AWARC88vLLiCcobBatTd48U00vXiCVLaJQ86O6i4EH7aO
	ilKeg45Dqb93g8T2povOIdMYln4ZgGRwEw7zTpWyNGaFSyF3RG8IMS3YXvs+Fen9wlBe6X
	lXFS/+HdgR3MVeddc2WYIYOJUEz+FZg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796680006;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=68ElJKDtRq5s6gU/NfOfdPRDykXShyjIpr56kYRARtA=;
	b=XfpAi3fanYCphlR/ZGXh+Dk0ZmJueHTdvTdGyvzP9+xaQAXD06rTmSTUcrM/asuzS7AusO
	vvccj6e33iO7IrR1jhhUTZpXZmOluxEPrhfoG2ATmTHEsP0XShvw/kOPP/GQA5I4p/dWN3
	XQhO2LKLnumVuO1hhVffGBdawhwJPGQ=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RYZ5t0c0;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of mason@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=mason@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A152E60CA9;
	Mon,  7 Dec 2026 21:46:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5F921F0093B;
	Mon,  7 Dec 2026 21:46:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796680005;
	bh=68ElJKDtRq5s6gU/NfOfdPRDykXShyjIpr56kYRARtA=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=RYZ5t0c0VJdtkA6yRZGjbef/xrD/Pm8PDWGiIl+TgQuU3D51l//2NJXHPD1vng+rJ
	 8jLH2Mucj+iPo8P1qqYn/Fb35om7cI5eJHj7uHgeOTp2DXwjOeUIuzwYFJqGjtLK4c
	 UaUaQN9rIdw5EXajO2ca8U2tKHMzJVIt+fbRJUW5g4MAVJLxHkNZ1Hax/3gKifWCNK
	 967u9Wb0xeIVmhJMu17kdS1xNJo1agBfHGy3Udv385y/7Cy50qhMo6csHXQe27nIO8
	 UHlCJeVAbK1kwPzU4CvLHslkallWF2YMlGp/f6GshNNwOJu9hn9S+VtnF9mPtY1HvD
	 qnmhYwY5nMb/Q==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 7B657780043;
	Mon,  7 Dec 2026 16:46:44 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Mon, 07 Dec 2026 16:46:44 -0500
X-ME-Sender: <xms:RCkXawV2AsaL1jEOurA_zirNE0nLqlO8LINDCZPuutazTzIvWlwSWA>
    <xme:RCkXa_aRP4Od8K8a6XJBPDJXwuL01elURqCabLbX0ppQpgsAl8j04j7Xww2nBW8Uf
    B5qKI83TWx37igKxxrOV1iYtgAtgsTSea7tMY65-i8WkmZe_iG23dc>
X-ME-Proxy-Cause: dmFkZTFCbm54guxZr1FjKP+mPQ6wfhZ0uJ5UKpKjudc6fQUQDqKh2POLXuBxmOgQWYQA1m
    ZyOF5eMWLoW5nPKcoUNtlcFfgWvNaXDGpKolZE2UoNMGpzN2Ys8C5EWGV8MHc55V3TEtEX
    Fp/FkPV3v6QleN4Wc0ITt8f5uqEpHl7Elicz5ZszhbMKYHqzZBGqErHu96WfzAuS2UpsoT
    BzYJ8f1ZwgBS1Ub7aGHueVe/1bm/DnNrdEBBUyw4axe45jlWChWQ9oG2Wm8lXeAgyF7RoH
    Y/yZfikZoQXbvX97L7WPiGcGM4A0DZnSEB89j68hirVKGBzahS8EChssIbTvz7SnFrG+Cr
    yjsMB6vCEZNuDGHP3rFkLbFO2rLC9sq5lrTcoGnru8SWzacV3OALxKotafxi1+Ta0cd7Hq
    x2LDAR5S3kSqdhikvCvcBAyZh+9zgZb1/Uli0uBlNf1Zv8z5J8hjknwOHQ19HJQgvRR9KN
    85Jjhz4aV1VqF0ozP8toYLAFBGfnPMpSDUKUvdKhdJXRQ+0p6TdcdnK4lfVNZzRLvKsFEF
    Oj+6DOiZm9ccQuDIO6uAcWS78xPSfESKmquYN8HeQ1RyMMrLmu4jW8d/iBEHpSXCuIEga3
    jfI8Ir4KuyP9JNIsd8BDzLO+DFvKdXk4LHGL6LdtXEWiCxlde672ersf71SQ
X-ME-Proxy: <xmx:RCkXa3yDdMgCZA-gbVWyQTS7C3rEEhhMWsxCMME7gXySROQdkvCbTw>
    <xmx:RCkXa2-T0vMyV2GGuZrKt8JeRgY6rEP2ePr9pTLmmeouJBSefARvAA>
    <xmx:RCkXa3IWEXOG_fauWjeKv_6mqQoH9QmVtoDz_nmC8oAi4riWmqysBg>
    <xmx:RCkXay49W8DOC8uR823mniaZ9jKvc89cu2mgNu-NHS53f5vd9k9ENA>
    <xmx:RCkXa0vQS4EdNOsfzzpsRaq-AXM4yPatSMuIOeeDm53rH_gyXCHHukcZ>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 3822DF60088; Mon,  7 Dec 2026 16:46:44 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AIz4UmlSrrao
Date: Mon, 07 Dec 2026 16:46:23 -0500
From: "Chris Mason" <mason@kernel.org>
To: brauner@kernel.org, oleg@redhat.com, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: "Felix Kuehling" <Felix.Kuehling@amd.com>, amd-gfx@lists.freedesktop.org,
 akpm@linux-foundation.org, peterz@infradead.org, mingo@redhat.com,
 kees@kernel.org, tj@kernel.org, bsingharora@gmail.com, eddyz87@gmail.com,
 memxor@gmail.com, yonghong.song@linux.dev, martin.lau@linux.dev,
 song@kernel.org, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, jason.wessel@windriver.com, danielt@kernel.org,
 dianders@chromium.org, kgdb-bugreport@lists.sourceforge.net,
 sched-ext@lists.linux.dev, linux-mm@kvack.org, mason@kernel.org
Message-Id: <20261207195925.14861-2-mason@kernel.org>
In-Reply-To: <20261207195925.14861-1-mason@kernel.org>
References: <20261207195925.14861-1-mason@kernel.org>
Subject: [PATCH v3 1/7] bpf: don't let the task iterator reach freed tasks
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: eiccy3wbyfkquimu9ec53317zcqix16h
X-Rspamd-Queue-Id: 359F740013
X-HE-Tag: 1796680006-717911
X-HE-Meta: U2FsdGVkX18oXR/6TjWeorKPbR2w3JjUZhTy8TT0LivK/CLQBgcTyGt2kyYvMvXYD+4CqkiM7hxhNBThvRXZY5h4TgN/NiNNCJiIEI8g0WQtbfDgdd/Gs/tIKkruw7ZyIz0WcA1qNb5yWJvcFhDGqy36J2AVgjKTasAE/Umgx/By3nzpvAw0fXhJ0dsvpfZnvtjffaUyvW5GoqDNreaUptccEoGk74s327FtoEXLtkDLZRO1duNs6rSVlQBQ4s2YtqLPVlaGJv2Ximrc3Kw5vJa5TZ/Mm4oS/eGb9dQ2B4Q4xP8yKzUcY10XypsEQ6iP+a54rhrct8Hqru+P2bUyduGxOjjHRNlByTjv4dfV5UsGE4t7DbCJL9A8L9ir2lTf6HWdXUi/parIItd5G0C1kYpHqj/K49RwUUxnHesWWLH9JTkfaJ7dhMAnhr8DnYVaWLsKRqIpzieVcQRK0VFIR2S/eIt7dpqU+gyBULI5kzvHQ4NAcusARoqiNMxSYAHYc09Px95sDT/xOk+gqjsgP5R1dARB6Y/n/mOpX4Zd8ZvPd0yqx8GzJ+XA5PcAYAda9QFiujBTBxzlmIjvsfyfaQpgky3xuqE+r+SpYe9HD77UV8VeIsVDLr+VDYi6T5SDxespVssW6oqST6PaFMJb0PBf3eSvQ3/KBXJGfAhZ4QAX+rCM+Fipg8ASqg8V8tt2HYdK9BsSdBGmyxPDKUQiRfdSnyNNgmE527AzvrATNKybpCx/Tgv1uAZO+hhEQwQiIjmJqtUsuzSFsHQxX8ysrECZPFzH11D1eEfByUiOY9MbKAGZu4g1hiy0AY6YF2g/NVkxaxwyK3m0U+/GRq7AX/jg1RfKdpHWM8aEsrq/edg+neKhVFNGUaYayra8Zf3FC5kr7Vf5+y18p6wb4QTcLBnaNLIFnL2gY1WxTBp+pgqz+86et3HdbtEf/O2xIStH6ia/iI3/3YsqUpDDlDa
 b3lHDeIL
 S/7fAt4wdMroSrvu2nuVvko8dZcUONrSsV6GPKTDvLLOf0G1De3l3cdgBO72MyfjfmZev4DzZLeGuEmkcx+iyp3Ez1dCMrBT5Hi38V6k/kaR1Xy9Vaa59OSx75VxfepgF4NgVAMgZ4/43GU1us1uOi4IbaoSv7sIVfTbwHn9bvYeMUGWSD2lmmha4gbR69357RQ/dQquqFDMlEcwToj9vpj9acZZctBO5Ztf3Nl10GeWpqYVi2DdNq1H3Cd1hMLvYgKI20r7ikHRxlUe/rJETNTrmrPvAJWte0XJ79hssFfz+zDVJYr2Qx+TazF7vy89rMGxaA/Sa3pKo51sblqKz6+ghvyj432+j2TLOVhqE3JASFAvisDQ1IDMxEGuJPwSpI6XkB2o+mpG/iWqYp5UOobhMiiPDJGz3T+y2DBHDnFdl94/70+6Hf4LgG/hhCKDlEGK6Fvjp3KLzumBY22BeRXVOwf3Uj2kTRg9n5Ix0fN2aKe8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

BPF's open-coded task iterator causes a use-after-free if it starts at a
task that has been reaped.

bpf_iter_task_next() follows that task's thread_node. But nobody updates
it once the task is off the thread list, so the next thread may have
been freed. The same goes for a new task that isn't on the list yet: its
thread_node is a copy of the forking thread's.

The fix used here is to return only the threads that the process still
has, or only the task itself if it is still being forked.

Fixes: c68a78ffe2cb ("bpf: Introduce task open coded iterator kfuncs")
Signed-off-by: Chris Mason <mason@kernel.org>
---
 kernel/bpf/task_iter.c | 4 ++++
 kernel/fork.c          | 2 ++
 2 files changed, 6 insertions(+)

diff --git a/kernel/bpf/task_iter.c b/kernel/bpf/task_iter.c
index 2ee7b3b3c10be..8cead81be5867 100644
--- a/kernel/bpf/task_iter.c
+++ b/kernel/bpf/task_iter.c
@@ -1155,6 +1155,10 @@ __bpf_kfunc int bpf_iter_task_new(struct bpf_iter_task *it,
 	else
 		kit->task = &init_task;
 	kit->pos = kit->task;
+	/* The next thread of a released task can already be freed. */
+	if (!pid_alive(kit->task))
+		kit->pos = list_first_or_null_rcu(&kit->task->signal->thread_head,
+						  struct task_struct, thread_node);
 	kit->flags = flags;
 	return 0;
 }
diff --git a/kernel/fork.c b/kernel/fork.c
index 6d7ca36f26117..000afd2450fd2 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -968,6 +968,8 @@ static struct task_struct *dup_task_struct(struct task_struct *orig, int node)
 	tsk->task_frag.page = NULL;
 	tsk->wake_q.next = NULL;
 	tsk->worker_private = NULL;
+	/* __next_thread() returns NULL until the task is on the thread list. */
+	tsk->thread_node.next = &tsk->signal->thread_head;
 
 	kcov_task_init(tsk);
 	kmsan_task_create(tsk);


