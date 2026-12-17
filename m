Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BFE1A606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 23:36:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HMR12usG
Received: by kanga.kvack.org (Postfix)
	id 2D0106B0636; Thu, 17 Dec 2026 18:33:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 22B296B0637; Thu, 17 Dec 2026 18:33:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0CCDE6B0638; Thu, 17 Dec 2026 18:33:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id C4CC16B0636
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:33:10 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 2913EC0504
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:33:10 +0000 (UTC)
X-FDA: 85555078140.25.F558547
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	by imf05.hostedemail.com (Postfix) with ESMTP id 44594100004
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:33:08 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=HMR12usG;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf05.hostedemail.com: domain of 3MnEkawcKCAcinhykvunvvnsl.jvtspu14-ttr2hjr.vyn@flex--bgardon.bounces.google.com designates 209.85.210.70 as permitted sender) smtp.mailfrom=3MnEkawcKCAcinhykvunvvnsl.jvtspu14-ttr2hjr.vyn@flex--bgardon.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797550388;
	b=dviIFLanQoaExkIHbQd3qL5mvNcdU0r6nkBCanu8Oelmv8H4TxRrP/MB0H5LhxdTq9ndyu
	iqy31s4KBsEsmbtnswcSu0rGoQc2NC7gq52/kANUccyqjNGlqPtnnBVMczbdfrNc29dzPn
	kWa2hdmdcexWA4+8UIl4g/EoG9Cuiyo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797550388;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PVB8P3uYDrfyaKIave+NPbPwX0UDs3qrUFN4O6jre2Y=;
	b=SGPXTiM/m/BoXDPFGCRF1PXxEtg/l5jwclKMvmfPPR+TLPguPU+RDccJgXTiW5Jq5Zq0Sf
	9VEzHto0xjqT30UGgqRVTTr8lao8M41yosYwrdKMtH8jR82DB2as37U2GbhOTU1RvTXm5W
	+9tCL8VXEg7GY6oi8kiiMUCHrMhX9Gc=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=HMR12usG;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf05.hostedemail.com: domain of 3MnEkawcKCAcinhykvunvvnsl.jvtspu14-ttr2hjr.vyn@flex--bgardon.bounces.google.com designates 209.85.210.70 as permitted sender) smtp.mailfrom=3MnEkawcKCAcinhykvunvvnsl.jvtspu14-ttr2hjr.vyn@flex--bgardon.bounces.google.com
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-864316c3591so1533318a34.1
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:33:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550387; x=1798155187; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PVB8P3uYDrfyaKIave+NPbPwX0UDs3qrUFN4O6jre2Y=;
        b=HMR12usGeMr1WZRd1nhWM9t9jldwNGMsPYSGQREr5Rnkate4ZZAPRT7WI6Xm9RLWAJ
         VGgB3jP87zNXvXDThwWG63xS9vycL3aXmulvBRz6/spew9Nl8mtkK4D4yNykk+1zpL9a
         QQvC+HWM6BnX4tzqUjY4rQAOflpknbrYat1r0dzYYGktBjv3BKl7e1452G0Pz1q3028+
         f/hybC9cmwDnYD/hXasB847vqE6NQYCiU95gocg5A2MKjfxWGOFJ2isGj1l/bquSw3hy
         bOg8Zk6hJSwfRYnRQRB18T5bJNl6m6TCGlGMpjF/0zIsPuOZFX2vTw96dJTFF1LHLwTV
         AR3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550387; x=1798155187;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PVB8P3uYDrfyaKIave+NPbPwX0UDs3qrUFN4O6jre2Y=;
        b=z8h9ymsIIBrJGCwUcDtlap1CM5Z8T9qv2kfTdHVQb8RsB+514IqgUOpySVh5f4BGxM
         LpIbfUIOwAz4RLrDSeq50qkdFMiMD3qhTU6EPCsfYaCYa+X7sP9gnKwEWl96gFV8/Tzz
         FODHtuNiQmP6gvHVlA3QsEyZv0zwZh7vDU4DPILVUtHrYzyQbBMEP4Rzr+dn5/CXDgCL
         Ns4hFtb40iwUGehnvppCqRpbOzYYri8WywahBKDcxPCGz1DSqf31AkmjJNvNBtuaBxo4
         oAFlRpzMC9aQqNllvcpiUuLrRIGDMTbOE8H4lNsENA9bRn3Bs7fZCDQynq28324uf2dh
         H5RA==
X-Forwarded-Encrypted: i=1; AL+hErEn+CiWnt5C89tyL3djY5LXSFaHPh72RjGoksd5Wg9Berztt6kuy4pE1fa/uacEVVuFpkRThWiVKw==@kvack.org
X-Gm-Message-State: AB4q+uHjLVg13ghp0/eSwLdjGjK3Nhh7nlikTRFYmvcpATwbrJPsJJVv
	XgIURA39ZNF2tG9XfdnzoeZvS1td7H3bzUxJ7i4s2PO/gYJLEW0zYghyQOZv1mLwJsmBaj1ekQG
	IEQGQMboeMQ==
X-Received: from ilef9-n1.prod.google.com ([2002:a05:6e02:6189:10b0:524:59d2:f0f6])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1c0a:b0:53a:88c6:96c8
 with SMTP id 5614622812f47-583c07c6f5amr369088b6e.55.1797550386863; Thu, 17
 Dec 2026 15:33:06 -0800 (PST)
Date: Thu, 17 Dec 2026 15:32:05 -0800
In-Reply-To: <cover.1797549893.git.bgardon@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <cover.1797549893.git.bgardon@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <c6b0cbc390175bbdf64fcb6a56d30824780adf73.1797549893.git.bgardon@google.com>
Subject: [PATCH bpf-next v6 36/36] Documentation/bpf: Document BPF OOM
 handling, kfuncs, and built-in policies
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
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: 44594100004
X-Stat-Signature: fb9gg3bu1eriphnb988jebokifktgz5n
X-Rspam-User:
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797550388-828832
X-HE-Meta: U2FsdGVkX19wbp5x+JgRdG3fmn7SntYglGJtYndODK6ODqckd8UTDHOPmFgTsfMshcseJ54sViTrDSZORejFMUZ+X1nxWFA9yjleWUdY3Q3mKSKU/BddRTaCI3QBFb9054ax7zngrbdGMeqljLd+OqVZ6wJH21LdILnLBCBFMBvjHlqDbH00cegj/2oHOR1XOW5ck8c52vHD3zp04AFNB3X/YdgN+jyvcSqEMkC2PX7wfB2feMckzfddGeKlJQUdxWV0XNe+dMF8CWWunDCcPm28w0DJ7blz7EUs/3MB8zDHz0K4JX+lzEh7OXefauXNDzR3B2A73mMNL8ECYO8lQir78WRidY3w7WKlXxbO9NR7Gm2kM/RHG7UZhc3JBzxHAroKJskllHdOMx+u8WoEJhQZF+JPLP5kU2wYdMzyuvXqaxySDDT7FqqeWFF8uRITINtkkyqHMO5LrtPkB28JmQsmPHnt5vf9oHsel0eTaBkfCmyACqzS62TG3OgE7M4VpWQz901QXRZ8Ms9UrG/hDA2O6Za6hqsm8d5bIgS14wwL3LSDpLYgfOsksBQuXXEp+5OdkjLKCijONCXGVoKvCWlSfc3ZVt3x7Enpw0cUmAwQMBqnpMpmeQo/1c80iT7s1WMRV8vlpEJnogDZnotwD5/W6rDIK7ApOeBlCgHTwkaUHQDvsYLGtHOZR2SlTVpj4tKAaD13GfA27NBYtMicfWjTMz7L5HpO77Qh+HexWEGROPdIoAmFrgTj2+HWttwPwBfjUCHSm2itdLYE8zzhzruLbrb/hNw8Fu4nTnKbHpGTbSoHJ+GG1QU+03T8UGgrIVdbp1ZQd5mNp8DUcOREXfjd3TznDW2cIy0uSH3ldjwGhnjuUKZql3PJSsgbZ4VFLm+/YX/nskyqLTYzU1zD7uQxT/Lc9vS8BSTeRfdokEPvRsvz48Eo6oJE3lcw43Y+ESeALNs+h93By47+FG+
 Lq6UZXbW
 9kzKeOyaVWzcxnbPCcUoe1o6kV9VQkpX5yBM4p+pys0o6kGRTyqJExUldNlldhrusmdUE7aUPM2Zza1D8OyeeHkZnL2qFW2GB6S4oROOsHaNTJ98dtpy6gDBw2+HHFdUBaiWR4Yj2iJ9C/H4VfzV7+zChyHRkBudQKeFW3D5aF/4mySk/cyokJopV3z3lJFtPfZY+jv4RmPOOamNngOPi+BXdXYUpKftHgnggJ4Czsmu6ZjUOE2VzX1pL1QHCZS06MQTCk/3kARUOLpr4qcrVLGLq8Pjdw/80EwurqmDTv8HjUVotfUGZyt/EP2HrJe0w64cU6YFjBUVUmQxQhaCSNGcPRR9DXWz5kr1HVS2Lce9qB+fPQoy/TiXiSSXIYrIXV6eWmh4imeHf53uueoi8JZl2fGU22qeAIaZlh0e7JlSuZpWBnXAv2nLnEumCuAzhPablZtG+59V0xgGWjXIyR0n+qIN0eMRTehtQeCkwryX0X/RUTWiYxBwATGJtb9QhDrGK8vRhYJldtVutyNFN3o3iwF+qhDzS4D60i8eKi4KnFCjnP3eNXADGMFXX0Dr4GPdXXB7/hMMGOJ32OW8pwdVR517/7MRUzSFuaphoRC0So15c/z94I0NEceu+d1hDe3WgOHi1g+zyRbzNqt46nIwyjtVFQ9YGsmOFcOABx31u+EFNTa4vQwvyMvLju8KwqkKhun3C2TjHZGU5tJfp7Ge9XCtzi8LHeYxZCsK9rdlR8IpDBxjIDkUiUEAplKS+GFGvMWD/5P3RZ+QbAKEwvH43My0ovJOf814qPsL47x3AAhq8R7pN46JkHNjjUIMXtzk3/ue0HEt9x6/FHamSMABcv8FrjLXFsa01MovMnGADpxM2fiQMPs911IIsFcYGHBkc7+Ti2EDEcaS3Ge4WJQv4GnFI1rzsf1qnREWbgOogs0B+molQU6AdMPDisrB9u7MM0Y2EZTzUa8AwEjf/9NkNo9Vc
 8kF9GW9n
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document BPF OOMd policies, supporting kfuncs, and PSI tracepoint
integration in Documentation/bpf/bpf_oom.rst.

Link bpf_oom.rst into Documentation/bpf/index.rst and update the
BPF OOM entry in MAINTAINERS.

Signed-off-by: Ben Gardon <bgardon@google.com>
---
v5 -> v6:
- Expanded documentation to cover proactive kfuncs, PSI tracepoint
  integration, scalar user.oomd_priority xattrs, and the reactive +
  proactive threshold/PSI built-in policies.
---
 Documentation/bpf/bpf_oom.rst | 307 ++++++++++++++++++++++++++++++++++
 Documentation/bpf/index.rst   |   1 +
 MAINTAINERS                   |   3 +
 3 files changed, 311 insertions(+)
 create mode 100644 Documentation/bpf/bpf_oom.rst

diff --git a/Documentation/bpf/bpf_oom.rst b/Documentation/bpf/bpf_oom.rst
new file mode 100644
index 000000000000..e041c8887311
--- /dev/null
+++ b/Documentation/bpf/bpf_oom.rst
@@ -0,0 +1,307 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
+BPF OOM Handling
+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
+
+Overview
+=3D=3D=3D=3D=3D=3D=3D=3D
+
+Linux supports customizing out-of-memory (OOM) handling with BPF in two wa=
ys:
+
+1. **Reactive OOM policies** via ``struct bpf_oom_ops`` (cgroup-attached
+   ``struct_ops``) invoked by ``out_of_memory()`` before the kernel's
+   OOM selector. Policies can choose one or more tasks to terminate,
+   raise ``memory.max`` on the cgroup, or back off while an existing OOM
+   target exits, or abdicate responsibility back to the kernel / next
+   BPF policy.
+2. **Proactive OOM invocation** via ``bpf_out_of_memory()`` callable
+   from ``BPF_PROG_TYPE_SYSCALL`` programs (including their ``bpf_wq``
+   callbacks) and PSI tracepoint handlers to trigger OOM handling
+   without a separate userspace OOM daemon.
+
+BPF OOM handling requires ``CONFIG_CGROUP_BPF=3Dy``, ``CONFIG_MEMCG=3Dy``,
+``CONFIG_BPF_JIT=3Dy``, and ``CONFIG_DEBUG_INFO_BTF=3Dy``. PSI tracepoint
+integration additionally requires ``CONFIG_PSI=3Dy`` and
+``CONFIG_BPF_EVENTS=3Dy``.
+
+Attachment and Execution Order
+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D
+
+A reactive policy defines a ``struct bpf_oom_ops`` map with
+``SEC(".struct_ops.link")`` and attaches it to a cgroup via
+``bpf_map__attach_cgroup_opts()``. ``target_fd =3D=3D 0`` requires
+``CAP_SYS_ADMIN`` and attaches to the caller's cgroup namespace root.
+
+- Attaching to the root cgroup covers system-wide OOMs as well as
+  fallback from descendant memory cgroups.
+- Handlers run in order from the OOMing memory cgroup, upward toward the
+  root, unless a policy is attached with ``BPF_F_PREORDER``, in which
+  case it will run first.
+- Multiple links on the same cgroup are allowed; relative ordering
+  uses ``BPF_F_BEFORE`` / ``BPF_F_AFTER`` with ``BPF_F_LINK`` (and
+  ``BPF_F_ID`` when specifying ``relative_id``). Do not pass
+  ``BPF_F_ALLOW_MULTI`` (rejected with ``-EINVAL``).
+- Handlers are invoked with ``oom_lock`` held and page faults disabled.
+  Sleepable kfuncs (including dual-mode sleepable kfuncs) are restricted
+  via ``is_kfunc_allowed`` to an explicit OOM-safe allowlist
+  (``bpf_mem_cgroup_flush_stats()``, ``bpf_mem_cgroup_raise_max()``, and
+  ``bpf_oom_kill_process()``) to prevent deadlocks on ``mmap_lock`` or
+  ``oom_lock``.
+- Returning a positive value signals that the OOM event has been
+  handled and stops more programs from being invoked. Returning ``<=3D 0``
+  delegates to the next effective handler and ultimately to the in-kernel
+  OOM handler.
+- ``SysRq-f`` (``is_sysrq_oom(oc)``) always bypasses BPF handlers.
+
+Struct Ops Interface
+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
+
+``struct bpf_oom_ops`` (``include/linux/bpf_oom.h``):
+
+.. code-block:: c
+
+    struct bpf_oom_ops {
+        int (*handle_out_of_memory)(struct oom_control *oc,
+                                    struct cgroup *cgrp);
+        char name[BPF_OOM_NAME_MAX_LEN];
+    };
+
+- ``handle_out_of_memory(oc, cgrp)``: Sleepable callback
+  (``SEC("struct_ops.s/handle_out_of_memory")``). ``oc`` is a read-only
+  ``struct oom_control *`` whose ``oc->memcg`` field is verified as
+  ``TRUSTED_OR_NULL`` (``NULL`` for global OOMs, trusted pointer for
+  memcg OOMs). ``cgrp`` is the cgroup where this policy instance is
+  attached. ``handle_out_of_memory`` is required and validated when the
+  ``struct_ops`` map is updated/attached.
+- ``name``: Policy name logged in OOM reports (validated via
+  ``bpf_obj_name_cpy()``; defaults to ``"bpf_defined_policy"`` if empty).
+
+BPF Kfuncs
+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
+
+Kfuncs for ``struct bpf_oom_ops``
+---------------------------------
+
+``int bpf_oom_kill_process(struct oom_control *oc, struct task_struct *tas=
k, const char *message__str)``
+  Sleepable kfunc (restricted via default-deny filter to ``bpf_oom_ops``)
+  that terminates ``task`` through ``oom_kill_process()``, preserving OOM
+  logging, memcg ``memory.events`` accounting, asynchronous OOM memory
+  reclamation, and ``memory.oom.group`` recursive behavior.
+
+  Kernel-enforced constraints:
+
+  - Returns ``-EPERM`` for tasks exempt via ``oom_unkillable_task()`` (suc=
h
+    as ``init`` and kernel threads).
+  - Returns ``-EINVAL`` if ``task->signal->oom_score_adj =3D=3D OOM_SCORE_=
ADJ_MIN``
+    (``-1000``), or if ``oc->memcg`` is non-NULL and ``task`` is outside
+    ``oc->memcg``'s hierarchy.
+  - Returns ``-ESRCH`` if ``task`` has no live ``mm`` or already has
+    ``MMF_OOM_SKIP`` set.
+  - Returns ``-EBUSY`` if ``task`` is in ``vfork()`` (``in_vfork()``).
+
+Kfuncs for Proactive OOM
+------------------------
+
+``int bpf_out_of_memory(struct mem_cgroup *memcg__nullable, int order, u64=
 flags)``
+  Callable from ``BPF_PROG_TYPE_SYSCALL`` programs (and their sleepable
+  ``bpf_wq`` callbacks) and ``tp_btf/psi_avgs_work_tp`` (via sleepable
+  ``bpf_wq`` / ``bpf_task_work``). Acquires ``oom_lock`` (waiting
+  interruptibly for fatal signals if ``BPF_OOM_FLAGS_WAIT_ON_OOM_LOCK``
+  is set, else returning ``-EBUSY`` on contention), accounts
+  ``MEMCG_OOM`` for non-NULL ``memcg``, and runs ``out_of_memory()``,
+  invoking any attached ``bpf_oom_ops`` policies and falling back to
+  ``select_bad_process()`` if unhandled. Root ``memcg`` is normalized to
+  ``NULL``; dying memcgs return ``-EINVAL``. BPF-declared OOMs do not
+  panic the kernel if no eligible task exists, skip
+  ``sysctl_oom_kill_allocating_task``, and omit ``dump_header()`` noise.
+
+To terminate specific tasks without falling back to
+``select_bad_process()``, pair ``bpf_out_of_memory()`` with a
+``BPF_F_PREORDER`` ``bpf_oom_ops`` handler sharing caller-attributed
+state (such as the caller thread ID from ``bpf_get_current_pid_tgid()``,
+since ``bpf_out_of_memory()`` invokes the handler synchronously on the
+calling thread): the proactive caller records its TID around
+``bpf_out_of_memory()``, and the handler checks ``oc->bpf_declared`` and
+the caller TID, calls ``bpf_oom_kill_process()``, and returns ``1``
+(returning ``0`` for other callers or allocation OOMs).
+
+PSI Tracepoint Integration (``tp_btf/psi_avgs_work_tp``)
+--------------------------------------------------------
+
+``tp_btf/psi_avgs_work_tp`` fires when PSI updates pressure averages for
+a cgroup (exposing ``group->cgroup_id``). Because the tracepoint runs in
+non-sleepable context, programs that wish to call sleepable OOM kfuncs
+such as ``bpf_out_of_memory()`` must schedule a sleepable
+``bpf_task_work`` or ``bpf_wq`` callback.
+
+Memory Cgroup Kfuncs
+--------------------
+
+Handlers commonly pair the above with the kfuncs in ``mm/bpf_memcontrol.c`=
`:
+``bpf_get_root_mem_cgroup()``, ``bpf_get_mem_cgroup()``,
+``bpf_put_mem_cgroup()``, ``bpf_mem_cgroup_usage()``,
+``bpf_mem_cgroup_page_state()``, ``bpf_mem_cgroup_vm_events()``,
+``bpf_mem_cgroup_memory_events()``, ``bpf_mem_cgroup_flush_stats()``, and:
+
+``int bpf_mem_cgroup_raise_max(struct mem_cgroup *memcg, u64 max_bytes)``
+  Sleepable kfunc (registered with ``KF_SLEEPABLE``; restricted
+  via ``CAP_SYS_ADMIN`` filters to ``BPF_PROG_TYPE_SYSCALL``,
+  ``bpf_oom_ops``, and sleepable ``bpf_wq``/``bpf_task_work``
+  callbacks from ``tp_btf/psi_avgs_work_tp``) that
+  non-destructively raises ``memcg``'s ``memory.max`` limit to
+  ``max_bytes`` (truncated to ``PAGE_SIZE`` and clamped to
+  ``PAGE_COUNTER_MAX``, which represents unlimited/``"max"``; callers may
+  pass ``U64_MAX``). Only strictly higher limits on live, non-root
+  memory cgroups are accepted (returning ``-EINVAL`` otherwise) so no
+  reclaim is triggered while holding ``oom_lock``. On cgroup v1, enforces
+  ``memory.max <=3D memsw.max`` and returns ``-EBUSY`` if
+  ``memcg_max_mutex`` is contended. Included for custom BPF OOM policies;
+  not yet integrated into the built-in BPF OOMd policies below.
+
+To check whether a task is still actively exiting due to OOM, read
+``BPF_CORE_READ(task, signal, oom_mm)`` via CO-RE and verify it is
+non-NULL with ``MMF_OOM_SKIP`` clear (``signal->oom_mm`` remains set
+after the OOM reaper finishes and sets ``MMF_OOM_SKIP``).
+
+Built-in BPF OOMd Policies
+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D
+
+A suite of three precompiled (light skeleton) BPF OOMd policies lives
+under ``kernel/bpf/preload/oomd/``, sharing minimal CO-RE stubs and
+cgroup lookup helpers in ``oomd_common.bpf.h`` and organizing reactive
+selection into ``oomd_priority.h``, ``oomd_cgroup_priority.bpf.h``,
+``oomd_pgscan.bpf.h``, and ``oomd_cgroup_selection.bpf.h``.
+
+Shared Selection Criteria
+-------------------------
+
+Inspired by ``systemd-oomd`` and generalized to a scalar priority on the
+``oom_score_adj`` scale ``[-1000, 1000]`` (higher values are terminated
+first):
+
+- Selection starts at a policy's *base* memcg (distinct from the
+  cgroup hierarchy *root* memcg) and stops immediately if the base
+  memcg or any root-owned ancestor is "omitted".
+- Candidates are leaf cgroups or non-root ``memory.oom.group`` cgroups,
+  found via greedy top-down depth-first search with backtracking (up to
+  depth 32 / 512 steps, tracking visited cgroups in a generation-tagged
+  LRU hash map).
+- Effective cgroup priority is resolved top-down from root-owned cgroup
+  xattrs (non-root-owned, world-writable, or non-root group-writable
+  non-sticky cgroups have their xattrs ignored so unprivileged users
+  cannot exempt delegated subtrees; matching ``systemd-oomd``, this
+  relies on ``user.*`` xattrs and assumes untrusted workloads are not
+  granted write access to root-owned cgroups via capability-less UID 0
+  without a user namespace or permissive POSIX ACLs):
+
+  - ``user.oomd_omit=3D"1"`` (or ``user.oomd_priority=3D"-1000"``):
+    ``-1000`` (omitted; never descended into).
+  - ``user.oomd_avoid=3D"1"``: ``-500`` (deprioritized).
+  - ``user.oomd_priority=3D"<int>"``: scalar priority in ``[-1000, 1000]``
+    (out-of-range or malformed values are ignored and treated as unset;
+    positive values ``1..1000`` prioritize a cgroup ahead of unmarked
+    cgroups). When both ``user.oomd_avoid=3D"1"`` and
+    ``user.oomd_priority`` are set on the same cgroup, the lower (more
+    protective) value wins (``min(-500, priority)``).
+  - Unmarked cgroups inherit their parent's effective priority (default
+    ``0``).
+
+- At each level, children are ranked by effective priority (descending),
+  then periodically sampled ``memory.stat`` ``pgscan`` delta descending
+  (stale samples expire so old reclaim does not bias later OOMs), then
+  ``memory.current``.
+- Once a cgroup is chosen, all eligible tasks in that cgroup (and its
+  populated descendants for ``memory.oom.group``) are terminated via
+  ``bpf_oom_kill_process()``, sparing ``OOM_SCORE_ADJ_MIN``, ``init``,
+  kernel threads, and ``vfork()`` tasks.
+
+Reactive Policy (``CONFIG_BPF_PRELOAD_OOMD_REACTIVE``)
+------------------------------------------------------
+
+``kernel/bpf/preload/oomd/oomd_reactive.bpf.c`` (``bool`` under
+``BPF_PRELOAD``, requires ``CONFIG_BPF_LSM=3Dy``):
+
+- Attached to the root cgroup at boot by default when
+  ``CONFIG_BPF_PRELOAD_OOMD_REACTIVE=3Dy`` (disable at boot with
+  ``bpf_preload_oomd_reactive.enabled=3D0``, or write ``0`` to
+  ``/sys/module/bpf_preload_oomd_reactive/parameters/enabled`` at
+  runtime to detach the link, stop the ``pgscan`` sampler, and release
+  kernel references).
+- Inspect the attached link with ``bpftool link``, detach it at runtime
+  with ``BPF_LINK_DETACH``, or atomically swap it to another
+  ``bpf_oom_ops`` map with ``BPF_LINK_UPDATE``.
+- Samples ``pgscan`` deltas asynchronously every 1 second via a
+  ``bpf_timer`` and sleepable ``bpf_wq`` (started by the boot loader;
+  entries expire after 2 seconds).
+- For reactive allocation OOMs (``!oc->bpf_declared``), considers all
+  non-omitted candidates (priority ``> -1000``).
+- For BPF-declared proactive OOMs (``oc->bpf_declared``), enforces
+  ``oomd_proactive_min_priority`` (defaults to ``0``, clamped
+  to at least ``-999``) so ``user.oomd_avoid`` and negative-priority
+  cgroups are spared from proactive reclaim.
+- Pins ``oomd_proactive_min_priority`` and
+  ``oomd_reactive_decisions`` into ``init_user_ns`` ``bpffs`` when
+  mounted.
+- Any user-loaded ``bpf_oom_ops`` policy attached to a descendant cgroup
+  or to the root cgroup with ``BPF_F_PREORDER`` / ``BPF_F_BEFORE`` runs
+  ahead of the built-in policy.
+
+Proactive Free Memory Threshold Trigger (``CONFIG_BPF_PRELOAD_OOMD_THRESHO=
LD``)
+--------------------------------------------------------------------------=
-----
+
+``kernel/bpf/preload/oomd/oomd_threshold.bpf.c`` (``bool`` under
+``BPF_PRELOAD``, 64-bit kernels, requires ``CONFIG_KALLSYMS_ALL=3Dy``):
+
+- Started at boot by default when ``CONFIG_BPF_PRELOAD_OOMD_THRESHOLD=3Dy`=
`
+  (disable at boot with ``bpf_preload_oomd_threshold.enabled=3D0``, or
+  write ``0`` to
+  ``/sys/module/bpf_preload_oomd_threshold/parameters/enabled`` at
+  runtime to stop the timer and release kernel references).
+- Runs a 1-second ``bpf_timer`` callback. When
+  ``oomd_threshold_config`` (a ``struct oomd_threshold_config`` array
+  entry updated atomically with ``BPF_F_LOCK``) has a non-zero
+  ``free_mem_target`` (starts at ``0``, inactive until configured) and
+  available memory =E2=80=94 counting clean evictable file page cache
+  (``max(0, NR_INACTIVE_FILE + NR_ACTIVE_FILE - NR_FILE_DIRTY - NR_WRITEBA=
CK)``)
+  alongside remaining headroom under ``base_cgid`` and its capped
+  ancestors (or host ``NR_FREE_PAGES`` when ``base_cgid`` is ``0``) =E2=80=
=94
+  drops below ``free_mem_target``, schedules a sleepable ``bpf_wq``
+  callback to flush memcg stats, re-check headroom, and invoke
+  ``bpf_out_of_memory()``. Candidate selection and whole-cgroup
+  termination are handled by the attached ``bpf_oom_ops`` policy (such
+  as ``CONFIG_BPF_PRELOAD_OOMD_REACTIVE``).
+- Pins its 2 configuration and stats maps (``oomd_threshold_config``
+  and ``oomd_threshold_stats``) into ``init_user_ns`` ``bpffs`` when
+  mounted.
+
+Proactive PSI Trigger (``CONFIG_BPF_PRELOAD_OOMD_PSI``)
+-------------------------------------------------------
+
+``kernel/bpf/preload/oomd/oomd_psi.bpf.c`` (``bool`` under
+``BPF_PRELOAD``, 64-bit kernels, requires ``CONFIG_PSI=3Dy`` and
+``CONFIG_BPF_EVENTS=3Dy``):
+
+- Attaches to ``tp_btf/psi_avgs_work_tp`` at boot by default when
+  ``CONFIG_BPF_PRELOAD_OOMD_PSI=3Dy`` (disable at boot with
+  ``bpf_preload_oomd_psi.enabled=3D0``, or write ``0`` to
+  ``/sys/module/bpf_preload_oomd_psi/parameters/enabled`` at runtime to
+  detach the tracepoint link and release kernel references).
+- When ``oomd_psi_threshold_pct`` is non-zero (starts at ``0``, safe
+  no-op until configured) and a monitored cgroup's 10-second ``full``
+  memory PSI average (``avg10``) reaches the threshold, dispatches a
+  sleepable ``bpf_wq`` callback (rate-limited per cgroup by
+  ``oomd_psi_cooldown_ms``) to invoke ``bpf_out_of_memory()`` on the
+  pressured cgroup (or globally for root). Candidate selection and
+  whole-cgroup termination are handled by the attached ``bpf_oom_ops``
+  policy (such as ``CONFIG_BPF_PRELOAD_OOMD_REACTIVE``).
+- Because memory PSI stalls (including self-inflicted ``memory.high``
+  throttling in delegated subtrees) propagate upward to ancestor slices
+  and the root ``psi_group``, matching ``systemd-oomd``
+  ``ManagedOOMMemoryPressure=3D``, operators on multi-tenant hosts should
+  scope ``oomd_psi_monitored_cgid`` to trusted/isolated slices or
+  protect unrelated workloads with ``user.oomd_omit`` /
+  ``user.oomd_avoid`` / ``oomd_proactive_min_priority``.
+- Pins its 4 configuration and stats maps (``oomd_psi_threshold_pct``,
+  ``oomd_psi_monitored_cgid``, ``oomd_psi_cooldown_ms``, and
+  ``oomd_psi_stats``) into ``init_user_ns`` ``bpffs`` when mounted.
diff --git a/Documentation/bpf/index.rst b/Documentation/bpf/index.rst
index 638a00d42bc2..f226cfc41dc7 100644
--- a/Documentation/bpf/index.rst
+++ b/Documentation/bpf/index.rst
@@ -22,6 +22,7 @@ that goes into great technical depth about the BPF Archit=
ecture.
    kfuncs
    cpumasks
    fs_kfuncs
+   bpf_oom
    programs
    maps
    bpf_prog_run
diff --git a/MAINTAINERS b/MAINTAINERS
index 99f94a6b1648..c20e06b82246 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -5178,7 +5178,10 @@ M:	Shakeel Butt <shakeel.butt@linux.dev>
 L:	bpf@vger.kernel.org
 L:	linux-mm@kvack.org
 S:	Maintained
+F:	Documentation/bpf/bpf_oom.rst
 F:	include/linux/bpf_oom.h
+F:	kernel/bpf/preload/bpf_preload_oomd_*.c
+F:	kernel/bpf/preload/oomd/
 F:	mm/bpf_memcontrol.c
 F:	mm/bpf_oom.c
=20
--=20
2.98.0.rc1.299.g237ac43ce3-goog


