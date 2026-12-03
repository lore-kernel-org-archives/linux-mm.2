Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 36B46606A332
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 14:53:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=khTctLpk
Received: by kanga.kvack.org (Postfix)
	id 0A4976B05B7; Thu,  3 Dec 2026 09:53:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 07C506B05BB; Thu,  3 Dec 2026 09:53:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EFB056B05BE; Thu,  3 Dec 2026 09:53:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C9AAC6B05B7
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:53:18 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id F3C38A820D
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:53:17 +0000 (UTC)
X-FDA: 85502964834.23.DCA58D3
Received: from mta0.migadu.com (out-32.mta0.migadu.com [91.218.175.32])
	by imf03.hostedemail.com (Postfix) with ESMTP id EAAA520009
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:53:15 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=khTctLpk;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf03.hostedemail.com: domain of hao.li@linux.dev designates 91.218.175.32 as permitted sender) smtp.mailfrom=hao.li@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796309596;
	b=KDxWm95nJ84+IuY0avCYj5RlmIxn00h+gFKUlrrai8zsxnjXS8E6gVb25KuqFtkQNAzUxw
	3ffpl1K8PHVl35+GkdM6Q9/oJQbSlOeAnNe4SzVm4/9q18RsN5EefWkZnBEvKKqP50HinG
	wD0bn+vZQtcb+TMrBx/O1Ja8GpUHbRs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796309596;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9v8EMtu8jBkUAoaeqXJ63gXlI1IZSmufVKEckeePWZQ=;
	b=zjbnm1n7+nlttB3YLxJVowTzNR6gizwVqBxd9+WW8HnKPWNVnxqaB9Aavtz15drhBbn2id
	0g1IOBIP/Boy4adsVhI7lGDH2v4qslNbj7e+j2meGi6BUlz9+oY2Apr1X5Kc0Nvlqp2tuY
	5TN6M0Nx78ABxQJ7TU9x/XZpst74zG4=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=khTctLpk;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf03.hostedemail.com: domain of hao.li@linux.dev designates 91.218.175.32 as permitted sender) smtp.mailfrom=hao.li@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=+AYfajkq7KsowZ4CxT6663gQqK/vM8QvpXb/YbjL448=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796309594; v=1; x=1796914394;
 b=khTctLpk2nAklpCa4ECb3tNvPErNv4rg/v6IUk9W5A1jLQy4/tke5PzxmjGBTBdQeVpMitxQ
 USJtd1z5Vt1wwOHLKgAxfIU2KJaXOIdL43h8Kt47x97CUExvmBqaN6GLIXkSApTuE+oAQ40I4sn
 4eeM2y8NEVRbMeUgBxY9xwt4=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 38fd0f71d864afd8;
	Thu, 03 Dec 2026 14:53:13 +0000
X-Mizu-Trace-ID: 38fd0f71d864afd8
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 14:52:41 +0000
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
	Johannes Berg <johannes@sipsolutions.net>, Eric Dumazet <edumazet@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, Ingo Molnar <mingo@redhat.com>, 
	Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>
Subject: Re: [PATCH slab/for-next v2 06/14] kernel/fork: specify
 SLAB_MAY_ACCOUNT for thread_stack cache
Message-ID: <axGBroEFmXUjOtgN@fedora>
References: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-0-7c680f02a734@kernel.org>
 <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-6-7c680f02a734@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-6-7c680f02a734@kernel.org>
X-Stat-Signature: 3168fehnczt7gdzypc61jpjhfh49yz65
X-Rspamd-Queue-Id: EAAA520009
X-Rspamd-Server: rspam05
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796309595-959787
X-HE-Meta: U2FsdGVkX1+3WLJ2SMgFLDQ8qtGjRbNbM2TtZvG6IKyyZNroK/7uWXbuHQ+USiZdq4h636pzljHVcsSYq4SsvoTAxwMkTlsUrQiDCuS6EhxQRVGHChAuDPyxeNLi0nGd0jNyw19DQIjYoJap0gp0J5gCE2I6pJ+WTcKy7ckdJiNzDpptRx8zpDn/Dwn1sGdzDjqwLa2Ivm0i94++Or2UpRDYQu9qEXmYIJdd9Vw0FbK1M4c/aa1ge3uHkv4E3fs2VmSVzCDSTaQugw8hOeaLkS5hNb6H2yu5zd9BWTUXUUZHzviteCCjK4SzGwJJktv/4cTYIzCGHTpoNYoIK5Pg/7bYIAQPHdoKbrod1Xj1RdB6RfFuCRB9cnD+GSIzrs9Z6G8idedGy5lngRNHG/AC5JfzsM+w3cI7RRVYk2t/bbOcfl+o7R5kFkf6wfK/UnjAQrPK45Ay/cE/eHeOd8LJ/E+lGSzzC4Zw4OLR4pRKTzZG6cuI7OMdxEeg1btGNA/NCCLj+JARAVN3SLjRAl/wXE2fU1jenqo396Unmi5ElKn6QLYciTa+avWkj9HfEDUia+FKmt32KpNVzWndIgxencRLiSA8L0Ax0Y+JE+Ji/OV4bvA6LZwDK2eRwJdVJazbNYIaCFeAACIkOER6V8oxTi8aiQqk0jAnJwbDCw8UZUDTH0lfoPZIy5GJgghn8Tvt0wxeIj8h4H87egBGp37zX2mfpIG/XG6Ljp7fiLmS6wHvA7jSSKKdMWfUrLRh+9Sk5m3P7ZYXtBYRCWQtlBJ44RwhOhBGwOm2s+S+pjUMnaS4Jxb1usbL1ijeOMjL//uWoiYeFidAThnnIVDPhmoKM4O14Y0OkMuURSA6Nd5UJhw3J8yK4EpaXRQU74Qu8GU8PFyOKuLbe0BX/6khvwFOqjB1v2Lu8DOvsP4YdOIza133BUU6SPgXXFOz0KzXDEkqXxjQTVIOg1E4oXTpkOr
 JhMVsTLb
 HYOnuD/L0pSHjEdQrXVdQV3xt2H8S13V0qYDwH+rsxXldBGDc7pbKizwF6671FGuNPQ7katCb1z/vq4LLT1YnqJtAV1Q/Uvj8y2cytSfysOCGv4O5GtN0xRPVvQ5JSchEcllqhm+Zt0mrwj+tQ34VwjK4lJOOFdOk1bZoqP8le9gd05F33lMBfe/VGZUGntkVlY0dMwr0d5PAUOAskHY6te8enPOlzdVX4kin6YeQ153loIcpR6RTMbfPrarvAhxHTcmOjexmR+hrngYTvegdQ7UG0Guq8ChlZifih4LwAcc5TSuq6OTkRwkw4gP9JAka/7PwqWPJ74W6OneUTl515XcJF9a8D4f9tk14bExCvuohPMfoag1Pojzg8m867LiYuj3aapes0JctoSby/YcxGoZ+YIVt82Erk19hoNLqPM4ryREix9+gfjMeNSwyG3Sc+rO/1fyZ06nyEX8G6i4GCDgLosfwaTBsAiy2CNv3cIz9iDVkoxnZNdcDSj53aR9rQmS1L1sSR1rrLkk9WCW5kri4DHaudT4WPV+ntznVTEHvZAPynduv7tfiKg8LeeU/sWRfN97qZf/AQFRmlwuMcooRrHgt51i89uNg0LhA8b4YfxmR1kiS7iZ4YnZzLCTpxpdmE4fy/jDmrRCuV3EuI7II39eg+J1gED/1riFXbPOtfPpGe6dCgFyWiSdIOw5aMuz5YC7hZh3TSfLriST6DIeCLR2K57ol3koSQ8nirUjG6fRM7UBDCYEkdUtM0kPLZs8IoxNEYv6fhoWDfwP4sAY8QsEGjfrgWQyoKow9KVthhJgvLagtAL3s5dkeHSC518BDMceO4h6eBTLJw3pWhBJGNBESDsU5RXGcJ5fTiTeIwhwUBQ4qDJ82w4UO/o8exnDyNHOGaKcXEjLrY0U6ZzGyLA/1cX71AvXS
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 25, 2026 at 09:37:07PM +0000, Harry Yoo (Meta) wrote:
> When THREAD_SIZE < PAGE_SIZE, thread stacks are allocated from a slab
> cache with THREADINFO_GFP, which includes __GFP_ACCOUNT. Specify
> SLAB_MAY_ACCOUNT when the object may be charged to a memcg.
> __GFP_ACCOUNT without SLAB_MAY_ACCOUNT will not be allowed.
> 
> Path (e.g. ppc64le, 64K pages, !VMAP_STACK): copy_process()
>   -> dup_task_struct() -> alloc_thread_stack_node()
>   -> kmem_cache_alloc_node(thread_stack_cache, THREADINFO_GFP)
> 
> Cc: Kees Cook <kees@kernel.org>
> Cc: David Hildenbrand <david@kernel.org>
> Cc: Lorenzo Stoakes <ljs@kernel.org>
> Cc: "Liam R. Howlett" <liam@infradead.org>
> Cc: Mike Rapoport <rppt@kernel.org>
> Cc: Michal Hocko <mhocko@suse.com>
> Cc: Ingo Molnar <mingo@redhat.com>
> Cc: Peter Zijlstra <peterz@infradead.org>
> Cc: Juri Lelli <juri.lelli@redhat.com>
> Cc: Vincent Guittot <vincent.guittot@linaro.org>
> Cc: Dietmar Eggemann <dietmar.eggemann@arm.com>
> Cc: Steven Rostedt <rostedt@goodmis.org>
> Cc: Ben Segall <bsegall@google.com>
> Cc: Mel Gorman <mgorman@suse.de>
> Cc: Valentin Schneider <vschneid@redhat.com>
> Cc: K Prateek Nayak <kprateek.nayak@amd.com>
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> ---
>  kernel/fork.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 

Looks good to me.
Reviewed-by: Hao Li <hao.li@linux.dev>

-- 
Thanks,
Hao

