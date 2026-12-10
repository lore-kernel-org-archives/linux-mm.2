Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 123BC606A32E
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 23:18:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lf82Z7ni
Received: by kanga.kvack.org (Postfix)
	id 3A4796B09B8; Thu, 10 Dec 2026 18:18:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 354636B09B9; Thu, 10 Dec 2026 18:18:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 269D66B09BA; Thu, 10 Dec 2026 18:18:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 06A006B09B8
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 18:18:24 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id CF76B1C429D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 23:18:22 +0000 (UTC)
X-FDA: 85529639244.29.B78A8D9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id 29C374000F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 23:18:21 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lf82Z7ni;
	spf=pass (imf27.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796944701;
	b=fPTRByJktjnhTJUURueixDRW/IEs/bnEzZQHIbv1iTRgf7TWq0krO0eGitCWv36eahj/76
	dDydXnFkoi8+2Gu41mQ1QdEJB1U/tisa/UxSI/vb25hUiy+KHl+9vmHzjZtLi1Hc1szys/
	pDBClxciBQq4cKWpxJbZDERp8zmPkUE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796944701;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DZuoAOXHi1CsDq62EFfXK3cJMUDw5J6FHXO9kvWQR2w=;
	b=KVJFyTDjzbu4EZNv9Gol8+LdJ1r6QiZMxmJemiVvLK0bOdC3ynTbLZWn5UYogVjSU6mh98
	Ou04bDk1iEUdbKlBuR9IfMjJAizjzRP8+LknlUASznrDapL9wZt7bIYhoZPzuDQGwzGNYJ
	ba1qWh7qPkz+sVYfUsZPDllG1pQxYec=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lf82Z7ni;
	spf=pass (imf27.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2901B457C1;
	Thu, 10 Dec 2026 23:18:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 808301F0092B;
	Thu, 10 Dec 2026 23:18:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796944700;
	bh=DZuoAOXHi1CsDq62EFfXK3cJMUDw5J6FHXO9kvWQR2w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lf82Z7niGTqDoQQvZ+XWyOpSlbZoO/xLOEvMSRWVDsNkMGrGp/yIDNPv9DwNOnWdD
	 SMj9EthQMsnuYV0e7Or4oTKR6CXkz9eYxg34YXT7jIJGU4JBNCQu6HsjANQy9A5UYN
	 rJqVUBcHfOUV+i6k9hJMVQQDeQhbWTRxzII95qN2/EW5gExeHxu4G5m2tO15tBM9Ee
	 la1BMTkrrV5Gc0sF2vL2rCRdtNXyK7KEARpEHJE4lLkxuR3z7mSGnRvuutPkJGALCY
	 Wc3N/8FgpLsnNd2YnsmglvcV/2kzx5315uGEjQjswReRzvSvRel7uSRdT3kwcmZ8XJ
	 4C8ZsDGWo3szA==
Date: Thu, 10 Dec 2026 23:18:17 +0000
From: Harry Yoo <harry@kernel.org>
To: Hui Zhu <hui.zhu@linux.dev>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	cgroups@vger.kernel.org, linux-mm@kvack.org, Hui Zhu <zhuhui@kylinos.cn>, 
	stable@vger.kernel.org
Subject: Re: [PATCH] Revert "mm: memcg: skip the RCU lock when the memcg is
 not dying"
Message-ID: <axsytMmZ53HZ92J7@minisforum>
References: <20261210083855.482119-1-hui.zhu@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210083855.482119-1-hui.zhu@linux.dev>
X-Stat-Signature: foe3qg6tn1pfo84bkpx4t33fyw1q617g
X-Rspam-User:
X-Rspamd-Queue-Id: 29C374000F
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796944701-179200
X-HE-Meta: U2FsdGVkX1+1pHdGo+26R3/8HEbOe/WsnB8mLA/47iJuV08ojOKK3gwp4NVjfBOzkPe2w0dVUYOhzxErDetvocAdmnjRbJruD6povhynm4IpU7f79XeIaYakjoNI6OPDXFQB6KZScoQOVi8hE64S5b8Od6blK5JpEBCshFS8X+eQ6irNzYacBPby4/wBueX93BZADuxFEYV9JqEQlYndYOaarBH0rqc+/4syEw/xEP1eeHaSvo3xpn5Y94zU0bgSLa2M013/0TeC1WGUSOjCcl0Le1arijNE1dEYHsjl0wv8bBu76Tur841HGr4etG9W+AtyzZIZrqYxEhksf2TugWYTpr1N2qqwBWn3rrqLZLb9yRKNpRvTF08H4Qnlhlku3Nzvw3OcZmcsBJlyNWZoeJ4qj2J5/4zQ7bwTuX+Mu7x7kqgang6Qb7BwdlbHTgyBKQdcbgi8nQ/bNeT0vML34+0ZNC5YZYUzI3jRaoCzPTWFboic9QFfMRs/Lsue0nF/VAgMcEgrLjrHjeOK4H7BprGFl2Uaojp3Db+MQ9MS7nHEmp1BvXlfvfCgL7Nm6C+gzOF2MJkq0PRRfN93gbmXxWjGJXDm+EZHEgtFdu7IJ6TuaHBVvDPqyxKe1fUIap+SNMDuUzbcxw1ebIyzbngk1FYBk+5NMLpD/5i+onG6q489mOzPKBOh8PNSMwpmV8EtXCU43QdYiewVDrlsTaaXG2gtz3tRDn7FgLJCefiY15Vhr/l/+9PhfhKedq4Nnel7Ly9HecKgC75QqGVpdpwSfPYG7VvbI1AQ7eGioYajrIs1UZtOr5TKfcaq4qMku9W7njVGlL/Y4QmBcOJ776ldO21jbdd56bPpNVL7SqRYzNVFL5+P5Dte1yLEVNggnhS7ot8islljNvaKzhz/9+5yv5QmRB5vp2hWlHbXIqq/1XWJd+ZwpOoytgCtOAv55dXpKciCd7UbTUldkJROxHy
 77bk9Zwe
 M/PbrZDRTbbMzx7Wszu0X1wybs9Ldw5/JLT1yRyMA15T2MAFJw6ZhfBnKblKyJVCNHEYWZThDEn14MMD9HjfzqMLL2DWqxlZu+fFzuETQP9HjerAQQ3J5NbkosoZUPhnioJOqiyWmdGL4NSkGVyNwREcy5ec4iVTaX9Dl9BSi30nblCTTtTle4ko8xBbBsUQ34XU5ApIJKxhJptDVeujkOV4b1p+ayHwoaDpyrgUfSbw/kUPFyM56UOEr0Gpd+xK4th8jgNTbzHgJXh4CSQyZ7CuG86PkpHfm1XZTrBEi3hlSA78jQs6ld1v/e6vU2AJjrsN7kFkDpzUJ86jbPBj1bv0yzEGlU5ORHWzlM0AU98dhXpsEL9YuNroJp/dMoki25MkF/GFtqCnCNKLthepZ+MRodT2aFX8PnRaiU+FZ33X8VauD+kwjr4wvPlq0BkeIPdVHCradO3kL3mnu5brRqup5Iri48o2Bm0NAgiwHBxpkk4pJwVD3HFphSs+4jhyKySEc0iN3puSoFFWTE+aovIDRM+u2vuOIX/q351jeBDwl1SU1174d0wBI85Sm30D6QSDzToPiAIGIoVbIiicyupuKcQ==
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
> ---

FWIW,
Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>

-- 
Cheers,
Harry / Hyeonggon

