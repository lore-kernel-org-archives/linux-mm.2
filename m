Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ED596606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 05:44:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=gY0aukrZ
Received: by kanga.kvack.org (Postfix)
	id 152BB6B05B0; Mon, 21 Dec 2026 00:44:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1025B6B05B1; Mon, 21 Dec 2026 00:44:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 018A86B05B3; Mon, 21 Dec 2026 00:44:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id D9CEC6B05B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 00:44:39 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 7498EA04AF
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 05:44:39 +0000 (UTC)
X-FDA: 85566900678.07.27FDEB8
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf04.hostedemail.com (Postfix) with ESMTP id A39C840010
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 05:44:37 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=gY0aukrZ;
	spf=pass (imf04.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797831877;
	b=FhO7/4xH4VbmsTCBrDKnSqm1mbvs1srFRaYV3liDxuLibVO1weEfRCVSx2w2rlQ65wmE2I
	fLeTPpCHZEg2+kH2mhm054NB50Eo9nApgzg6xCCLWBRDUSbsT51d6zozpLGnsv2Aih15yk
	NuLP7iK4aNB0xZAzOoIp46ybF4iUpio=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797831877;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=m3gglHjXbUyvajRLY3EOlVWA6nEAtAjNXfb6bTZPCiQ=;
	b=TlYPz2fVTC3AHJRdFXa6PSv3rexDM2+8fxDYAlRBd3j9XNDaRtWdW0jS0AFx0V7becpbQZ
	ibYnAgKqAbj9Yvhg/Zl+/GALfNCKAMgXoFmLWhuJwtmE3vaw7qBKiI//917duGgM4sJFwD
	HDl1H9yklTWNirWh7H/FEOfZrN+76ew=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=gY0aukrZ;
	spf=pass (imf04.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 22E1461276;
	Mon, 21 Dec 2026 05:44:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66ABF1F000D9;
	Mon, 21 Dec 2026 05:44:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797831876;
	bh=m3gglHjXbUyvajRLY3EOlVWA6nEAtAjNXfb6bTZPCiQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=gY0aukrZhkMGJzzQnJY5Z5ijindjY+BcWHaZpjYYPqa/4SZlTXwZhQxRrnyqtLeMy
	 QlHo12KSOvQ8g8Qg2D6sYAfvaUlFXa5ZbqC6kVm9J8XGyr3w8G8fE3+h68xpULVQje
	 5IidBeK6RQbraXu/cGR7Iq732Ete3VG4F5G3HvCo=
Date: Sun, 20 Dec 2026 21:44:35 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Julian Sun <sunjunchao@bytedance.com>
Cc: David Hildenbrand <david@kernel.org>, Tejun Heo <tj@kernel.org>, Jan
 Kara <jack@suse.cz>, Jens Axboe <axboe@kernel.dk>, Johannes Weiner
 <hannes@cmpxchg.org>, Shakeel Butt <shakeel.butt@linux.dev>,
 "Liam R . Howlett" <liam@infradead.org>, Vlastimil Babka
 <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko
 <mhocko@suse.com>, linux-mm@kvack.org, linux-fsdevel@vger.kernel.org,
 cgroups@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] backing-dev: convert cgwb_release_mutex to
 rw_semaphore
Message-Id: <20261220214435.0564bd1652dcc1aeb64eb2c8@linux-foundation.org>
In-Reply-To: <20261220114842.3175722-1-sunjunchao@bytedance.com>
References: <20261220114842.3175722-1-sunjunchao@bytedance.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: A39C840010
X-Rspam-User:
X-Stat-Signature: jywgn8ckreksap46py7yen9tspdmfw34
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797831877-732153
X-HE-Meta: U2FsdGVkX19xEaUlUX3iqXiSkV6OfyFAZriM3ih1P/XnKJGSExY3b6G/LJCpWiEZA1PGAvX0AHP+TQEMZXsPQd1gWI6TPaJxGLXFC/qVRt3Ntbm3PKeA9bIFhkT4B44nnyxNoRvmaVsJ2ivEAOktjIzxJ7ZAbQlm9UE1Cae9uS32A1ocgFjCk5hm5mBdRvoeb3jHPiec6RQe+ExlS9+d4HGlutdjOAkfc3B3SVUV/bG4sD5JmhUUNLMbDNe6ksX5I/R8f9eWgc9Qavd+YAGZFSXorF47lmv6+VWBu1AHfOo8CjASL+n5OsBAfRd7OE+pw1bT0XUe959QF3QwYjowWp3SBIsp5uYNGzLs3Iy+Dmu12VgXJUBgKJGba45nzOgHPhiq1503ejEjoWEOYjzUII12uleSIYLT8SLp0GwEPnovOulMdZVnqohYtmEjYGs9LpNzkv+fnIkfb85Vh6gjF6nNHpikGpQpFHaNYLYn0mPDhXm57HNeq/kGuRKdeFr9ZUnZyToTvWbrriLKDWT0FCdxlQygC4cce6EdLrIATFweYsArgMZJKuk0lMLKTMW9YH8uhONdNF/LfT+0Sdnv5MLPsBhGwoCb5bhw0wtmxtRgloYnntjUgrG6/56KoBvlzUg4hLwrtif5SCr9iGuASFXTzORh/ULPxyqDg5KVU6ZlISRH/TN3AWlF0CQKKgFvey0UeASrKBKasT62+Zir0QbOiVF768ZHqXQY08rLO1W0G9C/cxnuBUXKKUWLgzwUPwZVj6tguWAX8Vl8HDCSXDqynY7XQeqhhtnWdnWyb1btmvgnhzAodQcd6dUNsXymmcaVnLbPpkS3kRxJum9rsS56jiyfS9ANSyghep+vFCn3DDWX8J32DIgAiFhrfHpiVPyq9Z9kM4aRK6ndJpb6htYskA39O6f7+GpvmZlGOAy84qoAqjsRGnUj/5PWOhzV2dgE+S6U0PY2Gw7TEN2
 +NNJugiG
 stZ9UW944xrNoA1QBNjmSYm0auCh7jujLZzsL+lKAD7eNGM7ShPIGqsnu7Er6W2HJhvcuDUpWcpIWUo9r/KCvAtRglC4SpFornfrw0Y23/Z/3NGtS4apPARO0KPBO/6Wzxe3Lrexk9lspF2bmEXiBgBQEjVMgJznHXF8fzcts6mgISAlj/NxcvHEMPLR0zhAHsETmHajzhkWEAtBA7bOCaFnjvGnjw769BtUipHVJDLqykjlj/W5fkfG1FdVfQEm+BL3TVtXeepYuHKBGefNaB6b+CtTqOzf1MZp/umaJxH8m/Q/ZXkHyyBPCGccXmX9xxQLpL7wiWkfp0nFGs/MS/Xl6dqY5K+dpI2MByJRwxAfonm+IVkowNqx48utyWP/hysnseNgt16tQgV2EKP1FZ34mlFhaadgwcjmGqrbKVberI6TqOn4z4OXVM3hp/aFyUcRAqvuuE/TXlVTCmAa2BUZj/qsRkr02KACIsyvkDbXf5jr9OadTEfaJ1+vbbzgQIuxs
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 20 Dec 2026 19:48:42 +0800 Julian Sun <sunjunchao@bytedance.com> wrote:

> Commit 3ee7e8697d58 ("bdi: Fix another oops in wb_workfn()") introduced
> bdi->cgwb_release_mutex to synchronize cgwb_bdi_unregister() with
> concurrent cgwb_release_workfn() executions.
> 
> Because cgwb_release_wq is a WQ_PERCPU workqueue (max_active = 1 per
> CPU), multiple cgwb_release_workfn() workers for distinct dying cgroup
> writeback structures on the same bdi can execute concurrently across
> CPUs.  Using a mutex serializes all of them: if one worker stalls in
> wb_shutdown() -> flush_delayed_work(&wb->dwork), all other
> cgwb_release_workfn() workers on that bdi block behind it, delaying
> memcg/blkcg teardown across the host.  We have observed this in
> production, with multiple cgwb_release_workfn() workers blocked in
> D state waiting on cgwb_release_mutex behind a stalled wb_shutdown().
> 
> All operations performed by cgwb_release_workfn() under the lock act on
> per-wb state or are already synchronized internally (wb->work_lock is
> per-wb, cgwb_remove_from_bdi_list() acquires cgwb_lock, and css_put()
> and blkcg_unpin_online() are atomic).  Only cgwb_bdi_unregister() needs
> exclusive synchronization against in-flight cgwb_release_workfn()
> workers.

Looks like a decent change just for more-concurrency reasons, but what
is causing workers to get stuck like this?

> Convert cgwb_release_mutex to a rw_semaphore (cgwb_release_rwsem): take
> the read lock in cgwb_release_workfn() and the write lock in
> cgwb_bdi_unregister().

Oh.  If a worker is stuck while holding the read_lock, doesn't everyone else
continue to get stuck in cgwb_bdi_unregister()'s write_lock?


