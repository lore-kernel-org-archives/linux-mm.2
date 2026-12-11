Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E57BF606A338
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 09:16:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nf78RT6x
Received: by kanga.kvack.org (Postfix)
	id D519D6B0699; Fri, 11 Dec 2026 04:16:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CDBC06B069B; Fri, 11 Dec 2026 04:16:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BA3566B069C; Fri, 11 Dec 2026 04:16:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7DCFF6B0699
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 04:16:11 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 9EA52140953
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:16:10 +0000 (UTC)
X-FDA: 85531145700.25.29A02D4
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id EC03820016
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:16:08 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nf78RT6x;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796980569;
	b=X35yNKB18jbO84YbM8hWJ0/KXnCA3oBARGQBRCJsbOqapT1cfGoiOcmcGtvWHUSPo1d3Gb
	V18qDUSxVZLWdQmBVUt3hyMvBt0IHhz8DqV92ht7LeXAO86FZnbkQdGMlXFgJFxDpuKGxA
	h0x6WeIP8um+i7EKgPoSeBHt9vfIWH4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796980569;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FH0Zpqe3qXuwBDOhtq53pc6uo+VRpzUn4zTnXUuEado=;
	b=TY7IRv9w4st7gvAk7O9I5mHYJ4Z8K/s4+kaUFtQnf9BZvQahPtKN21b8OCQWVKg0LjiXuj
	odOXxNLExynYUhZA23JUNAKhBMcF78OEbl9dcrnzxyEHmkuXQW2Ct+u3N0FiQ8oLmSZ2mb
	LLV33Kri5Eiqk2DWQ/leCKV99H6tLf0=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nf78RT6x;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7384B62658;
	Fri, 11 Dec 2026 09:16:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1A821F0092B;
	Fri, 11 Dec 2026 09:16:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796980568;
	bh=FH0Zpqe3qXuwBDOhtq53pc6uo+VRpzUn4zTnXUuEado=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nf78RT6xY6FSKlq5k65SYR3dfvfsUkzWDV8RBmpRD+aPDuKbhVKZsY7rz5erZ8aUu
	 o76jFf7pAJw1z6VpCTaA8ohXo3K1W1mc+TCZIQtqUfRzyGRrAY6EmoBf8qEQ7kFeNs
	 JLx+y5Z0NK330f7U9ukBw6+zppl0IPk9QUSaTqPpIHLlghsbGFWjACf8TEKqOv7Aus
	 NMB50lyGPjdUTI3lj9Zoudiu3ojyVHg75IqtgzdJ78Uh2UGIPLnQ2K0W8I5TshITTy
	 9DmFS7MP+/alEMdm/INjjNP0uk5TC4cIY14EhxoXavk2CpckXDdzheyQYlRQXNxHo2
	 yn5xPrfIqY6/w==
Message-ID: <sashiko-outbox-262976@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 16/65] mm/oom_kill: compare OOM constraints against
 common memory
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?R3JlZ29yeSBQcmljZSAoTWV0YSk=?= <gourry@gourry.net>, "Yury
 Norov" <yury.norov@gmail.com>, "Rasmus Villemoes" <linux@rasmusvillemoes.dk>, "David
 Hildenbrand" <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Oscar
 Salvador" <osalvador@suse.de>, "Johannes Weiner" <hannes@cmpxchg.org>, "Suren
 Baghdasaryan" <surenb@google.com>, "Brendan Jackman" <brendan.jackman@linux.dev>, "Zi
 Yan" <ziy@nvidia.com>, "Harry Yoo" <harry@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>, "Danilo
 Krummrich" <dakr@kernel.org>, "Johan Hovold" <johan@kernel.org>, "Joshua
 Hahn" <joshua.hahnjy@gmail.com>, "Rakie Kim" <rakie.kim@sk.com>, "Ying
 Huang" <ying.huang@linux.alibaba.com>, "Matthew Brost" <matthew.brost@intel.com>, "Byungchul
 Park" <byungchul@sk.com>, "Alistair Popple" <apopple@nvidia.com>, "SJ Park" <sj@kernel.org>, "Ingo
 Molnar" <mingo@redhat.com>, "Peter Zijlstra" <peterz@infradead.org>, "Juri
 Lelli" <juri.lelli@redhat.com>, "Vincent Guittot" <vincent.guittot@linaro.org>, "Dietmar
 Eggemann" <dietmar.eggemann@arm.com>, "Steven Rostedt" <rostedt@goodmis.org>, "Ben
 Segall" <bsegall@google.com>, "Mel Gorman" <mgorman@suse.de>, "Valentin
 Schneider" <vschneid@redhat.com>, "K Prateek Nayak" <kprateek.nayak@amd.com>, "Kees
 Cook" <kees@kernel.org>, "Michal Hocko" <mhocko@kernel.org>, "Qi Zheng" <qi.zheng@linux.dev>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Kairui Song" <kasong@tencent.com>, "Barry
 Song" <baohua@kernel.org>, "Axel Rasmussen" <axelrasmussen@google.com>, "Yuanchu
 Xie" <yuanchu@google.com>, "Wei Xu" <weixugc@google.com>, "Baoquan He" <baoquan.he@linux.dev>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "David Rientjes" <rientjes@google.com>, "Len
 Brown" <lenb@kernel.org>, "Pavel Machek" <pavel@kernel.org>, "Nico Pache" <nico.pache@linux.dev>, "Ryan
 Roberts" <ryan.roberts@arm.com>, "Dev Jain" <dev.jain@arm.com>, "Lance Yang" <lance.yang@linux.dev>, "Usama
 Arif" <usama.arif@linux.dev>, "Kiryl Shutsemau" <kas@kernel.org>, "Xu Xin" <xu.xin@linux.dev>, "Chengming
 Zhou" <chengming.zhou@linux.dev>, "Lorenzo Stoakes" <ljs@kernel.org>, "Pedro
 Falcato" <pfalcato@suse.de>, "Jann Horn" <jannh@google.com>, "Chris Li" <chrisl@kernel.org>, "Kemeng
 Shi" <shikemeng@huaweicloud.com>, "Nhat Pham" <nphamcs@gmail.com>, "Youngjun
 Park" <youngjun.park@lge.com>, =?utf-8?b?TWF0dGhldyBXaWxjb3ggKE9yYWNs?=
 =?utf-8?b?ZSk=?= <willy@infradead.org>, "Jan Kara" <jack@suse.cz>, "Waiman
 Long" <longman@redhat.com>, "Ridong Chen" <ridong.chen@linux.dev>, "Tejun
 Heo" <tj@kernel.org>, =?utf-8?b?TWljaGFsIEtvdXRuw70=?= <mkoutny@suse.com>, "Dave
 Chinner" <david@fromorbit.com>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Muchun
 Song" <muchun.song@linux.dev>, "Dan Williams" <djbw@kernel.org>, "Vishal
 Verma" <vishal.l.verma@intel.com>, "Dave Jiang" <dave.jiang@intel.com>, "Alison
 Schofield" <alison.schofield@intel.com>, "Shuah Khan" <shuah@kernel.org>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org, damon@lists.linux.dev, nvdimm@lists.linux.dev
In-Reply-To: <20261211-private-numa-nodes-v7-16-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-16-1be29f58c80f@gourry.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 09:16:04 +0000
X-Stat-Signature: bttttzcnpth5idfb4yi1ssfxtj4ud5a1
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: EC03820016
X-Rspamd-Server: rspam07
X-HE-Tag: 1796980568-418094
X-HE-Meta: U2FsdGVkX18fyN/J33Siqoi1jT/r7OmRUgibmllJoOXz3QUFJzOv2U1WxVA1GxK82NenW9ypmbhZUAiFLj32oQp04z+VHPe51XR4RIbWonmMQIRKB+hMCJq7McZ3+ofuk0tFwfvzMUOkrBAgcIFoVhik6BMHWL4SgjABMBzLEhXADdoh+20t4iiX/mCYg/EG1MLYe7SGY4dEr4H0s+w/AfqJMvxwTjlMXTcczcnFPUcMac/OIFzg6pArX/R884cz+H2lvLSlaLEzs07XtAzbfjbq0aTJe1fiCXmicb5t53hAH2ekesJ8QVGskSFMZBuoqTapNfQVhSX8MHwrKEK3tR7wn8aQJSH1aTgLZUrPI6pftacvFW2JvAyMAH0gHYATXDNyxemj9CCBpVF5j0Bm314zsVTwrEDxNyVoGY2XpnK5sdOzhQmr6dP1/MB2bZqlsTqhKEsIQx+i5M4zcXF1LWEarb73vcq0/bp+6ugb0lNevLBAay0nWvnetK8DpwBNw4BdZcAkgYI+UO1jSikBxBA4V3+WTcMpTu7QcOjJ5oLKzDsBOxP6F6PEyuOu/JnpTajlGeOLhHOPfO5E9pDzvIPOANZ4oicSTlDY5OJaD/eqh4h6RlH+A38NPFM8eWDMipz3vvBSNrXjM1oVKPx31g+8ZSn7o3oirWFzOpgHEz7g3Tmrd9X3WphzpyssZ3tbta85+kd3nfR0yLXo1I3aZO+CGK+OKEE03PorW0eaLsafyADHDY4UycBK5uNxbQ9ozjzuy8NzqagnuKey2SQ6CA64pz1XRZnYBfUK+m+IqUkC/YupevPBB8ewuRbj/ZDVLXBSpEptPsPCRBwxXJ/vOOisniU8WAFp91YEwn3uHqtv6CPboT6EOsIquC7o7IBBCsg5dOwEwbInT9KTCr4N57Hp3nBZNGyn7bMRfTnFN6pTZv5OeDzLvPlJU6vfdm73nUqLUnpgfafXeH9Gj4P
 k1JI+yzZ
 LQs783xpxRdXEfTNYlEcZ3GthZyRsKJrNcaM+l3tUljspPO5AEVggIofVie/fCkfQh8zRNTvyYS0kf65d4LeudBe2WeYiy7/vDoKJlHVeSdLa8chmU7Rdw/1+fJj54l36bsYJbkWmnjeoVAVvCR/J+67/KtdyVDVBC/OLkeUkOxhKdl4u8mxTFSdv5NZWzCLaMwnaT9W/KAJWWe2iGpj7qOvjhSJ0nA5whtF9YKtJGnhWaG4aYFquTxPU5y9gwm0sL+pp5SRXImNYouQIpWf2v9V6/00LvufXJQ/KNQyvl0D+9u1wXNwo3t3GYy4SDPo7LSh+TL0K5sK2t1hqLwd/1Te/lHgc8mYjtVNQbsW2tmAKL/eNa3Ihi4CeMUOiUJ0nCYd2nbGNq3IefKQvyeCt9xDJxYvafwWNeRvXKuhJWRSqh05QbfFkmhpAkIdah5om/vxQtkOoBJDPOJOmj8vBPdZjPNuoATVhu90dkEps6B6R5X9Y0mwd5pggdtcMYKh5/9IEFl0+4+Fh6LrQGYxfrGY32Ok28Csp1sDPfBRveQq7O0qVSpSbZp7lN7OWdrXN8lO1bhFyvVJsL6HGTRBspoUx6ncF0bL+1D8wFiHtqhxZ74bhRFsOhEcGndQnFYfRkiUwEctLbfqnOdpsg6NzwZnZOsF7xiV2B+SATqVKI5fMeeEinnR1MfzShYPxxxqNXH43ZYxMrb1Bprt4umXc7BeZMgR/Cl0/nWVUyUQfo3lHmtw7gT9q/svLf+Tf8j9N0bf3klneNL98f9sarY4x/vcoReeuPHjDHYqS9aG3o3cd+NHhKAemyUdsy46zciYezeAS3AcIdXViKbK/9n2dK9B2CLyXmZtRMXJzVX99Gr57T5w3XFljLjsr2thHgCfBm2g6Co+3LM/EHCSUr66t+WLbpq3jYJS8HI/6m3PbKs1NG/o=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: mempolicy_in_oom_domain() does not filter by
  N_MEMORY_COMMON
--

commit 78cdc5ab93f3b4c3d195e5941dbab75c5b392e1f
Author: Gregory Price (Meta) <gourry@gourry.net>

mm/oom_kill: compare OOM constraints against common memory

This commit updates constrained_alloc() to compare mempolicy and cpuset
OOM constraints against N_MEMORY_COMMON instead of N_MEMORY, and to sum
constrained capacity only over nodes in N_MEMORY_COMMON.

> diff --git a/mm/oom_kill.c b/mm/oom_kill.c
> index 3fb70495f0826..f2d1ad228478f 100644
> --- a/mm/oom_kill.c
> +++ b/mm/oom_kill.c
> @@ -274,9 +274,9 @@ static enum oom_constraint constrained_alloc(struct o=
om_control *oc)
>  	 * get_page_from_freelist().
>  	 */
>  	if (oc->nodemask &&
> -	    !nodes_subset(node_states[N_MEMORY], *oc->nodemask)) {
> +	    !nodes_subset(node_states[N_MEMORY_COMMON], *oc->nodemask)) {
>  		oc->totalpages =3D total_swap_pages;
> -		for_each_node_mask(nid, *oc->nodemask)
> +		for_each_node_mask_state(nid, *oc->nodemask, N_MEMORY_COMMON)
>  			oc->totalpages +=3D node_present_pages(nid);
>  		return CONSTRAINT_MEMORY_POLICY;
>  	}

[Severity: Medium]
Should mempolicy_in_oom_domain() also filter its intersection by
node_states[N_MEMORY_COMMON]?

While constrained_alloc() and later commit "cgroup/cpuset: ignore
private nodes when matching OOM victims" restrict OOM domain checks to
N_MEMORY_COMMON, mempolicy_in_oom_domain() in mm/mempolicy.c still
checks nodes_intersects(mempolicy->nodes, *mask) on the raw nodemasks.

With CONFIG_CPUSETS=3Dn, oom_cpuset_eligible() still uses
mempolicy_in_oom_domain(), while hotplug never rebinds task policies.
If tasks bound to {0, 2} and {1, 2} share node 2 after it becomes
private, an OOM on node 0 can kill the second task without freeing node 0.

Masking the intersection in mempolicy_in_oom_domain() with
node_states[N_MEMORY_COMMON] would keep victim eligibility aligned with
constrained_alloc().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D16

