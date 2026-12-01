Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 80E26606A33D
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 19:46:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cUT/MXPN
Received: by kanga.kvack.org (Postfix)
	id 7D2076B067D; Tue,  1 Dec 2026 14:46:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7A9FF6B0694; Tue,  1 Dec 2026 14:46:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6BFF96B0698; Tue,  1 Dec 2026 14:46:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 480BC6B067D
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:46:33 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id B8488161002
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:46:32 +0000 (UTC)
X-FDA: 85496446224.06.762DC22
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf22.hostedemail.com (Postfix) with ESMTP id EC933C000C
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:46:30 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="cUT/MXPN";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796154391;
	b=Moo4uaAG6+47F8IcmCa0zOo6C8YOsVV7RA+tpJIV/85X0A1S8cYZlEDB3T5A+EMUqN0E8Y
	uRLePySyF/SQCsIaXRDSIM3A+QZLxajaJpOwYsOO8pjtu0JkKEgWurUMImd3UURamnIl6X
	5TX/LstXbDvxOxcfpdrxbMvjTLuVdyI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796154391;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QGzqyJ2q+KIH2bRzPddjcSrqF+QEU6y9da3hbOxxCa4=;
	b=fc3ghvvi4i+Ig7UfSoI71ij2+shPled8uCfe0IQORt4QePXxbnErc9wlGU3S0eDJc1gSRc
	FZmSrMlLgrZx+3PvBEqLv1L+5gm4e0y8OPOviU0BJRKgbdbv5FIk49spYH9lNdI2oEd0tK
	0wrs03smjbcht521uxzg2uFbvZupGkE=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="cUT/MXPN";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 39A9F61FA8;
	Tue,  1 Dec 2026 19:46:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D9E91F008A0;
	Tue,  1 Dec 2026 19:46:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796154389;
	bh=QGzqyJ2q+KIH2bRzPddjcSrqF+QEU6y9da3hbOxxCa4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cUT/MXPNfEk+KXUeF5FrTzdd8NRhU4r7jeeTCXqK9YESIofNpPCKWs0meJWd0oZ/p
	 o4zFgXoE6tVrwFao9FMPmokWGGa4m2wmgufqTQt6VLMjWqIjYPI8+s68IEDtXo7O24
	 sSs9Knlku90wDwIjgxOWyxkWwK4hjR6Vxu2QQGvKmr3+EaAgBHBlv24+vgTxQQtfoT
	 8R6zSi/cAtRFqLKYRQS/aCDALWhchuujZBSCnCZ1CQlwIIMIEkluP+/L//+Y5bxOsm
	 PM/6EwB62HWXhO6O8r+Bc2rFjgC8wF6vhJL42pYcmUcoeEqq5kBKnLCZgFZHwBKkSC
	 XUH7LC22veOlA==
Date: Tue, 1 Dec 2026 19:46:14 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: David Rientjes <rientjes@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, Naoya Horiguchi <nao.horiguchi@gmail.com>, 
	Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
	David Hildenbrand <david@kernel.org>, John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
	Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, Michal Hocko <mhocko@kernel.org>, 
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
Subject: Re: [PATCH 09/17] MAINTAINERS: remove inactive slab reviewers
Message-ID: <aw8j17KYjspzCcjM@gremlin>
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
 <20261201-cleanup-inactive-mm-maintainers-v1-9-a20c7610600e@kernel.org>
 <971d25c6-b398-3f63-1306-3525c38da7ad@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <971d25c6-b398-3f63-1306-3525c38da7ad@google.com>
X-Stat-Signature: 7xibb1mof7y31krmpi3r7seppgteoriu
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: EC933C000C
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796154390-708711
X-HE-Meta: U2FsdGVkX18cbb+tn1pFtofsD50LNStH5C/qHgQ3B72UqfbDqdXvuxifS2fW3kV8qSW747WL7/9zz9RoHTOoao2s+C7QVILuWZrt3JSEK4/rdVYF2t4OWQUjXjYPA9G6TBDjTEKpS75cm+22BhA3QFkcW49KecBemPX7ZvjhjrkFygWRTpC/+Zj5z5Y97xnFOE9UN28sgG/T512SO8fCxeyfj2egE/LJOmD6KX3KnP9FWXAg12mmdlNa1AayQkDILFLUTLBoQ03D56/llK6+SJvlnzoGFxilQyqpnliXRS2eiUAZw8Nkkdo8GHfO9ud0/QIgdt3vddKatlglk1zKx/i5+nYKKRD9YCkzg1+63xB/th7LSGowePTeQIXi6rZV6fiuUy/xL95NGhCFttPZ9tCpLRqVcBMzClflo5qGhXiCvVnSmdCAbmY0B9llll2dFgm01h6iBp+xTALwawwxPD/xha/xkJ3jGdvvoHsfNAj5/1fc2m+wtvR94KYivQ5QLqf+DHOip+j0uOsXow5pavrNfbYLwjnFJ8xcVQRMFR5zPg9TciefILUq0UUwt3QQtmdB70nd5UjoOEA5wAfEHJBWtgKPvj2GL9SmaN2Yu0GXpo5CE72qGVDTtDCRYZXu1TXHJtzXrZRtcgWGqbcEf09A9py6sOcVxXcUkbk3ik87K/IWnXg5zctSPbpB9sT6aCq+hA6Gluqhkv2IYoRn+PnzZ8feBOrp6lC/5uMzUuzk8V9w2yckcH5gXkVsRpTVlcOaewp3jchg9Ab/SYzMomIdU+yDOS9crPtyvsAPkCzCHJaC7l1RDFyR5UCjbp3SJ00+Y9iwNM7v87ldMOTY9lkmc/+pn9xEetwuUzd5LUAYwFhMV989wJYCiPArK0dwfAg/XFXouJKsj6Fc2vQvEp/FN9CC4f5dVSmSup2jE4J1DMgGZ29ypvXhXLaB2xXo6dBHdsu3fg2Vo5KxLMP
 uquBa+tQ
 /JCxcRk0vLm/OWb06wZZY8I3JTRHmK2T7gFVSv+06rj0O39Z06rnjxjL+d1YkwAn4a0f8UmvgDf2klPPOFjVpqlVU8Su5C5GvEGBAgkMMaipotDWWftsN6IGbOc1mmBr5X3jDeTLmScrmZDYWXEtPBbH8i/7fjIHmLlFCCwGFD772gOfUn+jiNf9W5IS5C75cwJOuQ4ladW7X2jCBH9qdVVOf/ho6Z0GcCV6CZLCTHsLlJS2v6PXbnFp/EsUr3ykIpyZbtwBoWDvezAuDIqtmhim2JWDQBoXpkPkSedBhOETvLhIXbtX1Qso7EpiUn6uCd89OwSJOZwkLn9vyxf0LBLwul5VvsA/tqMkrbU9vHy40urbh4unZ/DHQ+y07N0TQU0eYwqimCKfSTF4fpSvY15kE0ZkK+okxBdAfnbfVZ+VE0nqWZNYF8G4bj/Itn7iC+yECNiJdCle99qTp/o4EeRO6zyojYuWgVbrkVRhhRHbtxPf7+y5ZrG/Brxjz2rdBDio/4dm0p5DqEZ9WMf4Wm0U2qIYe/RolpnqZHnEJxu4mBIy0Ke3qefLUyJyHEWfS1k7IlMOvURufJYq+DA+9cYhA0xu/22yVtY/1cvEeAiFV2CtopvRpkbioBAksn6uh7mXJYIzmnGXs8io/TV3CPhfPa6DBwf12t45MJerxQwExNcL0EqWW5moKrH+AUpFT2aU6hE6pcVC+V2HJO0uXmN+Myg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 11:37:10AM -0800, David Rientjes wrote:
> On Tue, 1 Dec 2026, Lorenzo Stoakes (ARM) wrote:
>
> > Over the past 12 months 333 series touched the slab entry, drawing 1,487
> > replies.
> >
> > Roman Gushchin - 2 replies.
> > Christoph Lameter - 7 replies.
> > David Rientjes - 5 replies.
> >
> > Remove all three as reviewers.
> >
> > Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> > ---
> >  MAINTAINERS | 3 ---
> >  1 file changed, 3 deletions(-)
> >
> > diff --git a/MAINTAINERS b/MAINTAINERS
> > index a4843d383a39..739c3c142c63 100644
> > --- a/MAINTAINERS
> > +++ b/MAINTAINERS
> > @@ -17844,9 +17844,6 @@ MEMORY MANAGEMENT - SLAB ALLOCATOR
> >  M:	Vlastimil Babka <vbabka@kernel.org>
> >  M:	Harry Yoo <harry@kernel.org>
> >  R:	Hao Li <hao.li@linux.dev>
> > -R:	Christoph Lameter <cl@gentwo.org>
> > -R:	David Rientjes <rientjes@google.com>
> > -R:	Roman Gushchin <roman.gushchin@linux.dev>
> >  L:	linux-mm@kvack.org
> >  S:	Maintained
> >  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/slab.git slab/for-next
> >
>
> I wish there was more time in the day :)

Tell me about it :) I self-unappointed my own reviewerships recently with
exactly this thought in mind...

>
> Acked-by: David Rientjes <rientjes@google.com>

Thanks!

--
Cheers, Lorenzo

