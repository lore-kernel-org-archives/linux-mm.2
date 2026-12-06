Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 10BE4606A322
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 02:58:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=auSjzWi1
Received: by kanga.kvack.org (Postfix)
	id 129F26B00EF; Sat,  5 Dec 2026 21:58:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 101E96B05B1; Sat,  5 Dec 2026 21:58:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 03F1E6B05B2; Sat,  5 Dec 2026 21:58:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D318A6B00EF
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 21:58:08 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 45AA0140396
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 02:58:08 +0000 (UTC)
X-FDA: 85512049056.28.84B41A4
Received: from mta1.migadu.com (out-218.mta1.migadu.com [95.215.58.218])
	by imf26.hostedemail.com (Postfix) with ESMTP id BD2E4140006
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 02:58:05 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=auSjzWi1;
	spf=pass (imf26.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.218 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796525886;
	b=e7ATzI1qoRLLFtJXRwfiisGoPhPIiX6p7Wl9sUSC17yoRA0G4yyLeR4tmH6tXm8Tumsf2U
	x1Au6GE0eBA5gnItEY8tltbcFoMp6wcxe/KnwR5cvtlKIUHcNpKoVZCFmtHFA82M3YqW3F
	jGklv/BG+4GmocgF7jM6wY1mfWNfFPA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796525886;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Q4Das3xGa2HYvKG99kB03E2qf/ZN9/M0qsQdz9a4xDU=;
	b=nFvm9BnZAfnUH/jmkInpJk+yJIhWhSvTq1Pf+zi/2n3i4D343rEj0hdwaopd8PWAnwoKAE
	Dl+fPkEMiiDyZZ0saxheZ+VQSeRd0V/fYo+Np5EcHzk6SH5oQXXQlLtPoB3jOFra/s7xW7
	cXw/WPpOAii3xMdnn2IAxfP9RpKcAqM=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=auSjzWi1;
	spf=pass (imf26.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.218 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=n5TaEyaWnMEk0GMMFGEee/e4w7CWviszp7l7QFISukc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796525884; v=1; x=1797130684;
 b=auSjzWi1lEVwkf5/H1H7twBt52xB57lGA5HLd/Og/qwazaG+tqTbWPAWTiABjttmqMwd37Qo
 ReaxLIvYTKuHSkE1n5SOD3tdONfFLYH+cO9euL77jHwtUfWOFmasOW3j27raj0gCQgPmLrjXWBw
 FMab5OnffWVOqoi90ENK8i1w=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id b0f03a0d41e70b45;
	Sun, 06 Dec 2026 02:58:04 +0000
X-Mizu-Trace-ID: b0f03a0d41e70b45
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 1/2] mm: list_lru: fix XArray node leak at destroy
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261204173929.2355221-1-hannes@cmpxchg.org>
Date: Sun, 6 Dec 2026 10:57:48 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Chris Mason <mason@kernel.org>,
 David Hildenbrand <david@kernel.org>,
 Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 linux-mm@kvack.org,
 cgroups@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 Dave Chinner <david@fromorbit.com>,
 Kairui Song <kasong@tencent.com>,
 Qi Zheng <qi.zheng@linux.dev>
Content-Transfer-Encoding: 7bit
Message-Id: <C935ACCB-02D5-40EA-90EE-DAF71D667E99@linux.dev>
References: <20261204173929.2355221-1-hannes@cmpxchg.org>
To: Johannes Weiner <hannes@cmpxchg.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: BD2E4140006
X-Stat-Signature: u55d74rofumw6jb3wbuoyopmic3jwp3s
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796525885-299729
X-HE-Meta: U2FsdGVkX1/BnVmKnFO2S+x+H+Utaf5WzMToio7pgmF/bYEuYVAuChCrEnrwrzCZGJ7680UL0/BC0e15f7P/t4cWB5TC8DQ8t/F0HrC2aUDvQHudarHKDUWlw8HpJ4u6P6q34w4+BN8fFcunEogP9o8PRpwQ+jg8TuA5XXz9jr9elzFiSP0uMaXx2013X9bS2dVPWiNmfsbRmteM+xwKX1ETtSafnFCZfV4ol3oY2zP6oBEgHWzR328yvSbUrhga7+EJ0zanQFKo4eqg0jPEWerDgQ9PU6X06olUxkMf95Ql56E+3oOEjDjZiKpcQCuegt5LRFRP6ooj02SFxUg+4FxF70ETIHK61va3JBepsXzTK9NE2ddy9nNNWVu3APjNDYfdvObwAWy+a91oeluk5VwADxw4YTCmNG4uOBtVQjO3ulBRA7cppLDrNVb6pgFAVQzzo1HLUXaoll3LMB2cstbMBsjJWlVKaKmLwMs4pr63GX6Wbmv4Ps0WqaWAAcK32dyHwo1vSl8kMinZORG5DBipicu7WZt2NJVlEge0Bolbc8Bot2oQ853XOXh1TfhjKfEK+1Jgi56KsKZG2b+Em1yFNoNVZrFBoVMSaPvwYZucme9esWDeYHN6ZyzTGDBahegS1EcCaf3qzLxsWheq2CbJbBYdwUNKTA+RgkIKUR7kRGgvyZaZHobjv2ibJC+IndjW0LT8yNLFMQe++pLvt2hnKFwU8xw/VwcUtYTWaLYETHvAQZspOxiG/K+6nfUyMnN599/BLUhixJBoJVl8tqXo9bMyq9atpfgJchVsdhLm7JaOtMzNi/+tD+8Lguj4rLO32BEomSs4Ht7y37VRtn2gHrLxCHz150hwrjOdQS9eY+Ynstl8LMDZCI4U9QHA/Mt0EhbWTJ1ZB+qJrRFOZFHUO6Gto76hLdCnfhSuqG7/joY5R2/wUOkfzq7F+pF6Jxj+DOnyLRqsgj+px9V
 cff5s4z/
 fDblj7psedazHkXPJq1DNbVnjkXOy2Qg82oxi6jbkNeVDgYsq7jStfyQw2VXfwNy64edjlGcO8DGDPFw5h3vucdw/IQxbW9YwcRJ7jFEeV6oHLGdgW1gFh42Wbzej3NbFXtKqijF5i66qelEjVJnJVF429UK4b6losqnsyoWJBFbhTqfCg87h1K1ndB6UyRGx0q1DXmW6jLDXtAORuOvkDD03fd6IEqJDlM5NQzw5dHuuE5ZiUfzz/fQLUaLNmRmUm5pg6VbHw9bfGe+1ecwe0yyuYPtFtvMJY3j6rjJ8J07tAEu8Tfr2Xo+r05subTQAI+fMvTkn5q0ARbyfUA1gFSEDFafgmO7QOZtNFyH5e5g4dUmu94leb1Jkxz1WuukK1Acy6O6eCV3yNmvxXtwHGiIUSlEsGYIVwI/fCmB6d/p79WyBbcpz+M5gA9NZH8q4fAEloelNJrovuu8sr4kEx6i5wAnYdujrBeVXpqvOt3O+bs1wlLvvlkPMefXjRXjhXuClKtjbDqQTvUM8DoSrE9SsMghtB2eox3+Fqv6nHZ2M5OrnpeEr+r0f251hDkUo06lX3ADS+XH8J/dZZRZO+6Xmrav/lDrKcSkf6ZHXsOGp7/XjPB2NPkzoncKb9EP6UW0yoVGZgR5ZP5VvSBekaBfDq2YWO9C17W5gVobp7Yo8Pr96lo0WtCgqvw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 5, 2026, at 01:39, Johannes Weiner <hannes@cmpxchg.org> wrote:
> 
> From: Chris Mason <mason@kernel.org>
> 
> memcg_destroy_list_lru() tears down lru->xa by erasing its entries,
> and relies on the XArray to free each node once its last entry is
> gone. That is not how an XArray is torn down. A node can exist
> without entries, and nothing frees that one; it also keeps the count
> of its parent up, so the parent and everything above it stay
> allocated as well. The API has xa_destroy() for this: free the
> entries, then call it to free the nodes.
> 
> Empty nodes come from a store that gave up partway. xas_create()
> builds the path to a new index one level at a time, and links each
> node into the tree before it allocates the next. If that allocation
> fails, the linked node stays. This is by design: once xas_nomem()
> has refilled the cache, the retry descends into the node and
> completes the path, and later stores reuse it too. But if the retry
> cannot allocate either, the store returns -ENOMEM and the node stays
> empty. __memcg_list_lru_alloc() gets there with GFP_NOWAIT when the
> page cache allocates a node under memory pressure.
> 
> The leak is small, a few nodes per list_lru, and shows at umount.
> 
> Fix it by calling xa_destroy() once the entries are freed.
> 
> Fixes: bbca91cca9a9 ("mm: list_lru: replace linear array with xarray")
> Cc: Dave Chinner <david@fromorbit.com>
> Cc: Kairui Song <kasong@tencent.com>
> Cc: Michal Hocko <mhocko@kernel.org>
> Cc: Muchun Song <muchun.song@linux.dev>
> Cc: Qi Zheng <qi.zheng@linux.dev>
> Cc: Roman Gushchin <roman.gushchin@linux.dev>
> Cc: Shakeel Butt <shakeel.butt@linux.dev>
> Signed-off-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> Signed-off-by: Johannes Weiner <hannes@cmpxchg.org>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.


