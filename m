Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 537C5606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 22:27:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jt8qsYUI
Received: by kanga.kvack.org (Postfix)
	id 618DC6B0868; Thu, 10 Dec 2026 17:27:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5C8676B09AB; Thu, 10 Dec 2026 17:27:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 491586B09AC; Thu, 10 Dec 2026 17:27:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 27E606B09A9
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 17:27:12 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id A291F140847
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 22:27:11 +0000 (UTC)
X-FDA: 85529510262.10.5B070D8
Received: from mta1.migadu.com (out-194.mta1.migadu.com [95.215.58.194])
	by imf24.hostedemail.com (Postfix) with ESMTP id 90B78180010
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 22:27:09 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=jt8qsYUI;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf24.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.194 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796941630;
	b=inVqYdbRojGeswfWksERVVQtwhcdH7et3pJpYbOTpQXeviqQaP6ieadEGYVHNdSOrICU9c
	qJ+eVE5aV+t20zNGTfYedowjgODoUb/dOG8U5oyVKx0CpXZhEOETrcuCsanDItTe4EIbci
	xSVAuTyy4+JkXe6lK35SRM0iN26IUzg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796941630;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+RuICpwb0ZS3dN2abAP4V2dDRkkY6qQ2FETcjOyf3VQ=;
	b=iNp9l1FQSW+dGohAtHoFAkiYG/tRyZanc77kteqUKnIWZ1q3oapeV6i4TU8L1oHtDwWD9N
	8ttWdWasUW68kPWwKsxw9nwIJ924Bt3k3MxLiXmGCpo6RcFZ37OEb6/8Xlgflf1ql6L4p4
	muovBTnJ3nR2WqfSdGyU+KBEzAZZzLo=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=jt8qsYUI;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf24.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.194 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=fLLplqh5tAgXmCu28EY0VhxPCj/jSipHVEImPcmvJQE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796941628; v=1; x=1797546428;
 b=jt8qsYUIvMDozPCs7TsSQFDj9TRO7YTT+v2KZb8p2y2tv3Ie/IdarRHIHc0Df9MyAkbYaCGX
 d8TVsXdPVdzKOE13PfO3umEFx6yfwAERXVz4L78GQnT6+hokSx3RnwZEmqYEVWJauU+7CbPaUfm
 8RPtxxum81fcAdSYocrzXuuU=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 8cb52097941eeacc;
	Thu, 10 Dec 2026 22:27:07 +0000
X-Mizu-Trace-ID: 8cb52097941eeacc
X-Migadu-Flow: FLOW_OUT
Date: Thu, 10 Dec 2026 14:27:02 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Hui Zhu <hui.zhu@linux.dev>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	Hui Zhu <zhuhui@kylinos.cn>, stable@vger.kernel.org
Subject: Re: [PATCH] Revert "mm: memcg: skip the RCU lock when the memcg is
 not dying"
Message-ID: <axsnHwIEFfc3626_@linux.dev>
References: <20261210083855.482119-1-hui.zhu@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210083855.482119-1-hui.zhu@linux.dev>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 90B78180010
X-Stat-Signature: oiyc9jneadqar818d359jph9qjotfsrs
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796941629-877005
X-HE-Meta: U2FsdGVkX18wxqYnIHLQdUlRE1Col2v7jUBQisS5c6sC8Q7nW97Zf49WfwLrgTvSAL5/PBgQhIRmtM3TIf0o6a0HVbvqvQGwRcjwSu2R8nr44xc8SBGcqhdChixMs3mC1epZdbJh7ivWBudchYaS9+991s6vM2LQB0ZScxsBR29ifYPmYrkrsR+FexMrVK3RTGK5FCFjspT0MPLMacnMdT3NQPent4jC1TC7NVZdV8L84GAJMxdsAwdoBwrdpi8aYFI/GTxqHYTnF3x+QNMSVNub+DJ0fbfdg61allGlhgO9yuVZhOCObjLFzjdj27JKWT9M5CDAtoCfzXGeI5C93BSy+lSd0jhydqmINw4sKLwJu0Vr8l0djvdLf8wq2hOQiE3OvUFPPLvCiaDSX2a/o0MjPWBEo/6dgXXyL5pFd9gBj1QJlVYBqyF6G+WuGy586Wzbmc7jFQh+HnPE9GPWGbwFfDlKF0ssqfInFJWFjelXYVy7GDkLn9FUKg77mAI34alvRmsGL/JPvNf5Hh7YzQ5rbmopg7fPnJP/uZaNTTem3vAHa7uTN03cYGctLOdEe7584wXxoydQ+F1gC6IyQReboON9uh97axp3iLV5R+9RVY7e7bn5jVK7pdVLIrFtN0LsepEB/Z/e6NhHkZHyjjf/srJUKWftr7BxMkDoJyN0RTLnjwBOaRn1kbBITJR/Df+f67MfSdGlzQpx5jcunocpf7AIvpCL3vd2U0XuVwK5YVTjhoMjbaRgahrv7UgOkYSd7n1l3zPR1Sqp1y16zIvxWVLeYI2G0uedEPj6j2tu9fXboZU1gxFvGJz5yqFgfDBaKEKi7vcapUjYMV+9lObhLV6MjySUp9i7v8Ymwh1FIYQcOYJZww7QnPd/6D/ff7YyU2yJzmUtPTD8uUonF12RLbEGEob/szEG582zZPQjj0ZTUFpjL+lOChD3TIPLudV4l/p3IABNyfuOi0h
 M+7/PbBL
 SL2kCjMphjGZwpTDZi0fh/29/Wz6Jc2U8U4ZVeRorBqCblnm4JnNdDNDZAx4GJuGhUhbdoztNUmErGYC0iB81eBx/gyB6QBcZgWljv7qqJGelORKMUqzIdI2H7BK1agRwXmTESkAP2XSACUeRa/7tgoBg+GKPvGrlPONM6lHGTp9gIBQxGTvdGnxZR9A4IsZBWfMVyVGf2xWX/6xmYDLsHqOxBMw6RNPd/H3cLjtzJySAdxLLrXpjNVV+QN9GmB7VUYPviwNYj/jN5FcKDUkGSqWdKWC6bHN+lYL/TBsGj3oDaiFvHOI/Ug/9Ncp30bKeh6xDQxUGcCHAbL8C23azgrqzVHRTjlycvHFQd/bS1kKqLEafONIb+O4I8PmTkLW+X5c/lUFj7ri2YHDjR6FnTE97/LpsCqgFpWXNzAgG9KAeNv61IFvcGPefPnBCzUg4WZljk1ANwIZ15a3OjFggYMohPtkyX7fP+0YryU4LNt6Hnfo6LcpPJE1mOUORikc6KDxBRMHb467edVYzC5b9iGPPUCk0tQ/qrAO1pW5zgQogeC/SCuy9ufnjGuuLOzmVaq12egFJ9QTXAb0Szd/oVxHpWg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 04:38:55PM +0800, Hui Zhu wrote:
> From: Hui Zhu <zhuhui@kylinos.cn>
> 
> This reverts commit 7c0a645068deaf4c3a8c619ddbb8b84c477f9a9a.
> 
> The dying-memcg stat redirection relies on a synchronization
> contract: an updater that observes !CSS_DYING must land its
> per-cpu increment before reparent_state_local() moves the local
> stats to the parent.  The original code held rcu_read_lock()
> across the check and the update, and the css kill path keeps at
> least two RCU grace periods between setting CSS_DYING and
> reparenting (percpu_ref_kill_and_confirm() + queue_rcu_work()),
> which drains any in-flight updater.
> 
> The reverted commit dropped the RCU lock from the fast path and
> only disabled preemption later, at get_cpu() inside
> __mod_memcg_state().  On PREEMPT_RCU the updater can be preempted
> between the CSS_DYING check and the update; the context switch
> reports a quiescent state, the grace period completes, and
> reparenting runs before the increment lands.  The delta is then
> stranded in the dying child and lost permanently.  This affects
> local stats only (cgroup v1 memory.stat, lruvec state_local/
> shadow), typically via workingset_refault(); v2 hierarchical
> stats uploaded through the rstat tree are unaffected.
> CONFIG_PREEMPT_NONE/VOLUNTARY are unaffected as there is no
> schedule point in the window.
> 
> An alternative fix was attempted: move get_cpu()/put_cpu() into
> the helper and preempt_disable() before the CSS_DYING check, so
> no quiescent state can be reported between check and update.
> This closes the race but regresses the fast path.
> 
> Testing was done in QEMU (x86_64, 10 vCPU, 8G, KVM) with
> PREEMPT_DYNAMIC + PREEMPT_RCU, CONFIG_MEMCG_V1=y, classic LRU
> (lru_gen=0) and preempt=full.  Correctness used a deterministic
> A/B race test: a debug patch widens the check->update window of
> workingset_refault() updates and counts increments that land
> after reparenting (debugfs "stranded").  The optimized kernel
> stranded 50/50 rounds (positive control); the preempt_disable
> fix stranded 0/50, confirming it fixes the race.  Performance
> used an anon churn benchmark (madvise(MADV_DONTNEED) + refault
> loop in a memcg, pages/s median of 7 runs), with an A/B/A boot
> order to cancel drift.  The fix measured ~1.2% slower than the
> optimized kernel and ~0.5% slower than this revert (1172714 vs
> 1178173 pages/s).
> 
> The unconditional rcu_read_lock() restored here is only a
> nesting count under PREEMPT_RCU, so reverting fixes the race at
> lower cost than the preempt_disable fix and avoids its
> overhead.  Revert the optimization.
> 
> Fixes: 7c0a645068de ("mm: memcg: skip the RCU lock when the memcg is not dying")
> Cc: stable@vger.kernel.org
> Reported-by: Muchun Song <muchun.song@linux.dev>
> Link: https://sashiko.dev/#/bug/linux-af13cf54-9e88-4cbe-98b0-9232cb232a7a
> Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>

Acked-by: Shakeel Butt <shakeel.butt@linux.dev>

