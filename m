Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0E9DE606C3D3
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 02:39:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lEmXqx78
Received: by kanga.kvack.org (Postfix)
	id 880F36B05DC; Tue,  1 Dec 2026 21:39:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 858FE6B05E2; Tue,  1 Dec 2026 21:39:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 747DC6B05E4; Tue,  1 Dec 2026 21:39:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 018C66B05DC
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 21:39:30 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 71C7AA013B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:39:30 +0000 (UTC)
X-FDA: 85497486900.27.92B0214
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	by imf15.hostedemail.com (Postfix) with ESMTP id A35CDA000C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:39:28 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=lEmXqx78;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf15.hostedemail.com: domain of kmehltretter@gmail.com designates 209.85.128.50 as permitted sender) smtp.mailfrom=kmehltretter@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796179168;
	b=1pzxHieytA3BylwkS2xYUHbxouL6T0l/JyNujMXuQSIYYfjk3au7DgIah5mcpZJKnjHwic
	8rYfPhcQF/PLKkyhawfe3kt8H8t+K8hPFIHb0CZysltwMAHxuZkEUkmbm0oYm1aGYupyL1
	1lvbiH1+xvIQ6zg66CTB+oA3KJDhcCc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796179168;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dijhMtXFbapII1/GN4KXtAs5U3utgmr+jiMqilBHRlQ=;
	b=kGTXMSy0MugUK1Yz13b87THT94Ji+KWe0UdmPEXT1kOmnaUoqAG5xjXtByuhyiDd60FZBQ
	CeRF6YS0SiVnZW6TLHEJ9ZAf9541edgVPI1yN+XLrw9XynJdwkSIkhdKPIIrc6GVMGqh/Y
	I9VNbxx/KwHrGzNwAUayec/U4SiMtqI=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=lEmXqx78;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf15.hostedemail.com: domain of kmehltretter@gmail.com designates 209.85.128.50 as permitted sender) smtp.mailfrom=kmehltretter@gmail.com
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so100394225e9.3
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 18:39:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796179167; x=1796783967; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dijhMtXFbapII1/GN4KXtAs5U3utgmr+jiMqilBHRlQ=;
        b=lEmXqx78R6T62OU4APeWX/ZW43xCoIVH6HVhLtPh/k6akrYCHxxRQRGFkbYtc9QtHR
         37hvKL+Jv1SUovy6Aa9RCugt3eo3JSJMnHyUg2w4MxV4wMFGKW/M+1SKYWvMpHrVeToQ
         GuxOJ3wSI/zgr9mw3qkBe9zm6QDjI7QgOr/QhaSH+Gi0f7CU+mhyGdhgkMywcvmj5J4q
         wbPxxcG46bDE7HwvSBmraHFbCmQNlm8f5+cqefpNz7Jhm1clBTPwOEUAAfMI7OQNxAju
         M6aC1+942stKw4u5hjeLifWEsvsiuPNQWyajpqbHK5i3ec5K/UqNN1O1sCkef2zWmL2W
         Sn6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796179167; x=1796783967;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dijhMtXFbapII1/GN4KXtAs5U3utgmr+jiMqilBHRlQ=;
        b=KtPFrYS59loNjCXXNZRrR1aODsb9SIzW18a5ROPOefSFPHZ09Y85NaIKYOjNZbsIFR
         bKTHvyLR2GyFpEFpbiI6GRSeE1EV8L/oM55TqXwvUjTccnsffn8d+bYll9Y2p6JWskPS
         awVIkzA0bT39XPElNVA46nrEuPMImRqrM6ewM/Nw4otT0PLqZLVTgBwdbfVcVt9W3w20
         71DYg19Zc3aMZ2TK+nwsK+07MZdMqu1sWyqx5hu4yqRj+trHb2LdT7A5b0rSZIx5zQ4u
         eh8heEqlFVZLXZTvaYim5rwumAERbp+2fZ03EKPX8ty07Opy/rUhujEeGOIhn/PgT0Hv
         9SfA==
X-Forwarded-Encrypted: i=1; AL+hErFmLwNyxoorlzuVl3ulwyAmI1LdaWMR5VuuRVeIvugmkrctCxlP25qcQiIbyeGGb5ZPipg7jrZRJA==@kvack.org
X-Gm-Message-State: APuU4Z+fikQOYca79y4NlhOi8awUfpdYPfjgL7VWWmW6pBT6sw9rg5qf
	knH2KSDwWIny/AMv/mLOTRvnHfcXRH/sQh8OUvrBZy9U+i9BwERNK6Af
X-Gm-Gg: AZFdTZeMCOwxyXWM2fR4FjEzQ9sBPtFSpug+lGBQUZE8hOPcbALrN0Jh1Tw7mH6wvSo
	lGbmrUvYa8sueN/SOOk1Rc81+AqBv9SMoGxRKPNA3AZJMwM0IeFk2I9mjaxSKPd8butB1vvOYRg
	ftdYBpraH/F1XOs4HDfCSvGWKIj1H8JaSamDvxIcqRBEnzU9o+XOGzjHy4pWcX6RXtoZxqUsFWb
	6A8uh/Y7XeQlIb7lVwh0cGeNVZIEwQt1kyIC8Hd7XGgSI1fdsNmb8Szolo/tNXYLeyrJgA2DMUX
	99iO49AtbVREvd/ZZpt+biUeY7tMyEyUszKWOMIL0TxyWhgr3b78sbfAsNcXhgYgqMIV3zWQiN9
	s5W3Z96H52jotenqfODA8jgI31FQW2rg0UNSGcKArcyum0qA9H+BKKDn0lkHbyqlR1QbXkpbtGl
	TkXaaXU23v84tcLhWHnjW3Sotvd+t5YNgKaNygmz8MpPJFQS77nc/i1KQf3K50RhpAxOs6m2U2R
	TXdAKX/wVRFW3UEmpGnTj+wZ5QAgtg9swKaoahj1dPn5QAxq5NLxDPq1hWQPq3CUvn63dkJ+5gh
	+YQ6Eqfk3WMl8yRXRKNgqSvxTpnarYzoCAbBYtEZLxxs7WSn6gBC5yZFET/IxZa4SnjGTEByUsd
	2YN7D16wyxXTOW9u0c8W+90o+SQN8EWZACkYf90R4bso2jdWVXFHqyU1j56Yq3n5gUDFkklI/Dd
	9uNe5zWcMQzCA9gTpYRTCOdmQwA0W57ao1kfqx4CQUFly6HZpaKhHxHA==
X-Received: by 2002:a05:600c:4e48:b0:4bb:c507:3d74 with SMTP id 5b1f17b1804b1-4bbc5073e19mr141565975e9.30.1796179167138;
        Tue, 01 Dec 2026 18:39:27 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a02-3100-a5c9-8d01-34fb-c870-a93e-3922.310.pool.telefonica.de. [2a02:3100:a5c9:8d01:34fb:c870:a93e:3922])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb90660cb4sm1056804345e9.2.2026.12.01.18.39.25
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 18:39:26 -0800 (PST)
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
Subject: [RFC PATCH v3 2/2] mm: restrict can_spin_trylock() to preemptible context on PREEMPT_RT
Date: Wed,  2 Dec 2026 03:35:06 +0100
Message-Id: <20261202023506.35176-3-kmehltretter@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261202023506.35176-1-kmehltretter@gmail.com>
References: <20261202023506.35176-1-kmehltretter@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 9zhp9u9j6fhge9g5bxdjibrxthj1jnkw
X-Rspamd-Queue-Id: A35CDA000C
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796179168-77920
X-HE-Meta: U2FsdGVkX18+7zzGXCyUUmPMNdhR84be4Z2/HrzNpf4gDs9DkMvjzHlCk+LqSltEiq+RQUGx/+/e6Kps/NgU5MrWpq/eA91KLMrKCIONVbbYuN+41S+PO5vOK8ZbTAYTPE+m6Qe9HE9zaKujYxPHoCLzB3RU7aOumjAZ0tBF+bIhlaaVcVIof3ipnWQQBwohVfIFC+Ly37VpfBCNJ96Z9CKPygSxjJXHbWV0TyFfSBBFFSNysw2QLym8UrN+QxPL7ce3vcEIJ1fzWvc5r0gS8RQP5hU8EpaRZUXFX67FHKHMzKy5ayOp7f4tCN/KUcSAno8PDjQ/jCQNQqVFCD6G/bbyvhgdvNrKWOddtwEvB6eNBf+rLO1YFZ3r0WpajeZgn6RBzviOyGJO0lC3883scpG3XYWqXUT3mFoL0j6XgTUXi+nCjK69c/1whdaqUFzSjQ8IYu/bD2YoEcWe3442rJSdUQZRNsvkCESKZfix16yLH2i91rw+PPzp6xSFiueetrpmSBIypKZXOWH1HxpN6fY/RfzJ2UwpmvUsNke5xZJfjYrejxOMepCDaBSqPtgs1VmaSZPK1ykbyOgB6UT/8852MNRtlsURVBrXDQ5GTEvWknfRnkTu7X911V6xh61AVRVNZAhwo2m19NuVRumKcMqIgUHXsMjXWnBBUSq7wVlXX9GDyKPvou3TkWLYwR4vGox7wjZ634aggK0xTPfBfaOw3xkSmlNTXotbbUujVJSSNORqbU3LdIsHOFO83C2dh6KzTkKZaFK4Zs8otBOqibaLUr+uLiwyQsTF9g5zrbU0DApuOcwpwTldi3Vrh3kynuMA7xXQP38+2fvOnp3gl+JPjX/avxr1KiWtiFB9UOrJxhUooj7HPr4AXszNxrdd4vzR9Mu0Ij72ya6dTOwNeZvKf6lNQ401TkiXYMJT70arWb19WCJTEfTazAEbiWA0fwMmaoCtCm8oiyOmnnH
 Vk8f94H+
 y+Kc/N/x+u7MoRkhjoHSSK43m3XsaTEwF2Ad/5BanpbK4h6/414NesSeTV7yOwJeE+8KdYS7AHIFYCDTg99FuM9RfqTsBkVCbXcgCt5O1UKFgqYU1I8tDmHnHaYnNbORkbcKNNa5YcuNSO3t9DdDFkFw1tkm+TTpFRT6I5emeEH66u5dEJ/IoKs62i4iw/U/4FykCIEeDulY+JOBCu5/XoL8AFfN8Zo1eqXrWZrnzqH7XjG9pP6O2xFBKeWif47VVyyXqtSYyMIYZb2FcbmVtFCaU0Y+KgXVpEBmxb2+RVriLywQWxwJKjNJQNW1GnLMZZHb7tV5oRFX8wMa/0gs8d/W9zowsJKwKb3MZuWkWunKpmM4/7SWwx9fL7JmuAg8i6+3UdEdMz8Tf6kd3HXS08M+lvbgScIvKaRHgcCQSqKb035kb5HkHTUQ1TffKxbkSeC/n5H2E4eafGJNkra4zi8WOmgKwP8Hv9VuzArx0T/vTVTzvJXyDqedAKrA7WFr1H6/xrzyuv4Ps1Xh/dBp2sDb5j07OeBKbm9ddUSCw9PTOD5Qeu6bKsSlKBepJDsQP1+cj1ZQLhE4JWDJtQuhlOn2OoPu+gDsbTS6vSeNYTv586BZe8vESSPnBJY9mdokTZRm6hHfWS/KMOGtq4EucUJeJphxi0z0yGFg90C4MAoqwJRN+5UPTe6G2tQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A BPF program on the sched_waking tracepoint runs in try_to_wake_up()
with p->pi_lock held and IRQs disabled. bpf_task_storage_get() with
BPF_LOCAL_STORAGE_GET_F_CREATE calls kmalloc_nolock() from there. On
PREEMPT_RT can_spin_trylock() rejects only hardirq and NMI context, so
the allocation goes on to trylock the per-CPU sheaves lock and
n->list_lock. Both are rtmutex-based on PREEMPT_RT:

 - rt_spin_trylock() takes the rtmutex wait_lock under p->pi_lock. A
   task that blocks on the same lock holds wait_lock and takes a
   pi_lock in try_to_take_rt_mutex(). Lockdep reports this circular
   dependency on the first event.

 - If a waiter queued up after the trylock succeeded, rt_spin_unlock()
   wakes it. That waiter can be p:

     try_to_wake_up(p)              raw_spin_lock_irqsave(&p->pi_lock)
       bpf_task_storage_get()
         kmalloc_nolock()
           get_from_partial_node()
             spin_unlock_irqrestore(&n->list_lock)
               rt_mutex_slowunlock()
                 try_to_wake_up(p)  raw_spin_lock_irqsave(&p->pi_lock)

   The CPU spins with IRQs disabled on a lock that it holds. The other
   CPUs then hang in TLB shootdowns that wait for it.

Commit 99a3e3a1cfc9 ("slab: fix kmalloc_nolock() context check for
PREEMPT_RT") made kmalloc_nolock() refuse non-preemptible context on
PREEMPT_RT. Commit 073d5f156292 ("slab: simplify kmalloc_nolock()")
relaxed this to hardirq and NMI again. The check is now in
can_spin_trylock().

The allocator cannot know which locks its caller holds. A held raw
spinlock implies !preemptible(), so allow preemptible context only. This
restores the earlier RT restriction for kmalloc_nolock() and extends it
to alloc_pages_nolock(), whose zone and per-CPU page locks are
rtmutex-based on PREEMPT_RT as well. free_pages_nolock() falls back to
its deferred list in those contexts.

BPF programs on PREEMPT_RT normally run preemptible with migration
disabled, and they keep allocating. Programs that run with preemption or
IRQs disabled, such as kprobe programs, programs on sched_waking or
programs holding a bpf_spin_lock, now get NULL, as hardirq and NMI
callers already do.

This patch depends on "bpf: Move arena allocations and frees outside
arena->spinlock" to avoid breaking BPF arena allocations and faults on
PREEMPT_RT; both patches must be applied in order, including in any
stable backport.

Fixes: 073d5f156292 ("slab: simplify kmalloc_nolock()")
Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>
---
 mm/internal.h | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/mm/internal.h b/mm/internal.h
index 96cb55d7816..aacd8ab962b 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -1676,10 +1676,14 @@ static inline bool can_spin_trylock(void)
 	 * confuse PI logic, so return immediately if called from hard IRQ or
 	 * NMI.
 	 *
-	 * Note, irqs_disabled() case is ok. spin_trylock() can be called
-	 * from raw_spin_lock_irqsave region.
+	 * Task context with a raw spinlock held is not safe either. The
+	 * caller may hold a pi_lock, like a BPF program on a tracepoint in
+	 * try_to_wake_up(). rt_spin_trylock() takes the rtmutex wait_lock
+	 * and can take a pi_lock under it. rt_spin_unlock() wakes a waiter
+	 * if there is one, which takes a pi_lock again. The locks held by
+	 * the caller are not known here, so allow preemptible context only.
 	 */
-	if (IS_ENABLED(CONFIG_PREEMPT_RT) && (in_nmi() || in_hardirq()))
+	if (IS_ENABLED(CONFIG_PREEMPT_RT) && !preemptible())
 		return false;
 
 	/* On UP, spin_trylock() always succeeds even when it is locked */
-- 
2.39.5 (Apple Git-154)


