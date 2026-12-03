Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6D970606A335
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 14:28:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iDLbdGs2
Received: by kanga.kvack.org (Postfix)
	id 797D86B05B7; Thu,  3 Dec 2026 09:28:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 76F5F6B05D5; Thu,  3 Dec 2026 09:28:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6AC336B05D6; Thu,  3 Dec 2026 09:28:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4B15B6B05B7
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:28:39 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 6DF28140728
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:28:38 +0000 (UTC)
X-FDA: 85502902716.26.73BBB5B
Received: from mta0.migadu.com (out-88.mta0.migadu.com [91.218.175.88])
	by imf09.hostedemail.com (Postfix) with ESMTP id 66B4214000E
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:28:36 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=iDLbdGs2;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf09.hostedemail.com: domain of hao.li@linux.dev designates 91.218.175.88 as permitted sender) smtp.mailfrom=hao.li@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796308116;
	b=iiO0/Sg08CsI7enmnPrkpSkK9eo9YNudVvhrtVRiJThAJ2I3lLY/1KERPbl9bYpiE37XUJ
	ELme7jyhui1/APiCual3KgUdw0NVPd29jDRE99kbX6CsqTEThQXz2t7pwiFfR4IsKxIhLW
	Sd+mtQ+NGiJmYIGKBljTct4zAgwqWCg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796308116;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/JuIOXgy8hUSvLfuvjqpZQrTecp1iOTRVBZeuHSZ1eQ=;
	b=AjzauoCmnOd9nD2vSqDGmFXzr1b0Tyn99kt5Dpgyxxixq9B0qpWEoz76T6vmeCw7OgThQ2
	iX+lSbBMzXNJ9cwWgQGC931X+zsXWAruQ9gDb8+4aRV8LjTilWdmZJb5hD3301w710kmXF
	/akznb5CVP75Mt8IE7YMdiBkLM+dCek=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=iDLbdGs2;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf09.hostedemail.com: domain of hao.li@linux.dev designates 91.218.175.88 as permitted sender) smtp.mailfrom=hao.li@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=cS8WrMlhtH9dTFlpUE2/8kWMJA5Uu/FmyFrIh+vZjb4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796308113; v=1; x=1796912913;
 b=iDLbdGs27RjVjlZOvEcLGkiSrlF8TAelZO/LLhUlqxiwU0QCTvP9P6UeNAlkSSLgf5ZCEagJ
 QUJzxjfnvP+wlTmM7eRzTRih9QPV6zSq7d0zEvz7+QLxRKRGBMzxIBg7ePYGm15ABGCRQ3cZ+sd
 Dd5exIfVhqBZ0vfCY66+tu1g=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 97a71b34de019d2b;
	Thu, 03 Dec 2026 14:28:33 +0000
X-Mizu-Trace-ID: 97a71b34de019d2b
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 14:27:56 +0000
From: Hao Li <hao.li@linux.dev>
To: "Harry Yoo (Meta)" <harry@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Suren Baghdasaryan <surenb@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>, 
	Muchun Song <muchun.song@linux.dev>, Hao Ge <hao.ge@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, kernel-team@meta.com, 
	Matthew Wilcox <willy@infradead.org>, linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH slab/for-next 03/14] lib/xarray: specify SLAB_MAY_ACCOUNT
 for radix_tree_node cache
Message-ID: <axF8SrxQ2iQ44XV7@fedora>
References: <20261021-memalloc-prof-dont-waste-slabobj-ext-metadata-v1-0-096800aa3330@kernel.org>
 <20261021-memalloc-prof-dont-waste-slabobj-ext-metadata-v1-3-096800aa3330@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261021-memalloc-prof-dont-waste-slabobj-ext-metadata-v1-3-096800aa3330@kernel.org>
X-Rspamd-Queue-Id: 66B4214000E
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam03
X-Stat-Signature: jtzhpammar7perg5xmn4nhhnqr1hk3mq
X-HE-Tag: 1796308116-688559
X-HE-Meta: U2FsdGVkX19b6x6N4Pru56360/e4ZglnQ7lXL/llLSze7ojKiDILTpaWnSsGEah/E5nH+94oZgqGdthPptATUOyEUVJK4l4PZOowLo/ulIPcFCdNyi98I9pqKdUPqAl/CGwQ7ccxuaXxHTWzauN/EmFXPr5GDd8AYUbc28idWC+EBNfWZjxEcbeKj6UGSbG23B2GgVr+VeYEAt8Ky0Tny7tjBKuQ8FFsXubsq2OPf5lqmUUuwxTtfZzFUyfYlz6NRTkwgxmek8ARoTzIeQcmtaTIPOZazJ1oB1KZAvC9WwZTFUqw6cfAinDPrEVBGGab0nu1SdfawBA6lsOESFXjJTJY8qDBNRsgQwYtAEgovl+x+AyL4ecNIr6QXLpIUAT6Fby+ZtXWEIHUTkCoO/R8tpjg02K8pvz84sy8Ox5exOy4VoFmnvAlzY21TgXfzmmWniULIYzYVGVl2QaEPTD1MS1fkhb2WlWz6WqFr4yy6f/Ghe941FXr6asNlBuwPETBB57xrUsAzkAUPCLcwpR+YAkKxugmUJA8+n2rEjDTGJYCCnuatdQCsZeSkXXF9qAp00sAgItM6TenbP9tZuL9nPvUGMoAtM75h240U9rSLopYHT9/56Ed/y38atUWyj0bNfGbbKVZ4qasqggfbIpCLvd2VylVlcefD9L9pa6kl40ECy+5OE5L2aJCgukDsTx3Pf+z+iwEvMGqgNgU/DPVuwq5Ow87j6vdlXmkzK7COrHyu8eYQ8ltR4R//mmtJtSYpBe/kpIpt/5I4S3Kb4cwpdMy2MK3rfhB/WPQ4+fjo+KtZjaT0MCBfp3bgwUP5gczcqzyy9aNI4YPAiuQrmhJGNcxCxWvizZvvg/qm//JT6Qx+Gm1pPPTT483ALbNkT0P7e3GYraLRfaRYvAr1p8G4ujsgG1C2gMeKFlkB5szgwZ6pPIKsUCQxbmgnWRXL8oAWo5qf7QAZmzkZhHQQC0
 3nAg+mPP
 aghtR4RwrzQJ4kNny7Vr4FxEQ9vGbeWtmSl8JtIbGciN1mXRTvMp9ftufvlXsi8cXZwgDOCKmBLizSi70veeTeyfu24bhaeD7x2sAPrREncrqHhuss1g5nVNjSV/xMJkmQd6JEePxH8Khx2A3nYDiXUFjy8DwzlmbHjr6anL37950HaG3acwZLzNnvaI6MbFgefnfwjVaA5l1+J1kiq5GmfFAotdpC18TzAXrfko9xOvJEvKuC4+dbC4YC+jLwZNaZSoSAoSw4zyfutHhp3evklMC+Ub/hwjYq7jxzaT8M5GroiWrp+i8y3I/Vus9ZBDxdmFGX2Gl0iv8GqBZsmUWJKOPv2JrxGSU3kGWgxmAmdVDGAfPnySo8CAUFIKJH9dfd3Z6zIGsQF6b9NOMpl+mrOp9CVyW/x6iUZwrZQ9p2EifknA3EaR4phQIgryDtVzy5Pyz7Dvd1ptMWV25tSnvJRYVd7mamMdEm2ZGOGw4WAqa6Y74EResHMT8I3/qcSfcO0o9eTKja/ECR432yzvaH1qEGhqzgYpa0CXiWI6hGeLPfnmEZ9HGVFTE5AHOcUmymAR982tBLvkEvtr4TI00ZwbX17guYgFQYgcBvHM1MUVFVjk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Oct 21, 2026 at 12:46:44PM +0100, Harry Yoo (Meta) wrote:
> XArrays with XA_FLAGS_ACCOUNT (e.g. the page cache) allocate nodes with
> __GFP_ACCOUNT, and xarray/IDR callers can also pass GFP_KERNEL_ACCOUNT
> directly. Specify SLAB_MAY_ACCOUNT when the object may be charged to a
> memcg. __GFP_ACCOUNT without SLAB_MAY_ACCOUNT will not be allowed.
> 
> Path: __filemap_add_folio() (i_pages has XA_FLAGS_ACCOUNT)
>   -> xas_store() -> xas_alloc() (gfp |= __GFP_ACCOUNT)
>   -> kmem_cache_alloc_lru(radix_tree_node_cachep)
> 
> Assisted-by: LLM
> Cc: Matthew Wilcox <willy@infradead.org>
> Cc: linux-fsdevel@vger.kernel.org
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> ---
>  lib/radix-tree.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

Looks good to me.
Reviewed-by: Hao Li <hao.li@linux.dev>

-- 
Thanks,
Hao

