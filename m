Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 807AD606A33B
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 14:41:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VAEQJJGm
Received: by kanga.kvack.org (Postfix)
	id 78FED6B05C8; Thu,  3 Dec 2026 09:41:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 719946B05CA; Thu,  3 Dec 2026 09:41:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5E0186B05D1; Thu,  3 Dec 2026 09:41:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 3856D6B05C8
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:41:54 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 9A4C9C0786
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:41:53 +0000 (UTC)
X-FDA: 85502936106.19.DEC2843
Received: from mta0.migadu.com (out-79.mta0.migadu.com [91.218.175.79])
	by imf01.hostedemail.com (Postfix) with ESMTP id 8F99A4000D
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:41:51 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=VAEQJJGm;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf01.hostedemail.com: domain of hao.li@linux.dev designates 91.218.175.79 as permitted sender) smtp.mailfrom=hao.li@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796308912;
	b=70Zxb2OC+umx6C++VXrpilIqwsmLmM0HSnvV+iio2DBVBf6TguwoPl45gcIIX/eTYDvsY2
	sThyJ0wUhb9Mbg+zEKksvs2Rh+aeMcEdU0m7RFYnugtz9g4WW+05AmPdhjcHxnMN5h3rrv
	U++6sAf5l6bZ7I+3XtqkhyfAMlACHtM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796308911;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TBhOnFgYVVl2vOi+wznTz0GLuxfTjokxAdQFUiJ8K0c=;
	b=MGmpBrtZKvF7gNf4hw8P21AxEqWtpnzf8JDE9V07S+Of+LqmpRmwnsYAYOGxejZJxt7bBg
	UV5ApJe3yVLFhzY5d4YPmtEBF2dVlyDkHl8BowB9l8AavFwfJ2walLB/iIECRVYCJH6kC9
	99I9fnRZtWhNBhbXevtL3ot4o9dChUU=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=VAEQJJGm;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf01.hostedemail.com: domain of hao.li@linux.dev designates 91.218.175.79 as permitted sender) smtp.mailfrom=hao.li@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=mgtTV/4SPhEw3qyU47XG341nDAbCZIiAOy85oPnANKM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796308910; v=1; x=1796913710;
 b=VAEQJJGmJfUQUREfkKJm4zjbLWJFspDHW0uSXqzcVf/SpQmpU7nw6eZc/SnOlRWSBqeDJKl9
 Y2cOFvuBUN9avh6m16TTGBCFdlEqVnhTbfBlo/JGqy/vx0qjba4zkk8s1SWbtaEdKAP6sQcuQoU
 dHDih9ARa16ZBvElEvcxGL0s=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 68008209e510de5c;
	Thu, 03 Dec 2026 14:41:49 +0000
X-Mizu-Trace-ID: 68008209e510de5c
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 14:41:14 +0000
From: Hao Li <hao.li@linux.dev>
To: "Harry Yoo (Meta)" <harry@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Suren Baghdasaryan <surenb@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>, 
	Muchun Song <muchun.song@linux.dev>, Hao Ge <hao.ge@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, kernel-team@meta.com, 
	"Liam R. Howlett" <liam@infradead.org>, Alice Ryhl <aliceryhl@google.com>, 
	Andrew Ballance <andrewjballance@gmail.com>, Matthew Wilcox <willy@infradead.org>, 
	linux-fsdevel@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, "David S. Miller" <davem@davemloft.net>, 
	Jakub Kicinski <kuba@kernel.org>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, netdev@vger.kernel.org, Kees Cook <kees@kernel.org>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
	Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
	Amir Goldstein <amir73il@gmail.com>, Casey Schaufler <casey@schaufler-ca.com>, 
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, 
	"Serge E. Hallyn" <serge@hallyn.com>, linux-security-module@vger.kernel.org, 
	Richard Weinberger <richard@nod.at>, Anton Ivanov <anton.ivanov@cambridgegreys.com>, 
	Johannes Berg <johannes@sipsolutions.net>, Eric Dumazet <edumazet@kernel.org>
Subject: Re: [PATCH slab/for-next v2 03/14] lib/xarray: specify
 SLAB_MAY_ACCOUNT for radix_tree_node cache
Message-ID: <axF_cSpKs-4U7aCo@fedora>
References: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-0-7c680f02a734@kernel.org>
 <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-3-7c680f02a734@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-3-7c680f02a734@kernel.org>
X-Rspam-User:
X-Rspamd-Queue-Id: 8F99A4000D
X-Stat-Signature: a8gdyxqepmxaxmfzqoam73oz83hmioyh
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam02
X-HE-Tag: 1796308911-104329
X-HE-Meta: U2FsdGVkX1+586jHmcsVEgfuPmQczCeb66OM1ZqSr05/Co8/7LIlHBcYYwp4pXFHfk34Y/jmiVVoWRZeML/GXH20Zqn2d7f+A/M1at1xb/j2Pri5APNcqpT/2MP3SEL6lVRuGdtVg6VJ0ouUKhcPAzTn1eOzIBz2l92jDhxMnMRbUEFsD0AA4pUispq8vaFORqa2Xxo7GnTn6z8UTT8Lt9z7W/n0Vp/NQqWSMG9yXWPGWGUNILnHlxAznXXW7G4EwEIBotp9lIs1GkUfs4BqzbR2h0Mc2HirCK5feqePfS8HBiT4SlASGgl5aWdvLnGsDLs92vsaweLkHuKQIBUprX111S6KiKG4IRT3aJZVMg3mnoKOul1VeOdTIH+/n5LK2MlwbotWqzWcEouV1yua8tWugq/A+/V3jZ6uqirFwl39Ds/Kh7YwZDF92EX/tZzlRGuOC3Mcbk/BaNjZ/+QxunL7+PlYWD4tfaMtDS4lBtknKJTdMrgWZ5wYtj6lQI5NO77VuZ1FaIU5BWhJ6IZx/V7bKDRGthm8o1bhTK6Jl8f6OsNhXwX6h6qpP+ngzjCPSi8e60OsdD6IEtAa8HyTfiRsjUUjBVS5fVhSXAlx7qtxNuIUnGATbLe0VgHCYKjak9eWRk3KsIMF2wI76+FZPxk5cteGAhCD4qhTk3uoh3gfwF9tfII2JyY1odE0mkXDewRf1hxJFgehBDiOUpSMuj9w/vABUI3v5T8YFgwAeHvAV+tFxfpFxf9m8YNOqBIK0TOtJZS/HjyZkGDZ76kNFM3XgL5WfPcWGWDUTL+VchF6R7fSY8+hIXRv9uqma1kn6jAsQmu8IUGBc+rkundJqdSK9xeLe1Xxgb/nL83+mfmHMIXEiJGwOPLOEKlHaIjq4gc+6wTGUmXi1TKaU9YwOkhXrLY/1SSlILXRO/65/9yHmDOpcCnyRXhATxN6wKKgZqKu9mb6GgyV9LMRLir
 95EaL6jf
 BipKMR+kATNceSYNU4lnTLGmxTBPuYDrJPUG3JAOX16qIi1ilBU1T8FVB3HP7YadhCMTW+PlJINqqEk5hSDXWKRX6oqW/1j0Y/6hsrVzcI3Li/y9pRlr8kRXzluc45cycQT6D/Uvh80Mjwtg0UEQoRiCDTrE2f7TrqXK6jctiCMWzyQa6rC2rZhCNgRtHS9c9+lgXkbzi0CYxAdk703LgeAroKLOOTLsxQ1UoFIke9/4Bab8ngAKjekaRT8Wxq318gQqFKxYuWSFSnkCFdxubi6GVG0fwR+NyMxJ3rJddi4jkrh/ZJa8M8QDWDDnCTZPQ+aMlq5B/5p8/EbOebzXDFwRPAbqKQnJ/s50ofZZuQP78Pd+vIb/0M04IgpUIsnVMC9frLoN7+HGY2zCM2om1JDAEAZzLTOpTxJEvtsUt9ZrIH4b1pWcSmcE7m7EGRmEviJnfHMc7ZedmTHinY38te9YNKiXbeVJG57lmr+w62pVGvKw6MEfLmZe+fj/sD4TeXjgCDin3zFjvSAacxv3u3Nv8rp2YDpsTv8gr6zcjZu/0zO8W+qd9cPg44X4hUSPOAunRl659voEEnUGhmXKdCM/pNwhpdODy+WONssmJ7kBHTNA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 25, 2026 at 09:37:04PM +0000, Harry Yoo (Meta) wrote:
> XArrays with XA_FLAGS_ACCOUNT (e.g. the page cache) allocate nodes with
> __GFP_ACCOUNT, and xarray/IDR callers can also pass GFP_KERNEL_ACCOUNT
> directly. Specify SLAB_MAY_ACCOUNT when the object may be charged to a
> memcg. __GFP_ACCOUNT without SLAB_MAY_ACCOUNT will not be allowed.
> 
> Path: __filemap_add_folio() (i_pages has XA_FLAGS_ACCOUNT)
>   -> xas_store() -> xas_alloc() (gfp |= __GFP_ACCOUNT)
>   -> kmem_cache_alloc_lru(radix_tree_node_cachep)
> 
> Cc: Matthew Wilcox <willy@infradead.org>
> Cc: linux-fsdevel@vger.kernel.org
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> ---
>  lib/radix-tree.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 

Looks good to me.
Reviewed-by: Hao Li <hao.li@linux.dev>

-- 
Thanks,
Hao

