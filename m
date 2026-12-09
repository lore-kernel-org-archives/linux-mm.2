Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E0C76606A327
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 18:33:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KVRM4nj8
Received: by kanga.kvack.org (Postfix)
	id DEB536B05BA; Wed,  9 Dec 2026 13:33:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D9BAC6B05BC; Wed,  9 Dec 2026 13:33:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CB2916B05BD; Wed,  9 Dec 2026 13:33:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A114B6B05BA
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 13:33:07 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 10C9A1C3D01
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:33:07 +0000 (UTC)
X-FDA: 85525291614.14.ADB7209
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	by imf14.hostedemail.com (Postfix) with ESMTP id 41280100011
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:33:05 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=KVRM4nj8;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf14.hostedemail.com: domain of 3354ZawcKCOIFKEVHSRKSSKPI.GSQPMRYb-QQOZEGO.SVK@flex--bgardon.bounces.google.com designates 209.85.167.199 as permitted sender) smtp.mailfrom=3354ZawcKCOIFKEVHSRKSSKPI.GSQPMRYb-QQOZEGO.SVK@flex--bgardon.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796841185;
	b=xfNQcYP6udRpMti9S6PMmxtaqnVdLOYavle2Hgu8QhlPofRFr/CY6HqUfOJ9SqriBKFxxu
	EMbyTgh2YrWbvLb5rlHwlXyumJERTo7eR5cLvcS4TDxya/RphTKXimMBKdOcOoVX0FQyrG
	cJ95SJLTGvJhiROkJY8MkfWlZGntH/k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796841185;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=I1hCAR4tlU6cnPhz31XwhNvscQW8yoSkMG+lLHPmdX4=;
	b=KLw1T7dvHAQrWz4urQqa5gwksvdCglHl3QYeuEmwAaSpWfjejJYb9aNirFQ7yO/sws8LEh
	JZgIOExsboPXKhD32xeKLsL3lZde5BcAldv4UDayhXMYEByS3w6DKfGdwNdopxZ7+EIUxa
	reJkITzg9wlgC60DWQVh4FdFH5+GFCE=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=KVRM4nj8;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf14.hostedemail.com: domain of 3354ZawcKCOIFKEVHSRKSSKPI.GSQPMRYb-QQOZEGO.SVK@flex--bgardon.bounces.google.com designates 209.85.167.199 as permitted sender) smtp.mailfrom=3354ZawcKCOIFKEVHSRKSSKPI.GSQPMRYb-QQOZEGO.SVK@flex--bgardon.bounces.google.com
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4fb73e868aaso1420885b6e.0
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 10:33:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796841184; x=1797445984; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I1hCAR4tlU6cnPhz31XwhNvscQW8yoSkMG+lLHPmdX4=;
        b=KVRM4nj8foOwAks6dA49dTcRc4Jw+peSXusOu098XxFUFqltk5ncrILFKmemBEofZL
         jRt5H2wmq3+LgKJ1dn0Zfu5vTY3VMCvRW1u9HW+m5+0g+U8v+IgRj3mqkwVYBx1os5SF
         RuGlWNTAk0gGd7obeGdB5fBhRH97mLXHxgA+vAeuAtVopIga+psj3E/W6XCpLGIDaZhR
         17Shi/oLOs4nLA2ier9BTKjcHIQFxUESDP5O3HJryWc+u6R+XJkB6P7kbeYZLn8TvQxj
         mkIpKNoZjTA9vPFRcMCae2+cynSIC+FllsEqaSwarHiq4N+8BU626orsttYBbVSjxs9O
         kWtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841184; x=1797445984;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I1hCAR4tlU6cnPhz31XwhNvscQW8yoSkMG+lLHPmdX4=;
        b=VgLUd+/ykeNdRJVHNae4TsS8Kx1osX3q0QsFhlTqu5HicxgpGyOgXw6w8dLzjjRaLF
         kCLb6wWWwDI6UB8DCy6QgHoNxBk+oiMwB0I0uZcQdFoLsMH/HjYEC2oy7G79cIdOUhyn
         mvBzqpe+rcObUbgQ5xoJWelRH+dP2Gmav/z0r5Tx+kl9UuvfOEIZK1qPfiev+kFK1EcU
         vdTucvXMbYMClO2rHsBL8ZEWJl3GJYTSq33T3yRR4Zy4kmuH5ro4ySsJIjgoRR25IyYL
         fRgrPH9wOWVbCyrHUrnzrFidr7NV7DYjvKY9dto7IU3pLU4N6Ob2oqAeQXkZcJtLhtxu
         MHDQ==
X-Forwarded-Encrypted: i=1; AL+hErFYXoXXEPPgPY1EbKX91o70MwCfzBDMt5GPO82PfxJQcMItcezCFrBmZcPawLpSMl2skDcFZNoRcA==@kvack.org
X-Gm-Message-State: AB4q+uFgitSMiWViNox587Lkk6+wS5zLdvV8Q5e66UFnYnITuY5WeGue
	VIug+AnnzgkWQkRvEfcixXFnQsc1FNANcLyViD07i8DyUPstXy8iBXCBipgpUac93GRwKQhfpFT
	HYARPXAivYA==
X-Received: from iobmt8.prod.google.com ([2002:a05:6602:a488:b0:9c4:2037:88e2])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:2387:b0:57f:d2f:9fb6
 with SMTP id 5614622812f47-57f93f81a4amr2895390b6e.66.1796841183995; Wed, 09
 Dec 2026 10:33:03 -0800 (PST)
Date: Wed,  9 Dec 2026 10:32:23 -0800
In-Reply-To: <20261209183232.2129429-1-bgardon@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261209183232.2129429-1-bgardon@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209183232.2129429-5-bgardon@google.com>
Subject: [PATCH bpf-next v5 04/13] mm, bpf: introduce BPF OOM struct ops
From: Ben Gardon <bgardon@google.com>
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Tejun Heo <tj@kernel.org>
Cc: JP Kobryn <jp.kobryn@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	David Rientjes <rientjes@google.com>, Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, Lian Wang <lianux.mm@gmail.com>, benbwgardon@gmail.com, 
	bpf@vger.kernel.org, linux-mm@kvack.org, cgroups@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ben Gardon <bgardon@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: d5wq5ntf59t6bm3boq9ofiynojkcwxyj
X-Rspamd-Queue-Id: 41280100011
X-HE-Tag: 1796841185-487495
X-HE-Meta: U2FsdGVkX1/wd+2exitcPUrVVIO4U/ogYCCnJJFSQjnvf4YUN4rRbqy+Ft2I5SK9gijt7InnKVPbgfgg7yAGm2BUBPKo5SrgrDWEZSAIpbXjCGtfDf1MaoMmvVgoITNke+X++wA+ELayRLeZ1JLGoehfgU2eUJ5mNFuqnfq84mFP9VcOpUeSe4fmB2GM0tYzgUDhe5Mxvaib9GuO8i71Q7Sj2gIDqYksUpBTqw4/qUarLPN2aUmXReIj+0m9dTkhthMliMiG7KojPFfhuPibOnfCKG8QSGI8DGa5AwD1xwpQw5Xdm9erN74t8vwzruMZQwTRVcoHXZUgt1Bf9VNJjG7nXoizkFpYxqxzsAL6iO8+k365/GgiJFCzdJDeWIfY45h2c7iJYsJ+yiIFjLRfhc3R2VxHb0zj/LdJpl/3pDc5lhSmEnzPkMKbG5ESvkbLXi65BJxS55vnCvigQKn9jSyAOhtwbmZCBugWnlsvTtoIzsCeKeuEA6D2/bsaAcnANkfrH/ZAraltSJq+imCYqHUfno1NZjCys0vGzZn9ZlvAXeWTvGSNcHhhh5VGgcMkVmlz13mYds9Op66iKSZhu8I1IGQpBw9zdoqYywiAZlVGtGIFGibb+qDVGluexA8bz1wsUWOipx5B+3eqRO+eGUcuL4vcsnscizoF3K4dl5ZBpExB77hQqjKNTqoGrBQzmrGU+wX7O3YlzpMvtf/V4oPlG6oxpnhSAY80q5EJCKd595X4LWvQ+2HBJcAf74Jc4AkMkI1C6qVKQtZiPxXDRvw/vdZ1Fygs6oiEWR9Mk3pOOMJek7hNb3XXOk78T932XtCXmbzL0RtMCOfqNrWP/Ob8+aPFVyurY2lnjqNPBLmd89CeR3UZf8wYBPIOWMD+6Tr8fv9Bimf04mHRW8R5HY+/CT4ZIAHST/6w6fBb+q5a5eZwu5jU7+4dYqHKB6Y7ol0nTArIIHUWgolEXN2
 Fg6TCujS
 DoajVjzDuVyhUJxi3bL8ypvzuAYMykizimln+XDinuivXNX8uN1k9avI6jQdITnxS03d/NIE/qHhpuNv6Kx61xJi6o+joOwb8yBnK8WE7MAU+qtBORGGSTBVADNLjpQVmyPNq6WxhY/DSOJEPN0uH5jLYwrlKCHcbOB9c7ePiwUjxfS6eJ8qSmZmOH4MBTZRb0gXnUcQxK2n2j59kNWOAO5fbr3fB1H6DHefdVvylGEIT/vTDcA458cYy3hV1qlrUKUr/9W9JVsEjFjk7qQuNuCTMPbrABLMKatP70ShAEpgs0Jv6zYNstFz+Nehttv+0mrIKgi/WUKcT1pU1gbpj29/TKeCNs01TLWTZ2la00v6rwV16vqCuYzrWIlKJAzPr6IGne1YmeBvy1+CNabfNUIwxUeTWSi8IkIV7Eid9eLOo4GY9tTDOvUWDLDEI6qSbPRsaXDGvZcMNcVKQffBSBjxnVDvHluLKrVDwlNeocyfZAa0IKvORlANm9pc2qkiYKSbkBEThDqXxMSAVRnIKwJV020iDexNqSS7iA9lWjqX1ez2apqOIlVk/9YFSzi+xfkgFk7Dc2z/PllBkAMfw/KDLAyXVIQ0zDNbygOhCZ2y+dhGd9nL4PB+qLwYuMkVFSFKZv100bt3nLcKaQLFMCorTrOpVxN3TTKOT5oNC7ynuj7wwPDt44FxxQLM9W40EypHiB/pONs76uL6FMqRDtcBsw4RdPkGLCNJgewcG6ACKiLp58JC1BRZaefaWiEgt4q4MtgaFcjzQtlwM9zPkBVtjqPZ1fWogiDTdS7rCt49mNc3x0GM6i1kbaPiXPTzknsAWpTdncU5cOOEhgjfh0Q3shM9K4jyy3exFUzkIOcjtDetxAOjHlSyDHdxgLJpLjeZmgiQnUrZqaeaJPuPX7CVnQ39//XWaeDM6zq6/iuCRLXBFgOmOrNwhEW097Y2WM0Iieoq9U7WGUPj4sOZMN9tCzfQe
 EDfdF3WQ
 IE4SsdxNYY8=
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
- Add optional is_kfunc_allowed() hook to struct bpf_verifier_ops
  (checked in bpf_fetch_kfunc_arg_meta()).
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
 include/linux/bpf_oom.h         |  44 +++++++
 include/linux/oom.h             |  17 +++
 kernel/bpf/cgroup.c             |   1 +
 mm/Makefile                     |   3 +
 mm/bpf_oom.c                    | 213 ++++++++++++++++++++++++++++++++
 mm/oom_kill.c                   |  10 ++
 10 files changed, 306 insertions(+), 2 deletions(-)
 create mode 100644 include/linux/bpf_oom.h
 create mode 100644 mm/bpf_oom.c

diff --git a/MAINTAINERS b/MAINTAINERS
index b430b29e3878..d4ef52c5594b 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -5177,7 +5177,9 @@ M:	Shakeel Butt <shakeel.butt@linux.dev>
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
index 496cdf356c53..c04d67d943aa 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -2764,6 +2764,7 @@ struct bpf_prog_array_item {
 	};
 	union {
 		struct bpf_cgroup_storage *cgroup_storage[MAX_BPF_CGROUP_STORAGE_TYPE];
+		struct cgroup *cgroup;
 		u64 bpf_cookie;
 	};
 };
diff --git a/include/linux/bpf_oom.h b/include/linux/bpf_oom.h
new file mode 100644
index 000000000000..23e3131a12be
--- /dev/null
+++ b/include/linux/bpf_oom.h
@@ -0,0 +1,44 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+
+#ifndef __BPF_OOM_H
+#define __BPF_OOM_H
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
index 000000000000..94601dedc7b2
--- /dev/null
+++ b/mm/bpf_oom.c
@@ -0,0 +1,213 @@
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
+	if (cgroup_subsys_on_dfl(memory_cgrp_subsys) && !mem_cgroup_disabled()) {
+		struct cgroup *cgrp;
+
+		memcg = memcg ?: root_mem_cgroup;
+		cgrp = READ_ONCE(memcg->css.cgroup);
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
2.56.1.987.g2ec0ab4260-goog


