Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E1FAB606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 04:21:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=p/tr4iij
Received: by kanga.kvack.org (Postfix)
	id CBB0D6B00EF; Sun,  6 Dec 2026 23:21:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C6C6E6B05B0; Sun,  6 Dec 2026 23:21:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B81E96B05B1; Sun,  6 Dec 2026 23:21:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 8CCB36B00EF
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 23:21:52 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 00CA41C426A
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:21:51 +0000 (UTC)
X-FDA: 85515888822.14.4F131B7
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf20.hostedemail.com (Postfix) with ESMTP id 46F121C0004
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:21:50 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b="p/tr4iij";
	dmarc=none;
	spf=pass (imf20.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796617310;
	b=5dcs5v/2oRF5CqWjZuej7pf8iE9nEsxD57IZTTtbRwOaLN3uPcecxw76Z08AGssDGzxf0P
	jax/U/pvediAzNgHO8rDchraxb+c9Jlq0Nyy2wSBH9a8TfzvKvbKZ5MS2u9Z4r2pFu1aMU
	O9Y/E8H1KDRDE/xfdcqYR7eZIwIz5F8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796617310;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cP+ObODHSDJ//E5lkjJaWov+NB/g+GJUV41BhHFAHEo=;
	b=jPgQB8cMkWm5adnsq3YDAOXAUgbVAkdvg+XIQM9IFMFS9M90r8qxteDONcUjxamSh7i6m2
	AjlahNuFeF4p1O0NzUShbV+7Pl0PTYxcTkp0ukaCNNwxZU/ahayKMCN26WNcv1U5Uj9r7u
	f+loc7rSiCtrXor1eYb/BIoVFy3hv3M=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b="p/tr4iij";
	dmarc=none;
	spf=pass (imf20.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4178361840;
	Mon,  7 Dec 2026 04:21:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67D2A1F0093B;
	Mon,  7 Dec 2026 04:21:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796617309;
	bh=cP+ObODHSDJ//E5lkjJaWov+NB/g+GJUV41BhHFAHEo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=p/tr4iija68mMquFPzZZacRtesMeURhKa52a1tCIbU3ZuRL2GaYUbDvAvwXbri93/
	 yFiR8+qA9T3/xAc7h59zpXw0rKksbQDNX1HgHocqboKNK7NymRa/OCMcSPycPNg1dM
	 /9F+xneyWCdA8Tgj4G5tawsHCnmUYvqiGxIdLMrk=
Date: Sun, 6 Dec 2026 20:21:47 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Cc: Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett"
 <liam@infradead.org>, Suren Baghdasaryan <surenb@google.com>, Vlastimil
 Babka <vbabka@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, Pedro
 Falcato <pfalcato@suse.de>, David Hildenbrand <david@kernel.org>, Jann Horn
 <jannh@google.com>, Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Kairui Song <kasong@tencent.com>, Kefeng
 Wang <wangkefeng.wang@huawei.com>, Usama Arif <usama.arif@linux.dev>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] mm/mincore: check each page's own swap slot in a large
 shmem entry
Message-Id: <20261206202147.45452ba4fe03ab0cd5464718@linux-foundation.org>
In-Reply-To: <20261206042154.2023282-1-hang.zhengyang1010@gmail.com>
References: <20261206042154.2023282-1-hang.zhengyang1010@gmail.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: a91cbjiegt47c4fdkbon5yfdtbek7weq
X-Rspamd-Queue-Id: 46F121C0004
X-HE-Tag: 1796617310-717977
X-HE-Meta: U2FsdGVkX18CKKZZv3m+j0R2euZxCSvxZGy7hIKQvekQwXvLs7l7dPWhtrMbUQ2ZCUd/HAqMWmK9fo0CNYLzeXOWDN3iwbSBHSQ2HRHbs6biIHE26ZkqzeEll9xILrEzspxyxWgxG2pOtfBp+RiqrPvrmAYQ5j4cPc9huqF4shr8dymozjZDAhLu4rIemOnqG/wZwpV82Ja6XyoBXZQkN+jeVQWCOXiP3+J8l1qLhJca3iAGyVuOvPbGQm37CSVl0QSBMyLn4emejInm7bT9AdBsYlJtCcBRTB1PdPUOyWWWA9gGa7iZlj5umnnp5cJQhbQugW+OFGrC23rLwxuNGDr1x5frNQu/bIyY/Uz/zMKL6eiVw0CwmP8CcRRnx+MrFJ/LMdM733QfhUX/W6I63C04HzFrUXEKDvaHFXlq62klSAFMAOzGTHDS5k+2I2/mqgP2EbJm3M9+wfUqLvlj6Bl6O9H/zwy/gsiPZA7D7zPZVyXdYYxWCfSsYQJTF+oync7634KPafN139fbQASYPjR+RtfNW7FeLEqd5wrRIqlFEzTetvrv3HJx1J0NCvuKAuJ2pq43j2Ng5Zz4/z51q5ZkmEpbnjAJt8VBm7nsPm0mwUtyeCrqyWjQzRl1ET2XTQ7rBUDHRO81057KBAVjiaJp/D6s+tu14gZVUx/voMUpJhBV61YW7fTkE1KT2tst1yZfguKtmXCkyGgZ9u/rESvpZDc///j4gmcEgLIxyaK/YbWclNoWb0YXEiEaizokBPSMLGEqtWBQISc3Sby3gy+r6hdYSkpttUho2gmfmij0/fCQyWceBZAcZ3VIl7ZFO65yCCWRweOCqV6Pjg5oQSUQ5XjWvQjzEBmdmJHI4buGiWQzXXRbBwsXr2EOrtAvnRdsBTItziZewT9G/DpbC1Bl7qkC4rrUGiLp7Ry1MGu8ldTs0lrR92lTVxGR0kS38nhBaBKAEIp9PsudDyz
 lbR+nhkX
 Mcyj1fFJNv1mHqBgTgviOkIEzwmK7q/oR84aCOk9d6fkPaTPd5NaaoBfWj+hIzHGcDO5iZqkvvx/Qbm0E9gjARsm7Ck2dMaFXOSNZLkRGbLNy9y1IcGVR0+8yrlY6HztEUvm46msWHI+OH521horUoMSau2mlZbCvniqki39fk91GEeOUfEF4PBuIhcWnHYVt/u8IPwQwTEg8q8LPQkAKvANsaDVCnI9gaejPiKlo/5AJpdUAbzJYhNGOkOBZMGgn9fAURuUbr3Nqcx8x+S0fq0GaWKVMvEKg+Z0qPjRzDokF0NzSns53p8OLlr1WrUeOLfeSgkcNkFdAaIePl69gt8Fp7VGmQhmu9+e5K/K+G+RmHZj7E/i58nTksCzB7WIqlxK9eXA1PNGx1O9elzzW4brDIuuJ1Ofcf+cLal4zVgIYTxvDmWektY2hUg28VsHHdaPtX2GuQo1/XHSkNIf/QzFdZKy190aY82H6P2QutKYqmYzUAEomkvP5AS4OHunjTMRpxu7QrSNIcSTLnyEmgdeJ8w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun,  6 Dec 2026 04:21:54 +0000 Hang Zhengyang <hang.zhengyang1010@gmail.com> wrote:

> When a large shmem folio is swapped out, the page cache holds one
> multi-index swap entry with the swap slot of the first index.
> mincore_page() gets this entry for every index the entry covers and
> looks up that first slot in the swap cache, so every page of the entry
> gets the answer for the first page.
> 
> The swap cache can hold some slots of a large entry but not others.
> MADV_WILLNEED on shmem reads in only the first slot of a large entry:
> once a 2M tmpfs huge folio has been swapped out and has left the swap
> cache, MADV_WILLNEED on its range makes mincore() report all 512 pages
> resident, but touching page 255 or page 510 still takes a major fault.
> 
> Add the page's offset in the entry to the swap slot, as
> shmem_swapin_folio() does, after checking that the entry is still
> there.
> 

So mincore has been busted for a couple of years and nobody noticed.

And our selftests never caught it.

And there's a somewhat similar issue in MADV_WILLNEED.  It's a
performance thing rather than a correctness thing, but it's arguably
more serious: MADV_WILLNEED only brings in first 4k page of a
swapped-out large shmem folio so the remainder will still get major
faults.  

Your fix lgtm, thanks.  I prepared and tested a 4-patch series:

1: add selftesting for 2
2: add selftesting for 4
3: your fix
4: fix MADV_WILLNEED

I like the selftest to precede the fix to make the fix more easily
demonstrable.  This does create a tiny bisection hole but nobody will
care.

The MADV_WILLNEED fix is somewhat partial - it brings in the memory as
order-0 folios, which is current behavior.  A later optimization could
make MADV_WILLNEED use larger folios.

I'll send those out now - please review.

