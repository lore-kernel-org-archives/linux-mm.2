Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1B03C606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 03:22:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FQ77FOSs
Received: by kanga.kvack.org (Postfix)
	id D37CB6B05B7; Mon,  7 Dec 2026 22:22:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D0F606B05B9; Mon,  7 Dec 2026 22:22:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C25C96B05BA; Mon,  7 Dec 2026 22:22:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9CAC76B05B7
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 22:22:08 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id ACCE7140A7E
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 03:22:07 +0000 (UTC)
X-FDA: 85519367094.21.EB695FF
Received: from mta0.migadu.com (out-158.mta0.migadu.com [91.218.175.158])
	by imf22.hostedemail.com (Postfix) with ESMTP id A0891C0008
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 03:22:05 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=FQ77FOSs;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf22.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.158 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796700126;
	b=MVW7PVP+DAy2DHvjTv0RDJuQkEI0xwhuYNLWk+mGbgm3KBmgsosuLv04DCeO0aJqcQiRgb
	y7/E8VEWdu6hUn+kXMSOevdP9RmGvnDe0Vnkj7+W/o6eKJ7mvZFztCUwXm2nSlYBJxDG6t
	hAZxKVyYRypgKDvFfhiXVqMziThiCgw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796700126;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Mqe6QA3fiIyVzDT8gs6PbkOTBiMRJGaBFjiFonemhhU=;
	b=Zqc7KVKKyzwlHJ+wEvXVBqRVc47XWnr3gTjqAx544iGsylXNCAZBZdt79ilLD22GBfzY8B
	B9NWTqGciSNYKcA/55SxXz3ADsgohkdKdzlcHiD24uUSBGgKFw8zASkr88hwFQw5llaDp7
	9nmmfWFyrxhJD2tIpRcfr44L2Ek0L/I=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=FQ77FOSs;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf22.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.158 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=0W3O7vpmtzuFq5ctiWrhogAZDnDHC6+Xp9O90tIjaSw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796700124; v=1; x=1797304924;
 b=FQ77FOSsmW/peOuXs/vur5GNeWc/P/9u/x3J2ua6ZJ3xdwQOJckJc4cQDWoFLtScJjoYP9z4
 ryBbuDToacOhwAA6jcQD/UGli9/Pvb7PaLXlJArPHkGZzoBWS27YtXQZJarNJjP9A1K8eIQFvy6
 3S2kEdLKJPa0hXD+csn1luBU=
X-Envelope-To: linux-mm@kvack.org
Received: by mta11.migadu.com with ESMTPS id dfe318a062e0908a;
	Tue, 08 Dec 2026 03:22:03 +0000
X-Mizu-Trace-ID: dfe318a062e0908a
X-Migadu-Flow: FLOW_OUT
Date: Tue, 8 Dec 2026 11:21:58 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Harry Yoo <harry@kernel.org>, Kairui Song <kasong@tencent.com>,
	Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>, kernel-team@meta.com,
	linux-mm@kvack.org, cgroups@vger.kernel.org, stable@vger.kernel.org,
	Chris Down <chris@chrisdown.name>
Subject: Re: [PATCH mm-hotfixes v2] mm: memcg: always move nr_pages on
 reparenting for all zones
Message-ID: <axd31pIk6XCEwOsM@fedora>
References: <20261207-mglru-reparent-fix-v2-1-a8bf706f8b62@kernel.org>
 <axctWWujs0DKWQF4@thinkstation>
 <axdh31IhAVHrPvkS@fedora>
 <20261207185951.a0ed404bf5ae3510967811c8@linux-foundation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207185951.a0ed404bf5ae3510967811c8@linux-foundation.org>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: nd7dfiuk4gqyhbzr3xchaok7r3qxmu7a
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: A0891C0008
X-HE-Tag: 1796700125-578176
X-HE-Meta: U2FsdGVkX1/C54h7pa7bXFV5fQGa9OlkIgVUpyEppGbI8M+kHB7nUkfaL/TOF+AMeWThQovTaFHa4n9TX07K5vhonBzvwsERjWoYbr1rmOjIzBkLEbFYkS7+nKA4dbC7kBC/3Ga/TfWYmftlEn3aAAN32JsnyN9bR4gfd6RHqvmyoC+wI3GoD59SDp9DPHYVUudTkIwWbKoU85P4ZQ9l5Z5fu69B4ndPYrGW7YDbdBhvYP4yfxDl3SkCBxuG61IUNCI4KhUOou3mcoq2c+EBPKFN2f/TmOoUvtmrqouirBqs9MyWrrYSLCyLc9ZxnAVb5QJe6L1O1ABDcIOvoX34s+jvmMfEHYgvgRWE32dQWh+ttNBZW++BXEVJ0lOf5g2OeumI/fENs39GuLhJymkaOPyN6WjYYPiu3OrWjTKQHvIQllPRwpjIZp4VKkuEwQeSvGYLHrGNthNmgXrv+CUhtfX8iq42MyOaME1KM4zCmn5iK4KKEVn+cbmcaOGIebff7QHNLTb9T3n+RX4V4/xcuA0YX0hi48Na7Ft8o0q3+yNVz75VV6950UXGtKVPUoYHsW5KEI4m3FxQ0q45R21uYJ1Bi0H846YaoHeQ4ZiOObhvf1+blrLAcUoeocMK+Ejy1sieBcngwh5xEG/xfbhiH3gvdTS0J+g6wZ+FFBgxVAioBptT1qLl+jvLUjvU1A0oh8gYAb7xrDamR9h9e236vS+zTj9x3YB53scTugouD5tp9FGXdwQ5P190NE0P4VFad6jshuL22qreFNDrBt2BCFXwOMHLl/cGBCIBbVW7sVdgP/JgeVnA9HrW33pZ0taVR3caGpGTjRkZFbH9E+pLIbT+YFtrwRGt9vvVcQG+8heY6EHsqBMbWuiyfKjxkncdYPTrjarlgscN+6wcIOYXlyjkvOruSfgfT14gH3HmMw3CjOF15W9D1Jz8S0IE3/uH+eeITaMRpgK/13JVXBu
 rcJnHKqr
 b+L8eK/2Kezuuwn/KeheDMeIQMdHoi2KPr5hn/69kI8/5Yn7g4nbhHJFfF+p9WoOh9OdI9FML85pHO4gYZj05KoUJRg/CNeXD0bgTxb7wdhRICOhY6FSpGcQxaQFESqkT0i9y9DxPoHCN6zdPrhMSuPEqSYECmr9U9mLhR7IK1VEsBnz1+DgjuOJ6PkonqceVElHGyyySK8NC32+BzTf5WKRP9BNWMFNErTysFE9AoTjJP2ULVVdclcHIlXce5W7Upc1T1IeDf70GSa2+F8oHPTtwPFPSBpywfkKWYQtIvcQaYlArbC+v7cLK18XOuUxHHG7NAV6W2g5EwT/ant4OhkRm7g/B4gl1+6Rg4Y43tzp7/2MTc76Tps7hCnwvIYvw/FNFSGWqNqf6uGLOgFpNLd8aJ8Bogxyhl1+rdOaGgG5g/79BKvnAFwyxo8DrzQRE+0xddDCaGNlYks/gX26teTbnMikSNsxdI2OuSPH727GXVsD/Dizw3LzIowDBl61LSBlG0PRXdwH45TbEmMFgRhHTvw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/07/26 at 06:59pm, Andrew Morton wrote:
> On Tue, 8 Dec 2026 09:48:15 +0800 Baoquan He <baoquan.he@linux.dev> wrote:
> 
> > > Now Sashiko looks happy, good.
> > > 
> > > I'm bit less happy because I feel like I'm overcomplicating the fix to
> > > optimize things prematurely.
> > 
> > After fighting with Sashiko for a while, I personally feel that we should
> > not follow Sashiko's threats and suggestions completely. We need to find a
> > balance between maintainability, readability, and closing every gap to make
> > the code bulletproof in theory.
> 
> Please yes, it's advisory - don't make undesirable changes just to shut
> it up.
> 
> > Sometimes, when a scenario is very unlikely
> > to happen in practice but closing it would greatly increase code complexity,
> > we should have the courage to say no to Sashiko. Personal opinion.
> 
> Well.  "unlikely to happen in practice" isn't the threshold nowadays. 
> Another question is whether LLM-using bad actors who are using
> LLM-crafted code with 16 CPUs for an hour can hit it and cause trouble
> when they do so.

Fair enough. Will remember this and quote your saying when we meet the
case with potential risk. 


