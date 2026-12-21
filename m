Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7EF1C606F15C
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 17:34:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BmT7fldv
Received: by kanga.kvack.org (Postfix)
	id 846DF6B05B0; Mon, 21 Dec 2026 12:34:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 81E3E6B05B1; Mon, 21 Dec 2026 12:34:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 75EF56B05B3; Mon, 21 Dec 2026 12:34:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 537116B05B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 12:34:04 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id D7DF4A9903
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 17:33:58 +0000 (UTC)
X-FDA: 85568688156.25.1AD44E9
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id 2D0D640013
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 17:33:57 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BmT7fldv;
	spf=pass (imf01.hostedemail.com: domain of tj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797874437;
	b=bC8cqvqdzEYHymS4KMkoTTpOejRGILP0GB5jzhvjRxiD3wQkfKsiMgChfw9OeuvWhBmPn5
	ajEWbo0qXKJh/gtHocDm2uuwh/ObSs/FcS4f8A+hHUtFvAWWdxumCUiiP6cA840kE/as28
	U0PNUrQ/q0o2agndfJcChspddeUMdOY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797874437;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6c9cRpHsy98I+v3zQpk+LVMPO54OE3aX2AXApCDQgek=;
	b=Cm81VoAVU9QQWyNatCIXWo7BUmAFwe00+AxTnwrxYquvVqeBaPJV8R/9yaHtB4y1p0Tx+5
	uOjVWtLAzrNR1tebzZordxHa/+rY9QrFq0W5zLdcKGbbcpknkPKzNB4u7KirQuZkToBuy6
	wpKTkNgqyNbwJpGLsx2SVCq9Ppqsgzg=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BmT7fldv;
	spf=pass (imf01.hostedemail.com: domain of tj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9754C624C9;
	Mon, 21 Dec 2026 17:33:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FB531F00AE9;
	Mon, 21 Dec 2026 17:33:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874436;
	bh=6c9cRpHsy98I+v3zQpk+LVMPO54OE3aX2AXApCDQgek=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=BmT7fldvI2EjIuKuwPNiecj8l9TMUgIZXSCqk1/MQRN1JgfZWqh3yhvz706Dxmd6c
	 dmdfz+lwvn/aV2Y6dIjxXkMZrcX1oB5jzHRTlY8YwiDXeMXk+J9mPVDbxg+sD+FIz8
	 gfcbtgmUnasWRCxjtjKHu+7GKlNLRGGjPPD7h6Pj4GnE+yFHWxMrpfRMWW7ISr5PgA
	 CIrPsv3I3GLy9vE143TjigTumtkmqgrS8qmdisfjT0FovTaJHSdwEr5vqxVbfLymX5
	 kxBK9TjOMH6ANe13c7xg5VPuv1+o52FnL2NiXEKQd2QOepKV2PerJt3sR5R+krTS0l
	 fMS68OeqIucrw==
Date: Mon, 21 Dec 2026 07:33:55 -1000
Message-ID: <6673e611312750ae38723d9136fae891@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Julian Sun <sunjunchao@bytedance.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, Jan Kara <jack@suse.cz>, Jens Axboe <axboe@kernel.dk>, Johannes Weiner <hannes@cmpxchg.org>, Shakeel Butt <shakeel.butt@linux.dev>, "Liam R . Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] backing-dev: convert cgwb_release_mutex to rw_semaphore
In-Reply-To: <20261220114842.3175722-1-sunjunchao@bytedance.com>
References: <20261220114842.3175722-1-sunjunchao@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 2D0D640013
X-Stat-Signature: rcy3pg78h1nhrikopp67jobr7odunfyx
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797874437-518397
X-HE-Meta: U2FsdGVkX1/0TixAzyy6F2JIeB7HIMcCUdmGzosl4Q4Z4hvYV2bn1NPgksN5IZHJMOQo1sqqGfxKBW3CzDf42PP1Bgsc/B0aLMZNy6awp8oEYKTaRCE8Lo2Feo+uZPnetRCKy792G2Oth2g2x6HOyz7PL4bR6OR5Uecolb4mRqReESk1KWrtCcadOcYvf+I5hZ/jDv9ReNNJ9TOMfFaw0P4GrEPRXJPcENzwrmHwLFgp/ELJfQ6+YhGOm05tAc1AWDwxu3Mzx9nuydxS72KygIfee0ANhEHnTeAxoB6o37u7qUAuwX/H8CYsqUdBaq7+dQacE5ZiowLf33m6k/4BRgwwIRDeFwBRVj1iWRGy3XsTMLjsl/yaq43AJeU7rrCF7SrUNrAkGyI544XLAjQKzHKpEPRINeF/37GSrOPD8J6CjEbIqm2itIEWP79r24M0/yx6V699cjmbLN9HQEBwmMIlK3agyo/GTrsCTsjyg0cf3OKkaeVxlZ4Lbvj80VZUygMNzDzpo3oxAMP5+0tb6xUl/zzq5b6R4ZJH0JfhYjPEzZz/rtnYL7rW/T4QPhjUdNEM9T2+ux1kQs2ej/nL394qCthE5laXbUDVz6wkwWFX1+HTCjHY5DpWEpgyORLch6Ex95OeBgSdL0inlLhKWLzAVeZKTXvzT6Vs06b/0O5VX+UYGULQKhwfq4LX7yO5ODH+QIch58gzwVKKfQnLV6K5bxOw7FMNzbjr37AJrfq3CGUqaKhu0dUhmZWKhEwg+o+UFWyvmcyVpDKdlnWHDVC3NDvT6biesNwWEt7FRrzsxkimeqHu6NCLqFNRaumKcYG2X1u+6VCcVBlPqn6nfg08buL5eZX+9uaf8XW21acwK++Q7JO4jZXTjXiUVlRlSKCjhfMFgCk3cr3elySit8A2uZV/JqjgEGNqW/pqCA/vIZrzeG0wL/nY26XsVKHAJvK5tKfKelpAokm2y59
 oBhI5rON
 jH4DKXai2cLdt/NBCmySo05pA/3xhwf1NlL2BJzywoWA1bdR2oi7efvgWRr4K2ZGIK+l6rF3+hbDRWBEdbXRgkeGkJ9HYt0DqsKrVYLqXyMUrMUDucg219nAobJ5gpp3Q/NdIbNJRNyEQuIy5DvVlRAQbxy/LEtjH9Wj4LAoPOUOJuDcjrhYCgDA2SLGW+TLN6OiY63zEK+QtZTfg4Jb1DIqxHXIdtBHQ0S+AQv/71eby72hgXxjeHsG0B72fEFOyUCUBuPn3MBZl0h5FdboLOmcaHgFA0x/rVgEQ6+xnBbcPmIv2d4cOLwf+DBL0MdQqbdctP7EDgp8KvMWCj+WdhZuOrXkmDVKE0oNG9jKCuVidlLNF8tC7TMDETMIezqKKujPgH0jMuyRuXth0LqOMyF8BLJLUnyU3aHlW0g2pSF1zmzgmJEQhWAncj23c4wTNY/g9WcyufIJGHTajdIMWWrNS3SIWANE4l52gY5j2MlJP2fZOPOUQw5cumla7vMO6SjZMsr3fBY+IC/dGjYAoxoXAFw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello, Julian.

On Sun, Dec 20, 2026 at 07:48:42PM +0800, Julian Sun wrote:
> Because cgwb_release_wq is a WQ_PERCPU workqueue (max_active = 1 per
> CPU), multiple cgwb_release_workfn() workers for distinct dying cgroup
> writeback structures on the same bdi can execute concurrently across
> CPUs.  Using a mutex serializes all of them: if one worker stalls in
> wb_shutdown() -> flush_delayed_work(&wb->dwork), all other
> cgwb_release_workfn() workers on that bdi block behind it, delaying
> memcg/blkcg teardown across the host.  We have observed this in
> production, with multiple cgwb_release_workfn() workers blocked in
> D state waiting on cgwb_release_mutex behind a stalled wb_shutdown().

Do you have a reproducer for the stall? If so, can you confirm that the
patch resolves it?

I'm skeptical because, AFAICS, a wb is released only after its refcnt
reaches zero and every attached inode and in-flight writeback holds a ref.
By the time cgwb_release_workfn() runs, there shouldn't be anything left
for wb_workfn() to write back, so the flush in wb_shutdown() shouldn't
take long. Also, as max_active is 1, a worker stalled there would still
block every release work item queued on the same CPU.

Thanks.

--
tejun

