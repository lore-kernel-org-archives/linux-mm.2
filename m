Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E0E6A606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 15:28:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PKYl5oB+
Received: by kanga.kvack.org (Postfix)
	id 81A886B05B2; Wed, 23 Dec 2026 10:28:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7CAF66B05B3; Wed, 23 Dec 2026 10:28:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6DFA06B05B4; Wed, 23 Dec 2026 10:28:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 477146B05B2
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 10:28:51 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 75F8D14082E
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 15:28:49 +0000 (UTC)
X-FDA: 85575630378.18.517E7B0
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id CED5740013
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 15:28:47 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PKYl5oB+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of frederic@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=frederic@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798039727;
	b=3LS7wcQNkmHZUutmLZx1M7t43ntHkR7V10yvubgGwdRfSCqTH3Q+pQDlFJ5L/xp/i1bXGD
	JhReRW9UwPUYylLdIAGEBfBuvlTDMb06+sbhnEkTVRBLBlK1KQSf6RkOcxQURnq9xTMwTJ
	ZEEmJX2bRFmf5ajvkCI6Q9mZp8MGTZ4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798039727;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MWODydPtZYEPBCvBCOh0A0RLUaqo/wDu1v/e7u0rhbo=;
	b=W8hPMxf7BXIY6Gb/sSp4U1HBLG04Zw5sU515yWfcdhBhCc5L90sj5nuLjYuxeptONYiNbg
	0p0oLsNe2BR3nRgmAk/uJweQRqFU6csCpKvTcGiwiWigcJiqQl1k0IjPiasRlu1ExoHHF2
	U9mw/0+anb1VZoSf8EDyfEFuGM+D5kU=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PKYl5oB+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of frederic@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=frederic@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 854B34034C;
	Wed, 23 Dec 2026 15:28:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E93941F000D9;
	Wed, 23 Dec 2026 15:28:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798039726;
	bh=MWODydPtZYEPBCvBCOh0A0RLUaqo/wDu1v/e7u0rhbo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PKYl5oB+h7BfEndDOOeBZGdVWLf3wJBzA/oFCk9W09dRTRiiIME8efdGCXXIcClaH
	 d5rO/XizT7OiLZ0eUuACdoW+kbb/srY28RQhpk6Sq0oEqXRdm118ewlzH8oAvroyGw
	 rhIOjILZvJE/Va1v5eP8/t07iIuB8Jp+SbZ+KAlrvb9JKrOm8yRs6D5DBBeZ6rFO6O
	 uP9U4wbxOcQNVOYoV2t5A9NQlqImw2kPOLghaKFmf0RyRgJDQ+BzjyhsIiHNpCkqA1
	 0SFQVRm3aTyHPYmRosvGwnXo7ZUd4JEqkKHSUh7bFy8TymoBlqm1+hydt+GnmzQX4K
	 oz26L77emtEsA==
Date: Wed, 23 Dec 2026 16:28:43 +0100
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
Subject: Re: [PATCH v2 2/4] sched/cputime: Flush pending vtime when TASK_DEAD
Message-ID: <ayvoq9jpN6suYTTG@localhost.localdomain>
References: <20261223131830.478701-1-keisuke.nishimura@inria.fr>
 <20261223131830.478701-2-keisuke.nishimura@inria.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261223131830.478701-2-keisuke.nishimura@inria.fr>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: c13sf583q3r3t959tk5j5askijewhqd9
X-Rspamd-Queue-Id: CED5740013
X-HE-Tag: 1798039727-22908
X-HE-Meta: U2FsdGVkX1/3TcvzXifNdx9sSD/Rv/6pIXaecoHj9PSD95Y0EoBY1ryh0b56nJB1Cw0VnLvPesiJ+Jdc1l8QVzqhPdWpB+QqugCQvLDwKaoiy4JlUjIVZq/S9fs6OWdhMxOEB/p+VzKA5uuyMbZDD3Xr/yRdBun9wHhIjErN+aC5Jb8UjD6iyLaG287wYn/nebnZk+SCVTM83qdbFbmGFTZVgt4ahHYYy1YB2/rtTrK/UKUHen5jM4HyZBDI/GPfHCJHukYEWCLvGWJAg5efhBiT/YwdgZxGaOmzeaqFwas3FJt+2EJRdvXCJCSvOE2jp0R9Ss+0kQ1Q9aPd7zJuirkhB6M1DYZOQtUh5cEIFTtMvLuG4JxidT32W41wQDPrGXZSotERn6tt2aYDJDP/5QUik5w/5ZWcikSS1qO6L0nkonGZO1PxuQky3RT4IJON1mJZBkfcbuVwMY5p3wEbQ+GbGbo7Y5UfxHc8TzRjINuJ5z7mt+aTED5coeXr7YFKVqFdzlyqnGc4SA2FF5Vr++28/6a013vwCUYifRDc9aefWytnBVdiSfQbgOeGq2bAwwqdeRnG34XlQKM0G5OgvUz1iFZ2bFJI9E8fquQKNayPfwI8IxvFNvamuE1oC/PCN/ZcM+kFzk48XpYMCtsUdlnhKZxyZvNQf8p3tzAQQuVGJjgQ/2o0parkLJUNAakO10syalwXr/WCNn8Z1MfgW96LJKLZBiVc5kFbmwajzZ3RYbaRKEjmBSpMdwA0oCaJJIZne9giF95NJumrYx77JCkatt7DsB2XRTNK3hU9ghCRfrt3996yNZjKkJZZe9oYEQoKoqjvCQ8tfIY3fhU2Z8eDb9MF4//oN4xLbZ9Pqtud+kcmkP7ynU+/5v6ZlHEQnBcLmXJiChkmRrBwColNTWL8GMCKn4PF/8AabkV/XqvfCzp5OpTEEP39QIy4VbGaZFkhtP8RZkImSz1+8rl
 Bo3EZCsq
 O6DHg8/uFiVtuYpSx4tSQGKrcq+dZUWQIyvL4lp6UbM9+zQ2jL5YObC+hYXOlOPI0eSlI1wRW8SoWf+MoO7jnZVyU3DaA4bQtB/6dw1tbOOi34+xQbM4H8JVU1veuq2qnb+3LkP5GJejwgL20M+tMDdiEQVobCUKfnwvvAZSWFWEz0ofOEqW3y41QNeZFe1sGjF1AeiDyKrQco8W39Y6/vnF2bpYpa4nyATV6U/PIwsSSMc2ccxqP5JOuYZmQjkMSIMWB94NDHQa9Wr6oERw0I3anTdiCwTauO3X+GwIWYn8kHhpDZXp64iAZtDk7GbFIAMEUCoR/2faGY4aMFLNSOFT9AANIqABLuOxaJ8ANkHVENLHmhyMW9OFOjo9gBL2iIJNFBcqkwT43ynv9WmWaYfvzLeCzj6x3T7fDcagSTfuPN2fjBytqk1lIuueTABvMcFbA80GL4dL2aBtDnvNBqU8hgcdMeGUy9qOn9IkKQqBJtpp1A8574lud+yOcKGOxQMGVtpTWiBIfGEokzEQTxmUR8c8922Le2d5ECgibvDCwqDPk+XLBm5qtxA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Le Wed, Dec 23, 2026 at 02:18:30PM +0100, Keisuke Nishimura a écrit :
> With generic vtime, CPU time below TICK_NSEC stays pending in
> task_struct->vtime when a task is switched out. If the task exits, the
> time is lost.
> 
> Flush pending user, system, and guest vtime when the task is dead.
> 
> This bug was found with the help of verification and testing. I used
> coding agents to help write this patch.
> 
> Fixes: 2a42eb9594a1 ("sched/cputime: Accumulate vtime on top of nsec clocksource")
> Suggested-by: Frederic Weisbecker <frederic@kernel.org>
> Signed-off-by: Keisuke Nishimura <keisuke.nishimura@inria.fr>

Reviewed-by: Frederic Weisbecker <frederic@kernel.org>

-- 
Frederic Weisbecker
SUSE Labs

