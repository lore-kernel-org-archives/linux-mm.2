Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 082D4606A329
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 19:57:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WBOHDCH8
Received: by kanga.kvack.org (Postfix)
	id 0EFF76B05B2; Wed,  9 Dec 2026 14:57:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0C7CA6B05B3; Wed,  9 Dec 2026 14:57:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F1F826B05B4; Wed,  9 Dec 2026 14:57:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id CCAA56B05B2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:57:43 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 5744C160529
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:57:43 +0000 (UTC)
X-FDA: 85525504806.11.FC5BC7F
Received: from mta0.migadu.com (out-192.mta0.migadu.com [91.218.175.192])
	by imf26.hostedemail.com (Postfix) with ESMTP id 48A9014000F
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:57:41 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=WBOHDCH8;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf26.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.192 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796846261;
	b=RB9yrdUEKQNJgf7X97juBJBrYAmEAuzwRLhJlWyq1x3DyxnZjFA3JAVyhkqqXMWWjy0NlQ
	CsyLhsXXFCKy3Fuh/Bi6bljpOuu40mPFCP+ifulmoFTy97eHXdoe0DaBraNJae7rLeQAOk
	nzaqnW0WUGTLR+o6apMpDlCYYTK8gzk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796846261;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jXAd4ewx3ilvv9j365HuC/a8gVWud0ojzBvvWjXFFdo=;
	b=s34tlgn70QdrNxN8D3QV6A+B+bd2NExH9oTkW3TZHNka91kd/OMzaS7g+EQW2F5RsVIfjN
	BEmqrVwtXxFuJJyD73FjS7iYnGkABQpBhQj/SwtEypxhaJ6WyeY6nX1lfcDjveJsPSDWn0
	NVGFOXABMBmaIUrX7gW74TDPBXEnH2k=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=WBOHDCH8;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf26.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.192 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=3N3ls2G7z5xhUU+/S72thxBSBWcyV192+nXAlTVoUuI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796846259; v=1; x=1797451059;
 b=WBOHDCH8Hyfb9/bcf2X1nUVZxei8ogYfkW9DwbjWF5h2iiOO05HXfEMN22RKPQ5fB8quRs2C
 yQl5Iye6gmcFNli7cegKcudyXr0kMnU9iwBBF+goanKQ8Wadgfw7tfQREic1TmP3IjhublDyOo5
 2VEmICsLg+/86U8GN7lwiChM=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 54b5d14c01b5dc2e;
	Wed, 09 Dec 2026 19:57:39 +0000
X-Mizu-Trace-ID: 54b5d14c01b5dc2e
X-Migadu-Flow: FLOW_OUT
Date: Wed, 9 Dec 2026 11:57:34 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Chris Down <chris@chrisdown.name>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	Tejun Heo <tj@kernel.org>, Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, 
	Muchun Song <muchun.song@linux.dev>, Harry Yoo <harry@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Vlastimil Babka <vbabka@kernel.org>, kernel-team@meta.com, 
	sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/4] memcg: uncharge kmem folios with
 __memcg_kmem_uncharge_page()
Message-ID: <axmyliJ9yLIIAstM@linux.dev>
References: <cover.1796765403.git.chris@chrisdown.name>
 <db531879c2454759ae52016d6fc2476c279fc2e4.1796765403.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <db531879c2454759ae52016d6fc2476c279fc2e4.1796765403.git.chris@chrisdown.name>
X-Rspamd-Queue-Id: 48A9014000F
X-Stat-Signature: 7xti8ywisx6gegi1op5zqgjadoit1761
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796846261-841100
X-HE-Meta: U2FsdGVkX18mgIZPaBfjBGMjUGzDF6kC2pDjQePl1P0W9IaBhGcl6tGn9J/nvJ5a98SXyDGytkDPTVHkSMpEHB6voPnCbxkIiA7zlo7dzl+/uvrop8ef/Lsk5uVT97yarngJuMCxoH5LsAMqD3vovZs74SMtpTweoAzu0PU5KmFlV7/jAxl8R9tJfvtdPnwH4j2vouuqJ3k6Q55LQrsTMV/ISlot9plWRi5eqQFXzFQqCgCIHbrG/+HzBDTwsvJcYJQDVFafBPr5zeMAvWy8P04hLFuMmbJNbASOAogCeTTRSbuRRg0RT0DH+Wm01uS+4XeXtBXT1EgphP9+9ys5AufX7usPlqXdFNYaWPvR4M/0YTLGuvzUdfUj/hbakv4q/mhnFdMg93HZlAF63OjDSiOMxgT4f+YjVkkRMLAXkDeVrx9SoSSkegnELCaMeFRpzj1foDFTm/7WXcba4NQzIMqLhtHKkvYN/kmjtWfkD4Vzbod+rW4gyYX9CXeeO4Dlttu+17IaMn+71lLqg33QpZduC1YNuWhem1/OKEP/YRbqeEv/dLmO1Lhdj103AsEIsctSeeNwv+TrEEUZ/ZyIAtAzyAywh4YdbsEDrW8TbR97+DZvSa1uClCBh5cxW3F7Gf0hlhMbEDoXc9rpGgX0v5HPnEBik59xFOPGXj7mYhJEjE22OEN/bu1jAjOrVLy55SfOZicNx+qo9jUmww7FpXLs91cqvy6zasz8DeWRcN6jVE5Kpk+Y0kpn/n+nMYUjVHbkaPyA6wk1ZdSDFvq8LNuDfwto55Tgztr+lNxf62SmR5GdnXFUdhSXkK7zabXUZ0S6oh26peqV8BAoT2Vcl/eefKAgiUu1YUIgsqROIM/p/Gdgjc4M5BYgi1Ps3EW3HdNVqx/mGWwtPgt0AnFThSK7+OvKM1JDDAzGkXXBcSj6OYNOWdsrJhAAGvnrofXftw/PKjORdXgO110/Km2
 botDfkT5
 owqMX6YPJB2OZKpm2jHSyAmhDe3InMYNw+DtTg9UCx4rKeZMrQ4b2S2VXCbldMOTFS8901R8tbekABmUwfCuH5V6zR7MzBv/12H8+Jd9vVRIKnFWlc1P/VQ4W3nq0qFYi+RhIrG8v9jt4m5L4CUvH6YsYASfRkv+08JsfHDLv2EZuJNuMO2AyKF9XbFHcLmr1XH0ylJ5lex5X9kEeWksdXzCTkOZaEN6saNBd70a2lxU8dJJJZqZbOHa/7EPOx+v4JVPnKE4qgsuKVMydSEamOc4ly77tB5QCc+NX1FXGRwDb1L8vr63bq4Q7/AykuogGAww3STmbrt2AOL5eJQrAdYR4IH8gkYrZzj7ZZx2qI6Wdmqlza43BklLgp7NKzo4RVMxv0GeMYTwUUHstHZJj5X6vZizSm7rRvBMdrnqoW2CL6RG3Bz0Heca8X14+L+R13jNWPu+CoiY1KD0Hre+uY98X8e3BNKGQPUFcv7E6Oiu9ict/6kntNuIMUub/EBP+zgBm0Jpr1LfBb7QpI7r3EtWxD4BqPQhgwVykfFZFheIYNysfnsoZg3HXj2h4ABPrYH86dUOgXRQPpErjZejhp7YFswkUbDK+nYSooDhqwxbEf6ggJJ5tID4R2sHHgswgrhFc
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 08:10:05PM -0500, Chris Down wrote:
> A kmem page that is freed with put_page(), such as a pipe buffer, is
> uncharged by mem_cgroup_uncharge() in __folio_put().
> 
> uncharge_folio() has a branch of its own for such pages, and
> uncharge_batch() then uncharges the page counters directly from the
> current point to the root of the hierarchy, whereas other kmem pages are
> uncharged through the (much more efficient) per-CPU charge stock. By
> comparison in our case put_page() uncharges one folio at a time (so
> there's nothing to batch), and tasks in the same cgroup unhelpfully
> contend counters on each page being freed.
> 
> Let's improve this by handing kmem folios to
> __memcg_kmem_uncharge_page() instead, as free_pages_prepare() does.
> 
> A couple of things worth noting:
> 
> 1. These pages no longer count as cgroup v1 page events or call
>    memcg1_oom_recover() when they are uncharged. But that said, no other
>    kmem or slab uncharge does that anyway, so...
> 2. The root's counters are also no longer uncharged for a page whose
>    objcg was reparented to the root, which is how every other kmem
>    uncharge behaved previously anyway.
> 
> Here are numbers with gcc 16.2.1 on an i9-14900HX. In my tests I fill a
> pipe with write() and emptying it with read() in a four level deep
> cgroup (numbers in MiB/s):
> 
>                               before  after  root cgroup
>     64K pipe, 1 task            8800   9526        11011
>     1M pipe, 1 task             7052   7758         8527
>     64K pipe, 4 tasks           5999   9597
>     1M pipe, 4 tasks            4822   7426
> 
> Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>
> Signed-off-by: Chris Down <chris@chrisdown.name>

Acked-by: Shakeel Butt <shakeel.butt@linux.dev>

