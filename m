Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C10D0606A323
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 23:34:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ECkJrNqr
Received: by kanga.kvack.org (Postfix)
	id 476546B0616; Thu, 17 Dec 2026 18:32:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 428696B0623; Thu, 17 Dec 2026 18:32:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 279606B0624; Thu, 17 Dec 2026 18:32:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 6F8A56B0616
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:32:54 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 9C768C0269
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:32:45 +0000 (UTC)
X-FDA: 85555077090.25.99C4D34
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	by imf21.hostedemail.com (Postfix) with ESMTP id CF2351C0016
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:32:43 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=ECkJrNqr;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf21.hostedemail.com: domain of 3GnEkawcKCO0QVPgSdcVddVaT.RdbaXcjm-bbZkPRZ.dgV@flex--bgardon.bounces.google.com designates 209.85.210.69 as permitted sender) smtp.mailfrom=3GnEkawcKCO0QVPgSdcVddVaT.RdbaXcjm-bbZkPRZ.dgV@flex--bgardon.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797550363;
	b=6UriYhH3FxwcGf34oYqRhUhH0/GXztsI9NEm+fEdJPzIHmlKnnFZ4Js+M+k+9Df9oZGHJ4
	RQSHEHxQEzA9n2x38KjgVsZKqjHgRmPoqxiTPNCGLmgzvtKluc6cgxIok2nQ0WuqLZyB7B
	4g6yTDtJGHesg99ZCzx9kX+diXjgqNg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797550363;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uOfy5Ty/lVspzBZYsge7WXoiVz5w65Kq+p14GAdD+z0=;
	b=XIZP9U2UbgYnNBQwwURUwriRzTscXCKo2I0NqY0uaj3fTLhA4xSggfl/Q4OzkvWoU/R10S
	hcpXIpPeV5b2Yh2O+I927VXYAJFX9pQ68CbpaOW46cWSxp1b7a0OF1SR5NytoUa7tkuLqu
	3NT0u3wf5yok6hPR3ymPvL9ILuh7c+c=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=ECkJrNqr;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf21.hostedemail.com: domain of 3GnEkawcKCO0QVPgSdcVddVaT.RdbaXcjm-bbZkPRZ.dgV@flex--bgardon.bounces.google.com designates 209.85.210.69 as permitted sender) smtp.mailfrom=3GnEkawcKCO0QVPgSdcVddVaT.RdbaXcjm-bbZkPRZ.dgV@flex--bgardon.bounces.google.com
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-866122ebdacso1531806a34.3
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:32:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550363; x=1798155163; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uOfy5Ty/lVspzBZYsge7WXoiVz5w65Kq+p14GAdD+z0=;
        b=ECkJrNqrm77lTxGS3Nq952dDE0wNIN2973WGMpe6fZYPTyNy5zXtqDJpjkHakHEeQW
         PBHjJpY59BKfZpu1dbVB4lpUI3Mksetb72fLu5+efo+VbG2xvlC/sSmWWhAq7Bfpc2Cd
         ZLfpl2brP1kezZRxbUOuWrOJoqgjRuhkQ9VhgPoFHBCp6z1TqOVA/roDwoxDqyJ6Q7pE
         FgiJhJKEFwK0/nioY3KylPWEqmYTWyhJUOpTz6mzq64nHN7NB/Rg/8yUEfPesAI3UpNZ
         Wh6aNul/02XhKlUm3nauLrX/j97HbxiNEBgB8hxv0VK0Au/zsFjdKWgQ0+Bm6wa7gV7v
         TiDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550363; x=1798155163;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uOfy5Ty/lVspzBZYsge7WXoiVz5w65Kq+p14GAdD+z0=;
        b=vwqJzgLC6NR54dXNuBNcamGZVtAvU/gp6sdJU81mAtz0SMpGmzOxAOZseBwES6hKW4
         uIxocZzJpAZfUSb4mL/8wi8LGt/F9Ur/frW1G2G7ttBTH4SdESK9E642N9C31LC0M/2L
         78me419hE3UagO0zUnwA4VUqhx/cqBSgCIcg5BMNVvX4wFn++IFOEt1ZpORGuWHnk3AF
         +zUL82wEe9VHrkKbX4nAbSfwbchxLbvUUt6Iw3L8MSTfNx4Ny9PBpQPfWCfr1bLMvC/U
         SaGM2R/StR+x8RFqorcfruB7s003ZJx2/o8yclZux6S/DP/ppJxiHch+YKofxDLaG1eA
         NrZA==
X-Forwarded-Encrypted: i=1; AL+hErFYpHC43hCRlu3z5g3hR+jMiczb72+WSJh2grLpbaorQABJsSIApAiP6YxKvn7NeD06Ana8n9XyhQ==@kvack.org
X-Gm-Message-State: AB4q+uERfLI4PfKnUXeKSEohMdtD80omAyvkBfSxmDMUTQr8Uf3vfk3C
	DdQFddFHsinWwnEb0SfRZlWRsxoeN052J/GXBUk5RsxfixeiltwqL64oHwF2ZE6yNT/gdAkLvPg
	bUJVMfc5UMA==
X-Received: from iljp3.prod.google.com ([2002:a05:6e02:1043:b0:54f:e642:a697])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1b2c:b0:580:34f2:7f65
 with SMTP id 5614622812f47-582737e9d14mr2570915b6e.51.1797550362702; Thu, 17
 Dec 2026 15:32:42 -0800 (PST)
Date: Thu, 17 Dec 2026 15:31:46 -0800
In-Reply-To: <cover.1797549893.git.bgardon@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <cover.1797549893.git.bgardon@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <07e0e05052387c6c0111d0d747e13a539e489dbb.1797549893.git.bgardon@google.com>
Subject: [PATCH bpf-next v6 17/36] mm, bpf: introduce bpf_out_of_memory() BPF kfunc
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
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: CF2351C0016
X-Stat-Signature: 6c6qromcgjdjiomu6bddgf4kqmbgxm49
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797550363-552437
X-HE-Meta: U2FsdGVkX1/6ImPL6x/5zAlyOGPwoZAwELBkGTkTX7lYsxI7BRTy0tHmoq32xU3QXw0yTVRrEURm8OVLGAKacVWMUp8R+cDxiJxlwcJUEBNPkk7M4W2A52xG6pqbvrPl3s0rNWZQh/A6mNdKhyA6aSuE1hu7Tv+46sKL4a3Z17AvJ6fBc2ilOs7ite1lEV5d8d501PNjW6tO5m8IShdRVx1cX4hPgtT7BenO10urE/ZgMPTEc3upNJBT/9DPkCMwvKSJPJjVMyn1TCZjqvBte5o89R1fjwtEL0Gzh45qXMDwkbhJ5vdHseVh193BUTRUROpFtKQhS6Id5EN3pi/babGensKEjbwIq6RcJVithqQQLQGi1cgklwqVMhQOKE21Hk5H1suMVQFNNjwD5EsqinwpWGRvO61hJ58xXm9qgL4annAN8DMSjI41o9QYBxdqgbUbU0CuSVDillOjGX6lWr7Gy4CK8NSFBcOkONzVzST3H2+rfAc/7jYt+8OLiycgEIqb7WkC2++dmayNE77coQ7t+aHuDBdAFCKChUaKnLyFwCG7BTwzk4XD5gXv9JGR+3/fzl1I7LOB0Q/ENZM7UMHDzUsv4QIYSMpU1r5RQ4/YZhnVYM2QTPMGNRHK+zKpZ30fm+VmgHzp0czTGUOrc0SZFgUkqfT7zexRr8y5GoxHh7aMHXC09RuN6jJSlewvdU2LIVSzlNXaZMeyZrW99V1K/mXUgA+T9IyLjExgBQKZ8HVh9BnwqVHoUNGI48pzU5bQaAFFHUp/Ip9nBSv3u6uFcDWGc7coQR+DTI/hiuJdHf0ly1taZpqA+ncWS4cI6vLpsWN4C0+8m5EZw//MYOjS8fIzgOVkePS+VQV+Cz+g8katSTm6SiB1BAdgsQTo2AAur54TDr+HmDPzP95eSXRKeIJLLmOGfBtAv3g/G3+b8v74u42ch3yh3unq3CdLP4XFjfy2V/1cY2vb17z
 DcnKeZ0Q
 9kleNqS80LEIkDP2RYhoYrSW5ooSwIxmWPgNjRlrt/A95kzGw0uvOvqqAJGu3xt/osw/tu9S6l1tq1KgkkPBM1e+UJu8yc1q5Ps//Vocc0xWpqlyNrUPA5zjHVEMUNxYWghpBa7vZBOD+19IyEReSu377TGWffp+uM+w7MZCDd5hDDE/dEDsEKtsI59HKfeiXXtEQ0r0td2kLnIOpQqZ4xgJ1m2broefb9t1ELLVQSBUhTX1Ma3Z9m3dsGKnec7GlH2H5MmZHgvsnhe1OyGCbDqJm+kbYYk6wyu57+A17Gy/EyNpp528kNLH03YrsKgFtRkHmtPZx36gLod7Z9M36/6p5Okn8R7p8Q5iX+/P45R1QaWe5dIIDzAAaqB6LN0c45To+UnC88+EGtV1QXPUKoOtZmZxVfsaMMKysECpDvj7Ly3CH52r88SvOIhmAy9kF9FDOOKmVGZKwDpVnIGLc8iI+yI2P6RhxczRgks9d+tCcc2HEzAHaTe4oEX49DYwqaq/aqW0GDRhqdhZkEdASd3CRqw4DW8/9dGZiwhBHtMpT4GnunAJy1wprdrJgBCTfn7NqT2cDlssAvgtstYlhnX94zYK8NLazeWsgjVh/GcP2PXIeHw7DEmdU2DWxqbB8ewCCHuD3fzsUc3v7wsTu2gbJFu8K5vkoP61DyQLw7oPz01lRFu3s671I29htKPQgciWy290LzOTLfKAF9dU2oocr6UYpX++dFy/Vz65tVpkIETcv+77cVskHtKKw8yqdiB5d+bjpqVRkSSkqqfU7AIojItvUQ482M0pJF08NwbXVCngYJ6MuzpJlbmycHdIpjTgQAC+GGOjWmUTmQiFdF5P7KlUtiOHwf6FM2J3BGD0OUXlyM/kV0cQKuVWoTE345h4rpSR5ei+l6iK7ONm0OqYd5YyLiWOPVCtIsrOtP6tS/BI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Roman Gushchin <roman.gushchin@linux.dev>

Introduce bpf_out_of_memory() to allow BPF programs to declare an
OOM proactively.

BPF-declared OOMs are marked via oc->bpf_declared so they do not panic the
kernel when no killable tasks remain or panic_on_oom is set, skip
sysctl_oom_kill_allocating_task, task_will_free_mem(current), and
oom_cpuset_eligible(), and suppress dump_header() noise.

Registered directly on BPF_PROG_TYPE_SYSCALL with a CAP_SYS_ADMIN kfunc
filter (extended to PSI tracepoints later in the series) so CAP_BPF-only
programs cannot SIGKILL arbitrary host tasks and bpf_oom_ops or arbitrary
tracing/LSM hooks cannot deadlock on oom_lock.

Signed-off-by: Roman Gushchin <roman.gushchin@linux.dev>
Co-developed-by: Ben Gardon <bgardon@google.com>
Signed-off-by: Ben Gardon <bgardon@google.com>
---
v5 -> v6:
- Re-merged into the unified series and updated commit message for the
  CAP_SYS_ADMIN kfunc filter and dump_header() suppression.

v4 -> v5:
- Restrict bpf_out_of_memory() via a CAP_SYS_ADMIN kfunc filter so
  CAP_BPF-only BPF_PROG_TYPE_SYSCALL programs cannot SIGKILL arbitrary
  host tasks.
- Reject cgroup v1 memcgs with oom_kill_disable set
  (mem_cgroup_oom_kill_disabled()) with -EINVAL.
- Skip task_will_free_mem(current), oom_cpuset_eligible(), and
  dump_header() when is_bpf_declared_oom(oc) is set.

v3 -> v4:
- Registered directly on BPF_PROG_TYPE_SYSCALL instead of
  BPF_PROG_TYPE_UNSPEC.
- Moved BPF_OOM_FLAGS_ALL outside BTF-exported enum bpf_oom_flags.
- Added oc->bpf_declared guard against panic() and
  sysctl_oom_kill_allocating_task, clamped oc->totalpages in
  constrained_alloc(), normalized root_mem_cgroup to NULL, rejected
  dying memcgs, and accounted MEMCG_OOM.

v3: https://lore.kernel.org/all/20260127024421.494929-10-roman.gushchin@linux.dev/
---
 include/linux/memcontrol.h |  16 +++++
 include/linux/oom.h        |  19 ++++++
 mm/oom_kill.c              | 125 +++++++++++++++++++++++++++++++++----
 3 files changed, 148 insertions(+), 12 deletions(-)

diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
index bc30d7baecd7..234da9b472fd 100644
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ -545,6 +545,16 @@ static inline bool mem_cgroup_is_root(const struct mem_cgroup *memcg)
 	return (memcg == root_mem_cgroup);
 }
 
+static inline bool
+mem_cgroup_oom_kill_disabled(const struct mem_cgroup *memcg)
+{
+#ifdef CONFIG_MEMCG_V1
+	return READ_ONCE(memcg->oom_kill_disable);
+#else
+	return false;
+#endif
+}
+
 /**
  * mem_cgroup_shrink_is_root - is this a global or root-memcg shrink invocation?
  * @sc: shrink_control describing the current shrinker call
@@ -1143,6 +1153,12 @@ static inline bool mem_cgroup_is_root(const struct mem_cgroup *memcg)
 	return true;
 }
 
+static inline bool
+mem_cgroup_oom_kill_disabled(const struct mem_cgroup *memcg)
+{
+	return false;
+}
+
 static inline bool mem_cgroup_shrink_is_root(const struct shrink_control *sc)
 {
 	return true;
diff --git a/include/linux/oom.h b/include/linux/oom.h
index ca3192c42533..168b64dfb6ad 100644
--- a/include/linux/oom.h
+++ b/include/linux/oom.h
@@ -14,6 +14,12 @@ struct notifier_block;
 struct mem_cgroup;
 struct task_struct;
 
+enum bpf_oom_flags {
+	BPF_OOM_FLAGS_WAIT_ON_OOM_LOCK = BIT(0),
+};
+
+#define BPF_OOM_FLAGS_ALL	BPF_OOM_FLAGS_WAIT_ON_OOM_LOCK
+
 enum oom_constraint {
 	CONSTRAINT_NONE,
 	CONSTRAINT_CPUSET,
@@ -55,6 +61,9 @@ struct oom_control {
 #if defined(CONFIG_CGROUP_BPF) && defined(CONFIG_MEMCG)
 	/* Active BPF OOM handler name */
 	const char *bpf_handler_name;
+
+	/* Declared via BPF outside an allocation failure */
+	bool bpf_declared;
 #endif
 };
 
@@ -63,11 +72,21 @@ static inline const char *oom_handler_name(const struct oom_control *oc)
 {
 	return oc->bpf_handler_name;
 }
+
+static inline bool is_bpf_declared_oom(const struct oom_control *oc)
+{
+	return oc->bpf_declared;
+}
 #else
 static inline const char *oom_handler_name(const struct oom_control *oc)
 {
 	return NULL;
 }
+
+static inline bool is_bpf_declared_oom(const struct oom_control *oc)
+{
+	return false;
+}
 #endif
 
 extern struct mutex oom_lock;
diff --git a/mm/oom_kill.c b/mm/oom_kill.c
index a3075412a78b..70e6e56bb2fa 100644
--- a/mm/oom_kill.c
+++ b/mm/oom_kill.c
@@ -308,7 +308,8 @@ static int oom_evaluate_task(struct task_struct *task, void *arg)
 		goto next;
 
 	/* p may not have freeable memory in nodemask */
-	if (!is_memcg_oom(oc) && !oom_cpuset_eligible(task, oc))
+	if (!is_memcg_oom(oc) && !is_bpf_declared_oom(oc) &&
+	    !oom_cpuset_eligible(task, oc))
 		goto next;
 
 	/*
@@ -1026,7 +1027,8 @@ static void oom_kill_process(struct oom_control *oc, const char *message)
 	task_unlock(victim);
 
 	if (__ratelimit(&oom_rs)) {
-		dump_header(oc);
+		if (!is_bpf_declared_oom(oc))
+			dump_header(oc);
 		dump_oom_victim(oc, victim);
 	}
 
@@ -1067,8 +1069,8 @@ static void check_panic_on_oom(struct oom_control *oc)
 		if (oc->constraint != CONSTRAINT_NONE)
 			return;
 	}
-	/* Do not panic for oom kills triggered by sysrq */
-	if (is_sysrq_oom(oc))
+	/* Do not panic for oom kills triggered by sysrq or BPF */
+	if (is_sysrq_oom(oc) || is_bpf_declared_oom(oc))
 		return;
 	dump_header(oc);
 	panic("Out of memory: %s panic_on_oom is enabled\n",
@@ -1105,7 +1107,7 @@ bool out_of_memory(struct oom_control *oc)
 	if (oom_killer_disabled)
 		return false;
 
-	if (!is_memcg_oom(oc)) {
+	if (!is_memcg_oom(oc) && !is_bpf_declared_oom(oc)) {
 		blocking_notifier_call_chain(&oom_notify_list, 0, &freed);
 		if (freed > 0 && !is_sysrq_oom(oc))
 			/* Got some memory back in the last second. */
@@ -1117,7 +1119,7 @@ bool out_of_memory(struct oom_control *oc)
 	 * select it.  The goal is to allow it to allocate so that it may
 	 * quickly exit and free its memory.
 	 */
-	if (task_will_free_mem(current)) {
+	if (!is_bpf_declared_oom(oc) && task_will_free_mem(current)) {
 		mark_oom_victim(current);
 		queue_oom_reaper(current);
 		return true;
@@ -1140,7 +1142,8 @@ bool out_of_memory(struct oom_control *oc)
 		oc->nodemask = NULL;
 	check_panic_on_oom(oc);
 
-	if (!is_memcg_oom(oc) && sysctl_oom_kill_allocating_task &&
+	if (!is_memcg_oom(oc) && !is_bpf_declared_oom(oc) &&
+	    sysctl_oom_kill_allocating_task &&
 	    current->mm && !oom_unkillable_task(current) &&
 	    oom_cpuset_eligible(current, oc) &&
 	    current->signal->oom_score_adj != OOM_SCORE_ADJ_MIN) {
@@ -1160,14 +1163,16 @@ bool out_of_memory(struct oom_control *oc)
 	select_bad_process(oc);
 	/* Found nothing?!?! */
 	if (!oc->chosen) {
-		dump_header(oc);
+		if (!is_bpf_declared_oom(oc))
+			dump_header(oc);
 		pr_warn("Out of memory and no killable processes...\n");
 		/*
 		 * If we got here due to an actual allocation at the
 		 * system level, we cannot survive this and will enter
 		 * an endless loop in the allocator. Bail out now.
 		 */
-		if (!is_sysrq_oom(oc) && !is_memcg_oom(oc))
+		if (!is_sysrq_oom(oc) && !is_memcg_oom(oc) &&
+		    !is_bpf_declared_oom(oc))
 			panic("System is deadlocked on memory\n");
 	}
 	if (oc->chosen && oc->chosen != (void *)-1UL)
@@ -1331,6 +1336,71 @@ __bpf_kfunc int bpf_oom_kill_process(struct oom_control *oc,
 	return 0;
 }
 
+/**
+ * bpf_out_of_memory() - Declare an OOM condition and invoke OOM handling
+ * @memcg__nullable: target memory cgroup, or NULL for system-wide OOM
+ * @order: allocation page order (0..MAX_PAGE_ORDER), passed through to
+ *         bpf_oom_ops handlers as a memory-reclaim size hint
+ * @flags: bitmask of &enum bpf_oom_flags
+ *
+ * Synchronizes on oom_lock: waits (interruptible by fatal signals) when
+ * BPF_OOM_FLAGS_WAIT_ON_OOM_LOCK is set, or returns -EBUSY immediately if
+ * oom_lock is contended. Root @memcg__nullable is normalized to NULL
+ * (system-wide OOM); dying memory cgroups are rejected with -EINVAL.
+ *
+ * Return: 1 if forward progress was made, 0 if not, or a negative errno on
+ * failure.
+ */
+__bpf_kfunc int bpf_out_of_memory(struct mem_cgroup *memcg__nullable,
+				  int order, u64 flags)
+{
+	struct oom_control oc = {
+		.gfp_mask = GFP_KERNEL,
+		.order = order,
+		.memcg = memcg__nullable,
+		.bpf_declared = true,
+	};
+	int ret;
+
+	if (flags & ~BPF_OOM_FLAGS_ALL)
+		return -EINVAL;
+
+	/*
+	 * Keep order so callers can signal a higher-order memory need to
+	 * reactive bpf_oom_ops handlers (or exercise high-order OOM policies).
+	 */
+	if (oc.order < 0 || oc.order > MAX_PAGE_ORDER)
+		return -EINVAL;
+
+	/*
+	 * is_memcg_oom() tests oc.memcg != NULL, so normalize root to NULL to
+	 * run system-wide OOM handling and avoid recording MEMCG_OOM or
+	 * consulting mem_cgroup_get_max() on the root cgroup.
+	 */
+	if (oc.memcg && mem_cgroup_is_root(oc.memcg))
+		oc.memcg = NULL;
+
+	if (oc.memcg && (memcg_is_dying(oc.memcg) ||
+			 mem_cgroup_oom_kill_disabled(oc.memcg)))
+		return -EINVAL;
+
+	if (flags & BPF_OOM_FLAGS_WAIT_ON_OOM_LOCK) {
+		ret = mutex_lock_killable(&oom_lock);
+		if (ret)
+			return ret;
+	} else if (!mutex_trylock(&oom_lock)) {
+		return -EBUSY;
+	}
+
+	if (oc.memcg)
+		memcg_memory_event(oc.memcg, MEMCG_OOM);
+
+	ret = out_of_memory(&oc);
+
+	mutex_unlock(&oom_lock);
+	return ret;
+}
+
 __bpf_kfunc_end_defs();
 
 BTF_KFUNCS_START(bpf_oom_kfuncs)
@@ -1358,16 +1428,47 @@ static const struct btf_kfunc_id_set bpf_oom_kfunc_set = {
 	.filter		= bpf_oom_kfunc_filter,
 };
 
+BTF_KFUNCS_START(bpf_declare_oom_kfuncs)
+BTF_ID_FLAGS(func, bpf_out_of_memory, KF_SLEEPABLE)
+BTF_KFUNCS_END(bpf_declare_oom_kfuncs)
+
+static int bpf_declare_oom_syscall_filter(const struct bpf_prog *prog,
+					  u32 kfunc_id)
+{
+	if (!btf_id_set8_contains(&bpf_declare_oom_kfuncs, kfunc_id))
+		return 0;
+
+	if (!capable(CAP_SYS_ADMIN))
+		return -EPERM;
+
+	return 0;
+}
+
+static const struct btf_kfunc_id_set bpf_declare_oom_syscall_kfunc_set = {
+	.owner		= THIS_MODULE,
+	.set		= &bpf_declare_oom_kfuncs,
+	.filter		= bpf_declare_oom_syscall_filter,
+};
+
 static int __init bpf_oom_init(void)
 {
 	int err;
 
 	err = register_btf_kfunc_id_set(BPF_PROG_TYPE_STRUCT_OPS,
 					&bpf_oom_kfunc_set);
-	if (err)
-		pr_warn("error while registering bpf oom kfuncs: %d\n", err);
+	if (err) {
+		pr_warn("error while registering struct_ops bpf oom kfuncs: %d\n", err);
+		return err;
+	}
 
-	return err;
+	err = register_btf_kfunc_id_set(BPF_PROG_TYPE_SYSCALL,
+					&bpf_declare_oom_syscall_kfunc_set);
+	if (err) {
+		pr_warn("error while registering syscall bpf oom kfuncs: %d\n", err);
+		return err;
+	}
+
+	return 0;
 }
 late_initcall(bpf_oom_init);
 
-- 
2.98.0.rc1.299.g237ac43ce3-goog


