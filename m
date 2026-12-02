Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1388560A3803
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 02:39:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ud3jCaQi
Received: by kanga.kvack.org (Postfix)
	id AA1FA6B05BD; Tue,  1 Dec 2026 21:39:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A0D5B6B05DC; Tue,  1 Dec 2026 21:39:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8CB6D6B05E2; Tue,  1 Dec 2026 21:39:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 595696B05BD
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 21:39:29 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id D59A5140188
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:39:28 +0000 (UTC)
X-FDA: 85497486816.27.3EACD19
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	by imf11.hostedemail.com (Postfix) with ESMTP id E584640009
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:39:26 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Ud3jCaQi;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf11.hostedemail.com: domain of kmehltretter@gmail.com designates 209.85.128.49 as permitted sender) smtp.mailfrom=kmehltretter@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796179167;
	b=rev1MQf3xMIInaiN338AdFAdh3vyX2UL5duge+c2TryYU8Skenir5IrAvjvN3xZ+aYa67d
	qhG17eYhe0h1ZTk/gJQiMjRXG/mcLacsXBF8Uz6BWHIRP6A3VQ7aIog1APSVPgTvhIjn/3
	MMrc0guSksprLXvNQmUFISlr9evfBZ4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796179167;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HRaytBI1SjRpI3F+Fh1Ql+RUhBxMbGZrIj+4Fzsl2yc=;
	b=Y0bpE8GHn9Pvw4HxDUVfAASeY6KImtBGmAAdHLXNCwEoj9pSOGb46c001v0oVMiDiNtUrC
	2m0nRQFQqiJtxXt6RoPtXqrpOG5V+cPzxnSxRNsSlGlTkjRve+CcXS6/qmTxt8IgHJDElf
	FcdCkGKQ3K+CXvPnaDyhzi5dQ4Rplbw=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Ud3jCaQi;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf11.hostedemail.com: domain of kmehltretter@gmail.com designates 209.85.128.49 as permitted sender) smtp.mailfrom=kmehltretter@gmail.com
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so62494935e9.2
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 18:39:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796179166; x=1796783966; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HRaytBI1SjRpI3F+Fh1Ql+RUhBxMbGZrIj+4Fzsl2yc=;
        b=Ud3jCaQiQv2XCUBtpOYb1aCfhoawlWWtJIGGlbsFl/wrMhX3VGzWZzp/8hg9xQLIeM
         7fhI55q0ZebUNrV+87u0wAFJCQMZTrwRptJR8d35y0bQk4BUxtt8dHj79R9UwqgYSaII
         da7Ozdf8R2CXJ0T7ZYfa3mP230m4xt+78fP5fAW3mksNuVlYGuEswMly9XO/j6j7wXuS
         fpbXa0y0Dj5VlNq4NQILK1SJ38Eqanz9Pg4hWHucInwwjBOd+xrCcawLylPwREGU6WbH
         aG4UoZqgxiCtkuG1Vl3PtqEY33YO8jF8knEMULBzRdxhqcXwAR1o9E3PCyQZZqjYfLCf
         u9Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796179166; x=1796783966;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HRaytBI1SjRpI3F+Fh1Ql+RUhBxMbGZrIj+4Fzsl2yc=;
        b=e+nox/u0kvtBALyUpPPKd4vzTVRDLpMfXxY+Nj2IWzSS1vg0FM4CAiKtSjNygpRaUM
         pbBTiaBs93jMVHH01Eve74z0eSprRkZRBBAAfCIwA1+0yDXnaDRVZ5nKxImOWSprmppD
         TpInCycu763GZuqyCjQtLm4bjN3KKDiyrvH2gr9cOWw6+0BydmRs9oYK2iJgdZFScSi/
         wBwLMi1Jy4qj1XGzHsMzeIW8xsNzp+efZ+CxvDuG2sxBpT3yjbl+PW6K4xexmUvryEzH
         cKqcIoe4m7/ZS2muaVLakA/XN4PSKau0SsvAg6PzOcM4NNufevcYRiBpiY1GrocyXaId
         fpVA==
X-Forwarded-Encrypted: i=1; AL+hErFvErowzdRDGOE7pafNVR4wlI8oifMEZYJpGV1shd4HnMvGWgCkrap7CM/Ek5Xgo4xSy3sSrUvRzw==@kvack.org
X-Gm-Message-State: APuU4Z/0933ZTxOsCowQ969BlZf3LAwbvtSZ7vtsulo9yv5jZn2WfsJP
	w0ruon+IaYzc4Y58PZ67ks9Ky0Ssscu1YmLaeeKNxd0ArENm8Iu8YnjW
X-Gm-Gg: AZFdTZd8TxysoAtrbN6BJSKFRhJexOtEbTQfqNfSW6em7T1QUGl9NlrtS2ualQX46N8
	IFnTo28hNvvXG6A9+2oMnPsV3/c9zT2suPcJjsTHWRpeNlHDJFnRAfyJhoyhp63PbDxg+ar+Xnj
	VAtuqUZKrJxZNZXuBaJ5/QrBvxyPs3vZSYiGl8w8yPaxD6fImFVFF3OfsZrggcnO6ZpJ/R6UVu2
	VgPWrveJAD7j5ygHuKj2IKyCsBVzIVRwHX3SMTnnEQhQmxOYkNlCupgaF+i9G/OEZD3XKo86AGr
	o44cAzIbdBhtk0orENOeJ8m3DP5EXQSdXsVF+hL4Lhh6u/9Lwbk/Dwz9Y/YQe2rJ/l4mD7nrVWs
	3Rbx7e5xMymtDqNl9pP+4w122A9U4g166deaOe7/KSUBd5m8T2WlfSsHwvr7LnXHh3/ofj+/3sG
	9/7DR+tFizDZWcswBjUyrnWBL+jU+IafKmleTOOxBKFxiZbVA8xYDpY9JVdAD2ruS7WwEIUnylQ
	Hmmb3QExe/GF105cPxSIo/64+b3Wzozz4ZkSiRkoVTJfGlf9zAvFmpfw4J1hB56v7ndoabYw+8h
	Yw6ENgSLOJWxiYdISoSOTNBkrN3qvwZ+OO66Y3lu+m+XVh51rQgU07fb9++d085/jQsRHM4J64H
	h+reHxQ5bhLxOcMNA4BVW8emQn1/Cmd0byb0ovigYpbfLK0b991eanVC4N2/h+GjyZaWGIp9nic
	Y6Y39WCAPOQcuea2o5VCIKFNNblhg0Gh73TiP58UTIyj2xwWgS85dk4A==
X-Received: by 2002:a05:600c:470a:b0:4a1:d459:db4b with SMTP id 5b1f17b1804b1-4bb8893071fmr744279505e9.24.1796179165292;
        Tue, 01 Dec 2026 18:39:25 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a02-3100-a5c9-8d01-34fb-c870-a93e-3922.310.pool.telefonica.de. [2a02:3100:a5c9:8d01:34fb:c870:a93e:3922])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb90660cb4sm1056804345e9.2.2026.12.01.18.39.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 18:39:24 -0800 (PST)
From: Karl Mehltretter <kmehltretter@gmail.com>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Alexei Starovoitov <ast@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>
Cc: Karl Mehltretter <kmehltretter@gmail.com>,
	Harry Yoo <harry@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@linutronix.de>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Amery Hung <ameryhung@gmail.com>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Swaraj Gaikwad <swarajgaikwad1925@gmail.com>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	bpf@vger.kernel.org,
	linux-mm@kvack.org,
	linux-rt-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v3 1/2] bpf: Move arena allocations and frees outside arena->spinlock
Date: Wed,  2 Dec 2026 03:35:05 +0100
Message-Id: <20261202023506.35176-2-kmehltretter@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261202023506.35176-1-kmehltretter@gmail.com>
References: <20261202023506.35176-1-kmehltretter@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 3g1orgby7mfdtwmr4ui8dji7ze5i9iie
X-Rspam-User:
X-Rspamd-Queue-Id: E584640009
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796179166-233663
X-HE-Meta: U2FsdGVkX1+Bxtcrm72X9KpL5d1RxO5mf5oiMw2UdsYQjxo0pjJjONw76Boy94QrSb3066TYonMGu3V6y28Mp3aQfPvZ7BTFdvFnPzu8xb0QS8PZTNBmH1kMictOHQ0YNYIrRcNGN7+f2XuDRtazK31tUp1KGYQQsDemYqWan/tjo7npSYYTP+PN2gvseV7dQ42ddDiTlTcg8ty4ALXGKLlbU/b3tF+qUdgNNEwpjrS5DC+xqMRlMi+p/mRTe7bsM3PUsxNz3WuScrB3PufhkK8OEcUk+4DwVKatjBO/CLnQ6bkEmeQ9iydhXCDpaoaml9uFP88mf3ALWkWf0PmhNtz9wDRSnwxLd41Ht4olDL2JfP91ppjKvD3G19oNXNxxPUGNO55TdC+sa5pOAKyvAubfSbZC8DYQMYfaUAeFJ594p6Rv79YT0+gssB83iAL/LiCIJisi1vN39uyrZ6Sp2e0xURF2FSRfdoll/a59Tl9z2wciCruo/W5huzm9eOg1Nzzu/oatYwQehu5BVKanUZa+njhypfxs0UsyYRESGubfgm0BRbzTaKzQq5byj31NrOzvxBceOkGKHVpdHQxm7ULIsEQag5uuMrBmGH7vo65IyiY8uHMZB1wHHAZdx2Cak9BK4J2VpciMweudERaFY4JMLvjQhpLkRSzeEVQ1PZqzwkNjvZjexEWx3WV9CnUh3l5BNMfV/bi1LV8BGiTF7uANf6KCejswxZhaAXJniuf82YCPA2dx+E1+rB1XqVF6+0vxVssmzkJDueR0BYrOduu7Nxn2abGWcGfvJUNIn6/JG+6NrE2Ah9v++LjPumj9EExi9n5J8tY47GR86jt2Gfve/1cG86g6Yn0niXZUfVaIZIGDuN4z9ipZBA2Zcbr2XPMNN9jWZ44IvNsapKrrCTQkPjAc5D2CJthpDGPEsDOrWzmypJg8SpR+Ms3hCWoYPuNhyO8VpMkJAOgfm49
 v16vOqI8
 aCZ2FI+ebsgK5ebGQLBJb1r3eVIJY8iqpBwGCdkn17rY4wLrsxAJcd3f1g3xl6zYoIc4+5zNxLr6qPmqPFkkLFMn/V5CcXB09BcqxcrsHIZMc4TWlJ9L5tQY4RtBVwIBoDXuQb86T8frydyJ6yRVra06olcmKSTBj7RfpnVEXKQb9sGSU0o4C6oTe87uXkPBV06zUg4JH2geyCofy0M7pYou7Fvar9JLY+TeGPY4oemohUsq9KqR3Ivk71H/lSZi7YLO4WgehI21BFggg7tcaLROpTRBEgHnKw6rGfTjfgZ0tIMnOsMNx+1WRV+4DfG2bPiXKhoh4YldxU75PcTfBA6FO0z3YBqzi/7pCnZrglhPDDg4Svqb7SEmVs7iwPuknp2MpYzlDJYsGz9vPYbbNjaWQTxTsZxHg3nkJ+zPrZJSPCPSJDhaO/nbZkr5eYf5W5R8b7pr1Q11Ta+gSgNeefa0aQARozWMaPwANizHcX3tq/DeThyOCjSH4jaHSYeJzBEQiwF05xnfk/OswGHasHuvVyr8dxw21xJpqx21bHntWdCeNoyIg/nEOR26dhMwzDxAbN5YLGnwcZflN+Ct5e9vCR7aHi4ehV4CDietyLZkLAN8aT7Hqxfmckx+vM5Zaju4v/P0dPrpOdxuD2b2FffbE6Uo4uAXG8eWy2RjEh7zmdtEp7eWpgsPqVMKiQh6D4anU
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some arena paths allocate and free with arena->spinlock held and IRQs
disabled. range_tree_clear() and range_tree_set() call kmalloc_nolock()
when they split a free interval or add one, and kfree_nolock() when they
remove or merge intervals. arena_vm_fault() calls bpf_alloc_page(), that
is alloc_pages_nolock(), when the page it found before taking the lock
was freed meanwhile.

On PREEMPT_RT the locks behind both allocators are rtmutex-based. The
following patch, "mm: restrict can_spin_trylock() to preemptible context
on PREEMPT_RT", makes both fail when preemption is disabled. Arena
allocations at a fixed address, reservations and faults that split a
free interval would then fail on PREEMPT_RT, and frees that add an
interval would leave the range allocated.

Allocate a spare range_node before taking the lock and pass it to
range_tree_clear() and range_tree_set(). One node per call is enough: a
clear splits at most one interval and a set adds at most one. Queue the
nodes that a call removes and free them after the lock is dropped.
Reuse rb_range_size as the list link, so that struct range_node does not
grow.

arena_free_range() drops the lock between its clear and its set. It
allocates the node for the set after the pages are freed. Its clear gets
no spare: it needs one only when the whole range is free already, and
then there is nothing to do, as before. If the node for the set cannot
be allocated, the range stays allocated, as it did when kmalloc_nolock()
failed under the lock.

arena_vm_fault() now allocates the page and the node before taking the
lock. When the page that it found before taking the lock is gone, it
drops the lock, allocates and retries.

Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>
---
 kernel/bpf/arena.c      | 129 +++++++++++++++++++++++++---------------
 kernel/bpf/range_tree.c |  80 ++++++++++++++++++-------
 kernel/bpf/range_tree.h |  15 ++++-
 3 files changed, 152 insertions(+), 72 deletions(-)

diff --git a/kernel/bpf/arena.c b/kernel/bpf/arena.c
index 70a49b1200a..56ba6540618 100644
--- a/kernel/bpf/arena.c
+++ b/kernel/bpf/arena.c
@@ -282,6 +282,7 @@ static struct bpf_map *arena_map_alloc(union bpf_attr *attr)
 	struct vm_struct *kern_vm;
 	int numa_node = bpf_map_attr_numa_node(attr);
 	struct bpf_arena *arena;
+	struct range_tree_nodes range_nodes = {};
 	u64 vm_range;
 	int err = -ENOMEM;
 
@@ -331,7 +332,10 @@ static struct bpf_map *arena_map_alloc(union bpf_attr *attr)
 		goto err_free_arena;
 
 	range_tree_init(&arena->rt);
-	err = range_tree_set(&arena->rt, 0, attr->max_entries);
+	if (range_tree_nodes_prepare(&range_nodes))
+		goto err_free_scratch;
+	err = range_tree_set(&arena->rt, 0, attr->max_entries, &range_nodes);
+	range_tree_nodes_release(&range_nodes);
 	if (err)
 		goto err_free_scratch;
 	mutex_init(&arena->lock);
@@ -495,6 +499,7 @@ static vm_fault_t arena_vm_fault(struct vm_fault *vmf)
 	struct bpf_map *map = vmf->vma->vm_file->private_data;
 	struct bpf_arena *arena = container_of(map, struct bpf_arena, map);
 	struct mem_cgroup *new_memcg, *old_memcg;
+	struct range_tree_nodes range_nodes = {};
 	LLIST_HEAD(pages);
 	struct page *page, *new_page = NULL;
 	struct apply_range_data data;
@@ -507,28 +512,18 @@ static vm_fault_t arena_vm_fault(struct vm_fault *vmf)
 	kaddr = kbase + (u32)(vmf->address);
 
 	page = vmalloc_to_page((void *)kaddr);
-	if (!page && !(arena->map.map_flags & BPF_F_SEGV_ON_FAULT)) {
-		/*
-		 * Preallocate outside the lock so the allocation can reclaim;
-		 * __GFP_RETRY_MAYFAIL keeps the OOM killer out of it.
-		 */
-		bpf_map_memcg_enter(&arena->map, &old_memcg, &new_memcg);
-		new_page = alloc_pages_node(map->numa_node,
-					    GFP_KERNEL | __GFP_ZERO |
-					    __GFP_ACCOUNT | __GFP_NOWARN |
-					    __GFP_RETRY_MAYFAIL, 0);
-		bpf_map_memcg_exit(old_memcg, new_memcg);
-	}
+	if (!page && !(arena->map.map_flags & BPF_F_SEGV_ON_FAULT))
+		goto prepare;
 
+lock:
 	if (raw_res_spin_lock_irqsave(&arena->spinlock, flags)) {
 		/*
 		 * A failed lock means a possible deadlock was detected. Don't
 		 * return VM_FAULT_RETRY: this handler never took mmap_lock, but
 		 * the fault path would re-take it on retry and deadlock. Fail.
 		 */
-		if (new_page)
-			free_pages_nolock(new_page, 0);
-		return VM_FAULT_SIGBUS;
+		fault_ret = VM_FAULT_SIGBUS;
+		goto out_free;
 	}
 
 	page = vmalloc_to_page((void *)kaddr);
@@ -558,24 +553,16 @@ static vm_fault_t arena_vm_fault(struct vm_fault *vmf)
 		goto out_err_locked;
 	}
 
-	bpf_map_memcg_enter(&arena->map, &old_memcg, &new_memcg);
-
-	if (!new_page) {
-		/*
-		 * The probed page was freed meanwhile or preallocation failed;
-		 * try the non-blocking allocator, we cannot sleep here.
-		 */
-		new_page = bpf_alloc_page(map->numa_node, false);
-		if (!new_page) {
-			fault_ret = VM_FAULT_SIGBUS;
-			goto out_err_locked_memcg;
-		}
+	if (!new_page || !range_nodes.spare) {
+		/* The page found before locking was freed. Prepare and retry. */
+		raw_res_spin_unlock_irqrestore(&arena->spinlock, flags);
+		goto prepare;
 	}
 
-	ret = range_tree_clear(&arena->rt, vmf->pgoff, 1);
+	ret = range_tree_clear(&arena->rt, vmf->pgoff, 1, &range_nodes);
 	if (ret) {
 		fault_ret = VM_FAULT_SIGBUS;
-		goto out_err_locked_memcg;
+		goto out_err_locked;
 	}
 	llist_add(&new_page->pcp_llist, &pages);
 	data.arena = arena;
@@ -586,12 +573,12 @@ static vm_fault_t arena_vm_fault(struct vm_fault *vmf)
 	ret = apply_to_page_range(&init_mm, kaddr, PAGE_SIZE, apply_range_set_cb, &data);
 	if (ret) {
 		llist_del_first(&pages);
-		range_tree_set(&arena->rt, vmf->pgoff, 1);
+		WARN_ON_ONCE(range_tree_set(&arena->rt, vmf->pgoff, 1,
+					    &range_nodes));
 		fault_ret = VM_FAULT_SIGBUS;
-		goto out_err_locked_memcg;
+		goto out_err_locked;
 	}
 	flush_vmap_cache(kaddr, PAGE_SIZE);
-	bpf_map_memcg_exit(old_memcg, new_memcg);
 	/* new_page was consumed */
 	page = new_page;
 	new_page = NULL;
@@ -600,6 +587,7 @@ static vm_fault_t arena_vm_fault(struct vm_fault *vmf)
 	raw_res_spin_unlock_irqrestore(&arena->spinlock, flags);
 	if (new_page)
 		free_pages_nolock(new_page, 0);
+	range_tree_nodes_release(&range_nodes);
 
 	/*
 	 * A free clears the kernel pte and then takes the page lock before it
@@ -617,13 +605,32 @@ static vm_fault_t arena_vm_fault(struct vm_fault *vmf)
 	put_page(page);
 	return fault_ret;
 
-out_err_locked_memcg:
-	bpf_map_memcg_exit(old_memcg, new_memcg);
 out_err_locked:
 	raw_res_spin_unlock_irqrestore(&arena->spinlock, flags);
+out_free:
 	if (new_page)
 		free_pages_nolock(new_page, 0);
+	range_tree_nodes_release(&range_nodes);
 	return fault_ret;
+
+prepare:
+	/*
+	 * Preallocate outside the lock so the allocation can reclaim;
+	 * __GFP_RETRY_MAYFAIL keeps the OOM killer out of it.
+	 */
+	bpf_map_memcg_enter(&arena->map, &old_memcg, &new_memcg);
+	if (!new_page)
+		new_page = alloc_pages_node(map->numa_node,
+					    GFP_KERNEL | __GFP_ZERO |
+					    __GFP_ACCOUNT | __GFP_NOWARN |
+					    __GFP_RETRY_MAYFAIL, 0);
+	range_tree_nodes_prepare(&range_nodes);
+	bpf_map_memcg_exit(old_memcg, new_memcg);
+	if (!new_page || !range_nodes.spare) {
+		fault_ret = VM_FAULT_SIGBUS;
+		goto out_free;
+	}
+	goto lock;
 }
 
 static const struct vm_operations_struct arena_vm_ops = {
@@ -749,7 +756,8 @@ static u64 clear_lo32(u64 val)
 	return val & ~(u64)~0U;
 }
 
-static int arena_adjust_tree(struct bpf_arena *arena, long uaddr, long page_cnt, long *pgoff)
+static int arena_adjust_tree(struct bpf_arena *arena, long uaddr, long page_cnt, long *pgoff,
+			     struct range_tree_nodes *range_nodes)
 {
 	int ret;
 
@@ -758,7 +766,7 @@ static int arena_adjust_tree(struct bpf_arena *arena, long uaddr, long page_cnt,
 		ret = is_range_tree_set(&arena->rt, *pgoff, page_cnt);
 		if (ret)
 			return ret;
-		return range_tree_clear(&arena->rt, *pgoff, page_cnt);
+		return range_tree_clear(&arena->rt, *pgoff, page_cnt, range_nodes);
 	}
 
 	ret = range_tree_find(&arena->rt, page_cnt);
@@ -767,7 +775,7 @@ static int arena_adjust_tree(struct bpf_arena *arena, long uaddr, long page_cnt,
 
 	*pgoff = ret;
 
-	return range_tree_clear(&arena->rt, *pgoff, page_cnt);
+	return range_tree_clear(&arena->rt, *pgoff, page_cnt, range_nodes);
 }
 
 /*
@@ -781,6 +789,7 @@ static long arena_alloc_pages(struct bpf_arena *arena, long uaddr, long page_cnt
 	long page_cnt_max = (arena->user_vm_end - arena->user_vm_start) >> PAGE_SHIFT;
 	u64 kern_vm_start = bpf_arena_get_kern_vm_start(arena);
 	struct mem_cgroup *new_memcg, *old_memcg;
+	struct range_tree_nodes range_nodes = {};
 	struct apply_range_data data;
 	LLIST_HEAD(pages);
 	long mapped = 0;
@@ -806,6 +815,8 @@ static long arena_alloc_pages(struct bpf_arena *arena, long uaddr, long page_cnt
 			return 0;
 	}
 	bpf_map_memcg_enter(&arena->map, &old_memcg, &new_memcg);
+	if (range_tree_nodes_prepare(&range_nodes))
+		goto out_memcg;
 
 	ret = bpf_alloc_pages(node_id, page_cnt, &pages, sleepable);
 	if (ret)
@@ -820,7 +831,7 @@ static long arena_alloc_pages(struct bpf_arena *arena, long uaddr, long page_cnt
 	if (raw_res_spin_lock_irqsave(&arena->spinlock, flags))
 		goto out_free_pages;
 
-	ret = arena_adjust_tree(arena, uaddr, page_cnt, &pgoff);
+	ret = arena_adjust_tree(arena, uaddr, page_cnt, &pgoff, &range_nodes);
 	if (ret) {
 		raw_res_spin_unlock_irqrestore(&arena->spinlock, flags);
 		goto out_free_pages;
@@ -862,6 +873,7 @@ static long arena_alloc_pages(struct bpf_arena *arena, long uaddr, long page_cnt
 	bpf_free_pages(&pages);
 
 out_memcg:
+	range_tree_nodes_release(&range_nodes);
 	bpf_map_memcg_exit(old_memcg, new_memcg);
 
 	return addr;
@@ -939,6 +951,7 @@ static int arena_free_range(struct bpf_arena *arena, long uaddr, long page_cnt)
 	u64 full_uaddr = clear_lo32(arena->user_vm_start) + uaddr;
 	long kaddr = bpf_arena_get_kern_vm_start(arena) + uaddr;
 	long pgoff = compute_pgoff(arena, uaddr);
+	struct range_tree_nodes range_nodes = {};
 	struct clear_range_data cdata;
 	struct llist_node *pos, *t;
 	LLIST_HEAD(free_pages);
@@ -954,11 +967,12 @@ static int arena_free_range(struct bpf_arena *arena, long uaddr, long page_cnt)
 		return ret;
 
 	/*
-	 * Take the free pages of the range too. It allocates, and can fail,
-	 * only when the whole range is free. Then there is nothing to do.
+	 * Take the free pages of the range too. Without a spare node this
+	 * fails only when the whole range is free. Then there is nothing to do.
 	 */
-	if (range_tree_clear(&arena->rt, pgoff, page_cnt)) {
+	if (range_tree_clear(&arena->rt, pgoff, page_cnt, &range_nodes)) {
 		raw_res_spin_unlock_irqrestore(&arena->spinlock, flags);
+		range_tree_nodes_release(&range_nodes);
 		return 0;
 	}
 
@@ -970,6 +984,7 @@ static int arena_free_range(struct bpf_arena *arena, long uaddr, long page_cnt)
 
 	/* drop the lock to do the tlb flush and zap pages */
 	raw_res_spin_unlock_irqrestore(&arena->spinlock, flags);
+	range_tree_nodes_release(&range_nodes);
 
 	/* wait for arena_vm_fault() that found the page before its pte was cleared */
 	llist_for_each_entry(page, free_pages.first, pcp_llist) {
@@ -996,11 +1011,18 @@ static int arena_free_range(struct bpf_arena *arena, long uaddr, long page_cnt)
 		__free_page(page);
 	}
 
+	/*
+	 * The set needs a node when neither neighbour is free. Allocate it now
+	 * that the pages are back. If that fails, the range stays allocated.
+	 */
+	range_tree_nodes_prepare(&range_nodes);
+
 	/* The callers hold no other rqspinlock, so this one can only time out */
 	while (raw_res_spin_lock_irqsave(&arena->spinlock, flags))
 		cond_resched();
-	range_tree_set(&arena->rt, pgoff, page_cnt);
+	range_tree_set(&arena->rt, pgoff, page_cnt, &range_nodes);
 	raw_res_spin_unlock_irqrestore(&arena->spinlock, flags);
+	range_tree_nodes_release(&range_nodes);
 	return 0;
 }
 
@@ -1057,6 +1079,7 @@ static int arena_reserve_pages(struct bpf_arena *arena, long uaddr, u32 page_cnt
 {
 	long page_cnt_max = (arena->user_vm_end - arena->user_vm_start) >> PAGE_SHIFT;
 	struct mem_cgroup *new_memcg, *old_memcg;
+	struct range_tree_nodes range_nodes = {};
 	unsigned long flags;
 	long pgoff;
 	int ret;
@@ -1068,8 +1091,16 @@ static int arena_reserve_pages(struct bpf_arena *arena, long uaddr, u32 page_cnt
 	if (pgoff + page_cnt > page_cnt_max)
 		return -EINVAL;
 
-	if (raw_res_spin_lock_irqsave(&arena->spinlock, flags))
-		return -EBUSY;
+	bpf_map_memcg_enter(&arena->map, &old_memcg, &new_memcg);
+	if (range_tree_nodes_prepare(&range_nodes)) {
+		ret = -ENOMEM;
+		goto out_memcg;
+	}
+
+	if (raw_res_spin_lock_irqsave(&arena->spinlock, flags)) {
+		ret = -EBUSY;
+		goto out_free_node;
+	}
 
 	/* Cannot guard already allocated pages. */
 	ret = is_range_tree_set(&arena->rt, pgoff, page_cnt);
@@ -1079,11 +1110,13 @@ static int arena_reserve_pages(struct bpf_arena *arena, long uaddr, u32 page_cnt
 	}
 
 	/* "Allocate" the region to prevent it from being allocated. */
-	bpf_map_memcg_enter(&arena->map, &old_memcg, &new_memcg);
-	ret = range_tree_clear(&arena->rt, pgoff, page_cnt);
-	bpf_map_memcg_exit(old_memcg, new_memcg);
+	ret = range_tree_clear(&arena->rt, pgoff, page_cnt, &range_nodes);
 out:
 	raw_res_spin_unlock_irqrestore(&arena->spinlock, flags);
+out_free_node:
+	range_tree_nodes_release(&range_nodes);
+out_memcg:
+	bpf_map_memcg_exit(old_memcg, new_memcg);
 	return ret;
 }
 
diff --git a/kernel/bpf/range_tree.c b/kernel/bpf/range_tree.c
index 2460e78d6a5..db8cf5dce94 100644
--- a/kernel/bpf/range_tree.c
+++ b/kernel/bpf/range_tree.c
@@ -20,27 +20,61 @@
  * in commit 6772fcc8890a ("xfs: convert xbitmap to interval tree").
  *
  * The implementation relies on external lock to protect rbtree-s.
- * The alloc/free of range_node-s is done via kmalloc_nolock().
+ * Callers allocate a spare range_node before taking that lock. Removed nodes
+ * are queued and freed after dropping the lock.
  *
  * bpf arena is using range_tree to represent unallocated slots.
  * At init time:
- *   range_tree_set(rt, 0, max);
+ *   range_tree_set(rt, 0, max, nodes);
  * Then:
  *   start = range_tree_find(rt, len);
  *   if (start >= 0)
- *     range_tree_clear(rt, start, len);
+ *     range_tree_clear(rt, start, len, nodes);
  * to find free range and mark slots as allocated and later:
- *   range_tree_set(rt, start, len);
+ *   range_tree_set(rt, start, len, nodes);
  * to mark as unallocated after use.
  */
 struct range_node {
 	struct rb_node rn_rbnode;
-	struct rb_node rb_range_size;
+	union {
+		struct rb_node rb_range_size;
+		/* Out of both trees, waiting to be freed */
+		struct range_node *next;
+	};
 	u32 rn_start;
 	u32 rn_last; /* inclusive */
 	u32 __rn_subtree_last;
 };
 
+/* Make sure @nodes holds a spare node. Call it without the tree lock held. */
+int range_tree_nodes_prepare(struct range_tree_nodes *nodes)
+{
+	if (!nodes->spare)
+		nodes->spare = kmalloc_nolock(sizeof(struct range_node),
+					      __GFP_ACCOUNT, NUMA_NO_NODE);
+	return nodes->spare ? 0 : -ENOMEM;
+}
+
+void range_tree_nodes_release(struct range_tree_nodes *nodes)
+{
+	struct range_node *node, *next;
+
+	kfree_nolock(nodes->spare);
+	for (node = nodes->to_free; node; node = next) {
+		next = node->next;
+		kfree_nolock(node);
+	}
+	nodes->spare = NULL;
+	nodes->to_free = NULL;
+}
+
+static void range_tree_node_defer_free(struct range_tree_nodes *nodes,
+				       struct range_node *node)
+{
+	node->next = nodes->to_free;
+	nodes->to_free = node;
+}
+
 static struct range_node *rb_to_range_node(struct rb_node *rb)
 {
 	return rb_entry(rb, struct range_node, rb_range_size);
@@ -133,7 +167,8 @@ range_it_iter_first(struct range_tree *rt, u32 start, u32 last)
 }
 
 /* Clear the range in this range tree */
-int range_tree_clear(struct range_tree *rt, u32 start, u32 len)
+int range_tree_clear(struct range_tree *rt, u32 start, u32 len,
+		     struct range_tree_nodes *nodes)
 {
 	u32 last = start + len - 1;
 	struct range_node *new_rn;
@@ -144,14 +179,13 @@ int range_tree_clear(struct range_tree *rt, u32 start, u32 len)
 			u32 old_last = rn->rn_last;
 
 			/*
-			 * Pre-allocate the right-half node before modifying
-			 * the tree. If allocation fails we return -ENOMEM
-			 * without altering the range tree.
+			 * Use the node allocated before the caller took the lock.
+			 * Without it, leave the tree unchanged.
 			 */
-			new_rn = kmalloc_nolock(sizeof(struct range_node),
-						__GFP_ACCOUNT, NUMA_NO_NODE);
-			if (!new_rn)
+			if (!nodes->spare)
 				return -ENOMEM;
+			new_rn = nodes->spare;
+			nodes->spare = NULL;
 
 			/* Overlaps with the entire clearing range */
 			range_it_remove(rn, rt);
@@ -176,7 +210,7 @@ int range_tree_clear(struct range_tree *rt, u32 start, u32 len)
 		} else {
 			/* in the middle of the clearing range */
 			range_it_remove(rn, rt);
-			kfree_nolock(rn);
+			range_tree_node_defer_free(nodes, rn);
 		}
 	}
 	return 0;
@@ -196,7 +230,8 @@ int is_range_tree_set(struct range_tree *rt, u32 start, u32 len)
 }
 
 /* Set the range in this range tree */
-int range_tree_set(struct range_tree *rt, u32 start, u32 len)
+int range_tree_set(struct range_tree *rt, u32 start, u32 len,
+		   struct range_tree_nodes *nodes)
 {
 	u32 last = start + len - 1;
 	struct range_node *new_rn = NULL;
@@ -212,16 +247,16 @@ int range_tree_set(struct range_tree *rt, u32 start, u32 len)
 	left = range_it_iter_first(rt, start - 1, start - 1);
 	right = range_it_iter_first(rt, last + 1, last + 1);
 	if (!left && !right) {
-		new_rn = kmalloc_nolock(sizeof(struct range_node),
-					__GFP_ACCOUNT, NUMA_NO_NODE);
-		if (!new_rn)
+		if (!nodes->spare)
 			return -ENOMEM;
+		new_rn = nodes->spare;
+		nodes->spare = NULL;
 	}
 
 	/* Clear out everything in the range we want to set. */
-	err = range_tree_clear(rt, start, len);
+	err = range_tree_clear(rt, start, len, nodes);
 	if (err)
-		goto out_free_new;
+		goto out_restore_spare;
 
 	if (left && right) {
 		/* Combine left and right adjacent ranges */
@@ -229,7 +264,7 @@ int range_tree_set(struct range_tree *rt, u32 start, u32 len)
 		range_it_remove(right, rt);
 		left->rn_last = right->rn_last;
 		range_it_insert(left, rt);
-		kfree_nolock(right);
+		range_tree_node_defer_free(nodes, right);
 	} else if (left) {
 		/* Combine with the left range */
 		range_it_remove(left, rt);
@@ -248,8 +283,9 @@ int range_tree_set(struct range_tree *rt, u32 start, u32 len)
 	}
 	return 0;
 
-out_free_new:
-	kfree_nolock(new_rn);
+out_restore_spare:
+	if (new_rn)
+		nodes->spare = new_rn;
 	return err;
 }
 
diff --git a/kernel/bpf/range_tree.h b/kernel/bpf/range_tree.h
index ff0b9110eb7..e028c37c557 100644
--- a/kernel/bpf/range_tree.h
+++ b/kernel/bpf/range_tree.h
@@ -3,6 +3,13 @@
 #ifndef _RANGE_TREE_H
 #define _RANGE_TREE_H 1
 
+struct range_node;
+
+struct range_tree_nodes {
+	struct range_node *spare;
+	struct range_node *to_free;
+};
+
 struct range_tree {
 	/* root of interval tree */
 	struct rb_root_cached it_root;
@@ -13,8 +20,12 @@ struct range_tree {
 void range_tree_init(struct range_tree *rt);
 void range_tree_destroy(struct range_tree *rt);
 
-int range_tree_clear(struct range_tree *rt, u32 start, u32 len);
-int range_tree_set(struct range_tree *rt, u32 start, u32 len);
+int range_tree_nodes_prepare(struct range_tree_nodes *nodes);
+void range_tree_nodes_release(struct range_tree_nodes *nodes);
+int range_tree_clear(struct range_tree *rt, u32 start, u32 len,
+		     struct range_tree_nodes *nodes);
+int range_tree_set(struct range_tree *rt, u32 start, u32 len,
+		   struct range_tree_nodes *nodes);
 int is_range_tree_set(struct range_tree *rt, u32 start, u32 len);
 s64 range_tree_find(struct range_tree *rt, u32 len);
 
-- 
2.39.5 (Apple Git-154)


