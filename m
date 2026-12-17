Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 91C9C606A686
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 23:32:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=R6nQbHix
Received: by kanga.kvack.org (Postfix)
	id C3DE06B05FD; Thu, 17 Dec 2026 18:32:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BEECF6B0600; Thu, 17 Dec 2026 18:32:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A8EDB6B0602; Thu, 17 Dec 2026 18:32:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1EF786B05FD
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:32:31 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 97D15A800F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:32:30 +0000 (UTC)
X-FDA: 85555076460.18.299B4DE
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	by imf16.hostedemail.com (Postfix) with ESMTP id D061218000D
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:32:28 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=R6nQbHix;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf16.hostedemail.com: domain of 3C3EkawcKCN4BGARDONGOOGLE.COMLINUX-MMKVACK.ORG@flex--bgardon.bounces.google.com designates 209.85.210.69 as permitted sender) smtp.mailfrom=3C3EkawcKCN4BGARDONGOOGLE.COMLINUX-MMKVACK.ORG@flex--bgardon.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797550348;
	b=rlnurPi2BJh73OTg6yuXUjn4mrji3JHuszjd8L5jCjsGMpLfSv+53k8ooQvT1vmXphz1Oh
	iMOuYXr34nJlv6u4Xf4tIdyzcDcz7nqpK63F8Iq48qF531IK9pc38f8HrR9slKE04kW81v
	FaNYqHhi6VFtR6QbU6vqIAsjFV2GFGA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797550348;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZJ1yrZFlHLaj4uVU8dF2NkBVvWm8c+sHeFRHBS3weFw=;
	b=CXpjWZHeiYIfe6YgrvxfXZdMK5suzz7800upNwLzBrQDeaSyzXAJep8NB2XxNcu/8WDuEy
	LwdAThBXdTrHdpsRI5SE3a5D1yQPoQqrkuSlJCw+hAO6F6m5EY+4SPOf2fVK4UKjVThMpr
	vgJmmp2xYhW51ldf5BVBviyCizaEV8M=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=R6nQbHix;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf16.hostedemail.com: domain of 3C3EkawcKCN4BGARDONGOOGLE.COMLINUX-MMKVACK.ORG@flex--bgardon.bounces.google.com designates 209.85.210.69 as permitted sender) smtp.mailfrom=3C3EkawcKCN4BGARDONGOOGLE.COMLINUX-MMKVACK.ORG@flex--bgardon.bounces.google.com
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-8662968e4f6so1664044a34.1
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:32:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550348; x=1798155148; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZJ1yrZFlHLaj4uVU8dF2NkBVvWm8c+sHeFRHBS3weFw=;
        b=R6nQbHixJfeVvId3qBKHhJFeng4Z/ORXHmLfH/glva8AjT3GWN8yEH7WagPj3eL5Wk
         dxWXRK96A+0yMPfRydJ23Gsyivn7GAnKBLAmgdKVmgDUCOF9xzzLuVx+e0RxW4CSo91A
         Mrg7MD36zMd72KuGOlzIzG0wjMrUW1iFtsqOnkbDzggFMGl9SfeyTsKU1qM2l815JL5S
         kzuTiA/MMLq2LY45p/aZYqkSXZTuKTXAnS0lY/G7dFQpoOdppM7d/dGtxz7Zels1Uq5U
         Sak4V90D0ZgINPG9YCbtCWCIrMkmhHrqZEOW7fwgo96u12qyDiMAHovcqFGl17LQBNIr
         un6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550348; x=1798155148;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZJ1yrZFlHLaj4uVU8dF2NkBVvWm8c+sHeFRHBS3weFw=;
        b=sIIqVNl/Roaovzp9oHnkVWzOqg1LqiEN2NGTqHD1Y1BgqpxldszNq0gOfN4ym8QHFc
         Z2eUmd0R7AJ04yI21a3xn+WfyX8f/4a8maDV0cY/UYYLuZuZk9HjV9IW04YzStdhgBPH
         l8BI6PFjrT9WXIb24B1QPC8KFvtOC5j6fKjsxL7Ezr243G12I1BDVdPB5JOL7usF1qUU
         YW/6mujfFD/YSGtutHXJl7lToSFozcg+PkKlQcVewl8LtYnyEF1zo98OV1YFHpO7ShTz
         2KELZJdlj89a3AljAvFNWu6nsHTdD+zQVVqst8N0K/69ljgrlRYQixclr1ltQyAMQcQd
         fhhw==
X-Forwarded-Encrypted: i=1; AL+hErECcFJYgqFaS/ibL/7ZXrazB0E6gSVqXQ80Phui3BmskTEw8BvHUpKl10Z4lRANe/JwJpe2L4vqHA==@kvack.org
X-Gm-Message-State: AB4q+uFalOoe05y5EE+qOkMlfiA5QeandBCiiTd2wqRL9xQ3xzcBOzIP
	NhBMApEdl4HPQdyrcGMu2KV4DZ9oLb5S9By6rn6i0x3KF6vg/AZtpIp090fQGTTPEF+ORgW8zoj
	KIOn8y88svw==
X-Received: from jabel8.prod.google.com ([2002:a05:6638:4d88:b0:624:4d26:425a])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:238a:b0:4dd:18c7:5448
 with SMTP id 5614622812f47-583c0cbb0c6mr398388b6e.56.1797550347567; Thu, 17
 Dec 2026 15:32:27 -0800 (PST)
Date: Thu, 17 Dec 2026 15:31:34 -0800
In-Reply-To: <cover.1797549893.git.bgardon@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <cover.1797549893.git.bgardon@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <e3b366771e24d944a0945bdbe59d0a5059bed895.1797549893.git.bgardon@google.com>
Subject: [PATCH bpf-next v6 05/36] mm, bpf: introduce BPF OOM struct ops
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
X-Stat-Signature: pp3sk9yzhjw4ocfj16iqs6cp6b6uwqhd
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: D061218000D
X-HE-Tag: 1797550348-777430
X-HE-Meta: U2FsdGVkX18ld5RrGSBqsKJS7d9RUzbliBCFaJlRA7u/S4aO1KbUvPA004OxVYO2uCJSTObPLZj18DTKD4C2K+ou9RffH4kvlqhg6+UFl13XqgeIQfMr668WoCvnFxdPxkTIH6XGOmb7JTd+/2r3MZB3MUwd9+29XD/vGSsl/RLqIJiH/laaMbdPIWEqVNd1SK2EWFVbpvBSjPvkKHw/KeribxTcMBP5ObSv1ewbS7ZUhyTYUDGxGTDErr/LPEWe3/uiycO7x73ph51yWaVWeh0IZPoTl5GhaR5qHL85jbwhqtk/uU2bsv9aJHiiKst5EHyP2zMffENt1HBfyDQdKS1l6SFkXH27qBNalFHldChiL1Aul1AjtXkfkUwyLNExK2SKa9OipcVZlxVGZFxR6QGK9SMBqjpDytLWcot75Oy7woDpzhn+bLRBarJe5rKu09fgbHof796+RLGejaEs0Jt9ypG2zCOp9ebBMUF77/j8W4IJwDEDKoYY2UcS8X5uqj52+AyyTsTIQDVN8/o7Qjy6rWxSd+NiLQsvQklMSbeDbfFX0154kHFxfgTlIG0IIDJp4YFeM2HOfAg1TGCkFoJ2lmmas1J10VOprD/YdpyAcQAgmOqsDrfsxEjiW9vRIAdRj3ebRmShvH544GiMe6k3lMx2NaDAClDJrqL7OkvohywEO9SXY1IQ/qF50UMmxM5SgFQG+N+Zeh8CFhfzHbdA2DG5wX7Fj/M3yB1RAhUAZAf/pVJeD1e5Oj82M0ol/qEu7n5Jyj4LfX3PNx1iQwkmR7KYJp6NNBkh5QlmNjUZ5QtovqMx5Aao9EmPDPnR6VG6ChqDM2nSuRuviQbGyyib4xiwh0sR8GlC7qN2uV7kr3amuIa0FqbzyjBs5qn3XZ/mGXLfVBaywjeqd5jxEqgaRvF/o9UkJoGhZHh9yV3QDEyaNJsKJ8mZ76YsKWOqhfAmoP5t2VGvpO921pc
 sLh3oZhn
 RCTLwMwBhjh/4BD12QvwL0lpIqVXhQs7x7B74ZajR0wMhgMRkqXipZtOYoYq2/TgrgMmi/wRzZTnlFXnHwYKQjDwQM/JFPVGzdNnypbmFbnQSWx5waASSGCpovpHRO9f2iuuYrvMVFuNAX8e+Gteoffsay8VJgK9IFUHOJQxuL08LioRGaoy/VLvhUxC3MjmBc3S6K+ownUN42HIzH80s9DpiWLTFuzoRteUDQw6BocsOzzSIRf2nbBBK85ZuUYSAUcwPzXCNXoU7TOk0jXxbDJ1Riit+YMgwqlcQWJP1p/gW2WEmWWk65N6AmFFvfpeD+bpEIuJ8OHEX9vhAdEIYOGv1iwtN4m9ZqmnzxJcBqfPhDRtcKNZyAgHyolaLdf4XGZ/GLOTKj3oFJ0XqN+m8uqPpB6AF0EtO1OD8oPVARAwB1w98NNMJpkf7BIBdORzaKwEzKpp+yjlDKrD488Hsb1gEYETOxAw47mKfjdPkShLvL+zlIcVH123hdEtpQ9jJjt0wxLvM6N5sn6ZPWqNuwHobVvhIAuGgDWR1bVxLbiFtDfUqTX3HPO84gE1kP/eui32f7hi524axME+fGGX4wBwFY9Ngb0acLJz5G/IENi+wG4H3hKrSYzK1ayO2Cfx3zCDSStT4FiRWTZFyvPavI4ka3xLh+QcgC2HqkhVN0E5QDk4UCxcGuL8sI/F5tk++/aUNv33DAAtXMkihnqrQZdKdGGQuVX6gMH+hxRiBzo6Fdy8MmrCwbgDIbFUPE5KvF70//gGQLfWLbcAiVKikr1GyD+PcRTk1JAYIKV+/aT9FaRoa3yE4l4wSVql+iu7lfhZaDsAKhQnb9Gt8DV5DoTAfWDeFaVqg6nj2algp9A9IXwVmebZcGQD71KBWVUZ5gnYSAyUjrmtlr8rKGlw+GAUwmIjuaZeuy0Q++vWhFI3f2n21lz3KS+VmgUZk60ZcGCP+trjl9zLQ3vAzahiqXA0q3miD
 xdZUYSfT
 aK/IbKJOWlw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Roman Gushchin <roman.gushchin@linux.dev>

Introduce cgroup BPF struct_ops (bpf_oom_ops, attach type CGROUP_OOM_OPS) for
implementing custom OOM policies.

Policies can be attached to a cgroup via bpf_map__attach_cgroup_opts(). Root
cgroup attachments cover system-wide OOMs as well as fallback from descendant
cgroups. By default, effective handlers run from the OOMing memory cgroup
upward toward the root unless an ancestor attaches with BPF_F_PREORDER.

The handle_out_of_memory callback receives the oom_control describing the OOM
scope and the cgroup where the policy is attached. Returning a positive value
signals that the OOM condition has been handled. This could be by terminating a
task, expanding a memcg limit, or backing off while a previously selected task
exits. Returning <= 0 delegates to the next handler in the effective chain and
ultimately to the in-kernel OOM handler.

SysRq-triggered OOMs bypass BPF handlers so SysRq-f remains a failsafe.
Existing heuristics and sysctls such as panic_on_oom and
sysctl_oom_kill_allocating_task continue to run prior to bpf_handle_oom().

Signed-off-by: Roman Gushchin <roman.gushchin@linux.dev>
Co-developed-by: Ben Gardon <bgardon@google.com>
Signed-off-by: Ben Gardon <bgardon@google.com>
---
v4 -> v5:
- Moved is_kfunc_allowed() hook addition to the preceding patch.
- Wire bpf_oom_is_kfunc_allowed() to restrict KF_SLEEPABLE kfuncs in
  bpf_oom_ops to an explicit vmlinux allowlist (starting with
  bpf_mem_cgroup_flush_stats), preventing deadlocks via
  bpf_copy_from_user_* or other sleepable kfuncs under oom_lock.

v3 -> v4:
- Adopted mainline cgroup struct_ops attachment (CGROUP_OOM_OPS) and
  changed handle_out_of_memory() to receive (struct oom_control *,
  struct cgroup *).
- Dropped oc->bpf_memory_freed dual-reporting check so handlers can
  return > 0 to back off while an existing selected task exits; treat
  only positive returns (> 0) as handled so negative errnos delegate.
- Bypassed bpf_handle_oom() on SysRq-triggered OOMs (is_sysrq_oom(oc)).
- Added .validate callback requiring handle_out_of_memory, validated
  ops->name via bpf_obj_name_cpy(), switched bpf_oom_func_proto() to
  curated bpf_base_func_proto() (blocking user-copy/stack helpers),
  walked up offline cgroups to the nearest online ancestor, and
  encapsulated sleepable RCU Tasks Trace locking in bpf-cgroup.h.

v3: https://lore.kernel.org/all/20260127024421.494929-8-roman.gushchin@linux.dev/
---
 MAINTAINERS                     |   2 +
 include/linux/bpf-cgroup-defs.h |   1 +
 include/linux/bpf-cgroup.h      |  16 ++-
 include/linux/bpf.h             |   1 +
 include/linux/bpf_oom.h         |  46 +++++++
 include/linux/oom.h             |  17 +++
 kernel/bpf/cgroup.c             |   1 +
 mm/Makefile                     |   3 +
 mm/bpf_oom.c                    | 214 ++++++++++++++++++++++++++++++++
 mm/oom_kill.c                   |  10 ++
 10 files changed, 309 insertions(+), 2 deletions(-)
 create mode 100644 include/linux/bpf_oom.h
 create mode 100644 mm/bpf_oom.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 329487ad84ff..aed6a3f7f053 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -5178,7 +5178,9 @@ M:	Shakeel Butt <shakeel.butt@linux.dev>
 L:	bpf@vger.kernel.org
 L:	linux-mm@kvack.org
 S:	Maintained
+F:	include/linux/bpf_oom.h
 F:	mm/bpf_memcontrol.c
+F:	mm/bpf_oom.c
 
 BPF [MISC]
 L:	bpf@vger.kernel.org
diff --git a/include/linux/bpf-cgroup-defs.h b/include/linux/bpf-cgroup-defs.h
index 671f27ba6a62..ff650a422e36 100644
--- a/include/linux/bpf-cgroup-defs.h
+++ b/include/linux/bpf-cgroup-defs.h
@@ -48,6 +48,7 @@ enum cgroup_bpf_attach_type {
 	CGROUP_UNIX_GETSOCKNAME,
 	CGROUP_INET_SOCK_RELEASE,
 	CGROUP_TCP_SOCK_OPS,
+	CGROUP_OOM_OPS,
 	CGROUP_LSM_START,
 	CGROUP_LSM_END = CGROUP_LSM_START + CGROUP_LSM_NUM - 1,
 	MAX_CGROUP_BPF_ATTACH_TYPE
diff --git a/include/linux/bpf-cgroup.h b/include/linux/bpf-cgroup.h
index 0b63c2cc1399..13a74791be46 100644
--- a/include/linux/bpf-cgroup.h
+++ b/include/linux/bpf-cgroup.h
@@ -8,6 +8,7 @@
 #include <linux/jump_label.h>
 #include <linux/percpu.h>
 #include <linux/rbtree.h>
+#include <linux/rcupdate_trace.h>
 #include <net/sock.h>
 #include <uapi/linux/bpf.h>
 
@@ -112,14 +113,25 @@ struct bpf_prog_list {
 	u32 flags;
 };
 
+static inline void bpf_cgroup_struct_ops_lock_sleepable(void)
+{
+	rcu_read_lock_trace();
+}
+
+static inline void bpf_cgroup_struct_ops_unlock_sleepable(void)
+{
+	rcu_read_unlock_trace();
+}
+
 #define bpf_cgroup_struct_ops_foreach(var, item, cgrp, atype)		\
-	for (item = rcu_dereference((cgrp)->bpf.effective[atype])->items;\
+	for (item = rcu_dereference_check((cgrp)->bpf.effective[atype],	\
+					  rcu_read_lock_trace_held())->items;\
 	     ((var) = READ_ONCE(item->kdata));				\
 	     item++)
 
 static inline bool cgroup_bpf_is_struct_ops_atype(enum cgroup_bpf_attach_type atype)
 {
-	return atype == CGROUP_TCP_SOCK_OPS;
+	return atype == CGROUP_TCP_SOCK_OPS || atype == CGROUP_OOM_OPS;
 }
 void cgroup_bpf_struct_ops_register(int atype, u32 type_id, void *cfi_stubs, bool mult_trace);
 int cgroup_bpf_struct_ops_attach(struct bpf_map *map, const union bpf_attr *attr);
diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index 903f7bbbc9b7..f0ae9c090d26 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -2814,6 +2814,7 @@ struct bpf_prog_array_item {
 	};
 	union {
 		struct bpf_cgroup_storage *cgroup_storage[MAX_BPF_CGROUP_STORAGE_TYPE];
+		struct cgroup *cgroup;
 		u64 bpf_cookie;
 	};
 };
diff --git a/include/linux/bpf_oom.h b/include/linux/bpf_oom.h
new file mode 100644
index 000000000000..bdc963c728d1
--- /dev/null
+++ b/include/linux/bpf_oom.h
@@ -0,0 +1,46 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+
+#ifndef __BPF_OOM_H
+#define __BPF_OOM_H
+
+#include <linux/types.h>
+
+struct cgroup;
+struct oom_control;
+
+#define BPF_OOM_NAME_MAX_LEN 64
+
+/**
+ * struct bpf_oom_ops - BPF operations for customizing OOM handling
+ */
+struct bpf_oom_ops {
+	/**
+	 * @handle_out_of_memory: Out of memory BPF handler, invoked before the
+	 * in-kernel OOM selector.
+	 *
+	 * Receives @oc describing the OOM scope/constraint and @cgrp where this
+	 * policy instance is attached. Return a positive value (> 0) if the
+	 * OOM event was handled (either by freeing/expanding memory or
+	 * backing off for an already-exiting task), or <= 0 to defer to the
+	 * next handler in the hierarchy and ultimately the in-kernel OOM
+	 * handler.
+	 */
+	int (*handle_out_of_memory)(struct oom_control *oc,
+				    struct cgroup *cgrp);
+
+	/**
+	 * @name: BPF OOM policy name logged in OOM reports.
+	 */
+	char name[BPF_OOM_NAME_MAX_LEN];
+};
+
+#if defined(CONFIG_CGROUP_BPF) && defined(CONFIG_MEMCG)
+bool bpf_handle_oom(struct oom_control *oc);
+#else
+static inline bool bpf_handle_oom(struct oom_control *oc)
+{
+	return false;
+}
+#endif
+
+#endif /* __BPF_OOM_H */
diff --git a/include/linux/oom.h b/include/linux/oom.h
index 00da05d227e6..ca3192c42533 100644
--- a/include/linux/oom.h
+++ b/include/linux/oom.h
@@ -51,8 +51,25 @@ struct oom_control {
 
 	/* Used to print the constraint info. */
 	enum oom_constraint constraint;
+
+#if defined(CONFIG_CGROUP_BPF) && defined(CONFIG_MEMCG)
+	/* Active BPF OOM handler name */
+	const char *bpf_handler_name;
+#endif
 };
 
+#if defined(CONFIG_CGROUP_BPF) && defined(CONFIG_MEMCG)
+static inline const char *oom_handler_name(const struct oom_control *oc)
+{
+	return oc->bpf_handler_name;
+}
+#else
+static inline const char *oom_handler_name(const struct oom_control *oc)
+{
+	return NULL;
+}
+#endif
+
 extern struct mutex oom_lock;
 extern struct mutex oom_adj_mutex;
 
diff --git a/kernel/bpf/cgroup.c b/kernel/bpf/cgroup.c
index e4e680dfb63d..dba22e99197d 100644
--- a/kernel/bpf/cgroup.c
+++ b/kernel/bpf/cgroup.c
@@ -572,6 +572,7 @@ static void prog_list_init_item(struct bpf_prog_list *pl, struct bpf_prog_array_
 {
 	if (prog_list_is_struct_ops(pl)) {
 		item->kdata = bpf_struct_ops_map_kdata(pl->link->map);
+		item->cgroup = pl->link->cgroup;
 		return;
 	}
 
diff --git a/mm/Makefile b/mm/Makefile
index 2a3ec53d62ee..66b53e569eed 100644
--- a/mm/Makefile
+++ b/mm/Makefile
@@ -107,6 +107,9 @@ obj-$(CONFIG_MEMCG) += memcontrol.o vmpressure.o
 ifdef CONFIG_BPF_SYSCALL
 obj-$(CONFIG_MEMCG) += bpf_memcontrol.o
 endif
+ifdef CONFIG_CGROUP_BPF
+obj-$(CONFIG_MEMCG) += bpf_oom.o
+endif
 obj-$(CONFIG_CGROUP_HUGETLB) += hugetlb_cgroup.o
 obj-$(CONFIG_GUP_TEST) += gup_test.o
 obj-$(CONFIG_DMAPOOL_TEST) += dmapool_test.o
diff --git a/mm/bpf_oom.c b/mm/bpf_oom.c
new file mode 100644
index 000000000000..947fa39aa4ef
--- /dev/null
+++ b/mm/bpf_oom.c
@@ -0,0 +1,214 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * BPF-driven OOM killer customization
+ *
+ * Author: Roman Gushchin <roman.gushchin@linux.dev>
+ */
+
+#include <linux/bpf-cgroup.h>
+#include <linux/bpf.h>
+#include <linux/bpf_oom.h>
+#include <linux/btf.h>
+#include <linux/btf_ids.h>
+#include <linux/cgroup.h>
+#include <linux/lockdep.h>
+#include <linux/memcontrol.h>
+#include <linux/oom.h>
+#include <linux/uaccess.h>
+
+static int bpf_ops_handle_oom(struct bpf_oom_ops *bpf_oom_ops,
+			      struct cgroup *cgrp,
+			      struct oom_control *oc)
+{
+	int ret;
+
+	oc->bpf_handler_name = &bpf_oom_ops->name[0];
+	pagefault_disable();
+	ret = bpf_oom_ops->handle_out_of_memory(oc, cgrp);
+	pagefault_enable();
+	oc->bpf_handler_name = NULL;
+
+	return ret;
+}
+
+static struct cgroup *bpf_oom_cgroup(struct mem_cgroup *memcg)
+{
+	if (!memcg || mem_cgroup_is_root(memcg))
+		return &cgrp_dfl_root.cgrp;
+
+	if (cgroup_subsys_on_dfl(memory_cgrp_subsys) && !mem_cgroup_disabled()) {
+		struct cgroup *cgrp = READ_ONCE(memcg->css.cgroup);
+
+		if (cgrp->root == &cgrp_dfl_root)
+			return cgrp;
+	}
+
+	/*
+	 * Fall back to the cgroup v2 root when memory cgroups are disabled or
+	 * mounted on cgroup v1 (cgroup BPF only attaches to the v2 hierarchy).
+	 */
+	return &cgrp_dfl_root.cgrp;
+}
+
+/**
+ * bpf_handle_oom() - Invoke attached cgroup BPF OOM policies
+ * @oc: OOM control structure describing the OOM event
+ *
+ * Return: true if a BPF policy handled the OOM, false to fall back to the
+ * in-kernel OOM handler.
+ */
+bool bpf_handle_oom(struct oom_control *oc)
+{
+	const struct bpf_prog_array_item *item;
+	struct bpf_oom_ops *bpf_oom_ops;
+	struct cgroup *cgrp;
+	int ret = 0;
+
+	lockdep_assert_held(&oom_lock);
+
+	if (!cgroup_bpf_enabled(CGROUP_OOM_OPS))
+		return false;
+
+	cgrp = bpf_oom_cgroup(oc->memcg);
+
+	bpf_cgroup_struct_ops_lock_sleepable();
+	while (cgrp && !(READ_ONCE(cgrp->self.flags) & CSS_ONLINE))
+		cgrp = cgroup_parent(cgrp);
+	if (!cgrp)
+		goto out_unlock;
+
+	bpf_cgroup_struct_ops_foreach(bpf_oom_ops, item, cgrp, CGROUP_OOM_OPS) {
+		ret = bpf_ops_handle_oom(bpf_oom_ops, item->cgroup, oc);
+		if (ret > 0)
+			break;
+	}
+
+out_unlock:
+	bpf_cgroup_struct_ops_unlock_sleepable();
+
+	return ret > 0;
+}
+
+static int __handle_out_of_memory(struct oom_control *oc,
+				  struct cgroup *cgrp)
+{
+	return 0;
+}
+
+static struct bpf_oom_ops __bpf_oom_ops = {
+	.handle_out_of_memory = __handle_out_of_memory,
+};
+
+static const struct bpf_func_proto *
+bpf_oom_func_proto(enum bpf_func_id func_id, const struct bpf_prog *prog)
+{
+	switch (func_id) {
+	case BPF_FUNC_copy_from_user:
+	case BPF_FUNC_copy_from_user_task:
+	case BPF_FUNC_get_task_stack:
+		return NULL;
+	default:
+		return bpf_base_func_proto(func_id, prog);
+	}
+}
+
+static bool bpf_oom_ops_is_valid_access(int off, int size,
+					enum bpf_access_type type,
+					const struct bpf_prog *prog,
+					struct bpf_insn_access_aux *info)
+{
+	return bpf_tracing_btf_ctx_access(off, size, type, prog, info);
+}
+
+/*
+ * Sleepable kfuncs audited to be safe while holding oom_lock. All other
+ * KF_SLEEPABLE kfuncs (such as bpf_copy_from_user_* which take mmap_lock
+ * and fault pages via GUP, or kfuncs that perform blocking allocations or
+ * acquire locks that can invert with oom_lock) are rejected.
+ */
+BTF_SET_START(bpf_oom_sleepable_kfuncs)
+BTF_ID(func, bpf_mem_cgroup_flush_stats)
+BTF_SET_END(bpf_oom_sleepable_kfuncs)
+
+static bool bpf_oom_is_kfunc_allowed(const struct bpf_prog *prog,
+				     const struct btf *btf, u32 kfunc_id,
+				     u32 kfunc_flags)
+{
+	if (!(kfunc_flags & KF_SLEEPABLE))
+		return true;
+
+	if (btf_is_module(btf))
+		return false;
+
+	return btf_id_set_contains(&bpf_oom_sleepable_kfuncs, kfunc_id);
+}
+
+static const struct bpf_verifier_ops bpf_oom_verifier_ops = {
+	.get_func_proto = bpf_oom_func_proto,
+	.is_valid_access = bpf_oom_ops_is_valid_access,
+	.is_kfunc_allowed = bpf_oom_is_kfunc_allowed,
+};
+
+static int bpf_oom_ops_check_member(const struct btf_type *t,
+				    const struct btf_member *member,
+				    const struct bpf_prog *prog)
+{
+	return 0;
+}
+
+static int bpf_oom_ops_init_member(const struct btf_type *t,
+				   const struct btf_member *member,
+				   void *kdata, const void *udata)
+{
+	const struct bpf_oom_ops *uops = udata;
+	struct bpf_oom_ops *ops = kdata;
+	u32 moff = __btf_member_bit_offset(t, member) / 8;
+
+	switch (moff) {
+	case offsetof(struct bpf_oom_ops, name):
+		if (uops->name[0]) {
+			if (bpf_obj_name_cpy(ops->name, uops->name,
+					     sizeof(ops->name)) <= 0)
+				return -EINVAL;
+		} else {
+			strscpy_pad(ops->name, "bpf_defined_policy",
+				    sizeof(ops->name));
+		}
+		return 1;
+	}
+	return 0;
+}
+
+static int bpf_oom_ops_validate(void *kdata)
+{
+	struct bpf_oom_ops *ops = kdata;
+
+	if (!ops->handle_out_of_memory)
+		return -EINVAL;
+
+	return 0;
+}
+
+static int bpf_oom_ops_init(struct btf *btf)
+{
+	return 0;
+}
+
+static struct bpf_struct_ops bpf_oom_bpf_ops = {
+	.verifier_ops = &bpf_oom_verifier_ops,
+	.check_member = bpf_oom_ops_check_member,
+	.init_member = bpf_oom_ops_init_member,
+	.validate = bpf_oom_ops_validate,
+	.init = bpf_oom_ops_init,
+	.name = "bpf_oom_ops",
+	.cgroup_atype = CGROUP_OOM_OPS,
+	.owner = THIS_MODULE,
+	.cfi_stubs = &__bpf_oom_ops,
+	.free_after_mult_rcu_gp = true,
+};
+
+static int __init bpf_oom_struct_ops_init(void)
+{
+	return register_bpf_struct_ops(&bpf_oom_bpf_ops, bpf_oom_ops);
+}
+late_initcall(bpf_oom_struct_ops_init);
diff --git a/mm/oom_kill.c b/mm/oom_kill.c
index 5d48bd862c27..fa9088c965b6 100644
--- a/mm/oom_kill.c
+++ b/mm/oom_kill.c
@@ -45,6 +45,7 @@
 #include <linux/mmu_notifier.h>
 #include <linux/cred.h>
 #include <linux/nmi.h>
+#include <linux/bpf_oom.h>
 
 #include <asm/tlb.h>
 #include "internal.h"
@@ -451,6 +452,8 @@ static void dump_header(struct oom_control *oc)
 	pr_warn("%s invoked oom-killer: gfp_mask=%#x(%pGg), order=%d, oom_score_adj=%d\n",
 		current->comm, oc->gfp_mask, &oc->gfp_mask, oc->order,
 			current->signal->oom_score_adj);
+	if (oom_handler_name(oc))
+		pr_warn("oom bpf handler: %s\n", oom_handler_name(oc));
 	if (!IS_ENABLED(CONFIG_COMPACTION) && oc->order)
 		pr_warn("COMPACTION is disabled!!!\n");
 
@@ -1145,6 +1148,13 @@ bool out_of_memory(struct oom_control *oc)
 		return true;
 	}
 
+	/*
+	 * Let BPF handle the OOM first unless triggered via SysRq, which
+	 * skips to the kernel OOM handler.
+	 */
+	if (!is_sysrq_oom(oc) && bpf_handle_oom(oc))
+		return true;
+
 	select_bad_process(oc);
 	/* Found nothing?!?! */
 	if (!oc->chosen) {
-- 
2.98.0.rc1.299.g237ac43ce3-goog


