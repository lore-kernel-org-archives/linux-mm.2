Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0FB25606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 20:05:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=czndcwr6
Received: by kanga.kvack.org (Postfix)
	id 0A9D96B0673; Tue,  1 Dec 2026 15:05:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0812C6B067E; Tue,  1 Dec 2026 15:05:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EB3D56B067F; Tue,  1 Dec 2026 15:05:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id BD6A26B0673
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:05:46 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 1BCDBC1060
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:05:46 +0000 (UTC)
X-FDA: 85496494692.15.2A2D2DC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id 6936D40011
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:05:44 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=czndcwr6;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796155544;
	b=WTQ6j4zWfQcNjSWX/nDVChkr1X2dW/wQFZ4h6UJ7JmW/0HpqVNzLJyUBGF2kyIou/YyU2E
	pcNunJ/9iS1L2bxI3aPEPSVQoKCud+GmOPRZ1CtLKHhGq/Ze3Er6Yxpmro5COw8+Q/VAjx
	GLDyOkJC1Uh0+mzNDrmHuT/m5THJshs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796155544;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=n8a1zu8b5Pt3O2a1GF4WRJmdTdZo9/GWdotqKjv+5z8=;
	b=pOuatFXPmXictgTrrBikhNpkc0XVga6JiPahcOynaA0BH4rM851bQUnpSHuBOnUNai5fhc
	T9C+bGcbDGvRMHVQkIyZ5cgdVIjUSSAOC0Ciw9PjMaUEmr9TKyUWE00lrflDlzj897pxGI
	x6Eb7EZ/X3qPndiNc9Jt1M3W13lFQbs=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=czndcwr6;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 363E74039C;
	Tue,  1 Dec 2026 20:05:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9938C1F000C1;
	Tue,  1 Dec 2026 20:05:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796155543;
	bh=n8a1zu8b5Pt3O2a1GF4WRJmdTdZo9/GWdotqKjv+5z8=;
	h=Date:From:To:Subject:References:In-Reply-To;
	b=czndcwr6cwy2RUFmWH8uGSb6ZdteV4DFCt5oBxenQB1jfE8DXpo30dzXGCrceR8z4
	 nuL89P0wKOTwCL5JO5uR+qw1cGvZP+pZQuNZQLG6R0jPrz5YXP9gKQsLAft7t7ywpp
	 D6rSrb+S093dKCCn9ptUFbOAbapRehKj2YUlo/ttUg0tY02Xg6BHxAMY9wAVpe+uZU
	 mZlI1/0CuoOauLoF8dKt9nHKFb3X0PgOyW71TzeZ9+z16OYfk/12DFv+KpkUW3eEVv
	 IMYP4/pYLF+im+8kDdAs7QTMvK6L/RHTx12m+dM50w5BOxDrn+HI1nqHPJ/H16aSY6
	 JaZxWqfY55jPA==
Date: Tue, 1 Dec 2026 20:05:27 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, Naoya Horiguchi <nao.horiguchi@gmail.com>, 
	Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
	David Hildenbrand <david@kernel.org>, John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
	Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
	Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>, 
	Michal Hocko <mhocko@kernel.org>, David Rientjes <rientjes@google.com>, 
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
Subject: Re: [PATCH 05/17] MAINTAINERS: remove inactive migration reviewers
Message-ID: <aw8n9tY4G9thp-Ja@gremlin>
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
 <20261201-cleanup-inactive-mm-maintainers-v1-5-a20c7610600e@kernel.org>
 <20261201193049.294531-4-joshua.hahnjy@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201193049.294531-4-joshua.hahnjy@gmail.com>
X-Stat-Signature: epmm5atwja3mdo5zumw6jmwxi983oeki
X-Rspamd-Server: rspam03
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 6936D40011
X-HE-Tag: 1796155544-46427
X-HE-Meta: U2FsdGVkX1+p/RGAnigNbBADfas4/D5jD+R3jPCctAz/3TFZkDDKQXsebcbjJnQ64UhqDXGDkG5K7j45bTy9ENMsyNsjCfjNtWP10CZsH+8dxCXRXrYfffLKOBhyb61FyLB2OF6aV4ggOpSclDzF8CwQL5/doNic9EA6CP/T8zVfxbVhXlb84aPW5eEFCqOk+kYDEDXPM0KJzvikZeB8HIJ7RgjKZTBFuNJvvLncrq7WGLEAkBa8OJuS2cDgDl8/oN1j1RyF3UDnhs4QPQtIuxLTyqaCbPNfQQcpDtQm8JkilLvL5M+ayyvFW7c0IenWfSqYTaDmcFl63UDknDtHwtE0Lflo736Y4GSGULiy7rdtaEYTlf2fIMNGgcHWUESDWb/z5fSNdoxDwumWLvkOj8hHBqMykVh4SbSupI/Q719WKysR2GltiFqzwTS+0gIy2AEVwNJwf2B3vn32jzMk7HmatX6EQVu116nEFLZWxy5j2iLe0EbrG+Zd47wPKproifOTXJ358FICPg4NuWWzjAbWojKP2Lt3vBg/HGCR8XEAyWwOa9iySVBP4/c+ekJHzpL086lchgw2d5iPLscUVfXfPsisEbb2uLwDGQoyBoUGtXq5SzrIbEtEjg8OppVhQpwzYBInXxHg3Gt0kSIvYxiBENSMMbG27z5uAIr/QfLf89Mg+4E255F7WhACgZx/wV2FecHWHVpBazj4nLulOOxRgy1GBf6THfv8Iq9eQPcX1MvGoj5EGJQOO3ZO+oPhXEUnRwgpOzm67DfrsVxxtcZT1Ox4B/qYiJ5lXCQIebq0VYDrhKAIogBZCRO1dzYvDQpNoXGr//imeRluMfvVMnoCE7iF2GUR3CdLcsgcLU6Ygz3AQL31CzqqevA0ypkRnezyEWuW+xR1Kd7U/Zx5/DDiUzDCxYtDal54znhA84Sth5gOAFu7jGB9exyXQ+ioR3UWFm022dOAOQSQ5We
 BMTlOClc
 t19JHNlZxvu5HYptyA94Y1SDMRqY9Cd/mw2HDwY1sG98yIAdT4WE330nMuAy+KX5ecOMDKV+9rYHkxa/hghTCYg/poLhlj8mKbdnfNc58zTdC73xFoFGFxcay/wJOTHyXicJyEs8bsLzEb010Hf04KzAIpK8At49EA5Y/sodyAsBSqppOWvR8rWhgXdoyzIeki7N6cEgEv7z8K8Haulc7ESZcG1RwcUo0MXxxHhg8hso6K/sZiJ/OgFVjl7mFNIGjOBZ2tgSQs8eupohJSY9LMFHmEftv8wt/pyY+hhHgn8o2Viz/GBQXIM+jqt19WBS3HKXOkODG9OzfpNNgpBBElirCjfb9LbEYQ3AKrhWWBASBrZeX++SK2vAaf8U/vw2lXK8od6v6Abs59TXnibe9L86hUYQIgoRkbbgfiR+pdRyn+bAhdr9JMucngdeI9qu3QkBxe7K5XhSJLU1tyfooOznAZ3GKhw5huIRHELAldBYphs1B9jWV9qgP6INwLDrY+9bHOerR3EKWO/pituYPVnuUrNMSKkdXFUrNpd6N0Gxdp6eRjvqFGQWru03RBqPbudpVJwH1ohzNY4k=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 11:33:08AM -0800, Joshua Hahn wrote:
> Hi Lorenzo,
>
> Yeah, I think I was definitely not reviewing as many migration patches.
> I've definitely been more active in the numa placement section
> (migration and numa placement used to be one entry) so this makes sense.

Yeah, I think a lot of us find our priorities shifting over time, so
it's really just about keeping MAINTAINERS fresh and accurate :)

>
> Thanks! I hope you have a great day,
> Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>

Thanks! You also!

--
Cheers, Lorenzo

