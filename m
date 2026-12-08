Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B2C55606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 16:00:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JQXbH39l
Received: by kanga.kvack.org (Postfix)
	id C9A9F6B05B2; Tue,  8 Dec 2026 11:00:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C4AD56B05B3; Tue,  8 Dec 2026 11:00:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B88466B05B4; Tue,  8 Dec 2026 11:00:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4565F6B05B2
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 11:00:22 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id BDA5B160133
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 16:00:21 +0000 (UTC)
X-FDA: 85521277842.21.6B3F580
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf08.hostedemail.com (Postfix) with ESMTP id C760016000E
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 16:00:19 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JQXbH39l;
	spf=pass (imf08.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796745619;
	b=GlUR0QVNevQd/C9P/vftfVhBZl3DNsvIf+8UywXxads1v5/WaqoqsTsufoyAYnVZSsQmwz
	t6eTeXVO/dj2/YhrDum2emNGMOjoOgbcV1lFjJ+D3s91xJ6WST4awpxCtg2Gweup1CHhQ4
	x5vC7PGkwbIfotQc7vD81digAU84PaQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796745619;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TRKS4AZuZqDGLZ96LAqYo8cQVV4X3UMbCSypdrUdUdg=;
	b=gZR/fHg627MTs/bDkogU1Kb25lEdqsH9tFBeJBD8BUyS98SJSgCOt9kH/7eVRD6DvNnDYH
	DP/XZjPMotAn2IBZAU//PGmSJmE323w6JChkChuXuH1G3+y5+WbXxybZAv/QJzpr/Kt2Ph
	V8VxdZNHnns0d1TLTqud75gWW0egRC4=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JQXbH39l;
	spf=pass (imf08.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1692861B2A;
	Tue,  8 Dec 2026 16:00:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56C9E1F0092B;
	Tue,  8 Dec 2026 16:00:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796745618;
	bh=TRKS4AZuZqDGLZ96LAqYo8cQVV4X3UMbCSypdrUdUdg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JQXbH39l/KKjEIz/f7EJXsd1U3cgAG0JqoUmeLxFCt8h+pNHDfm1uARVzb2eVudUN
	 gqdI+lG/Ra+QTRHKlTaRqD6GE/z/EtD9rjb7CtM7YyF2voO6fqOmXKhXWU7zPp7bdi
	 vhuDNTzNNTXEU78SEJuXb3Ivsw/kEOotvAfs1tlv8BiLDux/tNwM+vRL2SVOGdG6Cg
	 Rm3HESHp9t4wCu3bw4bVLnGsMAbN6XP4J+dir7YFVFypxz+gr4KM1pnLp9XHdWS62I
	 lqxx2ljo5sW0zuOT4a4GixHOtwJTGhipaKWDRvbMxLWt5YJJxcfzETZSEa1m6CCpXq
	 9uNjfqfoEDjNw==
Date: Tue, 8 Dec 2026 16:00:16 +0000
From: Harry Yoo <harry@kernel.org>
To: Junseo Lim <zirajs7@gmail.com>
Cc: Vlastimil Babka <vbabka@kernel.org>, Hao Li <hao.li@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm/slub: cap the number of sheaves in each barn
Message-ID: <axggXZKGbHx-nUXi@thinkstation>
References: <20261208140254.6380-1-zirajs7@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208140254.6380-1-zirajs7@gmail.com>
X-Rspam-User:
X-Rspamd-Queue-Id: C760016000E
X-Rspamd-Server: rspam03
X-Stat-Signature: 7qgi7nqwj3rdak6d8ij19rs4txd1dsz1
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796745619-633088
X-HE-Meta: U2FsdGVkX196nr5MaAvMYWNNmTqbuP8tZnJ26yeCSKl66Ph0nz9WN/uAyptuGl4b7QXqHnr7z1SK4djuXsRe98qtHk/P8XIXaIVsjiVSTM+U8u/REhhzfJBL+tUGVH53BTYwEq86jUZjkf3m7TdAQtLUC628dEoOm6nITPtzB+lYS8UP4/CIlTK3Dc/AvRUhG5i+RmJ0mFXfk/d+IRWC+cpDDaHvcArYOJ2mMF/nxdNGwqBhXD/snDwlUmLA3BtW0VqaMS+2HDIqFNxaUMIN01SfshdcYDHe0fsd+UGus/f6wlJkdkF4L0fWXsgbpPCvh4UcGAfqccr3NTFqd00PTFLGa8iH1rlusXOxJe1fs1dQy3r9o14rconXl7jTjVhI04ASS8hXFdWkLg0jSAIqbLMrzRbgFvt9/klham4sztflBBo3txgMndzzxB1JSOAaYXyk5yVeUQqqO97yPcsUNRP5xWJmNScY8jsBiD6gQspBqQTx7lqmQobRMPuquT3pzkH0G4JybdYd4tK89Mu68tB1UTDis9wD8xmcy6aFcmk+nQHNTbRzWkm9MLKjxpiWmOD2BpCbKTez6zPvCdGrRn0Bty+xhXeBXM0kRy0epANDezfmS2StCdZAvpuPUoYb1uP5kkmmmHQlar8u6X6C9ae6eAGUeHm00DQ4Vz6u/N12Ksj1/OJAiLvgoukVQTbMShEZuf3gsuyeQJMJnOZ7WWCwoTHk0qQ/s25poN8R1MwHAkPzn8mkBpgf8MPEtTJIuY3QXwZiWi8XTvimZM+3d6JQZY80x68uJLPovXGzRc8fRKB0vf/0tM6MSA8GNXehax+ROI8Z2zOAgn2HqtXdQXrcyhlHZdJx1gwPdmVsvcoAMPtaZY4BZJZsuqQMz/kIKpuAiYbIW+2AIHY5gFhWqxuelvENHux1BwgX2GonVr2JuGrxWmL9QhK9iv0k/Ys8YNYObXLvXX5OCU885qq
 FAf5nCLq
 5wD4+I3wwtwsJqxG6NvkeS75mttvF7ibTBDW2GE3edLVD37ruw4FHqGRwPH2yGEqf0zIoB6Nuri8GHSsNZvqtU9zRbHN/FBajkUWfcRq5d7aNo5hI3P8mfhivGH7w6zc8v29qYU4akYJWLmDgAud14waJbwrKvkiB2aeyfbTHus11G9OTsXV7l73CAQwNYZYaMFlYJrRrgy2uPBxCBxEHwpjN/NdbnQnUSTXKXD6Yp1fvNpu8XT/VOMwsOzjHrhDmTloZL/J502wctEkxSDIVgzbe+RcRr3Om87AFjsuWAEqFINnXnR3hX5SVPM/zg416M025VxOQhXV84DJ5tb16jNbUQWRGDRl/ZBAKWmATJgxFjeeJPv5DbTIVrQv9m+VN+/2Ecp6sR8gErykVbkij2k03hPhfPLnQt4hH/dxMVdKDi4oC8hWLnBg5MhJUodq7yQxzafVsgfD47puW2C9iPqO+9VHUCW9TTFOIB0LaMUwyfNLvl4SQ5P/YtA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Junseo,

On Tue, Dec 08, 2026 at 11:02:54PM +0900, Junseo Lim wrote:
> During __pcs_replace_empty_main(), the per-CPU sheaf lock is released
> while an empty sheaf is refilled. Other tasks can enter the same path
> and obtain or allocate more sheaves before the first task returns. The
> recovery paths then put those sheaves into the barn without enforcing an
> overall limit. Although this recovery path is uncommon, a userspace
> workload can trigger it repeatedly, causing the barn to grow well beyond
> its intended limits.

Can this grow without bound?

> Limit each barn to 20 sheaves, counting its full, empty, and partial
> sheaves.

I don't understand why we need this new rule (total # of sheaves <= 20).
Why enforcing MAX_FULL/EMPTY_SHEAVES isn't enough?

> When the barn is full, a newly returned full sheaf replaces an
> empty one if available; otherwise it is flushed and freed.

Same here. Why do we need this 'eviction' mechanism to solve the problem?

IMHO it's enough for barn_put_full/empty_sheaf() to handle this by
racily reading nr_empty/nr_full to solve the problem (just like what
rcu_free_sheaf() does now) or am I missing something?

> Fixes: 2d517aa09bbc ("slab: add opt-in caching layer of percpu sheaves")
> Signed-off-by: Junseo Lim <zirajs7@gmail.com>
> ---

-- 
Cheers,
Harry / Hyeonggon

