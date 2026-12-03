Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 05EA8606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 22:45:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cJm10x3h
Received: by kanga.kvack.org (Postfix)
	id 0115E6B00EF; Thu,  3 Dec 2026 17:45:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F049B6B05B1; Thu,  3 Dec 2026 17:45:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DF2636B05B5; Thu,  3 Dec 2026 17:45:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id B58C96B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:45:48 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id A36DEA0190
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:45:47 +0000 (UTC)
X-FDA: 85504155534.26.ED9EF9F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id AEB6720006
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:45:45 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cJm10x3h;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796337945;
	b=jNv5stoWrVXXbtfBpfp3MLfPaEvLVyvM92vyHr9+e4MJQNnjivozELgk3pHxpwnNH/vUpM
	/zGHqX8JyYjVqwu+5UQlwSiSmp+ITTN40JPaoSwsU7N2pkdY/3veToIcDo0kHG0FWWQf54
	tZ9tgB5UIBj2RWnmmsniiO9vB5n1Uzo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796337945;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MUUvM2hJLXH50gRTtDh4pLAjSCC2vHOhZxYOylfRrY0=;
	b=qgyPsuZD4DfztflLWpsZBOisLayEetTkBYF8krGrbVykeUxjysmIVylGa0fybU0ODWErSF
	vz8yaz0HqPwbNrhnhIZd2oMmlG2qbJJWWALRRyforY4Fvmz1iringfUxJxxGEPtHTVBp8X
	45rJfWRrkST46lonrCHK8v6Gy7hVfck=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cJm10x3h;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A4ECC449B5
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:45:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81FAC1F0092C
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:45:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796337944;
	bh=MUUvM2hJLXH50gRTtDh4pLAjSCC2vHOhZxYOylfRrY0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=cJm10x3hzIwgz1IYNlnX9aXEVdabgZVO9c/0Y8QGDlX0ebePRRSe6Rr0WadyaxlPx
	 PxclhbxFo4AsjjR9blwtTyUimE9TG16oSu3Ec1KiUhgT2UpkBofSfwUCmyIXifmZa9
	 giLY0mM55i8NzDfv0PJUb9VPRYIKCttbMiGI2M+L8z5dvUV5E1gGOOSPyUqNzPkMMk
	 IOntT4l1g/y16NdSE4ctJ0Yodl95U6ZOKFfXw7ywXWKhLkZs2yjUd3gMSwduXjBcUc
	 P4d/bPqMLb18gvqhTqSPdR6iuKvuy8nZtN4256HFyxW3Mh4ukPGC+wiRF2aDmcrAlH
	 6hkT2s/qyq5ww==
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-949664ee41cso28441385a.3
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 14:45:44 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFzSFhWn6+OOHA/l9VZCC5YOQ2PNTGlSEUS11PTtH863Y2RQgE2kk/Cplenl9WXS42VEcz4HWTmlA==@kvack.org
X-Gm-Message-State: APuU4Z/oEdjf6eoMWWSV3HR0YqFRc5CKhvefWNwOk/0ZxdczoV7pRQJN
	uS8gHmsqnrELpAia54dzPT5dOqboXdLkepYSBWcWj2yrf8f+WfFus1FyNJfPyonkZ6iPyYJPTpj
	jzhaQCd+vDAYwUDYJZ+AtZmySjAK84WY=
X-Received: by 2002:a05:620a:710d:b0:947:b201:fadb with SMTP id
 af79cd13be357-94a8279bbc2mr27723185a.29.1796337943977; Thu, 03 Dec 2026
 14:45:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
 <20261201-cleanup-inactive-mm-maintainers-v1-7-a20c7610600e@kernel.org> <CACePvbXOHAfOwj6S2mgbkYXXoqcSi0-k5DFr7pRff_8phj+66g@mail.gmail.com>
In-Reply-To: <CACePvbXOHAfOwj6S2mgbkYXXoqcSi0-k5DFr7pRff_8phj+66g@mail.gmail.com>
From: Barry Song <baohua@kernel.org>
Date: Fri, 4 Dec 2026 06:45:31 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4xL=jYVV2XBTW1kzRK7yRD9bph-N_6DVd7b88ngX3EuNw@mail.gmail.com>
X-Gm-Features: Aa3M54q3FnU26PKItDthGy-0wXsEtgIp8GyqcKFL1JOr5MeLSF1rLTBltXJojb4
Message-ID: <CAGsJ_4xL=jYVV2XBTW1kzRK7yRD9bph-N_6DVd7b88ngX3EuNw@mail.gmail.com>
Subject: Re: [PATCH 07/17] MAINTAINERS: remove inactive swap reviewer
To: Chris Li <chrisl@kernel.org>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, Naoya Horiguchi <nao.horiguchi@gmail.com>, 
	Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
	David Hildenbrand <david@kernel.org>, John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
	Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, Michal Hocko <mhocko@kernel.org>, 
	David Rientjes <rientjes@google.com>, Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Nhat Pham <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Kiryl Shutsemau <kas@kernel.org>, Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>, 
	Muchun Song <muchun.song@linux.dev>, Suren Baghdasaryan <surenb@google.com>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, Rik van Riel <riel@surriel.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: nxdrqqx51bme8obparj1rp6kciia7mp1
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: AEB6720006
X-HE-Tag: 1796337945-409018
X-HE-Meta: U2FsdGVkX199HRvoKyrHGNwN8S3M1B0OQFxv9fCCy8l5vNK0tUroxIVnO0kd7OaHjd67KXxGFqd3RKX9lrnlrctdyIhIIon4/P8M5jH7kVh1Y8jksqekefEky5R8C98NoN6Nqw4nIBTplWzgs9fxyC+T26PHaFG9nwDal5PJsV7r2LjSP7W6KGZQqgx/0T9DX/H2mzCouYgGe4i/HUA+ugp9o1d7lelH50+NMj58hlm1erer9S34Fgrf8YLpemRLRAd44LDTI5BUxf0AIYzxSs5NZBMDLEnLxVrR23CnQuWGyx6WAUj4oXJxF71d8yC5gL2JFDWHFksEHEhzDzEaFJL6kKZrN99t2nXCZ8IaG8QaBUYRqM+4XeWGPnvZlJL8p1WJPUPkZgxtzi7aaQlCKQHqLpJlctAob7Rw9Tg5OP18U1zAqU9IJydfcrp59/qiwGfpM0mnQ4d44XmMp5GLrG9l7CYQ4fb3UVg3mOWqPCgAMoN2A9eT40PUhIp7AI+yXDPXKNTwnsq29wl+oihcs/jDcAxP2583DwnzWNDWCTS1yFQh/3GKt8OoA+UAziaVpWdJ1uBDk6L1N906oZemQoDMrxZi/nlxH4bp2ICo7Js0WCbRwvz4k+2Rn8FVYZheon+uniqxf7Vcm/Zt9jJaAKGFiJnMWVDuInmAWL6v886UxRWGnMrk7DVAmETh69BQDBCUu6TLG5YQ0PSr1MymmHmJb2smm0oV8lTvAjnbn5zypyeuYBBq6qG/HhDmi0WoWlk2MJBPYjCq1n0pao7k2twdXZ4yjQHAH0t55MdgRLyUdX9STtkyMjKUzUkt3R5p9PWcXF1HFCdXVjBN8nQTeAbJuJaRvd882LrMligryxmB8piTS1CXIpq76uSx4QFZJ8kpPRW3M8P+TlhqyQFgHzpzsXbH2PGsqRBgjix7b2BD5sQdc/safMMK/iWs0hMCeEUVzCwqO25yI04o1y1
 d7vUR34U
 bZ/gDU+6GjthWvqqwHzByo9XHhKyURanX8ctb0968HG9cGwVVMTrvvVz0ahZfQPW5q/sr4Y32nNqV5yu6s2O3CGWjKB9ppKoiXXU0x42WU/vdeLZrFzg2777RVoDAaJ8x6qDCjumXIlVdsAsSSl9+u8W9rMzWC9SWGYe5ZmXp+IU4qufdf+RBOuykSXT15BPFT0tuTT5n+XMboWOEh9/zTGI3ShqKtCUgk+3vqGRTvjxff5B1Qb5l6u6xLWxQlajSLRqcM25QuKnVnsxmal6x3C/zN0A28/l/+2nEP8Fgwhs5BjfKHPMDag3sma4Qgd1QIpjiUYWYBz18u3oPNMuS9fLnHRMVpnTVY+rlEwliMg4bmJhQ4I1xYEv8sldnSYCj9gr7tLVoULJzRKoYt8EXe3Tz5dT0tnJtVghnFgKobLel+jfrR72jouJoIB6Q2rPKA9iNy+IgvSZLk/mJv6m5cQcuhsKpJArlLiMb6MDQ94EZMnANr21VW0uDRT09lF3pEhE6k2yq+yMOuUalUmRd1/vmAxKPhY9YbFNxRXDfLwqDwFjkdtRqzQNtyy1H/DzmNUr8YFtoOrf+qPjYPKufOCgj7vNSmE18mb5m56/DyXF5CDZmy1o9WbMlV4hHcNSJcTnGU4rEeQIiLnY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 12:36=E2=80=AFPM Chris Li <chrisl@kernel.org> wrote:
>
> On Tue, Dec 1, 2026 at 11:01=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel=
.org> wrote:
> >
> > Over the past 12 months 354 series touched the swap entry, drawing 1,56=
8
> > replies.
> >
> > Kemeng Shi - no replies.
> >
> > Remove them as a reviewer.
> >
> > Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
>
> Thanks for the clean up. I emailed Kemeng a while back regarding the
> reviewer status and got no reply either.

It looks like Kemeng's email address is no longer reachable?

>
> Acked-by: Chris Li <chrisl@kernel.org>

+1. Since we haven't been able to reach Kemeng, I think it makes
sense to remove him for now. We can always add him back when he
becomes active again.

Acked-by: Barry Song <baohua@kernel.org>

