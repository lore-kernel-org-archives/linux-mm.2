Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 93D8B606A33B
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 15:20:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bm2/teEU
Received: by kanga.kvack.org (Postfix)
	id A78DB6B00EF; Wed, 23 Dec 2026 10:20:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A027C6B05B0; Wed, 23 Dec 2026 10:20:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8C9836B05B2; Wed, 23 Dec 2026 10:20:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 68CAF6B00EF
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 10:20:46 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id D0AF01A056A
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 15:20:45 +0000 (UTC)
X-FDA: 85575610050.11.6C3387C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id 73FBA8000D
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 15:20:43 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="bm2/teEU";
	spf=pass (imf30.hostedemail.com: domain of frederic@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=frederic@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798039243;
	b=3wRyjrYcKUJpU0FWV+CRsn+OM2lLleIdCk69EbHYQfW+8End/hcv8+8LHxPLcZJtn08hC3
	IM25MxWebWE3HT/9LOcOVD+fatEzdWRJTCXl0dSal0//fTcak4m03XTvjPnQWCQAJCal8F
	BjJvZDCES6xU29pW5fb/JusCw3eULVU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798039243;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=u/klrIQvA+n7L7Z0mtWV0iucTquW87Po3w4EHbr2/nI=;
	b=CYZgJyM5PLgz0PLMp0X1lV9jAfDuIZABSu4F7l6G8H8R7PBqwmgo8UG/ISyd6sJZUwLx9e
	rgLG33Yzhu8pUocBt69BPnM3F7iMoKxgEZeLX11p250SNCGx/SiudA1ZFNxEpjAS+3QshK
	ebp9mhAMzwWyzkjAPLUJ1967SA/5R5o=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="bm2/teEU";
	spf=pass (imf30.hostedemail.com: domain of frederic@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=frederic@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3F76441113;
	Wed, 23 Dec 2026 15:20:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A02EF1F000E7;
	Wed, 23 Dec 2026 15:20:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798039242;
	bh=u/klrIQvA+n7L7Z0mtWV0iucTquW87Po3w4EHbr2/nI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bm2/teEUZGPndSJyN3H3TYuDiS9jTUi7bfOlx9BFHH8oEHwrT6Yoah7RtdQfhsIFa
	 mYkpJwKi4QBWVvOivSAZ3UsdWzZ93rfrQV8eKO33YX+JNeFObm18drf1Bgk0EmRdXv
	 ZGry2nG4P80NDtZpFm0ahHJ+BJ/gOTR2go32ty5df41ysMCCgspxiwbspu+96nUda0
	 0I0z3U9NLC6eYlN5WYr8R2mL9+9Z2QkvSXMoJ2WNMumoBxckJsb0XoSswtPhc+6JX7
	 5qQBcgKDhC563El5eroSyk5MFmiPlGB8FNCw+iPcO0fKiiNbVwfTMLsaUWZk/hWDs+
	 4P3TkjPj3XGyg==
Date: Wed, 23 Dec 2026 16:20:39 +0100
From: Frederic Weisbecker <frederic@kernel.org>
To: Keisuke Nishimura <keisuke.nishimura@inria.fr>
Cc: Kees Cook <kees@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	David Hildenbrand <david@kernel.org>,
	Rik van Riel <riel@redhat.com>, Thomas Gleixner <tglx@kernel.org>,
	Frederic Weisbecker <fweisbec@gmail.com>,
	Wanpeng Li <wanpeng.li@hotmail.com>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Ingo Molnar <mingo@kernel.org>,
	linux-kernel@vger.kernel.org, linux-mm@kvack.org
Subject: Re: [PATCH v2 1/4] sched/cputime: Clear pending vtime at fork
Message-ID: <ayvmx4rD0Q_FnStj@localhost.localdomain>
References: <20261223131830.478701-1-keisuke.nishimura@inria.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261223131830.478701-1-keisuke.nishimura@inria.fr>
X-Stat-Signature: ftaa5xu73ahpi7t1yrojoisw56ehi3mz
X-Rspam-User:
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 73FBA8000D
X-Rspamd-Server: rspam01
X-HE-Tag: 1798039243-689832
X-HE-Meta: U2FsdGVkX190pu9qqXP1rdCzwvH48RMxGa3CWsoTJ4K/ds1fhwgPV/xoj5bA2WJyhqT1h8+2MVMJ4e47AtqCft6GjDK/iM1roX1zREpYE+WMJqQlsKckQJmYLRWYrgB679DlIt7FMHKSMFq/GFS8KpGstkPSZ1+ynIK8PpXn/Cxm5Ydo3ZoJw163OFIVMptVsxNOQi+fWJTQgy+kB7/DcvYk/IjAxfc4cZ9t+gsMpyBqSoM018KZwtQcz7htn5bYSCuff0uKUqIDU2dF2EwWirM7KeAhnFcOo3f+0ymwouEvd88MPzUThl5ZIvQO9T7m3U3WGeFSNdlXNHel7+Uei9DfGM+KIzn6bdj2XrhvFVI9KRqSTvqlZYNKTkwm8tdtPCm6GS4mV7bGZFxlGR/965C7Oe/5sEwk8qcvgmZaFEsauaIjlgqRpBoSWD/Vv+8kb2pHo4zcaPb3iT6+n1Hg9wvQkpKZxjh4B6nzAKi8zHtL9XY5KQkddZtbFQao217jrQaS8CbrD+Qksvfk8zesagSQTuA9qqUDMb2CHB2r7U1AlG38gg62hTCbvZnlmvEzMooEwF7KVm4LbJpILLD2P+1mc7m+PtPS7OWjR5AXeS4UEvAII/WXqt2D9Ip5/sJEF4DMylf5VjI/AdYhnZ+Oovt9jK5Zi7liWENunhSzADtjqZDo76OWwhOLvVt1nM7CNHpQQR14rk9g6/tSr/Jksfkw6Fq3s6ckHjErIL+GFzy386GKBVvhH2MVNvVlrIOK1WB0HMCiElmD1X47m317cs8GNSEmg+PrO62Icx+OhQQ5x9/Xi/GHl6Ycd+6PqEUw7ahh6HgN6J5kzCEo4WrYcUhkx5VuDrFZXuNU5/izYDbHSZycDm1YTglT7IUU9EnDx4L9/NA/dXOwITX2yWlaTBojXOybFUWlYgG4AbRVv5X1ZjyY/5ITaxuj8R3omFQGwqnwSEmyY7q1cfgpbeu
 SXWCXPQ2
 DfRsp1ILshZ3crUcwsgsyjGK9R0J5Z9pYyQZ7HFUtMB2iSPFd1B9lDNRVNqEaVDrjmaIPJflvE9yp6hZjP7swfqcLK8eb506Wj3+KzdusToag/vReRRp8LQBFNa24ANSRRWzn4hOJEv4Ra0T0xQmUdOgsiSkcqwc7Nlfky21yZmA0XGlXx/iWd345mmooI0gxPxOiZBgpwIod2lceuSpH5l23snoaRmQvq6XEnoU50Tfz14xF2sISmjW1eugKdGWRGd663sjujEYvMSfrmUJPn+lE5rPynVJr5gjMihjQM5IVBnja8Qi31L/9WoSnvlOzytpVUvRfYRGSqS+QpcZL4nAsp4nY5S8KF/J2fAXou7WpQhMrr0ZHOU/8suiJWKDS63JnDulrr9iPCIKAsJFjuo6BKTmzMWwrsRx4m1Fk0HT1g/9MgP113p/tA66XZBFleVb/T3hKVMDm/t/trL56thyhijCe5YKlcrven4tBhVgQ7gUmNhNpGrkKQC0Egi00Pp3qNlJmUcgqihA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Le Wed, Dec 23, 2026 at 02:18:28PM +0100, Keisuke Nishimura a écrit :
> With generic vtime, CPU time below TICK_NSEC stays pending in
> task_struct->vtime. A forked child inherits the parent's pending vtime,
> which can then be accounted twice.
> 
> Clear the pending vtime of the new task in copy_process().
> 
> This bug was found with the help of verification and testing. I used
> coding agents to help write this patch.
> 
> Fixes: 2a42eb9594a1 ("sched/cputime: Accumulate vtime on top of nsec clocksource")
> Signed-off-by: Keisuke Nishimura <keisuke.nishimura@inria.fr>

Reviewed-by: Frederic Weisbecker <frederic@kernel.org>

-- 
Frederic Weisbecker
SUSE Labs

