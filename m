Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A7FBC606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 13:37:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fYu4S9Iu
Received: by kanga.kvack.org (Postfix)
	id 6E6056B070E; Fri, 11 Dec 2026 08:37:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6956C6B070F; Fri, 11 Dec 2026 08:37:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 583FF6B0710; Fri, 11 Dec 2026 08:37:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 266266B070E
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 08:37:04 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 962FAA86D3
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 13:37:03 +0000 (UTC)
X-FDA: 85531803126.01.2C79A9C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id DDF0140011
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 13:37:01 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fYu4S9Iu;
	spf=pass (imf27.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796996222;
	b=YvmHK+RLS+1C/8VpnGnr1RjLBSiYRrmS5OC+jC2aAXJXC9cuQEQ3v19ga+mMTelHfKnTRa
	24I9ekUwJa+dOs8mLQskTmTRTFqhBXqb2tbvwbEEJ7KY2Zgrk7mkDz2zd6qWb4PTU03lg6
	X9Fnv6z7IdxUwK54vEU1Wq6zeNBcmog=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796996222;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=iCWZOoVWOGX2QArRuWEIg0iWuEd9fM/Z5wRhtlszQ8o=;
	b=PMWbkkm9umzlE97SMWXSN8phqFk355bmTeTKXZdxBkFx8YHnSTyUnkxrnL+4r2YHqPyUs/
	7b0OhZg/U1nD8YgmzbkibF9CW+M8sPOh+1cZGQXMMuv4qinkC8DuL+RhFaZlt6ITn32DbZ
	xMG+vV5UBSrlZdrkoBNZYxPEEgxH5qA=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fYu4S9Iu;
	spf=pass (imf27.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 005EF41826;
	Fri, 11 Dec 2026 13:37:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98ACD1F0092B;
	Fri, 11 Dec 2026 13:36:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796996220;
	bh=iCWZOoVWOGX2QArRuWEIg0iWuEd9fM/Z5wRhtlszQ8o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fYu4S9Iu7B8IRS1Y67vL8TI+hHSla82c+Kx+jsmP+VvvhaJRNYlwzHuGe5k1upfjF
	 eplvPIJDo3P7XdOVO/srXuqjwp2SbqAJRKqCL9jQUuUwIhcy0zp7ueM5QgHwNt8jxV
	 1TCcJ6cHQV/hLbbEd8NiEHrVPADbjlcDQzg+qTZtkutY5LionK/d5t+nCy9WuPRE41
	 Ovch7wz2H/Z7avRvkEqwdGDIrplWYta8pskDu9/+G/iB/xyAuaisWZTt/UvULmZ6qC
	 951cVG3ldCPasXolBgXQrzus7LVPK5HNYMOMiWX73eKJGD5RLDIC331b7iUD7atmH+
	 PoKNHq9iG31wA==
Message-ID: <sashiko-outbox-263530@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 35/65] mm/mempolicy: don't rebind policies onto
 private nodes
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
In-Reply-To: <20261211-private-numa-nodes-v7-35-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-35-1be29f58c80f@gourry.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 13:36:46 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: DDF0140011
X-Stat-Signature: uu4p314sg5zumztuaydb739gowhej5sp
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796996221-125605
X-HE-Meta: U2FsdGVkX1+FJLh9V4zUF3b4qGQ2CEj1kbFUMo746IbQSmFvKWFOwtei/PEyTDE0/1lM+vNFUjXl57WkWXTEMv5Avx7OZUNPKYwLjN5bhBba5mRCLpeeH6GGAyO8TuP3JVRPtL7DwN2eZKHAp2lHfHv8/9WrjE+fixsQ3aOuoI4tZCspFNm883ppD+KKrDBJ2RwGETR24I8c1NhaWX1LhTbgWru0cdYtp5rqv88RSk6KlFXIJ8ksZdmpPkFBUdatYBrWPS0AK1eXwVUkr5Zo+JRTZYsiyKRWtxh+SCYArtcTSBoh2sMLA48x30+pYJlFA8f0DdgELb1NGuIk6yxuuZpFaq8rnrA7mQP9Nr3UKh0+yU5VUr2UN7wsdBLxJz8hhSvSZQoFuPf29xlwlfoaDCsXA2gYS+lb1aC313G3Mr0UY4Q3b/X+7gbHpQxFeLVUQwTuHLTt+xCdnhGgX1SSRJ3JaGZNnexI+V0Ng9UWhlxpdNKycLZIFqh8FZSok51nwJkQfFpl3yLD+nYXxI04uWRc4n5iVRn/iTEcB/oZ//kO/NwBQxoAchBcBN4sL5MyXxJ8vx1dE31UL8raTFjXZ+GtJc/B0pNIF+L+oyLQ6WhA7yms2ED2QuLs0txKdQikrj8ndWNcAK940Xu8d2cYS3D8GAivyHuIRGUn56POz6tHaO5+vQF1/I0V8AzNU/NRf7Bt8Slk1oUKBvbYXyL4cAd6ZFMSxB/1bQdojnQhEts94k6DIoFZkdhA4rUt9ExgsUOrr4A+VDWPmVv0mCdth03680H6R0Mu7aniUsxOW2KiC9CdHggh6PGkW7shiJF0wnzEYCx5C4Dlq18J6DoTyczefkujYXy4dj/uu3eK1P9cDjs/DxiVHRFkfewS5VVsZ4TFayYpUp7GyhIqmW6u915X6xCbcInT4vlz2gnwslir+PPxQnKRMtGDIKtjlYKe9ihL3bWP48EJRC7zyUH
 9yy7/wY+
 S+/xLIcfNqWkWiH+h8q+Qnlxg5XRwmrg3vb1Zijm3nJNCdntOpMG3c51tFTwwNZqSNBpkvclkE+QEzQB2hcZHQ1fAbf37SaenWgZAhGfYMdc3aY4zXiRslJARCekitLpv6+k1tDYORu294ZwGVuIPUQLYBSImGkvdYkex3a8C7DflTdcoPVqDlLrckwoyavTM4KWI0cGjliCEQAe+oXfl+L/hXMWvBfzKe0e6hUVACnauoFxgcFcMOtl0lSQNOpLLs9Y8+VK3gLSlAjL55H8pTShbRZZMS5wef5KAQPb5mTzRZCTHh1PncBOlpdi+gEnWYAlsPCXCUPp4o93Q0RhvBOcUUl1/NZFLPKZK7q1mw3PLMc9BzlC8BcI/sPd9d49YSoZlqtzUGq+c9j1nMa3efWpA7o+1/kBO24t+PvlJl+stpbkn4zfLT1Rq9sbUay1VlbvUfOTzQJQsJdAXDNlTq4fM4BvR9LXFfP6CsYJxGVfcAsZjec7HcUYXTxXgHxNZZ9yUiJlRQeH336AwN8RrhEXK9iyKCddUvn9WngHV7uWw0nBUwNkcnD0eyrKvlMzx5RoCLW20aXyrVnniXBq8NEjBMMwCyIoBH1tDUJWFdLZjbaOuuwXusWk/RPL5eyM2xkzoECBY41JMzDrwbEoYkBxwNjR0VyDGikBiS/XIKT0tfpL0VCwUYIl6xFZAmJlf0EJBCd4Ei+lgqHp6kSDU7lRsz/HxTsWFmnhns4Z32TJYFklJpDj6wNuXxBgWyP1bAs7vG/udWGlfBZQcMoxBVCCJgGvPyQggAkI8ef6tV+P7DoIVfjQrlas4YKlmLNWHbuxq+LHYPU3gyfype7i8vdHNE4zzHAaodPBNF/KRAA2tsm2WSdzXT3bUmVITIP+aHiVg
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/mempolicy: mpol_rebindable_mems() misses offlining private
  nodes
--

commit 6625d4e410249a3cbe91b5887aaccfd78a53f18d
Author: Gregory Price (Meta) <gourry@gourry.net>

mm/mempolicy: don't rebind policies onto private nodes

This commit excludes private nodes from the nodemask used when recording
the remap base in mpol_set_nodemask() and when rebinding policies in
mpol_rebind_policy().

> diff --git a/mm/mempolicy.c b/mm/mempolicy.c
> index 0e06273efd80b..bc8c07bf540ce 100644
> --- a/mm/mempolicy.c
> +++ b/mm/mempolicy.c
> @@ -418,6 +418,18 @@ static int mpol_new_preferred(struct mempolicy *pol,=
 const nodemask_t *nodes)
>  	return 0;
>  }
> =20
> +/*
> + * Policies are rebound over the cpuset's nodes other than private ones.=
 A node
> + * removed since the remap base was recorded keeps its position.
> + */
> +static void mpol_rebindable_mems(nodemask_t *dst, const nodemask_t *node=
s)
> +{
> +	nodes_andnot(*dst, *nodes, node_states[N_MEMORY_PRIVATE]);
> +	/* Cpusets keep common memory in every effective mask. */
> +	if (WARN_ON_ONCE(nodes_empty(*dst)))
> +		*dst =3D *nodes;
> +}

[Severity: Medium]
Can mpol_rebindable_mems() fail to strip a private node that is being
offlined?

In offline_pages(), node_clear_memory_state() clears N_MEMORY_PRIVATE
before build_all_zonelists(), kcompactd_stop(), kswapd_stop(), and
node_notify(NODE_REMOVED_LAST_MEMORY) update cpusets.  Until cpusets catch
up, nodes_andnot() against N_MEMORY_PRIVATE leaves the private node set.

With common nodes 0 and 2 and private node 1 being offlined:

CPU0 (offline_pages)              CPU1 (set_mempolicy(MPOL_BIND, {2}))
node_clear_memory_state(1)
  clear N_MEMORY_PRIVATE bit 1
  clear N_MEMORY_COMMON bit 1
build_all_zonelists()
kcompactd_stop() / kswapd_stop()
                                  mpol_set_nodemask()
                                    nsc->mask1 =3D {0, 2}
                                    mpol_rebindable_mems()
                                      cpuset_mems_allowed =3D {0, 1, 2}
                                        <-- keeps offlining private node 1
node_notify(NODE_REMOVED_LAST_MEMORY)
  cpuset_handle_hotplug()
    cpuset_hotplug_update_tasks()
      mpol_rebind_policy(pol, {0, 2})
        nodes_remap({2}, {0,1,2}, {0,2})
          pol->nodes =3D {0}  <-- policy shifted from node 2 to node 0

Because mpol_set_nodemask() records node 1 in pol->w.cpuset_mems_allowed,
the subsequent hotplug rebind sees {0, 1, 2} !=3D {0, 2} and permanently
remaps the policy from common node 2 to common node 0.

In the same window, a concurrent cpuset_attach_task() or update_nodemask()
can also pass a stale effective_mems mask to mpol_rebind_policy() and
rebind a policy onto the offlining private node.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D35

