Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1B5A0606A31F
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 17:35:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eVqd54ME
Received: by kanga.kvack.org (Postfix)
	id B42B16B05B2; Thu, 31 Dec 2026 12:35:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AF3776B05B3; Thu, 31 Dec 2026 12:35:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A09026B05B4; Thu, 31 Dec 2026 12:35:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 33D8D6B05B2
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 12:35:43 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id A30058035C
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 17:35:42 +0000 (UTC)
X-FDA: 85604980524.02.3664D6B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id E4E6B40003
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 17:35:40 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eVqd54ME;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798738541;
	b=DQcYngJ89cfZQrpc1d0KbHrfMmHS1zEHm47S/oj7VqKukr2+E8YWKJCxpw/+OeevyjHQtC
	DNCpVpYD5YfrXgKeI+WGb0WQXciy1dDCdo5YdtaPlxEWXs/PqqaEZ7is+jJ/CBuE6Lm7ap
	9eN+B6U0408t1v8cy7u6Uz5mUMhz9yk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798738541;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LEA+d1O7aVtMA0A3aBzMJbM8trpsFTqk4kFL5oEiRGI=;
	b=5s34b6mgIrrCMcpqsIrrck9yeoIHdEWEbwWHUk9YaLoU3+I/K2jksqKwcJv2WRKadmXk4+
	9Z94b2xoi3v3r4W5jJ/z1XtcMHfKasmTa1rXI3m7sF0yXlTkMxvGH7qI2AzYjjOJz+7DUX
	yI9qGxX7BlHK4fx+iSm6Uuj8h/JcZ8s=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eVqd54ME;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 497A2424B4;
	Thu, 31 Dec 2026 17:35:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B93C21F000CA;
	Thu, 31 Dec 2026 17:35:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798738539;
	bh=LEA+d1O7aVtMA0A3aBzMJbM8trpsFTqk4kFL5oEiRGI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eVqd54MEULlP/k6XtSB8asX2XpXZnpsWWwuBq5QCrXYt9/d4EguCggzz8nZ+sUA5U
	 0n9GaU1sMsDljp+DxEIIZ9EsWpScn7pcgdrKLpf1uJBqSvVzBuFJL9d9A6G58DhKpG
	 fh3tFe3wdqSQWWqIut5dMm6lRvv+zRI2GX+pLXFlowbIHpRedOW8Q3YNXFjuCAn4lL
	 7fjrJbpcfWQ1+z/qGN1AJ5RqEyQB6y2tTf7tTptILZQSjmkcO8hmJziNu47lplCk9m
	 pyVRSjoq+FsHQ8KhZZCWWW9Mq90m1FnWwD+7Hlmn3pXrlMfilCIv34/LngxCvE+ckv
	 5ESAOQmxcIsMw==
Date: Thu, 31 Dec 2026 17:35:37 +0000
From: Harry Yoo <harry@kernel.org>
To: Michal Hocko <mhocko@suse.com>
Cc: sashiko-reviews@lists.linux.dev, linux-mm@kvack.org, 
	Robert Kolchmeyer <rkolchmeyer@google.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, Muchun Song <muchun.song@linux.dev>
Subject: Re: [PATCH 1/3] memcg: make MEMCG_CHARGE_BATCH page size aware
Message-ID: <azaMrG4OEoFftzsp@kernel.org>
References: <20261228175443.1531068-1-rkolchmeyer@google.com>
 <20261230095927.237372-1-mhocko@kernel.org>
 <sashiko-outbox-293833@kernel.org>
 <azYzsGozPa-4Mr_l@tiehlicka>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <azYzsGozPa-4Mr_l@tiehlicka>
X-Rspamd-Queue-Id: E4E6B40003
X-Stat-Signature: 1ucpnk81fre3zdr6fs5fd7d9b7qwwidk
X-Rspam-User:
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798738540-334516
X-HE-Meta: U2FsdGVkX1/jGnkt5Mlyk0AAYQkjFjfrFckjkKbTrvezgKO7mxTRzV85cU5Jd5/iyeQWZtc/oQwhluUnTL2U3tHsxyM8EfdVLROhXtYcA2UtfzP6xpN0COLCnhhdkg1p2ZlinImJXCpTI9jNaRtw1VNwDuleDJiMkcAtLImDdDiyB44nHugSQCq3lo7KKewdZ85tv1P0y92kIxz3myg8j7IVeVibVwYhPdJsPkT3Y617ZPDkxi4uX7JY/hASHDdafBjA3e/CIMSWidK5qnfmcXuvY3CV+ciry+28nSOnStQgaAueIVALlfZdpw5KXDXR3IDzBkvMphz5kdgINjTh8CMS67RH8leHXhYp3DKrW7oIi3WlqA4EeCQGL+jbfbJpRfGC2hmUk9csTY99TW/bq1AhXWAdEkBCVgRX6hH6Bnqt3xo0gTXDxUzbzYtHyJJy6ITSItorGTgxb15OZKhHxuET3Q/qTfW6xqZQeAbo8xHVGoL7pauo6Cj0YFZTTutHjeUBmtR4Cmmxodg0x8GKdXczToQK9DLUaBKbp/Wb/5xE1ipdu3mB62Gu7+GhsbtMyDUSP6sM99Xt/hPdG59OLGhg+1ZgdNo5JfxKgEd7ajWkEShZMJVXlRXIEAWzpG9EBsAF4ULBuwB54keUH+gETXW9ZYolyWGQGmSBUTpTSq46ESOoehgu0EC4nj7VUsvc1YblUeqMcWBH76G1rxOERcVgqezOa0m97sJuI/FAciKVWZmbOumZwYUmt1fVFWvVhPTegdbKCrUbLo32skbcx1P73BqWxaCWNcHdCXbTP5JOzn5nc7155POKe0R9jBK1NiIqD9ZSbuG7huTfr/cy8OQ2GQ9sQi6sQEumm4nB+2s098jvE1E89ki6YphzDS6CUo/6uUc4oGAkVasGak4YY19wn4/NkvGoMxmzmGH9QEZHV2ZOfjb9E6uW4gjo1o2UnssvhXomEAZSLrjr3ro
 EiEgd+Qo
 nlKtNg5L10+x2RCVzcAn0eBofBiw+uzy+FoG5NUFE8yPP4yPvCSjrDdlexeluUJ1wOPysTrfh8Bbflof2ALeJY1E5Kp5qUX26xLWGvUdSOZCcIHIzaMliTEBJuWdUtzk2QUm98ndYfRmNfxxLV+qUligjYQWiXV8psJpd7epOHL00jw7cfWEKnZudLETTE76uSPP6b1opnPQw4tv+T3Z53SeyA1p/JIjtrIM4Bs/LPRQFubpenkU83DGRLAlBY3cfC9eV4yspmEENoDirraWaWdPUytX6Mq2zB4g6aGouq8nD/faSUr5gCgzeb5DreZo5WfxilX6dxy0gYaQvSXBYI1ZhdbIWhcvt/vW62yMywHBdnxRDJwNrgt03XF480oQecR8TVsyWdvVWw4HI7cSTYht8OEssQ6kX1h3d8ofJ3NopjkKB5Uh8i6HY+le9hlGjOGRDc6dLalFMYV0J0v9UzrnJrFUIc0EF/5YqORxqzXLWkLkgNhbJfaUwKUAsIgG8NObaab9cYBAncAU3sSXlZkpTseI2t+GLFGaiAAoS1wRgEYo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 31, 2026 at 11:51:28AM +0100, Michal Hocko wrote:
> On Thu 31-12-26 10:00:02, sashiko-bot@kernel.org wrote:
> > [Severity: Low]
> > The "Cc: stable" trailer is missing an email address, which
> > scripts/checkpatch.pl rejects and automated stable pickup can miss.
> > Should this be "Cc: stable@vger.kernel.org"?
> 
> Fixed
> 
> > > diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
> > > index 886ca2fe62106..a2703af7b71e8 100644
> > > --- a/include/linux/memcontrol.h
> > > +++ b/include/linux/memcontrol.h
> > > @@ -360,7 +360,7 @@ struct mem_cgroup {
> > >   * TODO: maybe necessary to use big numbers in big irons or dynamic based of the
> > >   * workload.
> > >   */
> > > -#define MEMCG_CHARGE_BATCH 64U
> > > +#define MEMCG_CHARGE_BATCH (SZ_256K >> PAGE_SHIFT)
> > >  
> > >  extern struct mem_cgroup *root_mem_cgroup;
> > 
> > [Severity: Medium]
> > Can this leak offlined memcgs on CONFIG_PAGE_SIZE_256KB kernels?
> 
> Is this a real thing?
> Hmm
> arch/hexagon/Kconfig:   select HAVE_PAGE_SIZE_256KB
> arch/powerpc/Kconfig:   select HAVE_PAGE_SIZE_256KB
> 
> > With PAGE_SHIFT == 18, MEMCG_CHARGE_BATCH becomes 1 and MEMCG_STOCK_LOW
> > (MEMCG_CHARGE_BATCH / 2) truncates to 0.  On a second 1-page uncharge for
> > the same non-root memcg on the same CPU, refill_stock() sees
> > stock_pages > MEMCG_STOCK_HIGH and writes 0 to stock->nr_pages[i].
> > 
> > It then uncharges the pages without clearing stock->cached[i] or calling
> > css_put(&memcg->css).  When that memcg is offlined,
> > mem_cgroup_css_offline() -> drain_all_stock() checks
> > is_memcg_drain_needed(), which skips slots with stock->nr_pages[i] == 0.
> > 
> > The dead memcg CSS reference then stays pinned indefinitely until other
> > memcgs evict the slot or the CPU goes offline.
> 
> yes, all correct. I will fold the following in

I think it is more straightforward to have:

#define MEMCG_CHARGE_BATCH MAX(SZ_256K >> PAGE_SHIFT, 2U)

/* refill_stock() relies on nr_pages[] > 0 for reference counting */
static_assert(MEMCG_STOCK_LOW != 0U);

IMHO we should try to avoid breaking an invariant (MEMCG_STOCK_LOW > 0)
that the existing implementation has relied on for correctness,
at least when backporting patches to -stable.

> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index 56bfb621034a..e9e9bef6520c 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -2327,6 +2327,17 @@ static void refill_stock(struct mem_cgroup *memcg, unsigned int nr_pages)
>  		if (unlikely(stock_pages > MEMCG_STOCK_HIGH)) {
>  			WRITE_ONCE(stock->nr_pages[i], MEMCG_STOCK_LOW);
>  			stock_pages -= MEMCG_STOCK_LOW;
> +
> +			/*
> +			 * Odd page size configurations when MEMCG_STOCK_LOW
> +			 * is 0 need to clean up the slot to not leak the slot
> +			 * memcg ref. count. This should be compiled out by
> +			 * default
> +			 */
> +			if (MEMCG_STOCK_LOW == 0) {
> +				css_put(&cached->css);
> +				WRITE_ONCE(stock->cached[i], NULL);

Commit 30a397468e10 ("mm/memcontrol: publish null pointer before
dropping css reference") changed the ordering.

> +			}
>  		} else {
>  			WRITE_ONCE(stock->nr_pages[i], stock_pages);
>  			stock_pages = 0;
>  

-- 
Cheers,
Harry / Hyeonggon

