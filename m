Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 64D9A606A323
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 08:45:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vEZx0Nii
Received: by kanga.kvack.org (Postfix)
	id 78CEC6B073E; Thu, 10 Dec 2026 03:45:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 73E116B0741; Thu, 10 Dec 2026 03:45:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 654356B0743; Thu, 10 Dec 2026 03:45:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 491AE6B073E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:45:03 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id CB7AE1A0631
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 08:45:02 +0000 (UTC)
X-FDA: 85527438444.17.F060521
Received: from mta1.migadu.com (out-234.mta1.migadu.com [95.215.58.234])
	by imf05.hostedemail.com (Postfix) with ESMTP id A1D6B100009
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 08:45:00 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=vEZx0Nii;
	spf=pass (imf05.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.234 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796892301;
	b=p1KSGuSGGEsQpr1CSJP6ivvZlTKMnCiQV0JRxVPGBAfXru2g5oosGWl48TpFsUp7a/A8eU
	mkkU2ogfGJ8cS/alRqiCj++Evvv0g9m5fudZ9tR47rH2W5dAYRNO5Y+90l7SuQr+b+OhEJ
	vvXnyN9jldFLWw463RmQLoPXWFhVqNg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796892301;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=u0fSzKUFIInnJEj4Ebcm4UfJih75Mf+4kPWPb46z+9Q=;
	b=4NAslQBmwXNitHeoAH9YeL/xWzH7De5FQpKte7cjgtnZjtKCy5/hr41hZ6QkJNHI3n+XVj
	vCf94SgUMdsiXynqXGcvABBlmejKnCb9wA7wg3z6vB8uFs9O/n7o/fye72IFY5YyCX9dMw
	p7GcxYOHdb6GEsFzfAfDus9TTi+matQ=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=vEZx0Nii;
	spf=pass (imf05.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.234 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=GQnvixkVSA7xY7aGwLH5Q/UYKdr9QwWJKYu9vtAIMu8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796892299; v=1; x=1797497099;
 b=vEZx0NiiyxPb24P/bjWgx67HaqYypeLy8G35eWxwUYy4LJqvMaAeaVDEEa8UUqQRV+N4dfii
 O0DFhkz7Z/WitPVWoMa61j6qEkkUIQKBBsTRtQBfKwLa7uo040rIOuVW+Zfvrm+L8ewgUDlERGE
 MPWb7JxovDHkSS69rNisB29c=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id fa395b71e65aa123;
	Thu, 10 Dec 2026 08:44:59 +0000
X-Mizu-Trace-ID: fa395b71e65aa123
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH] Revert "mm: memcg: skip the RCU lock when the memcg is
 not dying"
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261210083855.482119-1-hui.zhu@linux.dev>
Date: Thu, 10 Dec 2026 16:44:44 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 cgroups@vger.kernel.org,
 linux-mm@kvack.org,
 Hui Zhu <zhuhui@kylinos.cn>,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <5A9E637A-7D7F-45DD-8C16-9A7611D21231@linux.dev>
References: <20261210083855.482119-1-hui.zhu@linux.dev>
To: Hui Zhu <hui.zhu@linux.dev>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: A1D6B100009
X-Stat-Signature: a8nf6tqpurieykw49de3jdfh167ki1r1
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796892300-600655
X-HE-Meta: U2FsdGVkX1+rh7xCviBZk6K3KzkwzCD0GpboTmSoXaF2I0ZPbNh17D5u9M0yinjdA9wqXEYqymkO3TAkLipAjWilAEFCh2F8dTKoMK/7bv/0vbAfw5Ujd8r5Kir0q+0J32tPTrdpSl4EMx0XUgUhx8u5XMzffJsBDX+CoYGJEIZtU76vT///Tmj1K0qIZwGskSpUxNn9sPuPX1NZtanITTfPiJE/VNxpcyc5g7buUb56jxKOmY2lzdZwTsLtKPD3FyNzuz/JUfRqds4WPjG3VeVPRhiiWk8biHAA7UMkJxhA3QSUopUpYiekwnUDkdR1xKpiaXXQAwERaBOdVS+jmbGwGUfN3MUNCsosYX9GgPGeMeMlniuBPKqxjnM34YhrmU4+VK6q2PoCuYg8TqrweADsXlpTnxc1XJEOkWMevShLAYBR0gTDyif4IzuqdEXrmirnkaiVgzMjATV8lAmzjD/OfJiOlpmW2C0foUsG6CxoPoZU0HpPi5JHjgMiip/w+LW3z2uZW3h4V0Djj4zpIAtOtS0soApFOJIoFdKrbtf9AdyMc96765IkjL0Q1x92lj0FvSN+HiSdXjhKWM3CAxiqt+BaRslplVfz2n6bTgJBKcKqKUOjNvxaPUUjvZVx29kKejW60kmROfGchGTFNip3kbuxXECEFKjlYqolWMk2UrAcmXFZF1nM+WOj1bhdGTIshXDz2ltaKiytMEJJCp4C0QnoRy0Y4ykWRkSo9EoYjDccHoLCM8o7OjJd3uXcob21kOkhwQJTdlMq390ZmPziibA+SwuOboK7TIYDrHa5Nt+XE4JgLnnlQfRR6GKz5QmgtchjBR9fcjxvoD0hBPj8ItTyzEuHg9cNf/QeMlojMMEeosWejOA427QL0G5U+zOSj38L3R3l7HEAft7fqHVPvzLskhHNWGZcauQvo+ZNafIczUHbIda3Bva8XaYJXXrU5RiNxPdkWZyXxnq
 VKlrw8bv
 /0CIjBIDkubal26kQS4iQbmX3bHDp2g4GUS9QExksyR49g6p3UrW4kmNulBwek0je/86BBNbAEJlQxXzWrDBrn3ODjjVG+jdqKHk46EZR571eJ5IN1jxtlpbGkg7Ibrp57sjNuuigFnUKdvy7sAMbS7gPPMm9dAF6WOgq3OesSpfhsiDDjyOehNSgd4rnHXsNZgUw6EyaXkbiBKsZ0bfZkD2j0PkJv3Iq7rRkiIiVbPyQ5h//dFTr4BMv7zlc31j6E2VRxtuLh2YQQssIwFGHym7xxa1l/z3Luc/WyfgMiZV/X2Oo69lZIvUVMVqGuoyM3Ur9kPrT2qMltLltNrL656xO/VqEKSO3CgIky3ZQjWOdtyBfOLdwY5RlaZPN7V9abolLStNljjyhPV/4KbCT7ElU3KA+GXZHfzZAcnZnB4Pskh45MIGSDa7EIGqJ1yCzptfOXL07AtK7tZdSH+oUhRZo6bbI/14jhaFRNkyyMupX9jhOTYH2Joa7cAbxWmUCSPl8Fcuhitx7i7qsCsvT38IxiV/pyAaBel/mkGrnddwbyf6moRexk11RZLdAxXtVKzMDnI+aB4oyDcM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 10, 2026, at 16:38, Hui Zhu <hui.zhu@linux.dev> wrote:
>=20
> From: Hui Zhu <zhuhui@kylinos.cn>
>=20
> This reverts commit 7c0a645068deaf4c3a8c619ddbb8b84c477f9a9a.
>=20
> The dying-memcg stat redirection relies on a synchronization
> contract: an updater that observes !CSS_DYING must land its
> per-cpu increment before reparent_state_local() moves the local
> stats to the parent.  The original code held rcu_read_lock()
> across the check and the update, and the css kill path keeps at
> least two RCU grace periods between setting CSS_DYING and
> reparenting (percpu_ref_kill_and_confirm() + queue_rcu_work()),
> which drains any in-flight updater.
>=20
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
>=20
> An alternative fix was attempted: move get_cpu()/put_cpu() into
> the helper and preempt_disable() before the CSS_DYING check, so
> no quiescent state can be reported between check and update.
> This closes the race but regresses the fast path.
>=20
> Testing was done in QEMU (x86_64, 10 vCPU, 8G, KVM) with
> PREEMPT_DYNAMIC + PREEMPT_RCU, CONFIG_MEMCG_V1=3Dy, classic LRU
> (lru_gen=3D0) and preempt=3Dfull.  Correctness used a deterministic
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
>=20
> The unconditional rcu_read_lock() restored here is only a
> nesting count under PREEMPT_RCU, so reverting fixes the race at
> lower cost than the preempt_disable fix and avoids its
> overhead.  Revert the optimization.
>=20
> Fixes: 7c0a645068de ("mm: memcg: skip the RCU lock when the memcg is =
not dying")
> Cc: stable@vger.kernel.org
> Reported-by: Muchun Song <muchun.song@linux.dev>

Reported by Sashiko ;)

> Link: =
https://sashiko.dev/#/bug/linux-af13cf54-9e88-4cbe-98b0-9232cb232a7a
> Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.


