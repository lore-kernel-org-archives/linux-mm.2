Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B57B8606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 10:04:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=f6mMr9Vb
Received: by kanga.kvack.org (Postfix)
	id D1FBE6B05BB; Wed, 30 Dec 2026 05:04:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CF6FE6B05BC; Wed, 30 Dec 2026 05:04:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C0D3E6B05BD; Wed, 30 Dec 2026 05:04:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id A27CD6B05BB
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 05:04:51 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 217D9120B22
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 10:04:51 +0000 (UTC)
X-FDA: 85600215582.09.C4E2D64
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id 5760D180004
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 10:04:49 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=f6mMr9Vb;
	spf=pass (imf06.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798625089;
	b=G1FjJ5s1i3Yy83+FNO7/zSC3Q2LW/AlaYmOYj0/yj1zwy8nDwZnrMrSJIhkWV1Ll74hfhy
	IugupbroIBKkC+2nhffw/F23NctFs4zCt2v5WNXA9ByLUh3VRJp7EnBrw0Qm8fCpADHrz0
	QwCabqEdg4UF4DwFYju021fM0c8MnzY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798625089;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1cfNvadIobCukZnNTzzetiyTPDd2JdA6UUwYpwY2tDg=;
	b=hnwnyswDwT1cjkq7eG2Aw7MDvtJHYgSoJcjZFzzFRE+YYJWGXB9+U8Z8krm2Cx91YQNPzU
	q4j5DmUuKZB1syuGKP1wJCu/shygz9XVjko+nGBS20YZaICsal+xOGLw9rGZ/J4k/LmC5K
	MvN23u6t5QesEYfrIZAvP0IbNATmPXI=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=f6mMr9Vb;
	spf=pass (imf06.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A742640BE7;
	Wed, 30 Dec 2026 10:04:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 380B91F000DA;
	Wed, 30 Dec 2026 10:04:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798625088;
	bh=1cfNvadIobCukZnNTzzetiyTPDd2JdA6UUwYpwY2tDg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=f6mMr9VbaVvxU+DyX1u1EALfbLHTe2L1pI5cggGcJ+/PnCPCiL80WKv3uJjyGP2yN
	 W3AybELlffC40EPFr0l9DeOiNRt448NsgVSKktkoEt49jAEkkE+qG92J2aII74PNop
	 YY6JQxJT9iwaed8NMbcb3J77jytns2l7gOyeWPxU=
Date: Wed, 30 Dec 2026 02:04:47 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Roman Gushchin <roman@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>, Robert Kolchmeyer
 <rkolchmeyer@google.com>, linux-mm@kvack.org, cgroups@vger.kernel.org,
 Shakeel Butt <shakeel.butt@linux.dev>, Johannes Weiner
 <hannes@cmpxchg.org>, Roman Gushchin <roman.gushchin@linux.dev>, Muchun
 Song <muchun.song@linux.dev>, regressions@lists.linux.dev
Subject: Re: [REGRESSION] memcg: inflated memory.current and OOM kills on
 64K kernels after f735eebe55f8
Message-Id: <20261230020447.1a1e3310bc39de2e40b1045b@linux-foundation.org>
In-Reply-To: <7ia4zetnrep7.fsf@castle.c.googlers.com>
References: <20261228175443.1531068-1-rkolchmeyer@google.com>
	<azOARAprF9M7BUnp@tiehlicka>
	<20261229123532.bd718769c9f2c443fb01e0f7@linux-foundation.org>
	<7ia4zetnrep7.fsf@castle.c.googlers.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 5760D180004
X-Rspam-User:
X-Stat-Signature: 1prqwpgctwtw651hmzmsksa5147r8q5h
X-Spam-Status: No, score=-16.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,NICE_REPLY_A,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798625089-590383
X-HE-Meta: U2FsdGVkX1+fWP86ajo8TF7bA5puSIIQWAyCDggGCv/3Nt7ZdsONNSbSx7CAG2Zb/9TiabXkWYCs1AsSit6I1nqLhBvjOxypQxHdKxR5OEou1pMhpAZlxasFoC2XvqwAo7RIKQySkwP935FQmFDJSAK07tLnODfG1SmV8kWv6snQrviOIlbJpuNpjOSIwZaHUH/QtbCcTSnKdWYWEzHmHCMm16JpUP9dAD5OPJvD4GatvmTXJguh9OdaVWZNF7sXhmaYtT2Bi1nXWRUi4IW6MjDam9aOOZwCVM7OfEYFcKzLevz9evkWqDK7H4wvI/JVl2CqXrUkw8MJ5uahW+WuskUa1GkndMlKUAQNToDVbIUapMAVVpgMCM9yeTVMqN2tfZPnaYr6qnS/p02yJCgMBNgXdWQiZF4dCYqgm1wRMY1+oGt9E8GDMe8ux+HtkpfZ6Z7ccH6ocGbUpXRuWyt/+vIWJ0RthN7iIhpapEnSabeBSUpt6pyIaefCl5EJtfj5BX2kwK2eVaL6emmPyetbQEgRBKg2LO6ODup6RyElA47Zq/WfWuJ+6dR98N7mEEg/PlxZJwVlra6uF8jsfZEqiTfvyl4vbXHCnDGxwi8wRuIzYisfThLrTOm+XWzJbJVe2ugQo6QLYQOZuAIjbfE5bJiRgZivHs9e15uTgMwo7tfBN3c0RW++WdGv9x8wgNYU9qsWNu8YIetH3YQPlvFYHa00bvUcbXdwuRu/QqvpOmb38+FE/1BsCMcQjXkKfBzBmIewy265NUPQakUPX5Vy4QCiMBXZ7qU4L8ZPmbQcaEAEXHnOTkH5QlUEz2joG4uf/KzQyP1Z+9wJiKPkMFciex6RyNrlpEu2ZR6CLSjX003isbFEs/FdX2CtRgJBDRcGBTGbEy1PecLraa+cvyeC6Zf4i60u35v45tMpV3BH1grdfVcUhN5jcia3qtfPedwX47KZVtssq4nRgk0myFe
 1kgpBBCr
 ZitsYlO4fgS0RhSyJtfRjzAqDOY4wFISBnmeKvjUOe3vbbTgAcNKHKWtyiCZleP/nXUvSfEPevJa2iGVAw5Q/JNSq4x/+NFBedZXQUdDceFoqABo15NinBH9gy6lWrFR9SXDTojCknQTLEawQc6+sYXQw1R8fkMKPKLzuAtEav/7+exuLsfhi4CrG4qIvkWuuHFD2b4kjZaQ8tSPN1LPOmuCQL1yjklbgdukzJinTM5DezN/4/8FxC6+9kE5Zyql6ClSjn3VDWI3KiXyv+hA8WpLB8cDAue8Nf8/oFFjTF77SEsX3OlDwjbpD8wmrdff6yOdVrqPrzgiAoJ2QyI62Bp+y8WF7GwVyfkGL1Z5RRCTuDhTGZzp4P4dQDQzd0DSHVZFZkc8gYsqWOzAb7e1QNSWdmMdJ1DNEFUOmw7YF914EEfqyZhFE8FfGyWgie629j8Yluy7YigXUm8Vb8k0Wr+lPqbMXAvqYKBrh4tkYPOibu44os9TuwLbYapk9Cr2Gp3poPBC/RajHu8tb1GmMz/lfZ9/M4/LgSP2xAGsAcmpsAStwKKflOngYrg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 29 Dec 2026 20:53:40 +0000 Roman Gushchin <roman@kernel.org> wrote:

> > Cc: Waiman Long <longman@redhat.com>
> > Cc: Anton Kuchin <antonkuchin@nebius.com>
> > Cc: Joshua Hahn <joshua.hahnjy@gmail.com>
> 
> This looks good to me!
> 
> Acked-by: Roman Gushchin <roman@kernel.org>

Thanks.  It does seem sufficient to address Robert's regression.

I'm looking at this:

> 2. Asynchronous stock draining.  The charging task can exhaust its
>    reclaim retries and invoke the OOM killer before the remote CPUs
>    return their unused charges.  Your patch seeks to address this.

And every "proper fix" is shockingly extensive :( When seeking some
stupid simple backportable hack to get us out of trouble it came down
to this:

--- a/mm/memcontrol.c~mm-memcontrol-give-stock-drain-workers-time-to-run-before-the-last-retry
+++ a/mm/memcontrol.c
@@ -2931,8 +2932,12 @@ retry:
 	if (nr_reclaimed && nr_pages <= (1 << PAGE_ALLOC_COSTLY_ORDER))
 		goto retry;
 
-	if (nr_retries--)
+	if (nr_retries--) {
+		/* Give remote CPUs time to return unused charges. */
+		if (!nr_retries)
+			usleep_range(1000, 1100);
 		goto retry;
+	}
 
 	if (gfp_mask & __GFP_RETRY_MAYFAIL)
 		goto nomem;

Which I'm testing at present (takes a long time!)

(It works, well enough.  But it's hacky so I changed it a lot.  But if
we want a minimal-backportable-thing, this works).

> The only thing, after applying this MEMCG_CHARGE_BATCH is not charge
> batch anymore, yet it's used in several places. Probably deserves a
> follow-up renaming and cleanup.

True.  But how far do we go with this?  LLM went nuts over it, surprise
surprise.  Unfortunately (and after a whole bunch of arguing)
everything it did seems sensible.  

	10 files changed, 96 insertions(+), 71 deletions(-)

Permit me to park this patch for a while - I'm overwhelmed with memcg fixes :(


