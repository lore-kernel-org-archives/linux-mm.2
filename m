Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AA8EB606A33E
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 15:43:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ElXPr4tl
Received: by kanga.kvack.org (Postfix)
	id BA42F6B05B3; Mon, 14 Dec 2026 10:43:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B2E406B05B4; Mon, 14 Dec 2026 10:43:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A1DAD6B05B5; Mon, 14 Dec 2026 10:43:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7C5826B05B3
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:43:19 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 0FD1D80455
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:43:19 +0000 (UTC)
X-FDA: 85543007718.17.E0B76BB
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf02.hostedemail.com (Postfix) with ESMTP id 5DD3380012
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:43:17 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ElXPr4tl;
	spf=pass (imf02.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797262997;
	b=4+As74bleQOU3yr6QPQGUHLk0DyYm4o04pXPLyBdfr8IgQAcmZnr4edP8NT7zt2/YfDoU5
	IG/dS+CIFjb3W1iqULHnZmebdDz2/6Y86zrHxbgfnwiFWPvU3c3NTZxl6IfW0bW5Rm06xA
	MNaWhkN7/RT+E/O0WmQowKrddZYTb78=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797262997;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AfP2P3ke0XBBy+GiNoW3zmv8bH84PslA+3ZfMjS6lBk=;
	b=zN2vP/BlMCVD/n3RnkodGjx3naZR/wYCo2nxZ2v6hrLfC1d9rlZphY5EKQzGCr+H6FnNpv
	jxcx3N+db0t2+4XWRJ10NVRh/6d4L1h5ohVWHBWF+k6H0FtN6f62t7KfREJWLFRHnCwaps
	9UTfgiPGVJ3loNcJdgQ44V3QGBQTVV4=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ElXPr4tl;
	spf=pass (imf02.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DAB40600BA;
	Mon, 14 Dec 2026 15:43:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49E841F00936;
	Mon, 14 Dec 2026 15:43:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797262996;
	bh=AfP2P3ke0XBBy+GiNoW3zmv8bH84PslA+3ZfMjS6lBk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ElXPr4tlAMYK5kZZXLfexxvYdoxCrsHexlIhcrdqHVUYSbDcbqNmmPfBXoACyvdBx
	 +V/QzRhVGBuEkXqdBPQ52kqws4YpPKi0ABHplVsw0/k2OpHSk+niHHUvI9UfV9Zp5o
	 UL9MIWJ73u1J7CuctTTxjuE9UH0orfi17txSzb/h1MS7qkfT62f5+kXPRjffPL/LTl
	 XUDCF6DZG9+/uLmRVnh4W6KOQbKZ0PgNhEKur4+iwoaYFY71Eln5ObzxDj4frycBVm
	 6/DTy7o7l3yi9z/ue3XOVyal0xOsxe0icXC0ipTPCMVEdCTw6ACgjC+IwZhNBCCYaV
	 lDvsQ9VOFZNMA==
From: SJ Park <sj@kernel.org>
To: sashiko-bot@kernel.org
Cc: SJ Park <sj@kernel.org>,
	liujinlong176@163.com,
	"Andrew Morton" <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	"Enze Li" <enze.li@linux.dev>,
	"Aveline Noir" <jm5905938@gmail.com>,
	liujinlong <liujinlong@kylinos.cn>
Subject: Re: [PATCH v4 2/5] mm/damon/core: fix 32-bit overflow in intervals score
Date: Mon, 14 Dec 2026 07:43:07 -0800
Message-ID: <20261214154309.98391-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-268106@kernel.org>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 5DD3380012
X-Rspam-User:
X-Stat-Signature: xjkqwuhbcy537qyju1bkyfnye17rtonm
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797262997-563827
X-HE-Meta: U2FsdGVkX196twpjObp2LEeg7Zc9WnwG0p0YfjuPZT6ltz06DwCX7Wc6tlY56SHxUgnP0+WBTxstsfChlMzH8gd9aQFzB3yBYQAgf1GwTX9pgpWjwrljGqxxXVtUbu2Q6GwhmtcUAvrkXqi+mDhrnfT4t62xjBq+MPsE6MR4J/kDXc1XjjQ9a1uMK3r8I9RHStGjGbCDbPe9ZdzfW60PuQU8sEznVKrCgCP4e2qPn58N8q5hE3yOupQV5lfarAsGpEfijTex/fV6L2HihXJHlyPXApe9McqFt+4yLvnda1s9KqScNSPaSbD7Hm1rdPksOgVKv4DLSDefIfR+UHj2UzVr+dTvS9YqtHKYa34HpX8sy7gUoHxW+rT6fTjyc/BcjkMAu3xvOdYD7fAUpM/SSKjFPpXFWbCTkZ5GdkPDtUZyrsbEyhNZAiZcClN/ZPt1tXJd2Kg7CNtmmCMiFL9oFQqrT+KHlsHevOyMKcBODaPpY+HACdOlygxHb294xJMTiEPzj4nVkirbwggIFuIJSRby3jjA/4E7pf9YciLeoR26mfW96rLodTKr1aNLpiT2MQQ/lhk5QqlKqklPlAYbBU4WXDJQiNtSyP6VMYkqWtTyYLCDcIWaboHJMeVZJ3HXXuo4I2Ja3XWZn/6GfZXuPfgXiP6kbBDlNcvSqhT5CS8lLRLEtBY40gRP1e7sDO4eDbME+38wfZ9+2VRTMg3eHxhHNyBVUb9Mg05ulUKWm4Z0B+9fyFgxHv2aKFbmTbtglXcGH0zQfaMr8UJ1OZbapgTgPTohqOvZmLzYCB/ymEQXm6yeAb17FCBwaHQrOJucvcrT858Vua0ejrh7U/sd6wwE3Vfeq0qRzKEAu7og9edH10/JPVCXBPDHfPVoZVdrIjWQnGac3LT7+p3oUYZ2Rp3DpBewLoCsrQluFlKalpNCLYb3g7phS8E+8lGB3C6odZff7N+VJ1v1+cGDDyQ
 ISD7OGxa
 Z8XiApbQdr/AL7QGg9QxYoVz6tAx91prB8AOtWCwTJONcQ6F2FELac13U9+zjgD2e5BmpJmjbEOZBU/9GopLDPXkbfKh0GGxNrF+LEU9cjNZ3mDBPGcnuEDEn8nT1G86Xnpr9fqngZ3sI26RhMgkbAgVoqyBnv6caRIEsvQ+I81D20+TorFs6UHJ3bMnRMw5r4GLmbMy9367ZkWkRv+ZJZlgR4kQx3GZm698FiAZ2kLKVHx4N4POltEaILozovBBX9y1v/EhY6Fyo22JXgeELiGZM+xAQhiqkGRxPJTa655ATJPGV9oUP6/mE4ZtcRaOB5CAV+evu3e1pl4zvwVGCQ9FXivaBwKjdeQIFrDigNoKCgChEU1TOwd6ERZD83B3GQuppIaWubpwl9pYFYHo3tK+VihcGVGf64EUQqHwAtimhfFKHTdQVSL7qtjC522wY8rOv3xLJsyyBuyD9CKXICp2/3RKAlCmpC1mFsfhGium1iwV6JtAe2q9psr4sWebfyoRgKXV5czxHG2ceNXn46e9LoezEkpxxOz/7ptfVboK4eXrIXgZSCG6/NZaSmUjkyD82
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 08:30:20 +0000 sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm/damon: score overflow and 32-bit truncation in
>   damon_get_intervals_score()
> --
> 
> commit 7132fc4a565b450e68efb81283fc00139a132444
> Author: liujinlong <liujinlong@kylinos.cn>
> 
> mm/damon/core: fix 32-bit overflow in intervals score
> 
> This commit changes damon_get_intervals_score() to accumulate region
> access events in u64 and compute target_access_events and the returned
> score using div64_u64_rem() and div64_u64().
> 
> > diff --git a/mm/damon/core.c b/mm/damon/core.c
> > index dc0d62ee7c05d..b476b56bd49de 100644
> > --- a/mm/damon/core.c
> > +++ b/mm/damon/core.c
> > @@ -2815,20 +2815,29 @@ static unsigned long damon_get_intervals_score(struct damon_ctx *c)
> >  {
> >  	struct damon_target *t;
> >  	struct damon_region *r;
> > -	unsigned long sz_region, max_access_events = 0, access_events = 0;
> > -	unsigned long target_access_events;
> > +	unsigned long sz_region;
> > +	u64 max_access_events = 0, access_events = 0;
> > +	u64 target_access_events, score, quotient, remainder;
> >  	unsigned long goal_bp = c->attrs.intervals_goal.access_bp;
> 
> [ ... ]
> 
> >  	target_access_events = target_access_events ? : 1;
> > -	return mult_frac(access_events, 10000, target_access_events);
> > +	score = div64_u64_rem(access_events, target_access_events,
> > +			      &remainder);
> > +	quotient = div64_u64_rem(remainder * 100, target_access_events,
> > +				 &remainder);
> > +	return score * 10000 + quotient * 100 +
> > +		div64_u64(remainder * 100, target_access_events);
> >  }
> 
> [Severity: Medium]
> Can the return expression overflow u64 in score * 10000 or truncate when
> narrowed to 32-bit unsigned long?
> 
> When intervals_goal.access_bp is 0 (the sysfs default, accepted by
> damon_valid_intervals_goal()), target_access_events is clamped to 1 and
> score equals access_events.  On 32-bit systems, a 256 MiB region accessed
> once makes score * 10000 wrap to 0 when narrowed to unsigned long.
> 
> damon_get_intervals_adaptation_bp() passes this score to
> damon_feed_loop_next_input(), which saturates at score >= 20000 to halve
> sample_interval.  When truncation wraps the score below 20000, the loop
> increases sample_interval instead of decreasing it.
> 
> On 64-bit systems, score * 10000 also overflows u64 when
> target_access_events is 1 and access_events exceeds U64_MAX / 10000.
> 
> Returning 20000 early once score >= 2 avoids both the 32-bit truncation
> and the 64-bit overflow.

Maybe this can be done as a followup.  Not necessarily a blocker for this patch
though, in my opinion.

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261214081643.3788770-1-liujinlong176@163.com?part=2
> 


Thanks,
SJ

