Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 56FCD606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 13:49:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kDpHddic
Received: by kanga.kvack.org (Postfix)
	id 709866B05B1; Mon,  7 Dec 2026 08:49:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6E03D6B05B7; Mon,  7 Dec 2026 08:49:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5CEC96B05BD; Mon,  7 Dec 2026 08:49:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 415E66B05B1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 08:49:45 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id BEB4B409EB
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:49:44 +0000 (UTC)
X-FDA: 85517319888.26.76A936C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf29.hostedemail.com (Postfix) with ESMTP id 28D5B120014
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:49:42 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kDpHddic;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796651383;
	b=yzdGl+q2bWpdp8Cdi/niUDv1v0pjkMNTUnjCOwEKmk6+H4Tc9pUmmQu4vX536aVTUSsJER
	7ICNj2pVEKVzfT1qFQ0VEBCpIlb7ZIYqV+iehCDBlDZ6mSXphZ4vJhJK83khmEKPWhG3X5
	0dObSQJIej7N7xtvSTPyJDRe2kCYaw4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796651383;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Da7ycG9csMP+fpUjRosdOWWteH8STFbXKXMfhRXfdNw=;
	b=Y2DIqMP69gjy2EGXmE0Qidi6GMJeWnhJIsR5NRY6svyqFFlmXSmfdCPaw284SC/G8kSFml
	Qa+jGGmlErrjFEa2xkW8zIale1pZ/dLEi2w6NrkoR9vVUiJ9x0BV2uIIvUW+i//gmn/7ZN
	ws32nFVvwETWNtVvfQrQnXLN9wJ6xlw=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kDpHddic;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8CEE762154;
	Mon,  7 Dec 2026 13:49:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA5251F0093B;
	Mon,  7 Dec 2026 13:49:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796651382;
	bh=Da7ycG9csMP+fpUjRosdOWWteH8STFbXKXMfhRXfdNw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kDpHddicn3OaeZkrxboJ0iSGjWdHjDJYxYLdOBJqR0BsKY73Q6QqyiA6AZOqQYzBB
	 xBGOWNAoI88WRRZH5AE6w58MfedTPeGxcjSFFhn6jhUtcP3GHraRwGTFeFXqRDIrV4
	 fVZomyQmbteqjbK8RobrlhMPgUb/NuXZ7FDLuLiG5Xa17PJetyPvUm7qCQTo8mNjpe
	 CpTw0V8wsL6+FuBg2iaVjqM6OeCus25VJMx1uobdJa+wvul6KpVc5ZmR6PYA6/6LqV
	 tf69zLf6ck1JjcXLVAvU+SlaoHqJvPlbBK7D+E5oKXkprbquRJ/Hq8GwmaCXfI5Ntb
	 jf8aaG3Cvrz0A==
Date: Mon, 7 Dec 2026 13:49:40 +0000
From: Harry Yoo <harry@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, kernel-team@meta.com, linux-mm@kvack.org, 
	cgroups@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH mm-hotfixes] mm: memcg: move nr_pages on reparenting even
 when MGLRU is turned off
Message-ID: <axa5F__BzAO1J3nu@thinkstation>
References: <20261207-mglru-reparent-fix-v1-1-b089a00a960b@kernel.org>
 <axY59QWm-COPkVam@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axY59QWm-COPkVam@chrisdown.name>
X-Stat-Signature: e5bywyk9xcq5deeg9p3ki45axbaho9e9
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 28D5B120014
X-Rspamd-Server: rspam07
X-HE-Tag: 1796651382-524391
X-HE-Meta: U2FsdGVkX1+SRhWKp5rJjlXjgcaFcYbtNnLlPkjfFn1oIbkAPt9Lyw1g5HnbyDgQwm8lxc1iPwGrQFtGCff1VmCnHvckl9mvRDHddnD/K0sJ1ShE/vreXyqQUioAI+WKlMqWpIwrQwZrkDrAmut+2R8x8fW6PYBvb5cl2OdyvOh1HOp8biJFejw/olp/N1Ncx4/AdykZdqnJ75PhkRCtdW/0H4ZsAjbfGrrA4bA7khDgzfl7b/nOX9KJTkRDlZPSUQ3y5g6fdW/G1YFU6Wp2rP2jM9hzgJMMOlG2q/FP7PF1r/GNaaF9kMc7mxkKO08FVQnrOviyXrFwMgGdsg82HPBpRX1Qm8NWy4xUzjJA8wikZpWlhZxaZGKR+92U6wujnFXB92XBbsrlgEGe+flkgRkgyCLYsGsg/AYTBj/XY+FpfTijI0kDLA73bPv75CChBxsaydq5OC0luwBB4KbAYbAjNA0lDTiJmrCrQfmLB1zGc7uGJd6q9E0Jc3cTu09jYS4v2haMvlvhKSOSnznDy6ntBZxsD6BXJSDTxLxZinVKsi6SsspTtVC4QNci56mmQqMunc7+t8XhG2au/f8BJ+MjmvzTflc3oZxNPgi4HLmDU5F5RdUNldMVr6Mm5nPMey2YEBq2kqe6S4/jJ5cMV9RPdkceRDavKjzpXxr9V/mjE85a5BrZMw7NtA5Fw90aLiMLzEBM04o5pLArgUeCpuBqw2LJ5rjWqCu+INbkf6gIbhP9oUpnX4YeEo+Lj5CiKGAf9gsqlj+rNTsS38pw4TS8dktv9yFCzuwnB/ErNojB5pJjtzQh1hayE16ak+EK15HFAXzWnvJYRnnvSQolRZf5TLlpZaa0gSrHJfXt7z+wBcE6XDnSbFh2bqT5dZY48xn4oQTj8CHu50Upb6RSz5sXvw8I0EjtHpwTEx58+/AIDlOVAuwdXi9JX2ieRtQacvhJG6rqXTbwQ1kjAEe
 ek8ZeuV/
 cHIVz4ULV17x0TQUZB1xwawnjIXaD2Ic0XMrpZAnXfPYQenKjgKWfW3Ws8mKFE+F4hDgGVrgohod5268ShSJlNaQQ8GMSyLihm3jAwRVPT8GPInqtKdzuJqDkc8Gv6v8Fyu/op8AJycc3MIrAHDjEDsF/G8086t8FYbZO1t2jKp94CSJVfGPlqaPBdGjCFrpr36M98VF+9mI781bDNCvklWX6zWhoMXIXN37pQ88ystZXEIDiggsWAdXLkq9aACqtT6u0xZGl7v0xZVRq6f3XLu98m7t5NHbxl5RuPgDcPkcm3P8QBss/2JoKUlKMy1zCJH8fk7Xwa8jaHP9dpBP3aiFz5vVlfY/ljruMFrzdQeyDuhb9u2MGetmGlhkJRJUEzeskUzALCYmp64aGgnAqqg+NJcAE1nrevQWsEg7vh9eOWS7gapneHWSd6uqzq2Yzz96igkrI7lBnTHTUWXWBu7HR8+K+cMOe9FhxluVmsh5sbjTtIfLPOhYC3VDBtgu3nY/KZwI5y5sOSJ2PTE7Pu+unXw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 06, 2026 at 08:45:41PM -0800, Chris Down wrote:
> Hi Harry,
> 
> Thanks, I see the warning in lru_gen_exit_memcg() and the skewed nr_pages
> left behind on the parent and have verified that this fixes both.
> 
> As such feel free to add:
> 
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Tested-by: Chris Down <chris@chrisdown.name>

Thanks a lot for quickly reviewing and testing it, Chris!

I'd keep the tags with Qi's suggestion adjusted (as it's a trivial
change).

-- 
Cheers,
Harry / Hyeonggon

