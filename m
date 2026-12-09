Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9B9AF606A33F
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 18:34:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pcy53aAn
Received: by kanga.kvack.org (Postfix)
	id E39156B05C6; Wed,  9 Dec 2026 13:33:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E11576B05C9; Wed,  9 Dec 2026 13:33:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D27576B05CA; Wed,  9 Dec 2026 13:33:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 942626B05C6
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 13:33:18 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 280CE1C3D04
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:33:18 +0000 (UTC)
X-FDA: 85525292076.19.CF0B2D6
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	by imf28.hostedemail.com (Postfix) with ESMTP id 5834AC0005
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:33:16 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=pcy53aAn;
	spf=pass (imf28.hostedemail.com: domain of 3654ZawcKCO4RWQhTedWeeWbU.SecbYdkn-ccalQSa.ehW@flex--bgardon.bounces.google.com designates 209.85.167.200 as permitted sender) smtp.mailfrom=3654ZawcKCO4RWQhTedWeeWbU.SecbYdkn-ccalQSa.ehW@flex--bgardon.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796841196;
	b=flpGQfTJdPnAfmXJyuapKOtuaDXOZG4Oiz9ZtxEG7dHt/l5IvAaGrcL+blIJZ2M0DLwpKl
	PlWjuGtggiYXZF0uorcMxC6ypvqw+uo9upR672f3TDhbm2WrITwTgdIBQp8TANcllqXXMa
	Gv2ip1b0H0HuaazVauYpxtB8BMHS3Hs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796841196;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=d9hjp5p1OuEf3eqD/n2pkQC4MccH8t5JG70noMhGdyU=;
	b=OrXKtgPB0VX3sdRDhRpHxC7drvgtXCmWD/vZoHqnE/g1R1Ijvv5We1wR10HFxzyBkjG4TP
	42cNfws3PL99ao9G1XJVt+qifJpBxk2k1EzcL0pSJUZT2jMDI3d2qWUOszTl2p5TUOwANE
	QTKkeGFCKpdeVDxs45W1lOyLrFnmqGs=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=pcy53aAn;
	spf=pass (imf28.hostedemail.com: domain of 3654ZawcKCO4RWQhTedWeeWbU.SecbYdkn-ccalQSa.ehW@flex--bgardon.bounces.google.com designates 209.85.167.200 as permitted sender) smtp.mailfrom=3654ZawcKCO4RWQhTedWeeWbU.SecbYdkn-ccalQSa.ehW@flex--bgardon.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-5384e381fbbso1137200b6e.2
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 10:33:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796841195; x=1797445995; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d9hjp5p1OuEf3eqD/n2pkQC4MccH8t5JG70noMhGdyU=;
        b=pcy53aAnV5J9SOHXfwgFUxkbIdD2OAqRf52zF3m6yGwp48UJ/SAApjbxr6gGIOh1OU
         nz3vLtBUnc3buf1MRXR/Qu7YPUpxaDfV1tL8o2Z8rYKcKXNMY2ovYFar/bQ+Zcrb6y2j
         /c2+ZHamgWjJoeQ7ThJoLbssSm7JxtcGoDiOt4QXtZfXzAF/ubF4Ai9wpfh6Z9Lw/OFI
         8AOIIse0FTdOHzZYPRQZuHiBNrzHfJJPOKUlUkmBIi0kOv9bMHNt6jXI+Tb3R6kjg/6D
         pRBtp2SGfZybrRJoyozL+v4NDwQk5OAUY/27JHMuXXC06acreI0LSTI3UACAdOjExXfx
         UWlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841195; x=1797445995;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d9hjp5p1OuEf3eqD/n2pkQC4MccH8t5JG70noMhGdyU=;
        b=zRNKo/i5lJP3Hz4I6LDEh01D9WP4RE6AeadiGCBAgNSZaxFx1HnRj9aWUYPGNbHdy7
         RamuU9as/p0ricxfyFfSV8rSyJ2J/pOyyzj7hk1UUAA51qVBTuPRDkfD2cIdbkfLdoNU
         kZboCwR9FCLRXugIR9A/0hdmhjKcxOVcxWudKKJnLeSpJ5Urc967IFUg682AflEnUtFT
         xJ6dEtwY/+wwMMzpLs9rjUy6j+eMLLIBZr0BzjKrGtYbMFeZyL35nzGfgssgSBea5hEq
         OSudYyTKu3UWkurTtJk9GEaw0Z6PpJTFBaYW3vb5C73IRmBTCUOWRgkyKRNnax6bZwbV
         g2XA==
X-Forwarded-Encrypted: i=1; AL+hErF5WZn0I9xalMMbqKbihcZokuGEkZu5cAe/hWt3gXChSDNuwLTdhkHgTM9eBZlxQWF+v3DJMF/TDQ==@kvack.org
X-Gm-Message-State: AB4q+uEEqfNDMTrfI1OBREB+COR0Bn4eD3tvrs2zg1CpBj2bsDAjikFK
	uO6JYke2QAWXcBTVz3r5lQ9nUIHsObiSIMEtySq4X+bRespP01A9I3x4py7luiy7T5Iw5SPXZP+
	kOH9r+kCi0A==
X-Received: from jagd19-n1.prod.google.com ([2002:a05:6639:13:10b0:624:431a:23ce])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:4fde:b0:568:2816:33bc
 with SMTP id 5614622812f47-57f93eacf38mr3165356b6e.66.1796841195115; Wed, 09
 Dec 2026 10:33:15 -0800 (PST)
Date: Wed,  9 Dec 2026 10:32:32 -0800
In-Reply-To: <20261209183232.2129429-1-bgardon@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261209183232.2129429-1-bgardon@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209183232.2129429-14-bgardon@google.com>
Subject: [PATCH bpf-next v5 13/13] Documentation/bpf: Document BPF OOM
 handling and kfuncs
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
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 5834AC0005
X-Rspam-User:
X-Stat-Signature: fhdnsm8rdu98i6rpfkwqhwg5mcf7ufp7
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796841196-238606
X-HE-Meta: U2FsdGVkX18uMap7/gyGSdfJVOzR7kHdtFzWeIx7fkK/PJ84GRxXLnqoi3ZL+Jruw3vGEcvUehIYBvrR9Lv6cdLVNfBDIiRx6hu319aVvbdBqfzta/ByiWr2uWwFl1rPaToFQT435JB2DfUNVKxNCGcttn+sQgNI3xJJr37GWiaA5Wf16Lw0JxPg/Gk0Z1wBqhwlxYDZ6UWGVP/6QrggkxNiGSjszRxqpEv0QP4acTLBeDpNo0GWT/bRBkgeyj57wDBlzzFhmTipQtgfNKuqSTRJzTstcyn30AzDJdg0Ji4mBy+fOU4HyKTzlkyl2RpPKA+TSwF6iLducoG+2S4FP/DIRw0iA/oYLmAgEPdMM9d5gtr0G63gLeFXHF2oW03dz+ywh9/sbrm/7GYqLrVtS6Vi85c6/GqLCPPFJsI3QV9a8Qwn5YsCeOauNnYuAzYQQXpAbW5zDdH8eSqw2a6rtrONakHvILl08B1JHixc5WFIy4UsX/z8AY6aYX2BhQnLhmUbqz+GotTk2fLFEodOhBLYcUU1X5hzSxZZ8JSNh0NO3DPa6DSJdnF26bKxp6AYLqgunt+5siecbL8Oj98BUNVya30iVeiw/zH7cnShRlFvcdTfSAiXiTR0KC4KLNeUO76FYZfyQgoWL+s8CyslZX3sDKjpD3aQK7SW6RoFekQC7TrCQ0c6H9dX6uFJFLs9q2lFS/aEVbtKD/9sYE/Hu5rOeTE2vYwIrllLaOZUreU76SMswESR75Krr4JYtpQ0mEKyJADMUjZa9cyq9ij5AqJCGn21AL6zxqHwcPvD45QsaosB02Cz2cbwbpchsH4bDgGK2SMJyQLooyHgAX75rg2clWtcvLyS8f7GXSvudRmAZPNRyV6r7503hIJSZ9IDTxLR4gKmEZygFOycKCpDnfnplU8evp8O9EH1lQVNHW19FIlqcVjmCsT69jROONcttNrlhPe3rrTgrxlZZLI
 +CAeXJND
 YewM48HsPguNxW9A/wZpufurKyAyDHkS+17MtxRuWjPgfHga6wGqN5chtuniqokZsAO4oCSoEpgYY3gKJbgGOsdG2RXl8GOzJnz2K/U0nJNz4n+LPxPa3OR29canLBWVXSTqSBzZLOX+zeIf0nxfUPkXdQ/bM0XSz+G97aCjHUu91klPALoP5PGCzIjZkhiX8zNuQqcRCPHK45DuI1WbkZLTZ1Fs9JqRX6yNWvaXmtmrnLEjO5Yo6/KcgBVGMFwc4/pfSgq190ntCSBQyYR5+KOTe2nw8qPowSGrpOthkmBMRs2U4P+mTi635B9iMXj3/B7b+AYlRcqi2HQ8efcQyzKqtFnh+9V/SUxNjroiXbexYnZCiuIJKZpYOVVNo5EvRX6iwTIsW3HsL1ZKclQpgbWCGxojteKCcw0HopPnM02SzglYRvIaItMc0FhBjw7/+rAMf0EJIaIMhzY9kuEEK0kjnMKvPa3V3V3JCOL+QbVoS0c9NhpTv/pIzk1sZo6vAjmv2AlX4czGZEy/IklHJrVEWKExXpNW3X/M5QULJJg3sBpG7goar5LYgFt+Kjoa50gsq4YlZcssEhMgUJLTQ/N0112oWpQXJw0ebtOTlKqOixMO8xPJp36OvIy17G/Evb23cN8tqyJQ0Pf1ITx/g0KyjsjLq9UTRXQb45g1ETHN2qLb/9uCtFGPjmalS5r7qN1j+hd/lncNF5AktR4oZzLokN8qqrmY1o8dCHqXSk9BcLiRs59VZqBjohsN9JZnOaJwVX1oGg8WkZKMG1ZQuQDO5PS7q//8IlTxxb3inY7OT6HHZPhDoruPgj7tq+sjp/7UAdNHYUhNHPSRDuu1JnmhkJxj2xk1NbCTpZDhT2GQ7t8kBuYQfpW6T5T3LizbY8EBlG3vVAMnhnkT2HiGK8wOkXbVIH/MmJOse5t9m+CTeB3g=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document reactive BPF OOM policy attachment, execution semantics,
kfuncs, and the built-in CONFIG_BPF_PRELOAD_OOMD policy in
Documentation/bpf/bpf_oom.rst, link it into Documentation/bpf/index.rst,
and add it to the BPF OOM entry in MAINTAINERS.

Signed-off-by: Ben Gardon <bgardon@google.com>
---
 Documentation/bpf/bpf_oom.rst | 117 ++++++++++++++++++++++++++++++++++
 Documentation/bpf/index.rst   |   1 +
 MAINTAINERS                   |   1 +
 3 files changed, 119 insertions(+)
 create mode 100644 Documentation/bpf/bpf_oom.rst

diff --git a/Documentation/bpf/bpf_oom.rst b/Documentation/bpf/bpf_oom.rst
new file mode 100644
index 000000000000..a4a5ac0f05ef
--- /dev/null
+++ b/Documentation/bpf/bpf_oom.rst
@@ -0,0 +1,117 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+================
+BPF OOM Handling
+================
+
+Overview
+========
+
+Linux supports customizing out-of-memory (OOM) handling with BPF via
+``struct bpf_oom_ops`` (cgroup-attached ``struct_ops``) invoked by
+``out_of_memory()`` before the kernel's OOM selector. Policies can choose
+one or more tasks to terminate or back off while an existing OOM target
+exits.
+
+BPF OOM handling requires ``CONFIG_CGROUP_BPF=y`` and ``CONFIG_MEMCG=y``.
+
+Attachment and Execution Order
+==============================
+
+A reactive policy defines a ``struct bpf_oom_ops`` map with
+``SEC(".struct_ops.link")`` and attaches it to a cgroup v2 directory via
+``bpf_map__attach_cgroup_opts()``.
+
+- Attaching to the root cgroup covers system-wide OOMs as well as
+  fallback from descendant memory cgroups.
+- Effective handlers run from the OOMing memory cgroup upward toward the
+  root by default, unless an ancestor attaches with ``BPF_F_PREORDER``.
+- Multiple links on the same cgroup are allowed; relative ordering
+  uses ``BPF_F_BEFORE`` / ``BPF_F_AFTER`` with ``BPF_F_LINK`` (and
+  ``BPF_F_ID`` when specifying ``relative_id``). Do not pass
+  ``BPF_F_ALLOW_MULTI`` (rejected with ``-EINVAL``).
+- Handlers are invoked with ``oom_lock`` held and page faults disabled.
+  Sleepable kfuncs (including dual-mode sleepable kfuncs) are restricted
+  via ``is_kfunc_allowed`` to an explicit OOM-safe allowlist
+  (``bpf_mem_cgroup_flush_stats()`` and ``bpf_oom_kill_process()``) to
+  prevent deadlocks on ``mmap_lock`` or ``oom_lock``.
+- Returning a positive value signals that the OOM event has been
+  handled and stops traversal. Returning ``<= 0`` delegates to the
+  next effective handler and ultimately to the in-kernel OOM handler.
+- ``SysRq-f`` (``is_sysrq_oom(oc)``) always bypasses BPF handlers.
+
+Struct Ops Interface
+====================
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
+==========
+
+Kfuncs for ``struct bpf_oom_ops``
+---------------------------------
+
+``int bpf_oom_kill_process(struct oom_control *oc, struct task_struct *task, const char *message__str)``
+  Sleepable kfunc (restricted via default-deny filter to ``bpf_oom_ops``)
+  that terminates ``task`` through ``oom_kill_process()``, preserving OOM
+  logging, memcg ``memory.events`` accounting, asynchronous OOM memory
+  reclamation, and ``memory.oom.group`` recursive behavior.
+
+  Kernel-enforced constraints:
+
+  - Returns ``-EPERM`` for tasks exempt via ``oom_unkillable_task()`` (such
+    as ``init`` and kernel threads).
+  - Returns ``-EINVAL`` if ``task->signal->oom_score_adj == OOM_SCORE_ADJ_MIN``
+    (``-1000``), or if ``oc->memcg`` is non-NULL and ``task`` is outside
+    ``oc->memcg``'s hierarchy.
+  - Returns ``-ESRCH`` if ``task`` has no live ``mm`` or already has
+    ``MMF_OOM_SKIP`` set.
+  - Returns ``-EBUSY`` if ``task`` is in ``vfork()`` (``in_vfork()``).
+
+Memory Cgroup Kfuncs
+--------------------
+
+Handlers commonly pair the above with the kfuncs in ``mm/bpf_memcontrol.c``:
+``bpf_get_root_mem_cgroup()``, ``bpf_get_mem_cgroup()``,
+``bpf_put_mem_cgroup()``, ``bpf_mem_cgroup_usage()``,
+``bpf_mem_cgroup_page_state()``, ``bpf_mem_cgroup_vm_events()``,
+``bpf_mem_cgroup_memory_events()``, and ``bpf_mem_cgroup_flush_stats()``.
+
+To check whether a task is already exiting due to OOM, read
+``BPF_CORE_READ(task, signal, oom_mm) != NULL`` directly via CO-RE.
+
+Built-in Policy (``CONFIG_BPF_PRELOAD_OOMD``)
+=============================================
+
+A precompiled (light skeleton) ``systemd-oomd``-style BPF OOM policy is
+available under ``kernel/bpf/preload/oom/reactive-systemd-oomd/`` via
+``CONFIG_BPF_PRELOAD_OOMD`` (``tristate`` under ``BPF_PRELOAD``):
+
+- Enable at boot with ``bpf_preload_oomd.enabled=1`` or at runtime via
+  ``/sys/module/bpf_preload_oomd/parameters/enabled``.
+- Pins ``oomd_policies`` (optional per-cgroup ``OMIT``/``AVOID``
+  preferences) and ``oomd_decisions`` (last OOM decision) in ``bpffs``
+  when mounted. With an empty ``oomd_policies`` map, it ranks leaf and
+  ``memory.oom.group`` cgroups by ``pgscan`` delta with ``memory.current``
+  as a tie-breaker.
+- Any user-loaded ``bpf_oom_ops`` policy attached to a descendant cgroup
+  or to the root cgroup with ``BPF_F_PREORDER`` runs ahead of the built-in
+  policy.
diff --git a/Documentation/bpf/index.rst b/Documentation/bpf/index.rst
index 638a00d42bc2..f226cfc41dc7 100644
--- a/Documentation/bpf/index.rst
+++ b/Documentation/bpf/index.rst
@@ -22,6 +22,7 @@ that goes into great technical depth about the BPF Architecture.
    kfuncs
    cpumasks
    fs_kfuncs
+   bpf_oom
    programs
    maps
    bpf_prog_run
diff --git a/MAINTAINERS b/MAINTAINERS
index d4ef52c5594b..d363c490604b 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -5177,6 +5177,7 @@ M:	Shakeel Butt <shakeel.butt@linux.dev>
 L:	bpf@vger.kernel.org
 L:	linux-mm@kvack.org
 S:	Maintained
+F:	Documentation/bpf/bpf_oom.rst
 F:	include/linux/bpf_oom.h
 F:	mm/bpf_memcontrol.c
 F:	mm/bpf_oom.c
-- 
2.56.1.987.g2ec0ab4260-goog


