Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 79767606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 10:11:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mq+6/6Of
Received: by kanga.kvack.org (Postfix)
	id 8FBFF6B05B1; Tue,  1 Dec 2026 05:11:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8D3586B05B6; Tue,  1 Dec 2026 05:11:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7E9986B05B7; Tue,  1 Dec 2026 05:11:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 571906B05B1
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 05:11:01 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id D4C9D80DCD
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:11:00 +0000 (UTC)
X-FDA: 85494995880.02.588A5C2
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf22.hostedemail.com (Postfix) with ESMTP id 1FF6DC0008
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:10:58 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Mq+6/6Of";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796119859;
	b=0jFvji/ho/MfNbegxL5Se0mV5DA79byTf1yCrwDkJ+MPw0C6Tdjv21T4abCQ/1+nnL//k0
	3L/saQm7hQRAdcJQznbKOJlelqrFxf8eS9PV7hMoEFO9X8s5dPhp0jkV9X5sm8VscQDLfw
	byB9ObWRgqZml+aZmE2+fsMAZmXYkmE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796119859;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=420CdKhmannIBanun9h9hg+9fHFKU+I6ykM6erswvoI=;
	b=ty2b/OYHgKmEYYaCO4U7aWVGUhs7vORm/74S6jlZoaV/wCW5T3saF0KRK8IQeH+5PLHCbQ
	/yQnjkocxp6Gjcn8i+FYhSdhoc9/7D8gR5LaJng6mIJLjsfhMGo5xcOzC97haxXKgwtugF
	g5Qg6Hhw0P7Vxt8HA92Ir89E5xs/yfg=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Mq+6/6Of";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D4F8462443;
	Tue,  1 Dec 2026 10:10:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20A2F1F00899;
	Tue,  1 Dec 2026 10:10:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796119857;
	bh=420CdKhmannIBanun9h9hg+9fHFKU+I6ykM6erswvoI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Mq+6/6OfxBR+cdGIznZp0OhUbySuwnkzp8z3GcApfCwRocv+DTptN24SZBUKjFyGQ
	 eBv2DEmgQ/Nsy0rhIArXsZUUM40MoeXwUgqckI4mswbyH/fLz9TjbO+humd1p5ygCQ
	 sOABCfICaHtSGYQ2xLjf18yoFrCIK5k2i0zHGJKaV6O3dhRBzFCoY4nUW13c3EhQtM
	 KMRS4QBzbBL5aVnMUDr+EWo6wtI1HH9cU/KxLW8nFL9uw8NJmjPPXGmLBf+fjZWVbe
	 WF5zdy+yUE9tqyyCvFR2kp21cfwk8Fn350ekCM+yVhc8CD+cYAgYvv2Af8HZwaA5Dz
	 X2jTIrfqhK+Rw==
Message-ID: <9492e5f2-13d2-4392-8d28-8bcf4fd4a411@kernel.org>
Date: Tue, 1 Dec 2026 11:10:42 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 04/11] mm/mempolicy: preserve full-width userspace
 nodemasks
To: Yury Norov <ynorov@nvidia.com>, linux-kernel@vger.kernel.org,
 Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
 Rasmus Villemoes <linux@rasmusvillemoes.dk>,
 Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>,
 Ying Huang <ying.huang@linux.alibaba.com>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Johannes Weiner <hannes@cmpxchg.org>, Kairui Song <kasong@tencent.com>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>,
 Jens Axboe <axboe@kernel.dk>, Peter Zijlstra <peterz@infradead.org>,
 Mel Gorman <mgorman@suse.de>, Steven Rostedt <rostedt@goodmis.org>,
 Masami Hiramatsu <mhiramat@kernel.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 linux-mips@vger.kernel.org, linux-acpi@vger.kernel.org,
 linux-block@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Cc: "Liam R. Howlett" <liam@infradead.org>,
 Axel Rasmussen <axelrasmussen@google.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>,
 Linus Torvalds <torvalds@linux-foundation.org>,
 Lorenzo Stoakes <ljs@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Mike Rapoport <rppt@kernel.org>, Qi Zheng <qi.zheng@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>, Suren Baghdasaryan
 <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>,
 Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Yury Norov <yury.norov@gmail.com>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261127230128.111933-5-ynorov@nvidia.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261127230128.111933-5-ynorov@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: awmb9wzinccqyqmy7jzsaji1t61csj8z
X-Rspam-User:
X-Rspamd-Queue-Id: 1FF6DC0008
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796119858-433191
X-HE-Meta: U2FsdGVkX1+C5f0P5vMvQEILQnqF0AT3x4EimayDAJG1z8WFx2cElicNbYPTMJEKSSNWRuO5imdq2WdSn6LQr2qc/XjHV2Hdq1WR8Jdrn38eGtM1rZE3POE2Iq9wjZJkyhetkK/X9i2wscpQcoL9p1xsaY+JkMXUnL+YuhnetWsUPRnjRBhEAlj1Hqn6EXWUC8n2JYLP4991Dx2jaAzZcTZxp1Ug48/1TZh/on7OaGNLWml1a4gmp3OoQqTRXHs4BQqYtKLWvZIdE4wj+K0M8H2aVL3IrxoEjIylIUfad+i0ztXlHxglgQYSHjXpd5BJEfsLU6ZGwGPggEx1BTOBd+Ax8wKQLvek/4WC83NxzqmLoy8kIIEViyk+4McPboiGx0SSOi9jKSv3e6rUdp+kDCvxPuJnefO1s5xMa5nFM2Sqyt8/imDeOvFaLouw9GGUyOzpSu7CUg438UWXO2Xy++PJrWn22nU/HMscrFMnvatzbhuYXRZ4EPs2Y4rGUk1vtEl7Yo2VBgJQxpjcI5pnl1jLi7Io4rhirRwiaHTKmLvIbng+GaZunaRgi6NvZcfYyBgGLpXl2pMbLDr8cNTESCeFCZgteGRHVlL+sN21mdcHf46pzaz2+rXsn1gK+FO6teakIwpAs90xMug7jG0nIIEF5gKUb2uUxCU6CX+ibIKgFz+zDTXqhAEZEWN32W75JSEyzHm05gqLXfvIjUdidE/R0/mdDZ4+lNoBjGBs0WwhwDX6JpB0dC+6DrURh/Ryxa+acRKkyV3YOgDagP0WtradWb89nX28FliT4dEaUf5GMKD52edFZ4DVnbY/MgBYlnhAeh8smQPSSbdiGMDSTVNiAYPWazSQPemwPIWR1YM6pStm4JPQDALLzPQRgduxgprv1oa1teyK6ScFoFUzHm1LTsd30ZnDBdVmPJ0Z+uBAFSOyn9VilE9vn4YlOLGOEdJSwTyIXJAmtG7969w
 oUmB6EuD
 O/iYkB7Xh4IAsJJsffCqELHQEVeAxQthZAK2yD/wvfH7JVlldRWasZ5Jj2ulnizL4Y19+KPkVVmnDPOKa5dcXwjPS8YOOuTDotuDkQjaKWguLy5TBW6/XG4LWUw7c/u6BPL4D7wBd9ac/ayIzTCOvDDea//8B/r0pbXjZN0PUJN+Odqwg4j2FpGOX9iVAFSMhTBsCF9sraI+2pib+gGGIFlrBt05iK2Q6D6HHA8MHAOP/CHQ5KLTpRhnUz2GlEP5WLav4x5ZnbvBUEEaMuKLCrI7NkpjeBgT6KsQuqIU9fj0/hCrwccvUwI94qXqZAvj5dOR1PaSco67OgXFUKro1AhGL0jUpKqniAFR+dP0hy0ms5R/eUqzUxVB/t5KfPiiTSXj4jtnMHODqNRnSLRQmkVzhha+bSGGK11HTtcq84yoZh5Y8SrZzoWfNhIe1HDgMoyxGMfRndmQB1D1gxVyoZHtZF3l4+kYc5LWR5yMe+iYdIDvvWAcrhJsskZytlMlt3l5abDg1y6LT5XRWi9pVvVVCUzz0qGGq3yr0phwpB0z121UsSb8q7si2wxrZNf4+MN79uUX/LWHR8Cg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/28/26 00:01, Yury Norov wrote:
> This series switches nodemask API to runtime nr_node_ids.
> 
> Userspace mempolicy masks can contain static node IDs or relative
> indices above nr_node_ids. They must retain their full MAX_NUMNODES
> width when the nodemask helpers switch to runtime bounds.
> 
> For example, with MAX_NUMNODES=1024, nr_node_ids=2 and allowed
> memory nodes {0,1},
> 
>        set_mempolicy(MPOL_BIND | MPOL_F_RELATIVE_NODES, ...)
> 
> can specify a mask containing only bit 3. This is a relative
> index: folding it modulo the two allowed nodes maps it to node 1.
> 
> A runtime-bounded emptiness check would reject this valid mask,
> and a runtime-bounded fold would discard its only set bit.
> 
> Use underscored nodemask API with an explicit MAX_NUMNODES bound where
> needed.
> 
> Signed-off-by: Yury Norov <ynorov@nvidia.com>
> ---
>  mm/mempolicy.c | 29 +++++++++++++++++++----------
>  1 file changed, 19 insertions(+), 10 deletions(-)
> 
> diff --git a/mm/mempolicy.c b/mm/mempolicy.c
> index 67e258c62527..ed8b20b27753 100644
> --- a/mm/mempolicy.c
> +++ b/mm/mempolicy.c
> @@ -396,7 +396,10 @@ static void mpol_relative_nodemask(nodemask_t *ret, const nodemask_t *orig,
>  				   const nodemask_t *rel)
>  {
>  	nodemask_t tmp;
> -	nodes_fold(tmp, *orig, nodes_weight(*rel));
> +
> +	/* Relative indices can exceed the runtime node ID limit. */
> +	__nodes_fold(&tmp, orig, nodes_weight(*rel), MAX_NUMNODES);

This is a bit shaky. It means that we can silently introduce new issues by using
the "obvious" helper.


Maybe we should just have a set of helpers for these cases

	__nodes_fold(&tmp, orig, nodes_weight(*rel), MAX_NUMNODES);
	__nodes_empty(nodes, MAX_NUMNODES
	__nodes_clear(nodes, MAX_NUMNODES)
	...

that embed in their name what they should be used for (I assume, whenever we are
interacting with user-space)?

-- 
Cheers,

David

