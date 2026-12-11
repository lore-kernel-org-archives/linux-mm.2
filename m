Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B80CB606A327
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 18:54:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TgZy6fah
Received: by kanga.kvack.org (Postfix)
	id B833D6B05B2; Fri, 11 Dec 2026 13:54:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B33856B05B3; Fri, 11 Dec 2026 13:54:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9FBBA6B05B4; Fri, 11 Dec 2026 13:54:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3943A6B05B2
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 13:54:03 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id AF0C1A8801
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 18:54:02 +0000 (UTC)
X-FDA: 85532601924.12.36BC31B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id 03B2520003
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 18:54:00 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TgZy6fah;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797015241;
	b=1MLmMF54xo1QXXFX11LDatwE8Tjv1+1pC8lHe2L4lJEZB1rWlWLX0NN2FyepARPZVlWySp
	cvUfvkSJjBzCNKFi660YxFjbtc+KTETOsIo+s4cv4fA2QrJQmqXYlYZRgYHiu0+zmGDxF9
	ICTE/CyhJ1G9dufz6NeKQhF5C8pcX1I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797015241;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BScPweAW3UuhT+5Lwx+LND/3+l7BCmKiRgRUI8rPE6w=;
	b=Ksrd7WkuBcPa9WUsnvdaBshZBUzBvPZM86NIWLo/grHxGhmgG1+ZeH8f56Gpfu+ywuNaWu
	dB3XePd3G3iSshwfy50zKa2SMseeSnEQEKKncxLwEAlRp14FAr/7W+BQs+BRaE/wmhXNSz
	7ozvFeMgn2CcmQ6naY33nVjFS6yNhm4=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TgZy6fah;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0A0C760D74;
	Fri, 11 Dec 2026 18:54:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B55A31F01563;
	Fri, 11 Dec 2026 18:53:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797015239;
	bh=BScPweAW3UuhT+5Lwx+LND/3+l7BCmKiRgRUI8rPE6w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TgZy6fahY3CgvQVdt3+vJt1VYLCVGz/DWtnDofgLI6eEi7/Fdf/Hgx/6Mci9/YKyC
	 ZXRvAi7TtD1einwnW/Ppb2w/WLnZnehMe1aYYNvjJ3e3VnTp2rEvMYhMFcGImkvr89
	 4fvuLieUMSfGnuXpGTrCHkB4uQqbDtX5IYsZNnLEVMEoVBQy6WOEImHG1doCbZKLpA
	 nmtELMzsIcU5LSygVGmS+65T3zQ2tWG4vfkrJUHppZ5XNFwCgQlq7r3m4e4vBXZqkI
	 gQGahIZSDvsDCGVPCKQqx9AEbumjMkLN0zYn7TdSNAzofB4wJDmmCqaRYLoKifhqcY
	 4iaMsDxnMkItw==
Message-ID: <sashiko-outbox-264340@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 58/65] mm/mempolicy: add MPOL_F_PRIVATE_NODES for
 private node bindings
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
In-Reply-To: <20261211-private-numa-nodes-v7-58-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-58-1be29f58c80f@gourry.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 18:53:51 +0000
X-Stat-Signature: kbpxb64tfyxbi49myjs56dks1a397bau
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 03B2520003
X-Rspamd-Server: rspam01
X-HE-Tag: 1797015240-633438
X-HE-Meta: U2FsdGVkX1/ejs2Wdl1AxTmPdhLNvdtuW/i1+bqQBpFJT9bDQnLe3+JpMP7PZjySFAOg87C3rJ5p5qi0JrnIkzU6apuXi7l+L1mV8eEvBl6F7mQdnSbwfZNT4nRudu8idQu3da84LlPYp3EXIJm3yIE/iZMvO2Z+chSmI/GWl6vn0oJhcRyabr/SIfmoHOJX/EewsphXL3AzUNNVXGGiZIbM2/c+YVtvllO4ZZ7w+zXSLSU4rkZefiaHJzza9lbdlRb9urf+AfjVGcxg2EzKlg91509WSuH0djJe8Y4irfCoZoTkPdW9xvn/H1f5k/mjSOtrbdaMNwfEmx5bjX+trYm8drqxWIS31KUkstYOCML5Ic6OioK96U3lKYrNkvhO+v1GzzOKuvU3LS6jCP1baHMjcQavz3Ew18I0dVkZ2kIFQ2V4kQatPhq5Kl9Fc65exyLtnpwPeZPHIrIdKEHj80E3nsgKu8Ta9g7FUyTKDgmb98ErsvHGYnwndqvTRq7/8Z+ifZjTQuFi/4C4IGSLNk75Q/DXiQZTaWLRfYu8Om/vGFfY/AQSWQMAft2GUEmg0JVppJWXFIzi/aP2hn1j3f1r9iwwiHWaF7uxIcqOzcBZWqHBsCQg3y9x+Uhd9CZr2bm2vZXWFgCUUH444RXmb98VzVfiyGbLHsI34KwRGyz9FO3d0Vj30nqCeGYYMjNVVg4su0FXAahqWDamTaXk6KJkBSzI1o9breeTOszVDxJTqGIiDGxP4gng2etYwTaHje5VtBEwLT28BwJEh9GF4OnY3+JNIpI3821pHAW52zqh4HwuLFDZHV/uwNaoHBIljVRvc3K0Pv4SmuEDUWcDsAN/sxqGQcnisbOnV1x61smE8qQeWNE3PDTsKyCo+QzOT1p83QtYBKdEb5WFc7WjX848uVRK+ZooxYrv6YznUcn+Uh6hHCYPirMypRweI/uG06jG/iXD1NrzDCDIzBI
 vZ0nUa8D
 qXVjpGR8IVpz9IArldt+DzXS52SBDFClEyq43EYPZrnwM67UBdFDYDbKsT6FJ8bJYG9XLmwfX4FD8Fj5pG/vNe6Ux6vibD/KT0lHYZocYH6FEo8P1o+zGPBBYLV7yiE4rHuuGMboug8nAGi5fYVRciWRm+/s68ONVnd3Xzjpk6MwyiOs5y7JQjZ+Joj607iEbwTMoIj3hVunB266htOLbG0ZX+Ii0yu5EFzSE7GJamuwTTmYQpqfNXmfjoNMiL5GbfEwUCzABWgIzJIapMBOQTK8gTyHaM6xvDDQgn3O/480PpzBbs9YMZ1xrykb4FAf/sEEQ+EX3M6Tqve7SLNJElekSLrtbji+Ft8BF5ZF4FuYZ0Ep1hG1W2UHTs9yGIxossxgYxxiTO9z/HCpjsEYIFGLg9OmoruCJRrxN/qdm6hEEh5LgTHrTfRqOEaDXDJfn15Behvh3slIgewgYbCsTqv25cZnwxAvZmmEzGrOVn/1ar1JeHTyor7QYtv8j+IyetBhnI/vw14MTlJtxZrrw3I4xiBPQLNbNz4RHw2mkPIXvft6fwZK0hW83QfPqbL828LTW9f8WWrBvVYe0n+pravXW7F5Wl9td4vEEFfsf098PQRXA7+LJ3qPnlCcnwsOOsWb2fy/PIlO9+6oLV7HreswtdA7R1Yj/uqDwkR8AuZc/epQPgkSmjkY0kS4GcORKwB4UIGAgMYgaWPOwXWu2q7Oq6lQFxnHvBKb0SR2eO7LpIi2nitACGSzbgeLzkUTjQ6ByzfhQHdL7h3hAL3xRyFzRDK7Ac/bEI0FmCU2phVN2rDJo3PYKl+dGofdWrvk6yNa2DxGMtJQjnmJjvcX7ag0X/MXFFksHMXf/kZ4W9dzd1gofGiRnBkbIBj+D3dXypmdviqi5WlkGgnbIVPGBzz7RIvqVl1W7haC6qQa9ziHG+mw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/mempolicy: set_mempolicy_home_node() fails to reject
  private nodes
--

commit ea62931a763d6830c5c99f2b64a5db873f1c5ca1
Author: Gregory Price (Meta) <gourry@gourry.net>

mm/mempolicy: add MPOL_F_PRIVATE_NODES for private node bindings

This patch adds the MPOL_F_PRIVATE_NODES flag for mbind(MPOL_BIND) to bind
a VMA to a single private memory node and documents the new flag.

> diff --git a/mm/mempolicy.c b/mm/mempolicy.c
> index 42afffa0e7409..36a86404c3198 100644
> --- a/mm/mempolicy.c
> +++ b/mm/mempolicy.c

[ ... ]

> @@ -1855,6 +1889,11 @@ SYSCALL_DEFINE4(set_mempolicy_home_node, unsigned =
long, start, unsigned long, le
>  			err =3D -EOPNOTSUPP;
>  			break;
>  		}
> +		if ((old->flags & MPOL_F_PRIVATE_NODES) &&
> +		    !node_isset(home_node, old->nodes)) {
> +			err =3D -EINVAL;
> +			break;
> +		}
>  		new =3D mpol_dup(old);
>  		if (IS_ERR(new)) {
>  			err =3D PTR_ERR(new);

[Severity: Medium]
Does set_mempolicy_home_node() still allow private nodes to be set as
home_node?

For an MPOL_F_PRIVATE_NODES VMA, old->nodes contains only the single bound
private node, so !node_isset(home_node, old->nodes) rejects every common
node and accepts only the bound private node itself.  This contradicts the
commit message, which states that home nodes cannot be private nodes.

In addition, the earlier check in set_mempolicy_home_node() only tests
node_online(home_node).  Because hotplugged private nodes are marked online,
an ordinary MPOL_BIND or MPOL_PREFERRED_MANY VMA can also be given a private
home_node.

When policy_nodemask() overrides *nid with that private home_node and
nodemask is NULL (for example when apply_policy_zone() returns false),
alloc_pages_mpol() passes __GFP_THISNODE with ALLOC_DEFAULT to the private
node.  Since build_zonelists() leaves ZONELIST_NOFALLBACK empty on private
nodes, non-reclaiming THP allocations fail immediately.

Checking node_state(home_node, N_MEMORY_PRIVATE) up front in
set_mempolicy_home_node() would prevent private home nodes for both cases.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D58

