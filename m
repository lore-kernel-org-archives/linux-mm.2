Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E3151606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 18:18:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HcVEA4AL
Received: by kanga.kvack.org (Postfix)
	id D59AF6B091E; Thu, 10 Dec 2026 13:18:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D0A0A6B091F; Thu, 10 Dec 2026 13:18:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BF7616B0920; Thu, 10 Dec 2026 13:18:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9F3D76B091E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 13:18:13 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id ED640140783
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 18:18:12 +0000 (UTC)
X-FDA: 85528882824.14.447FA6A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id 41C1A40011
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 18:18:11 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HcVEA4AL;
	spf=pass (imf04.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796926691;
	b=hEQWvLFJtayJE6xnsuv/BMLG+K7HqcQc8HZfPKhZC+NFRH7ajMkmAdJatBrTBI5IALumqt
	AMF7DJt3wbmDyaTJQVNMseBaPgS3Z6RwlochDMz9cRtDaUOD9JUrFbUmYn1AnkQRW3LJnF
	hjvbx9WSLoBKpE9j7dHn9tTYfxkkrqM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796926691;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8K5WHT7bA5zhARir6/sZxV8cOk7Z7TgknWlZoO16hRM=;
	b=t8e7/GNk45kv1M8u01iRAAb/+V5u14K3YysnEVXcGEE7isYiSl+5D3YWo3u/pTGA+RAdv6
	d40vi4PKMBlxaCbbqjoSDlGs7WQVQCl94J3tpoQkSVSWRF7wll0ZsPoNnzlLRkNvOa5K9p
	OqM1IfzGZmepIjRWR213oHkKDdb7ZGU=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HcVEA4AL;
	spf=pass (imf04.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5FA9243958;
	Thu, 10 Dec 2026 18:18:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEE361F0092B;
	Thu, 10 Dec 2026 18:17:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796926690;
	bh=8K5WHT7bA5zhARir6/sZxV8cOk7Z7TgknWlZoO16hRM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HcVEA4AL1vnMTsWpEHqyMhY6UQc6OyJ/4+oRAlDRZJ9eyxDeJV79mi3MbSU0OvVqU
	 TrOwpOxc3UCw6LYCN1RjUEwSD2wFSzg2nsDh5VTpH24ZA1jDmq3M1lpwOelEqB2e9t
	 v+qGnGy/SPsT7X/X1gWa9zB3bnglm8XfBTywOTZX4Q1qd6QmIe7TO/JP+KAlvYuWrd
	 aP1URpdTFUQ5xbiUiHMBJw1rDtPw5+nbCG2zQVl5+462+7MoSDbQbMClfvpPkkbfgs
	 mHXBaIKhjlJ0GGewcl5jdkBr9iv4/y8fUVVg/NxtXZfZxKPkBa9FQXYl0j2VVnu4zy
	 wEqfeW+aS2fsQ==
Date: Thu, 10 Dec 2026 18:17:49 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Michal Hocko <mhocko@suse.com>
Cc: Roman Gushchin <roman@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, Naoya Horiguchi <nao.horiguchi@gmail.com>, 
	Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
	David Hildenbrand <david@kernel.org>, John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
	Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, David Rientjes <rientjes@google.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, 
	Christoph Lameter <cl@gentwo.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Chris Li <chrisl@kernel.org>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Nhat Pham <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
	Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Yosry Ahmed <yosry@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
	Suren Baghdasaryan <surenb@google.com>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Rik van Riel <riel@surriel.com>, Jason Gunthorpe <jgg@ziepe.ca>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 02/17] MAINTAINERS: remove inactive memcg maintainer
Message-ID: <axrlo3Bt1EnMX7gN@gremlin>
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
 <20261201-cleanup-inactive-mm-maintainers-v1-2-a20c7610600e@kernel.org>
 <axHNXbFRzigP0e5I@linux.dev>
 <axcDUOjhaLGK3-0c@gremlin>
 <7ia4cxrcizu4.fsf@castle.c.googlers.com>
 <axrj5JJbBDtYRdjU@tiehlicka>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axrj5JJbBDtYRdjU@tiehlicka>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 41C1A40011
X-Stat-Signature: pydwtbzc36qtd18qiud1ba4diwpms11z
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796926691-288745
X-HE-Meta: U2FsdGVkX1/QlPl2IXiCnHLKOLQxVzM3/wIEos7n3U79OWAxy1HEUkK3T8Du4eKt682/jXjB3EedWaWbrULWsZHwZNQ5hNikPr+8LcOCdSksWI9S3UyrS4EuXX1pBj1YHq41j4xVs6r57SCddE7RlV9vFy2+UPLMltjtWQfitOs1N4swAxxOrP7v1IJ7Mnlta/AMF2DSALjlGajdKk//Qdl2tmxarcaR3VXvSD5h9Ts70C+CbZmf0DclFyD0Nox6EZlX9Kmxio3WFNiHz7JJ5pAOD4iHz0+ycDY138poYOS0zxwifH4d56Bw3dXbFDnlhihauCSx3W/AnqTHJAIaGARFgVOYaB8TxQV7A3T5vg7Neq4v3Xa1letVP+ZjTVg0Ge0uzk/glBVEFuulAdxYFuXXq7CZQD5RDhJPmR7jB5srdMmvRU/PxigS9nWpn6U5g8C5TY6ihOQMwf1WdZLUliMbbepW3c8yaj2YHILy5JfPzHLmPzRCjw+tM8unwUBHxvdmoGUBEficyziviFSJyn8FMdcJpc4pZyKVF2a1YjhO0W5138DsRgUy4h4s3gLepm7s+kYJaQpEBOeEhdcUcOeSc0zXQicE0osczFswbSbXaxb9R73jxByLaIg0l91rx4WK8HVFdpMg35fjNmJ4CXBM58V5xCeor2J5oG56QjXwxmk/ZPx3TpigwGSfa0bdiC+fswXELMqhRfbLTSV1V0SiJ1PfZtrmuL9LjT5gzA0OyjiBWeIplnGGcLD/0i7UAvZkT0jxoKqhO4DJ05GzvslIhTFURXN8zrdxb7AlHjr8uBAG20rSkhWvDnPJWViLNhs4szmnfvjFDRjZZnJVQbv7zHs2AECWew2kmhJyyhQlJhQJN0hkjDMIwklyQXuEYQzbXgecP5kQq/C1AwBl9KnlBmfVeEn0LGCCyHscMzzInR5M1Qpjp31tQtpZGwrixWh/G2g/kPIe0/pezjo
 oNrrw8Vl
 2Rz3s6jxY1doId426ebtI+aBsO6x2I1DMtOmWfOy9n9qX3LfJkUs1RtzQd5ooIJ0PUeeSxFXK6BI3S6vK4ZCw10dnC2znbkdnrj0QnxH1FS8UmNCw8/RTn5XsPEMdhyZkiLjpMTWJ+pl/dkfnVd1TnpACRgqN7NYV3e3PSjb6HDtHyUw61hypGmnaHlzvbaUX4VANJNClXGLIBcXohlQt7qqm7HZKr/M3jqlVWV1Bz0OPbXJ0iP/qvWlJqyiNNGbSCFyTQg3TK+HQz2NXm7aSoJQulmsJX16vdO9MCeunD4qGfrJC9n5OJ+3yuRvEbLM+ANolgF8vL2pRL5tTCtGoEnH99VXRXcPcSS58diWIxgz2Hy+ejTMrBz/NxX6dP0rSVL1197ENB054wbhR1DJxMv/yw5IramONOekTEVgPAYBoc+spgH3Xau58p7FSXSzQhM6wBosTzxog63i3nrggZdNyB1wfewhu9St1h9LqW3Rb5GUzbpZL09O03VCoIBE8B5xGp+n+qs5Gtakoyrv1I0R46pz+K3liXjFBayK/PH++HgE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 06:39:48PM +0100, Michal Hocko wrote:
> I do agree it is hard to predict anything at this stage. I can say just
> one thing. It is better to have a committed (even if not active
> recently) maintainer than not having one.
>
> Now that memcg is moving to a dedicated git tree we will see how things
> work out. If we are not keeping up we might need to reconsider our M
> entries on our own.

As David said, this is about expectations both within mm and outside of mm
as to what maintainership means.

It's a serious commitment, and the purpose of the stats was to assess
whether somebody really has any bandwidth at all to do the job, a.k.a. "Am
I likely to get a response from this person if I send a series or ask a
question".

To be clear, this is not a comment on Roman's suitability for the role,
and I have the utmost respect for him. It is purely about bandwidth.

>
> That being said, I do back up Roman as a co-maintainer and I am not a
> huge fan of stats based nominations and more imporatantly
> de-nominations. Stats might be good to start discussion but it should be
> a personal decision of anybody involved.

The problem is, if it comes down to personal decision only, that's the same
as saying an M: entry is for life, and at that point it stops being
meaningful.

I think establishing that maintainers are at least minimally active during
a year is a sensible minimum, and stats are the fairest way of doing that.

And nothing prevents somebody who finds more bandwidth from being
reinstated as maintainer in any case.

--
Cheers, Lorenzo

