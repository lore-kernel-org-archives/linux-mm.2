Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8FC3860A3827
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 23:32:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WiEhNwhK
Received: by kanga.kvack.org (Postfix)
	id 623616B06AA; Thu, 17 Dec 2026 18:32:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5ACAA6B06AB; Thu, 17 Dec 2026 18:32:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 475176B06AD; Thu, 17 Dec 2026 18:32:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 13AB46B06AA
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:32:30 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 467891A04D8
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:32:29 +0000 (UTC)
X-FDA: 85555076418.05.B349DE7
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	by imf15.hostedemail.com (Postfix) with ESMTP id 8E60DA0003
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:32:27 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=WiEhNwhK;
	spf=pass (imf15.hostedemail.com: domain of 3CnEkawcKCN0AF9QCNMFNNFKD.BNLKHMTW-LLJU9BJ.NQF@flex--bgardon.bounces.google.com designates 209.85.167.197 as permitted sender) smtp.mailfrom=3CnEkawcKCN0AF9QCNMFNNFKD.BNLKHMTW-LLJU9BJ.NQF@flex--bgardon.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797550347;
	b=cSFWBxXRHlyYehn0u8bxYQUluxHPA1Q0UBeUjlEfWlPLSsdfTmb026ffzu9WLv01VZ4kLc
	w3VVUCEt3HfttNVVLV0oMrEGwUVg3yzpuI2DXhHIFbydVakhkhzEClrybdjgcW4yy3j2yH
	1m4SnaLR+aEfqfjof3qtiIZDX2kYEpo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797550347;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Y83U5vloix3/eIFoeZM9zMa5M5Ax8M8E0fHgcoOwJqU=;
	b=3KsGVly4m7cMaDcPedwjtLLJxy3GISi/5iGW5t92HPOLffZJ+y7CurCWLfwCIoNNcLTKIj
	lI+Ruo1llLlYn90zyiKO6nsvCrXUWu+KGB9lZh5KaZpdRjSADlpUKglrhy2kpFSSJOfYzI
	f37wrj8XHYJpunOjei8s6+4wzJ/rurw=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=WiEhNwhK;
	spf=pass (imf15.hostedemail.com: domain of 3CnEkawcKCN0AF9QCNMFNNFKD.BNLKHMTW-LLJU9BJ.NQF@flex--bgardon.bounces.google.com designates 209.85.167.197 as permitted sender) smtp.mailfrom=3CnEkawcKCN0AF9QCNMFNNFKD.BNLKHMTW-LLJU9BJ.NQF@flex--bgardon.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4c7f887ac6bso1873052b6e.3
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:32:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550347; x=1798155147; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y83U5vloix3/eIFoeZM9zMa5M5Ax8M8E0fHgcoOwJqU=;
        b=WiEhNwhKkqY/F6iGbLJc7FZtsAdwy3Hhyg4nVNmtZ1GgJooMsCstcktKFcQ8kMgaxj
         RlRPm/0gdXUg/ocblQ4tCex/t17m+G+RJseLyijMUS0YMZ6Ep6z9q9CRcroDiGVrzDJn
         Mz2FoUCnnZVSfjyVaLM5iKeqi01e0iU2sJ25dhcpWN2BV0kLCse99cmI8gGvc769nifS
         KSDgJb11diLPfCFkGKqjOToqu0DtCQZS1J4x/x08QPA6X689em9cp+Afm5TQwvaWV5EG
         U/Q32YuowPL9/EqxJDYe28/m9/mTPd5JDeKNnR0Lh07s+qtVPxPqNLRQ3pLkV/sWZ2Iy
         61bQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550347; x=1798155147;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y83U5vloix3/eIFoeZM9zMa5M5Ax8M8E0fHgcoOwJqU=;
        b=cghr2h8PwwGeYmEdyNVR1+XZBbxAWpFV9aZgFgHR5UMpD/qKni26LgNgdIqrrwi1mv
         WKNbXVRxj3z6qjN4PU+ycB6U2arryXg89FyQFAMjw8dh57uUIL26qTH0KlaBesr9uLrv
         KhCGPi+sIn8Ftdp6QRAFSro6n4DaIj/8jyUiQ8oaSf+AWPL3LC+/sjgVFNscT9FSFyzO
         cixXRb0dLW9dxJOBMh1KgQyz0mBwhXetwv3xWemP4Q31N2KQqnIlFm6vbYim1vKJGszw
         hlI9UWAksaI11XAXPBffdagX/eTYIwbNTMjr/UqSXez6rFrDTMPomozGqsSJu0lDTR9P
         k/3A==
X-Forwarded-Encrypted: i=1; AL+hErEGwv2mgbaxaW8AtnSRWuqFim2d3/bEAFI8PGOZlG2AX9RyPbNjxsb5CbI58YSvMCADTjnZvlTDhg==@kvack.org
X-Gm-Message-State: AB4q+uFzDTPFSn07tNgrGuYtav9YSn4S36SEEZlqHuQCTgf597MhYB70
	mW17VOF3Xqd8OkYtqPv22LFN5owxClhDQHtJIMtot3AwjO4k8bqgww9N6FoWl0sdAhKRUzHoSmR
	+J32vWNNVrQ==
X-Received: from oigs27-n1.prod.google.com ([2002:a05:6808:68db:10b0:4f3:479c:2cd8])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:6713:b0:503:8f9d:f11a
 with SMTP id 5614622812f47-582716db06amr3074877b6e.29.1797550346502; Thu, 17
 Dec 2026 15:32:26 -0800 (PST)
Date: Thu, 17 Dec 2026 15:31:33 -0800
In-Reply-To: <cover.1797549893.git.bgardon@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <cover.1797549893.git.bgardon@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <1cf3734e49c7f41e7367467eb93b15cd5ee58775.1797549893.git.bgardon@google.com>
Subject: [PATCH bpf-next v6 04/36] bpf: allow CSS_TASK_ITER_WITH_DEAD in bpf_iter_css_task_new()
From: Ben Gardon <bgardon@google.com>
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Tejun Heo <tj@kernel.org>, Lian Wang <lianux.mm@gmail.com>
Cc: JP Kobryn <jp.kobryn@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, David Rientjes <rientjes@google.com>, 
	Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, Chris Down <chris@chrisdown.name>, 
	Peter Zijlstra <peterz@infradead.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	Ingo Molnar <mingo@redhat.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, 
	linux-mm@kvack.org, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ben Gardon <bgardon@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 8E60DA0003
X-Stat-Signature: nzgb6u17hz459r7r39y5944yeecaiyat
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797550347-568468
X-HE-Meta: U2FsdGVkX18Z2cvkNxlD2nmjtmSBmHi3GJKiWdX14FHnPQfF8+r/UmS7VRna6a/DibOBG8OOKYhPsnj04pjrjt0wgnLVSp3YS89EttCyDei32wScmJia3YRAWue/Vd0Utxk1dt88AGiUKEH/BEBNDB1DY2dvwH6N6/iMbOJ8KGVtzezKSAGv/HcTN1TLoRMScqulel9HhXY63ObVlDdR9ByC7QkiZlSmakK35Imc3Y4vdli7pwxvUxKBUGlRGTFTM2rhZhspveypa9sf7xI2G9wzODxp7tqtI3v4hk/V110h+ks0hg5FI8mc11yIWJ8GXfAoidmJjVTK+JLr3RoTi0OMwJh9F4i6zRw510HyQc2C57R0ucBHHw5F7mNkZ/O4oGHcV+TUBydRYBqBkn4yRKcRcnWbYaIwVzNqH4Gxn1XyYA0K0zG19s3hjNmsekSbT8dSuwfXx/depaoOMN98UkGTeWs24V1wFz6keyoHyCm0w0TzIls6Wou4zfwtiX3Qng8XbgguMdsjEW5dl760UwismLplLENS8YguuwbBDiLJPo8v3petWCXBKG15Af3v1204Qoi+V9sD9eBdCqjt1IKp1DntEOs9Qv0BNB1zSHHGKmc+joz1HlhNU3dyOkbaZiULqw4zyzt3suAHrjXgZR9KROiJhJzIHjhV/PoADCv5rbh+PYLn0pg/40lggg7zEgtbF5zqE8E3n3AYnQdiM7zfGYUXoU+eCi+P6eXw816EhawIarQa+sqygYb1CK88zcmIUVhTwCEqtGHn2JigxJFv1d4rU4aVoUULJIGJmali8ZbaTITXqz8Nyj8RDo8iVb+FrlO6tGIKQlS+Uxyykmde2E7pgCnr/qLr7sQcPMtYS9LzYCOAHs2WHeQB1HMLn1tr3eknjDdaThO226kMqE2F0hhoWWf1sGMI3xDgxR4p4wxbWsMsnh9wTuM0nIKsvsUqN4YJ6KQWgkw2uTO
 sCDqlPIa
 5wn9gQeKhxdzHfw8meCPFltXvm0axnasGUfeuGW0Ez+9V5U2BegySCWqzAoA4XdSMp+5gNH5W5D15tUIg7TDIxlN/ACvoXCKrRlyHZP5daPStS4Fde1AlHur0JHbTEMMwTzPSI1KBuk11FGuxIZRsH/I4stDhA0WCBz1TUjWl8w6fdTBtQY/V756QZzod8DlDag1vU+Usn2xbz7HT2lad27h8+PoJp2YgnarcYM86C/BxYMq1hEeV9SpC5AfVN0cmhyZ8ZGRCnioA/qBd1pl8lwL5OzwuIyiRQ2NOtoObwOAgQIPK+RThqhlx8sX5zJHjWEB6c6aAmTENJ+IqsLulDV3qLOa56scIVxYxQyfqnJIL2G1OXbqDsQ6szqGRoDgTcJEahp0g5ZS05G43r+h1S+qprRGLLn5AOTZiV+mLWb7ttDrLkNGVb8NQovh7fyk1ZU41MGPK0ezE6Ohw8NAS2mMfS+ADDzXZKalBUFHY/NeEhJZSpOj5Rn8VMsiAO6hCkVY+Wm6SX4MhR0Yz6JZzhj275GWd1BQNt42JPyiBIDbyXI7NgX/FDSIkSLxMNbdzB3rhVY7+smqrz6dg2qLc7T53Tj/73ARL/s7IWweR0CP/5PGfEAK6FP1DWtbICv/XxGQhqO6eoJ7ovMwJVyltVEJzDIjLTy15vHkvpAsliul9Sc5e6/y+ZfMX7pb9udQ2CE0hKeKmbRKetRIfZ+O9CVe6oSGaZbRh7lGkRP3PgTajJmz00WkRmMoRUJ4+JQTJ3/KO1mhDEhPQLKhs2LEvVWm/+mERxNEzX+eqY6ta0FITYmETwBe8LtnlRN+WpjMuv3XSgf0KAE33VA1O0D5Y2Zied+9Krm46ss/Nap9gl8ZrFVszDCj+UPpN1V5cvYokZK9wuPsjhxnytwk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Allow BPF css_task iterators to pass CSS_TASK_ITER_WITH_DEAD. Policies,
such as BPF OOM handlers, can observe PF_EXITING tasks with
signal->live == 0, when checking whether a cgroup already has an
exiting OOM victim in exit_mm(). This matches mem_cgroup_scan_tasks().
Also reorganize the flag validation to make the additional flag handling
a bit easier to understand.

Signed-off-by: Ben Gardon <bgardon@google.com>
---
v5 -> v6:
- New patch allowing CSS_TASK_ITER_WITH_DEAD in
  bpf_iter_css_task_new() and simplifying flag validation.
---
 kernel/bpf/task_iter.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/kernel/bpf/task_iter.c b/kernel/bpf/task_iter.c
index 89661d74df92..ccd2f08efd97 100644
--- a/kernel/bpf/task_iter.c
+++ b/kernel/bpf/task_iter.c
@@ -1083,14 +1083,14 @@ __bpf_kfunc int bpf_iter_css_task_new(struct bpf_iter_css_task *it,
 	BUILD_BUG_ON(__alignof__(struct bpf_iter_css_task_kern) !=
 					__alignof__(struct bpf_iter_css_task));
 	kit->css_it = NULL;
-	switch (flags) {
-	case CSS_TASK_ITER_PROCS | CSS_TASK_ITER_THREADED:
-	case CSS_TASK_ITER_PROCS:
-	case 0:
-		break;
-	default:
+	/* Check only valid flags were passed */
+	if (flags & ~(CSS_TASK_ITER_PROCS | CSS_TASK_ITER_THREADED |
+		      CSS_TASK_ITER_WITH_DEAD))
+		return -EINVAL;
+
+	/* CSS_TASK_ITER_THREADED should not be set without CSS_TASK_ITER_PROCS */
+	if ((flags & CSS_TASK_ITER_THREADED) && !(flags & CSS_TASK_ITER_PROCS))
 		return -EINVAL;
-	}
 
 	kit->css_it = bpf_mem_alloc(&bpf_global_ma, sizeof(struct css_task_iter));
 	if (!kit->css_it)
-- 
2.98.0.rc1.299.g237ac43ce3-goog


