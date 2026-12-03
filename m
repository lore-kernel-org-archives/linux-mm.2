Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4B197606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 19:58:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EWpev9H9
Received: by kanga.kvack.org (Postfix)
	id 5E4FA6B05B2; Thu,  3 Dec 2026 14:57:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 596256B05B3; Thu,  3 Dec 2026 14:57:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 437306B05B9; Thu,  3 Dec 2026 14:57:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 202C16B05B2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:57:59 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id A00E51A0142
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 19:57:58 +0000 (UTC)
X-FDA: 85503732636.04.24BD71E
Received: from mta1.migadu.com (out-1.mta1.migadu.com [95.215.58.1])
	by imf14.hostedemail.com (Postfix) with ESMTP id 78612100010
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 19:57:56 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=EWpev9H9;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf14.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.1 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796327877;
	b=EmgIgKOGhwUTOzqjCzUjHER40bfa4pv/O9ZQxT5s5jPILUdnuK/6dGXT7OnkuZiaJW4oXA
	k4x2oPcCoa+Nakmvd7A18W3MHP6fR32Z1XOe+MHhcbJ3E0rLicLBSEYGtKdpWqN3tD7EXw
	/3GgN5W4WY37D7w/mxAjIic4XMukJhU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796327877;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jQBDRslY5VIrSmPTxWW2y2P2fcNKxNfSds+FEZS57Kw=;
	b=phXQEj450DM2Ycl3IRnxDiLDkM+kp0+58FfAqQSnEbIiarmX0wcJbUgAYXDrK85Qa7lRT6
	lkFzTEcYueU6AKYftKR1hae6ffhcQiGvW5JP+tBDWKfuF6G/KLkVDeafR2URj02EEB3KD9
	2O1kOY8nwM9R7UhFxOk68iaAXH9fdsU=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=EWpev9H9;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf14.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.1 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=9+ooyTzZEe+aO5GFqmEsl3udUvNqXrYNQPq+h4qJY1Y=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796327874; v=1; x=1796932674;
 b=EWpev9H9V19CeB70INjiHwIIqhxrSzyCcS38/ZNcmB+ut25mAuEevLciz+8VxccqzGzJteVs
 2UqSq9X4lqUnhPWLWxuvESyr+in6czPQvRyKDJwhC3AAbX2f95YdrSB3UnGTrc7HEZfRmR03Wrv
 B2Oq1dIOizRQ92SY1AyHAU2k=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 1b4b24c4dc188a69;
	Thu, 03 Dec 2026 19:57:54 +0000
X-Mizu-Trace-ID: 1b4b24c4dc188a69
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 11:57:53 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, hughd@google.com, 
	david@kernel.org, baolin.wang@linux.alibaba.com, hannes@cmpxchg.org, 
	yosry@kernel.org, nphamcs@gmail.com, chengming.zhou@linux.dev, chrisl@kernel.org, 
	kasong@tencent.com, baohua@kernel.org, shikemeng@huaweicloud.com, 
	baoquan.he@linux.dev, youngjun.park@lge.com, alex@ghiti.fr, linux-mm@kvack.org, 
	riel@surriel.com, kernel-team@meta.com, rkeilty@meta.com, atish.patra@linux.dev, 
	dgreid@meta.com
Subject: Re: [PATCH] mm/shmem: bypass swap readahead for zswap
Message-ID: <axHJpWtKijHcVjE3@linux.dev>
References: <20261203180253.2129141-1-usama.arif@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203180253.2129141-1-usama.arif@linux.dev>
X-Rspam-User:
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 78612100010
X-Stat-Signature: aweytmameqtj37praborognzx1ux6yzh
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796327876-522052
X-HE-Meta: U2FsdGVkX19j2lkr1VcEG+poQ672FmlI0M7t8ML7hQFwoxGyunfq254mX1hsaMW1Lx447UTDIc2VhsBB6fDLAwyTsg7xDyzm4hGOFzFUJFcwfSYT3NMMiLSbfc/v1jpy/6IEqPnXf2ZIpdyEn8CLiGriBukSZj4wJleWtEPsb3tAG1bHzfKcIVuwL54uqkYOhtEcv4fW0EG42+kSJ+eNC6ft82qgavbbf413ZOMK2GJ0tbThP4ljkC86abcxMmGpQazJC4LMff1wZlBtyaao0PU1Mme9PhcpGk3JPgFCO2covrWB5VlDHAVqReaR75KgAi0c+52EqUEGiq0HABKtzFhYCn/B0JF828hkdJ0Ar1X2eFnsOfQp8kO3sCNZxg45s8qLQhQJX1gsePTqzA+g+k2+MrIgHIDWToREZjKe/0RKKX0Ygk0Ikqj/POADW9xnFUMnHSMUgOwuCmk5F0g1b/BAwYbnswteewsD02vDil2DU3S2t+6X1dle48DLvQUezGwJBKSfYjuJOQcHlxYxZ2sWquaXKzLjZ0A7Zvb4D5UZugSQtjiA8bUvqxR+WopzcpPgSo5qZjCH5qxTvrQbsO3fiVQeTDc5yAwBjFcJP6PJKCn3Uuo5MIJ8SCZMqFaj/MlU+g2pYzsPu7DB2D7s5NIBrvTEWmkn5yVQ3tB9uRENgK0r9JyB5vMOhixnpIRf8m1LhmHmNOFlfXUykv8xCzuk5v8dccFcwTnB24BePS/Hiyi+zw2CDzEFY9YLj967uHXE0lX+REo4ISkFFhsxL4fMAiYMM2U+EPOqc2oG3E20xu3pjbOxwBNbAxBzF3nGMygJAQvoFmb+7krjwvDNyeGEZmvhYDn6UZpKh8Q5LqOkPr8dAWUrEM302xNgrwYni+/LIRzxYWMwrX31TAEJX01e9u1xvMScZCpjIr6+PCmkKMOJaY+oNxKzmponY8vHDyyLrPkwFY0RuGTGTdk
 3JLd2yn0
 vECZiK11xenBiwvwVlgLOLsk8BM7ZRy2hsnLyzbjSYpgPWHevoEvHyrEkpmVrnitVNHSzf94bkI/cmMIrIgzfdXBytHaGSmEMjT42DG/HTRGvRIDaKvZforKJNsvz0ACzTgWQngFWKk1WDe0BrnuqKDS7nzEzeZgdorJLP60P5g0e9Y9nhysRjN6Xs5uqIToeA7c8Zu/tdPAhgs6LzTUvQeMKvgEmD/9E87ChdozAJ2lA5q+f7cvihsvJXqZpk6eKnxD1DBBoRo20cR6Rs7t17sc8YK/O5NEsVH8E4sfN4uBdvIwG2NCw+DyM0/iY0nb58ERHxvdhMKz9k863s0m/qL6mE0O6AaFs7OgzCrCeu17EYabmJeLxAAv2vcfkvdALGaOpU/xnUAo6rUoC+YXqXQMt2MWiDoQ5Dqa9z3rtRoYDmmucsF13FcfJy908B89cqUgC1zsqOvzcQw5SYh57VIyCCkypc5x8tTcWltKfnV2pwXg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 10:02:53AM -0800, Usama Arif wrote:
> Commit 7ed825f0f766 ("mm: bypass swap readahead for zswap") made
> do_swap_page() skip readahead for zswap entries, but
> shmem_swapin_folio() still only skips it for SWP_SYNCHRONOUS_IO
> devices.
> 
> zswap decompresses in the faulting task, so readahead has no I/O to
> overlap and only slows the fault down. And since zswap loads are
> exclusive, pages read ahead but never used stay uncompressed in memory
> until reclaim compresses them again.
> 
> Use swap_entry_synchronous() in shmem_swapin_folio(), like
> do_swap_page(). zswap entries then take the SWP_SYNCHRONOUS_IO path,
> which already uses order-0 folios once zswap has been enabled. Entries
> on the backing device keep cluster readahead.
> 
> On productions hosts that run VM workloads backed by shmem guest memory
> with memfds and swaps only to zswap, about a third of shmem readahead pages
> were never used. In a QEMU guest with a 2 GB memfd in zswap and
> page-cluster=3, faulting in 10% of it left 36 MiB in the swap cache before
> this change and none after. The memcg grew 24 MiB less and the faults took
> 12% less time.
> 
> Signed-off-by: Usama Arif <usama.arif@linux.dev>

Acked-by Shakeel Butt <shakeel.butt@linux.dev>

