Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 65076606A327
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 10:35:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BEh+YACA
Received: by kanga.kvack.org (Postfix)
	id 3BA386B05B1; Mon, 14 Dec 2026 05:35:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3920A6B05B2; Mon, 14 Dec 2026 05:35:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2CF666B05B3; Mon, 14 Dec 2026 05:35:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 08F016B05B1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:35:54 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 96E3F40345
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:35:53 +0000 (UTC)
X-FDA: 85542232986.08.6D99E4F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf17.hostedemail.com (Postfix) with ESMTP id D775240002
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:35:51 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BEh+YACA;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797244552;
	b=CJxu3nm/HItYYO0s/vNttOnacFtuvK2kTfzB5rJaG3eTN11TeMhceMNqVgxqbJuUgjpONk
	V9Ir1yNzptoG8VQ5yDV81ga74RcToGtvjvFEpVQSjmBAwYmaYL4kaLY6ebPGyXS+oXcnh0
	jQZAyiDACLL2DEEesSsiB6/3ytuKshs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797244552;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Vg2Xr2e5SvyByVh1sqlpgLpPGlyJxPfb21SwMjItgHA=;
	b=a7xUjdysmKoi2XJDwb3d3i5Uimg35Fhuald+SSaSXwol4udQc6SwThkKjS8TQ7hREVgMJk
	eoj4ulq+wYwejSqrWrO+jcTOtK03/OFR4JadsY9Rb+60pxf9tdlmIkiRSFRROt6ygGA380
	VL/3S9zIwLXYBbWMkG1AFQbNXSZTMAY=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BEh+YACA;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 09C36438A7;
	Mon, 14 Dec 2026 10:35:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33CD81F01565;
	Mon, 14 Dec 2026 10:35:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797244550;
	bh=Vg2Xr2e5SvyByVh1sqlpgLpPGlyJxPfb21SwMjItgHA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BEh+YACAxNOAe9MOXh1KNYKMrGbg1SkJWsZOwhyEK4kmSANMFUsBjQJqpmYbGI/ma
	 OEEgm0zRiniLyCbV618UgMO0hNccZSvnp/YwhivYQUYKum79/jVqjZ/0I6VBzRAXCf
	 imWU+QsBSJDcDf/x2ExR6XR7EfMxQKUdOQa+6j9n6R1a9drjotIpTUejlMGm4jX4Rp
	 080c8QC83VVDpGhukPpUCL/KfZfFipp6CEBHD0HvlSo3NhwGZH6lqnzZhInE4Pd/cR
	 5TKHIKBpGOnGMVSroFOvn7JzyQau6Q1IlGe3m3GrWyMiSWIf6jwPR5KhcB6Y6QHOZQ
	 4N3Z9IdKkEcVw==
Date: Mon, 14 Dec 2026 10:35:36 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Baoquan He <baoquan.he@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, Naoya Horiguchi <nao.horiguchi@gmail.com>, 
	Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
	David Hildenbrand <david@kernel.org>, John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
	Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, Michal Hocko <mhocko@kernel.org>, 
	David Rientjes <rientjes@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Chris Li <chrisl@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Youngjun Park <youngjun.park@lge.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Kiryl Shutsemau <kas@kernel.org>, Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>, 
	Muchun Song <muchun.song@linux.dev>, Suren Baghdasaryan <surenb@google.com>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, Rik van Riel <riel@surriel.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 05/13] MAINTAINERS: remove inactive MGLRU reviewers
Message-ID: <ax_GUXER2YwdDwne@gremlin>
References: <20261214-cleanup-inactive-mm-maintainers-v2-0-01225afefe67@kernel.org>
 <20261214-cleanup-inactive-mm-maintainers-v2-5-01225afefe67@kernel.org>
 <ax_GFxmdNpSlLMyo@fedora>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ax_GFxmdNpSlLMyo@fedora>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 7gu5brj85x5ppwpmj71btmjij8outzdy
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: D775240002
X-HE-Tag: 1797244551-70286
X-HE-Meta: U2FsdGVkX1+pQphkEB+HqrtCdJZAra8KOWd+E3LuvsdICh6i6ZjdbzSQlyO8uF9Ty2qnAXcEd0aqyR3RdkIPWYxfYpNPFndN1cDJkurZ5K0B++xfgI1Z1+81Q+PYULsEKQW6CjB7W4777HgTWVkh42/nL1ESCPprXR6ksYHI5YqRNCJCRTzhnC9KB1SGPk3nMQM4VMRzJnpjZjZB8kH1iIvGu6xabzSJ1SWLriAayayJhIK/N/wAmpwCYgbHBJTpadClfP1d8D4OMtfIXnzPOph0bUyIhiCpoSR0PvTCCWvkR4RhcTYgwaEHwVRFIFQfzbpliTJkBwshXzG5WRyTOAwsJWoni+zrJSvaetPkf4QG3LuZAlv3MLUIgLwk22L2O7rD/Xv8n+y63n/C0CWEHLdZ/DT3RjFaFND7sa84yTVzIHQ80RpYV68qazC5uzr46VOuGiISMBiSY+NmY/eBmFNoTmY/AAwjF+dXYYjZhdBFhjJLwCT/RYpMbpaaWBYnCekY04RrKoTMWErv9j8cBdwZyomETS6/W/63D67i1o9yYVuhW8K0mPQR03gA/FPvfvTWngsDMN94yTycQa4Wkzr7w1+9BawdSFpfEvG7XHHsp3lolYXVqPL2saaXKaMER4PgasTuwHNW5U6wpZc5LiZ/teja946Miw9JA/yhzR0205JZoYAiWpCAjeGUOFtnMyONVl0lI5eJsMIH2cGz7vrb1JlNLMttXGQza+9nybMXGrxbbu0C6DJMfSJJLBN+ytGRm5OhUtULJt5+xniZW/IuV5gGQGgKQKHniwqoDG7SXR1lFU3ZzhJQgX5GOsK3soBzmrPyN/bhIf1SCwHzZ7yXg7tCfhft1UCH6mEgom6MfgUWRUiKRHrnqtBmo2D8NsEdqHXSMuEDZ7u9AjtWyFdxV+Go4sAb+FXrVttpnxqyiZt/vz2A2LE3yMCcR0BoIKbGNkS6t5PYQY3Zusr
 x4K/aqh9
 2B3SZ6Hp9j2S+s6uZ+YIb3I82BbD8nxKX03pFGM8EVF9q8k9rEGxpN4I/nwKg53QQODs/cqGFXNL6umWlDxe1CfDF0B0CBEs2uIwX4sBKP60Kuj75uUD0Nwze/lxSeJ7DK3B24sNh40caPxtwv7gBHn6DELJwtzqvd+srhTqhn1a7UTHIM8KfF4c3fh4JJDugzAQS6swLDjWjXRU5Z0ONDsOTX/k/Wlt3dzJ0GMlvBcyaeApCPk8JbgtC0wBfnb0BTvcpSyoPGZbR8jcxERYoR1KZo/v5Hs59YjEneTpqSj4od688x4NMlXnkzSc7mJ2nO1HdPTf/RMlupSgvtM9mIr5wp0+PPgaaKii8YJDj8LeeTY4uejLt1F3uvRSLUd4v5WPM0dr6ila2gWZb+73ZaaRpaIJ+JcSyDOcuUdqbteQAi1ur32bf9V/A95TgEa3OXQS+y/dW5hQmcEkjl18uMF8Qao2ymfOoGCbHxaTbGLPhS8pYj4s3lbLgxf2y1n4FXyifIWeQ2rRc/AMDIjDYdFh3atCCvvV8HF8VmxXN5krxhycQvYk8e+bxkT+doeYOKT0LUdZZhWxqYUqbFtd1SzO6fPir40MHhcd8KsDKm5RtLNdl1nsNSWvij5tSiYmEnsYf80XLxCPNfe2vlSJN4Q5fDUUxkKfWoAnPB1Dew+VXZSnj1mWmFqYnZw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 06:33:59PM +0800, Baoquan He wrote:
> On 12/14/26 at 10:13am, Lorenzo Stoakes (ARM) wrote:
> > Over the past 12 months 651 series touched the MGLRU entry, drawing 2,756
> > replies.
> >
> > Wei Xu - no replies.
> > Yuanchu Xie - 6 replies.
> >
> > Remove both as reviewers.
> >
> > Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> > ---
> >  MAINTAINERS | 2 --
> >  1 file changed, 2 deletions(-)
> >
> > diff --git a/MAINTAINERS b/MAINTAINERS
> > index 354239a012e7..022648fadf97 100644
> > --- a/MAINTAINERS
> > +++ b/MAINTAINERS
> > @@ -17627,8 +17627,6 @@ R:	Barry Song <baohua@kernel.org>
> >  R:	Qi Zheng <qi.zheng@linux.dev>
> >  R:	Shakeel Butt <shakeel.butt@linux.dev>
> >  R:	Axel Rasmussen <axelrasmussen@google.com>
> > -R:	Yuanchu Xie <yuanchu@google.com>
> > -R:	Wei Xu <weixugc@google.com>
>
> Yuanchu and Wei are always welcome to come back when both of them
> have free time, we can add them back.

Yes, absolutely.

All of this is intended to simply reflect current bandwidth, and of course
people can be added back very easily.

>
> Acked-by: Baoquan He <baoquan.he@linux.dev>

Thanks!

>
> >  R:	Baoquan He <baoquan.he@linux.dev>
> >  R:	Baolin Wang <baolin.wang@linux.alibaba.com>
> >  L:	linux-mm@kvack.org
> >
> > --
> > 2.56.1
> >

--
Cheers, Lorenzo

