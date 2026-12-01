Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0CF2F606A32A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 19:52:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QNnVXF5h
Received: by kanga.kvack.org (Postfix)
	id 237FB6B05E1; Tue,  1 Dec 2026 14:52:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 20FB56B0621; Tue,  1 Dec 2026 14:52:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0FE7D6B0674; Tue,  1 Dec 2026 14:52:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E70C76B05E1
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:52:00 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 77F58160FE5
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:52:00 +0000 (UTC)
X-FDA: 85496460000.11.E525803
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id C32E9A000F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:51:58 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QNnVXF5h;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796154718;
	b=wTLN5tqdml78W00ILV28vfS2BSZ0n8tCrpMl5npRi+9XepLgE821TMm61xYrGLvRwLPI4Y
	UZr4k3MqoVgGEjl05R2LiZpmHcemikyQeX9mIMNjH675qqkkr74G9bKGv731as+MwvT8No
	gIMFR4AmzQV5WvIzPEAXtHe1AVnPSTQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796154718;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=umHN0F2c8mYsCBK86IEtg+0paJxSB3VbfTujjx/lwcU=;
	b=mnPLCfTBYiPRXMKxhskXNcWI3yeMuxX3yxOnUyne1nCrTv3oDxVNAm1dRoHt/+4dATwi5g
	IMH0y3pmBEEGLtIOeb/mMaWBjbFamg1LVDaBeFlsrkM17A0ds3lDbi4JYEsu1nXJO/R8iL
	JrZQ+2FTMzxa9PXjMZzNoytcCsh/rXM=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QNnVXF5h;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D87F940BE1;
	Tue,  1 Dec 2026 19:51:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 399C21F00899;
	Tue,  1 Dec 2026 19:51:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796154717;
	bh=umHN0F2c8mYsCBK86IEtg+0paJxSB3VbfTujjx/lwcU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QNnVXF5hQNwMyUtdpoRkfjUet2uO2uValmVVs44sTsDksSqnDOkG3okRJ+cfS6Pxd
	 NdGQP4v/xa/N8+aJfQlejzb9tbmtoq5b6OXTmpOpS3g6za9GELqVxVoVrMyJ88pCUn
	 54a8wR3AdQcsWLDMwHB/xBJQWQ9UfYoK9hDNPYhe6uDewfGKSltUJJmSK1HfuRXepM
	 XQlVZCRkVmzb5KQK8RT6GSnCmaNFamL4mu2W/cLRNYdYu6h40u+NC/j1+/WBWn1ZWa
	 2ElvvSVCemLcECtIbQz8S/w98yGQeLEFO1oXVDsjFOvt2VffmHwCIm5+NYelFs/6yG
	 sE+u7tOU3XErg==
Date: Tue, 1 Dec 2026 19:51:42 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Pasha Tatashin <pasha.tatashin@soleen.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, Naoya Horiguchi <nao.horiguchi@gmail.com>, 
	Mike Rapoport <rppt@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, 
	Alexander Graf <graf@amazon.com>, David Hildenbrand <david@kernel.org>, 
	John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, Xu Xin <xu.xin@linux.dev>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, 
	Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, Michal Hocko <mhocko@kernel.org>, 
	David Rientjes <rientjes@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Chris Li <chrisl@kernel.org>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, 
	Youngjun Park <youngjun.park@lge.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Kiryl Shutsemau <kas@kernel.org>, Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>, 
	Muchun Song <muchun.song@linux.dev>, Suren Baghdasaryan <surenb@google.com>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, Rik van Riel <riel@surriel.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 00/17] MAINTAINERS: remove inactive mm maintainers and
 reviewers
Message-ID: <aw8kM-3clJAUhGsU@gremlin>
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
 <DN9NB8TKFX3K.32Q7JFRX69BHA@soleen.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <DN9NB8TKFX3K.32Q7JFRX69BHA@soleen.com>
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: C32E9A000F
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: wz6a7wbxeha937qgckokd6wd7u4ut84y
X-HE-Tag: 1796154718-773521
X-HE-Meta: U2FsdGVkX1+6mw/EYs83E1vWwBBy72u7gm/KB00x/0bH5Zd5wcEmka5rWunKf4+bC46NmSZwVgPDzymf/3/90R6Wn6yeg8nY1gt7ZPXVQl+DpP4v7Kkz8PaaxrKJYYapKfPpo6DHlnOCTvt4lc8RYJCJUmeTQGWTjyVCI7GCQVA8x9uWF+I2BilwhzmGcg5hGUGhgn6MwTqjm8weAsLJO9HsyeTK6Fe4TA6dGvf8V+ASkf7v0ES4WgtaNuwwwsOEgCs5PoswVOj6OjKbGoIl0iGBJfJ1lTYCwgMT7ixnxZCniFbBMUflUZpdlSJ5OLHHRKgWI4B1pxLiCgwPCjm5ul1Vxj8lV1Yozj29VqiIgBpFXgfJwZRJCGlD3vfWOpZDLhVZaeTuGcAg/6AfBqMfnBQ37JaPQcucCybf2SxG/MPHye11OOc91OZwVOUSstOOhpQausE0wJRN8ZxNERvwE6aWIGxN81JRKD/QpKkg/2tEiXrO82hE4t350yDlLWfqGC+RtBbYFsIENPgfSPw+npni5PvNrMEm8SM/NiygPkajM/ZRiR9I18uDQRNEB2Uo8vsibVCn+pTKmH3CahCOGf/QaCrv2wYd3AJcJRn3wjR+aWVdWGZLWYQG8pHd09sXwVcAghhHjhfs+ZvzUAikVqsrOOOtN7BKvslTcO9eR2oESGS4hDSBredPyJDSJ1Me9uywSh3OKrS3U8cS+e2hIX0Arhlpye6vFan7iQJ89m8+qzqKyG2sSMAb91gnQ30BkUOFnFt1qvYX0lEp5/voaySVplfj+Jfzuva+68kGCCXE5nu6PiRO6QDTosA3EhGpszX2WDBd7B/X76Dfzzga8HIljRYBvCvfAZaSC0aG+Bs31mXlfO2ltQx+RKaj1DiiBMXrgqtM2s3/TXwVs3md/+w4yq+wb91cBNbn2da4TPCzyh65oNFed579F+YBeKe/ft99BLmFakfzJ0vRRr9
 UbSwUSFM
 8LPfLDQ5AZs84gAtZRO6yICm6/xGiWFPt5boeVeo9H111E5lazZd3Pa34gXPHDm9xlsCpJJqeoFH5V52npCz7WIj59bJB91THzc2/Tu8OIuEXgPPdHLWXn37xpVHnQFDvTUNLcueHbM+NunUrFgvboJxkpYCaQVhIdZywxxRaR3OMqN083tPxFC3VpmGfoxxlb7lGiDPCDDrTlouKR4cfZDQsnitfghqgzsEVU3ACwi7mfMmjzWdFathBZEKjYy0t3okPE8IvdIr5WT7Ft0wFOa78pRx5I6NhvhE4to1t2KzihHDTpvKZl/sJywFRQM7/AOK8zMnfgBqavJSnLs9yvt6X07TUV9b7bY6zBJwphgpSDC9t+Mu8L9bhWCtKy4VEpx7VMp7mEbgbgt+W54BWEo7dLHXvyS6af1dM6GxWmby+/FSLUbyhuRysowbKgxB+d8GbMXzXrmXct742zefzcf5Y13HdPgSgu6uOY8/2etZpTfWIUVgTejCp23w8uZr/0pUwCY388lX+n6D4LZYeJiehAGZtGehHCMFGRcj1DHDPiFQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 02:33:20PM -0500, Pasha Tatashin wrote:
> So, we will have a data-driven removal process for the MAINTAINERS file.
> Are we also going to have a data-driven process for adding people to it?
>
> i.e., if someone contributes more than X% of reviews over the last 6
> months, will they automatically be included as a reviewer?

:)

Well reviewership and maintainership are both voluntary things, so I don't think
that works.

But people who end up as either tend to be those who are very actively involved
so I think it'd usually implicitly the case anyway.

In general this series is assigning large error bars to 'are people busy doing
other stuff?' so the MAINTAINERS entries are kept accurate.

--
Cheers, Lorenzo

