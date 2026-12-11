Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1AF4B606A68D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:20:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fk3fq0+4
Received: by kanga.kvack.org (Postfix)
	id 0BD346B0660; Fri, 11 Dec 2026 02:20:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 095656B0661; Fri, 11 Dec 2026 02:20:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EEEA06B0662; Fri, 11 Dec 2026 02:20:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id BE01C6B0660
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:20:31 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 529D01C437A
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:20:31 +0000 (UTC)
X-FDA: 85530854262.22.9D74E8A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id 9C265120011
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:20:29 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Fk3fq0+4;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796973629;
	b=GP3J+dK1f5kT/Kf4t1XA+V59bYw6uyLwNKxbeIb+5WmypgGwe/tmyNG9ToRdvf3TUkM902
	5JV06rEiruNvgNIkI6B03xAKFZ5rHQa5mm4UMSyrcSA6BA4y/WVCd22ul8CQcqXbx4qlPU
	63/CoALDGZHMFmoKRS5TBGXpBNylHE8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796973629;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=e8DXnX6cRgAMJsnu2C3GRlx0ZT7kIKAhrXbiuiP6ORo=;
	b=bJNOK+apdSY31d+iRQVPq8tbrPYv7R6HVaAxmKOwLMoPtq4kt0QBvYSElnSBiRH3CUG71I
	p/3vBZRh1skuWkMkGWNl7E2UkGxL5NqDmMj7K9zY5S5sf8hjRKAdYU7bu2HeZxCVJ8UEcV
	ee1WIKfjcH8Vg2ygVBxdGGJSS/1oKAA=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Fk3fq0+4;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A557C44819;
	Fri, 11 Dec 2026 07:20:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0731A1F00A10;
	Fri, 11 Dec 2026 07:20:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796973628;
	bh=e8DXnX6cRgAMJsnu2C3GRlx0ZT7kIKAhrXbiuiP6ORo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Fk3fq0+4jr1NrsVhZzL1lFRb41mE0rUPmECE9Mqq3pYWWACRDCBr1FXHlWj9rRls9
	 XE/sGSeOvxcdCCEzM8MSGxJWatmSOAtsGMjKgEsomzbWjxpbqZsS48Z2OGx5PMhX1H
	 vIWrx/QoFmIMPgXcOUdAAqtFQOv+KNXG/RrRMB2fI93fNlURMMiHYJkHaP8OLppkoA
	 XhYVNsWk2xk7lrYjCFYvFllunjm38Emp6EYiiQaAVjfIptIDw22x1HkZhljC5jhr+3
	 2fXtffm26pJifd9aD7ZwARA6KyyQgqlKz+pIwVXTFQ2Sis0+l0N8P/hYcpH/EQ/O32
	 DI1m+zrdHYDEQ==
Message-ID: <sashiko-outbox-262756@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 01/65] nodemask: add node-state iterators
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
In-Reply-To: <20261211-private-numa-nodes-v7-1-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-1-1be29f58c80f@gourry.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 07:20:19 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: hugakkkpddp49dw91z19k8s5kizcunx7
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 9C265120011
X-HE-Tag: 1796973629-207906
X-HE-Meta: U2FsdGVkX18FHEOW5WQgUV//XK0EIK783Xlb2Z/x2uoJ/aYdnE2SHqpa6YCn1dr3TTohxMdAfx8JlsvD7FlMJO//xgGOVgzG9ew3tfa7FtkMrxnKI2CFZ8MBn+lZNQp1aOhHbSEoCSdrCoZDQaUugj9tS1SH0khhoOuV7HSiyaKhR5fe+Z5kNXdk6sZXkB9WJgKb1Kif/d/ptIoZWg+whT4sSVKYwWyKj8PjpYsG+X3+pDsaJQTX807WmcidweDTqDjBECA1wFUIMmIZLaDPdh5kTRXDb2yhJUmMqFiEryLXSZhDThUVb7sK5j3p4BBmRME0H6IGmSf+3AtrISDG/mztKOU/NBh3gUDtpLHlxFBFXGrtDk/7OSjYVov89tkGQ7WNJCnOFDYHQGz5vLDhmNQdob2Nh/2XiGI09sGXIE7isycaQHTDUcSo5JZeC93+JaLAbbw9z66pj0I0SOhF3dzye3+SAoLAlpvthPXmVGpGIwvhS66/0Io9qQ3JyFORp6xpgGMplAHHQMFEG/g4fWrqpVvv0Mz5EfR+Qvp9ZvJ/yuTA+Y+uUvvmKwEKlgAb7RK0hwDWaGFrEHLoHsTL7MyDXw5fqGpXxju3YfyP3RJ5sXB8MSvRlTeRYq3b0J9iyxm9ofh4kNcbXejx6L9yax1242gL2h3PiM3wFnp7iFf2/A/tm0yqzEyNGZRw2HV4NdUN9j/YsiVUUhvU0uTN3IfCoBlG8884rJrHtlrdwTMUR/5lWLJF7ivnlI7THUjsraRWNvmp2nOpoCsz85FyOZQSHJgsoBzNUk7Y8vBGfMc7MDzonnyp3sdNIdpXgkA/CVKLQRaVYwwoL1tUMsj9XhZJSdOlLJ+tVu+2piVPeJfJe+O+N3mf9pRbFDJqi3h4XuYaGZDsztAU1zw88DTYg5jfXHmQUf+E7HRDr7RJRF/jOfy92w4KGAqe0mMzuWJ2OeCQJRNkjfLEsJp7d/i
 Q4CgrJJq
 qpVbvkC2rJXa44OjJBvHma0jMlnz8NQT3Cdb52idMBwGruB0T352iezwzqxzGTVn8qHZ/KBBmqJRaJHRQ7va6eyGHvk9Kg5XR/MYLyVO/j6B0mvmw6ZCY4Svu5hJ7rHV2cEo7CutA0xQWNc9g/iQxpDjcd1wg/MmrmCecg+oY/hPNxPeuU/iniS0Oxc8u0nWyhT8LzlSl4OjR7999HafHfy5+p+mh11smRtBe3i/iZN80oXCOwJsBzG/INwDVuuBJ6ZxjGEhkgUyQvZFWIKxKiTV8de48ax+OzdNMcqbKS9/jx0iklGKmUBuvP2cmydRn3CfE4Jbd9OrRLTF1UgOlJUGLdJFqRWST3jp+tTSlXsCStuba/PXlr2DaQFleIYYyelqH03purKi37NG3mS+pvUvV6BA5UaYz0dYYS5rTUuExMRSrNMY2a+UBhK9bt3qDEJxoMhOs2hjfzmbZATtD/4F1tdL0ssGmra75G2ciKsoIbO1WARWwVpeWPSHu8DIc5Lk0ScKUtSiid2Dw7YmZwF4qwourwOVkRaH8sfQxN0w47697stg/UDqwcb6QqjoWuzthwa+eIgJidVBMhK1ULsGBafeR+yxlawIbik5lSZ9fcLLeAViKKWhoeLfynKb2bvL4fIrBi353EE3jDmw4DmHen1mFWBIPneqU2spvif9A6j5+JnFCTi9IZ+HmjBHwGjQXhEzpLtLWoGYKmzTblAC2j7IL4atiPXeyA9iKbX/LyZMnKOpzFP50fs4ewL88thuVF9/9XOtV+/o/Bu5MzkdBeGsjIEmmCO7xz8D4x9YghQaNBn3f/kGFdFh9JdAU33f1MX8MVQoWjdLEF9vB+aP+v6+X1Dep/OEpLdH6nfuJvNwlIAZ6m8pOVXzgXFfAXpcVHCOpnyx0Na8E3G2ua2aXyA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] nodemask: duplicate first/next helpers and unaddressed API
  naming feedback
--

commit 26a6cf8bf99d69d92aa1621edb8024c376e6922b
Author: Gregory Price (Meta) <gourry@gourry.net>

nodemask: add node-state iterators

This commit adds first_node_state() and next_node_state() for walking
arbitrary node states, along with for_each_node_mask_state() to iterate
the intersection of a nodemask and a node state.

> diff --git a/include/linux/nodemask.h b/include/linux/nodemask.h
> index 607373bd83ee6..90bdcffa42ea9 100644
> --- a/include/linux/nodemask.h
> +++ b/include/linux/nodemask.h
> @@ -411,6 +411,11 @@ enum node_states {
> =20
>  extern nodemask_t node_states[NR_NODE_STATES];
> =20
> +/* Iterate the nodes in a mask that also belong to the specified state. =
*/
> +#define for_each_node_mask_state(node, mask, state)			\
> +	for_each_and_bit(node, nodes_addr(mask),			\
> +			 nodes_addr(node_states[state]), MAX_NUMNODES)
> +
>  #if MAX_NUMNODES > 1
>  static __always_inline int node_state(int node, enum node_states state)
>  {
> @@ -435,6 +440,12 @@ static __always_inline int num_node_state(enum node_=
states state)
>  #define for_each_node_state(__node, __state) \
>  	for_each_node_mask((__node), node_states[__state])
> =20
> +#define first_node_state(state)	first_node(node_states[state])
> +static __always_inline unsigned int next_node_state(int nid, enum node_s=
tates state)
> +{
> +	return next_node(nid, node_states[state]);
> +}
> +
>  #define first_online_node	first_node(node_states[N_ONLINE])
>  #define first_memory_node	first_node(node_states[N_MEMORY])
>  static __always_inline unsigned int next_online_node(int nid)
> @@ -481,6 +492,12 @@ static __always_inline int num_node_state(enum node_=
states state)
>  #define for_each_node_state(node, __state) \
>  	for ( (node) =3D 0; (node) =3D=3D 0; (node) =3D 1)
> =20
> +#define first_node_state(state)	0
> +static __always_inline unsigned int next_node_state(int nid, enum node_s=
tates state)
> +{
> +	return MAX_NUMNODES;
> +}
> +
>  #define first_online_node	0
>  #define first_memory_node	0
>  #define next_online_node(nid)	(MAX_NUMNODES)

[Severity: Low]
As reported by Yury Norov on v1 [1], should first_online_node,
first_memory_node, next_online_node(), and next_memory_node() delegate to
first_node_state() and next_node_state() once below the #endif instead of
duplicating both MAX_NUMNODES branches?

Existing in-tree callers that walk node_states directly, such as
next_node_with_fallback() and for_each_node_with_fallback() in
kernel/workqueue.c, also remain unconverted.

In addition, for_each_node_mask_state() still uses its v1 name rather than
matching the existing nodemask/cpumask naming convention (such as
for_each_node_mask_and() or for_each_node_state_and()).

[1] https://lore.kernel.org/r/awMK9V6TbU9Xtzn9@yury

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D1

