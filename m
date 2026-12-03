Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 39433606A32D
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 14:22:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nUDavRdK
Received: by kanga.kvack.org (Postfix)
	id 42E8E6B05BF; Thu,  3 Dec 2026 09:22:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 406636B05C0; Thu,  3 Dec 2026 09:22:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 31BCE6B05C1; Thu,  3 Dec 2026 09:22:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 10E556B05BF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:22:26 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id AA5A3A830F
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:22:25 +0000 (UTC)
X-FDA: 85502887050.11.7082268
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id EDFFF40009
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:22:23 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nUDavRdK;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796307744;
	b=Eyx3dKmiX0eMbrnNSwEJkZYGc+6SlCt1ds8kKUfOJozNFGrhXWW7us21J03u6eXjJKQSZ5
	U2Atl2pcFGPUOwdjA0ZQSlZGhzbG798UO53UZ4GYVwrY2PYO/t0LDf11DqrI+784gj7YiE
	5tFFprgSfBZudTZbq6EsSwPj6PFdrAs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796307744;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yEU1lfl6KrHU049Hk+SPDs9T5gXGuA6VdF118whOtkw=;
	b=RXOS9+f1Y6H5thJkhH/Yw3rd7z9Smz2HfhTGv95IBigzHEtXMq57zFMU86q99KBw5VhWbg
	mxWRqSJnOpVRhdIZZ+Yp+9krMRC41lOqjBVM/QrA0hGk4abb1Iyez7E121jbHsrD5LI5oV
	Tp5sm/jFYh+1+Nk3fUv/lxZ16If7efk=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nUDavRdK;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E020D4369F;
	Thu,  3 Dec 2026 14:22:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F5521F00893;
	Thu,  3 Dec 2026 14:22:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796307742;
	bh=yEU1lfl6KrHU049Hk+SPDs9T5gXGuA6VdF118whOtkw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nUDavRdKohh20T9ylgZbeJcsnbDm62XSOUv+i0AJNYSzodj894BgW+3l+vmzuBhf9
	 7ddJnzxAQzHdPwzP4zT5zjcxnHjiQpe63l4/b4hP8do6I3B2mjYEOUvfrZnRFDkeLm
	 mJUlOHcyrzaNFZldBqBU3lloxQGHy9/Jy9vV0FobbgzjEHisSuuzbTMcDBcAqwrMvN
	 fkgFH0mUma34BeNPktSwjm1HR/e5DJWrObdgJyNYfwbGmCBGhLkYbp6eN76i4lRDIC
	 kjWJrVJXsrN7baYhynZLxx/Dgjq+J+mfRZ4D0uNqtf2xvKrzMCbgjeTqq1q1kwtGfT
	 KPbst79UBWB7Q==
Date: Thu, 3 Dec 2026 14:22:20 +0000
From: Harry Yoo <harry@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Vlastimil Babka <vbabka@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Suren Baghdasaryan <surenb@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	David Rientjes <rientjes@google.com>, Muchun Song <muchun.song@linux.dev>, Hao Ge <hao.ge@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	kernel-team@meta.com, "Liam R. Howlett" <liam@infradead.org>, 
	Alice Ryhl <aliceryhl@google.com>, Andrew Ballance <andrewjballance@gmail.com>, 
	Matthew Wilcox <willy@infradead.org>, linux-fsdevel@vger.kernel.org, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Jiayuan Chen <jiayuan.chen@linux.dev>, netdev@vger.kernel.org, 
	Kees Cook <kees@kernel.org>, David Hildenbrand <david@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	Nicholas Piggin <npiggin@gmail.com>, Robin Murphy <robin.murphy@arm.com>, 
	"Joerg Roedel (AMD)" <joro@8bytes.org>, Amir Goldstein <amir73il@gmail.com>, 
	Casey Schaufler <casey@schaufler-ca.com>, Paul Moore <paul@paul-moore.com>, 
	James Morris <jmorris@namei.org>, "Serge E. Hallyn" <serge@hallyn.com>, 
	linux-security-module@vger.kernel.org, Richard Weinberger <richard@nod.at>, 
	Anton Ivanov <anton.ivanov@cambridgegreys.com>, Johannes Berg <johannes@sipsolutions.net>, 
	Eric Dumazet <edumazet@kernel.org>, maple-tree@lists.infradead.org, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, Jason Xing <kerneljasonxing@gmail.com>, 
	Willem de Bruijn <willemb@google.com>, Mina Almasry <almasrymina@google.com>, 
	=?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Anshuman Khandual <anshuman.khandual@arm.com>, linux-arm-kernel@lists.infradead.org, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, linuxppc-dev@lists.ozlabs.org, 
	Niklas Schnelle <schnelle@linux.ibm.com>, Matthew Rosato <mjrosato@linux.ibm.com>, 
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, iommu@lists.linux.dev, 
	linux-s390@vger.kernel.org, linux-sunxi@lists.linux.dev, linux-um@lists.infradead.org, 
	cgroups@vger.kernel.org
Subject: Re: [PATCH slab/for-next v2 00/14] mm/slab: mandate SLAB_MAY_ACCOUNT
 for __GFP_ACCOUNT allocations to avoid wasting memory for slab metadata
Message-ID: <axF6WzWBZpoTnpXA@thinkstation>
References: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-0-7c680f02a734@kernel.org>
 <awu1LR649K_1PMrJ@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <awu1LR649K_1PMrJ@chrisdown.name>
X-Rspamd-Queue-Id: EDFFF40009
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam03
X-Stat-Signature: bqm65b4kxorjsxicssa4t5pupfypygw6
X-HE-Tag: 1796307743-295844
X-HE-Meta: U2FsdGVkX1+D+mVNTNGKHHvcpIcQEy/HoUrxB1exQVJdsODdMZ2lxxNLUrrtdMUUG0kbMpTopoQ96Xupvph7VBqA/LdX02/IRSa2zYWb2mfS/17Z7kzeALc3hI4nsXNadB6YU1/Azd46stbk4GMTsfosKCwFEBT1DbjrVpcjF9iZXDz2qz3ko+Er3ri6ogyaye+AaB3U3YDVl9qbEKzXveZWKltTtb1jWb6u6975HBKQtA1igVBMi+JICNA58PsA2RYXZt+gzlFkDkdrLqu+vKu8E0QuwP3Zt8WZCrwU4aZO4w5GR3BZ+YlhvngDslSaTvw8vXXg2KLRVRm7xooORxp1Mlvfi8Te+pie7d/wt4emBZynREbCrLLNu4M0I2FTwvp9b2QQf0VQXL/q0K4c2h8VN4SuvIenejuQ5MDCRBFY/8lPfqDi6xlsNvBKD1x8Zcs6dcutUSVzA7Y592bch3yU3sMKiiIbdyqB3alvTczwgtJ1Uv8Ge4sUj+ThbXmj88gVLgljDsw/iOEHgdav3Q6IbtJ+UwlZHePjYhbGtd4se6qzk67T0EqHVXjTIWY5u5+DZF15hOmuePIWyq+7IkDuwjS6SPsozx6Y/DCNLPiAfls+KG7envTyBLN6R1/w7Fb5I00BBchWYbwzp1matbG7oG3pdCEimYN1AGl2ZyUJWkqGrffbcjQe22oZyEibCOZx9uilybQC/DWcIEcL2JdWdWpjaxnpDrAZnHyKRboFce1IqXT8M/6ySsi7Uty2Lcqh+H9I+oaJfajf5A21COraFZJ2CJhoJel0AGgn08BV3GFkkI5rc4qXevBtyfUXIonPeYKm0yZh/s16AvdmYgRq7DEV3PYldNe3g2NxHiIVJtWtsE8eWXzPd14xxa/sKdYYTixFapKeSF9olZvMHmecg2EnfuPVLVMQRMmGJMqRLoZ8zJVTcjJeH6LvIgnj5xLHFe6JJHJyCUfLzO7
 XMI3j0NB
 H801QY2RKrlNMjkY2T4sQq9bIssSkw2CRYsPOcSbEwzHUR8UejaJ1YOlwuC+GROVhpLDp/6sij+c86lGAbDYyPpAHFdbJ7yiLznFziA0gi6YQbZ+uXtH8rrGUemEQvjHkMagaQ7fT4GisAUESlUmkBUqs9laSN0zi7EZ038kxomBCduHjn9/nzXu03IP3Rnpyg9KX+31nAddx/aRNfZGnjp86yz332cQjrJPerj10ZoekfduARUJvKlP/VPGGVg3E+p20W9aLpQ12tE7DRKT9c+qOCeC9d4eSBCpfPQ++2Ipd24JZ2y4VNLn71nGVB9/AxqxE7mc3dVvlWGrvMRRSjpfq1KapnOx72oP78TavVKs1R/zpj8xPj6XT9PdGtIafrYmW6zJQKQHLBqUfz+XijvmpxHd6wPJoN2rqmUh7uqwZ4VrAQx2DWc067K1fvep2UEvXiXzxCq18yY6z5QyGNFi4xKvNTa/rj1IYflOs0GmcIlorT+R8Wj1bkzShn2lswkUQcWkmT+Q7vvwBq9ZxoIeTcXFXm1GRFsPcZvzzJENIo3XBpbZIYV5mp1wk+QL4oMCEcHgmkfjFV7zW0wqgZpk55iUkTAVxheLu
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Nov 28, 2026 at 09:16:29PM -0800, Chris Down wrote:
> Hi Harry,

Hi Chris,

> Harry Yoo (Meta) writes:
> >While I tried to make sure the sweep is exhaustive, there can be a
> >missing conversion. However that is not a correctness problem:
> >the objects are just no longer charged to memcgs. Patch 13 adds
> >VM_WARN_ON_ONCE in __memcg_slab_post_alloc_hook() to catch such a
> >missing conversion.
> 
> This series looks good, thank you. But in terms of documentation, I
> think we are a little bit light on where the SLAB_MAY_ACCOUNT
> requirement is written down. Right now it's only written next to
> SLAB_MAY_ACCOUNT in slab.h, but with that it's likely that people
> adding __GFP_ACCOUNT won't see it.

Good point!

> Could you also perhaps put it in
> the __GFP_ACCOUNT comment in gfp_types.h and in
> Documentation/core-api/memory-allocation.rst, which both still describe
> __GFP_ACCOUNT as enough on its own? The comment above kmem_cache_charge()
> also still says that only KMALLOC_NORMAL objects are skipped, so that
> could be fixed in patch 14 as well.

Ack, I'll adjust the docs part.

> I wouldn't block on that, but it would be good to improve this. I've
> looked through these and am happy with them, and have tested where
> possible so you can add:
> 
> Reviewed-by: Chris Down <chris@chrisdown.name>

(Assuming this is for all patches 1-14)

> For patches 1, 13 and 14:
> 
> Tested-by: Chris Down <chris@chrisdown.name>
> 
> Chris

Thanks a lot for reviewing and testing, Chris!

-- 
Cheers,
Harry / Hyeonggon

