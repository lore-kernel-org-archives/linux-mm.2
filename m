Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 84F2C606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 04:36:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JvJv3xDb
Received: by kanga.kvack.org (Postfix)
	id 9D7556B05C2; Tue,  1 Dec 2026 23:36:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9AEEC6B05CC; Tue,  1 Dec 2026 23:36:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8EC866B05E3; Tue,  1 Dec 2026 23:36:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7261A6B05C2
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 23:36:38 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 5F8171401BF
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:36:37 +0000 (UTC)
X-FDA: 85497782034.11.EE8C440
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id 666B620004
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:36:35 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JvJv3xDb;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of chrisl@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=chrisl@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796186195;
	b=I3jkWR2Lusvl2oLezpZy72msI3veZ7J/mp66tjD5XsreKJ2W7iTClNNF6Jq9yHDoW0oZlS
	uCpY7pg1yaobIKG2kp0hjD00J+WhglbaKV6dj4jC5mxtZk/ESI2+GqInPvQY26jHjojy7K
	MjtCqr9aHzGjhPuhScLBEf1xs4NAKNM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796186195;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2SXosgUrMYD5eZ34P5QX8QTLoXSe+GXoJ7tLW+thnDw=;
	b=2gNASBQlYdQW7Qg+e0BFPbFpyKx7DEdc9BSktqilMtCzAlLHKGE3x8BHIeUnFZWGu5nd5/
	ZPxzuAMkrRSEZZ7S2Pcy3iTwsEqTOAhx1htohgiwTxirT6An/R4WodkKG36KGoEVRyUsdX
	KxJ7n8mYbYtcVg1hpNaLULYWRkzq0nY=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JvJv3xDb;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of chrisl@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=chrisl@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C27A645399
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:36:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9651A1F0093B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:36:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796186193;
	bh=2SXosgUrMYD5eZ34P5QX8QTLoXSe+GXoJ7tLW+thnDw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=JvJv3xDbUOllFCALYqqA2PYfrYELyIYcI3dKFgWzR9yUTXeEehFvZJZm7K4m8XH+e
	 0qAUdcP9QSCyFm9oOWRlRzrKyvX6S1Bo2HHv9e0QkRLDPQL5yVvRDvx9AUcpbRu7Jj
	 Z+OrrM7Bxodzw/EpHADdwtuQd2LmYraE6m9uOajgwlVK8Q+urYBA06H/9T720B1c9E
	 ZQ9ARj5LLlYVIGtDp2TNneNl/h80rDw83vYlmHUOrM3S+90jNZXfzJP0pqGVrhDCg4
	 rhQRpdqBN5Lx8OsBjn63SR69kP3KZWWe+1Cy6QaKh7JIbftcgwRWvkbnIPN3jdu7jM
	 P74Q4LFTSzT9g==
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c50d3ac6b51so2236379066b.1
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 20:36:33 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFF2r09ERlY5INyU9JwJ2b8VookLP20m3vgTqEBX7O3P7bxmDuFEUZynLYWXD0YjpJbEJhzSiJroQ==@kvack.org
X-Gm-Message-State: APuU4Z8PNFwwyg6GQ7HpUo+S6yGnf2zwbWbjc93YsKqDLL3R+2YMqhWv
	PIq+Ve5inEoGlIFmfd7bFBUQwnZXXdpS0Mi9c6VnmOHjtqa7sePyk+LRmNkkaNJMqY7K/IKQ/kd
	giaznJ10wxqt6YM7l3so0hbLibmPUEdaW+e3U1esmww==
X-Received: by 2002:a17:907:1c93:b0:c51:9d9c:c720 with SMTP id
 a640c23a62f3a-c519d9cc960mr2043727266b.13.1796186192490; Tue, 01 Dec 2026
 20:36:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
 <20261201-cleanup-inactive-mm-maintainers-v1-7-a20c7610600e@kernel.org>
In-Reply-To: <20261201-cleanup-inactive-mm-maintainers-v1-7-a20c7610600e@kernel.org>
From: Chris Li <chrisl@kernel.org>
Date: Tue, 1 Dec 2026 20:36:20 -0800
X-Gmail-Original-Message-ID: <CACePvbXOHAfOwj6S2mgbkYXXoqcSi0-k5DFr7pRff_8phj+66g@mail.gmail.com>
X-Gm-Features: Aa3M54oWPM4D2MjhGDhHH46qhnvVGoj32Tc-hlpdQ68zzbP1I4-lxtzAl78zuEM
Message-ID: <CACePvbXOHAfOwj6S2mgbkYXXoqcSi0-k5DFr7pRff_8phj+66g@mail.gmail.com>
Subject: Re: [PATCH 07/17] MAINTAINERS: remove inactive swap reviewer
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Miaohe Lin <linmiaohe@huawei.com>, 
	Naoya Horiguchi <nao.horiguchi@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Alexander Graf <graf@amazon.com>, David Hildenbrand <david@kernel.org>, John Hubbard <jhubbard@nvidia.com>, 
	Peter Xu <peterx@redhat.com>, Xu Xin <xu.xin@linux.dev>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Kairui Song <kasong@tencent.com>, 
	Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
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
X-Stat-Signature: ssxkxatwgrrfy73kjo4fhsade97wkt87
X-Rspamd-Queue-Id: 666B620004
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796186195-690226
X-HE-Meta: U2FsdGVkX1/lQCsjAz01QA4ECeqeJutsdr80IeNLmpeuri4ZwLdYA5cixJtCruxshxIN7+dfYXi5CGAQqkjUaq033he57VGXtqEwE1UE8/CubgnwKvWb3eyOD+9xyReDEa/5BbCdSprEr+Dv6vGZAv1v49PzXZraMtr+5sGeoiZM3m/cbdZkhSA95tuDYjZhmerAoyXROnPqRNkaNec7r5DSpJpVap8nU6izHV++1GPyZ1OgIcOy6MvjfsiN4aoCQLAa6sCnv5fnCtaKywZ6rZGMp2bdnffGkB3dNHWD5HLNh9jpUDVhDV6+ufC7lHh3T6N03FXAjTJAv49osveHT1GjjOhNYyRjgOaO7nyRRinthHud9005KxFoHWIYc+lYhr2vdi/Vk5LJtFQYBQi+jtBWEAfyK9pe23pwet9da5DziWwR5twfzJ6bBVRmsgRFASoLaqyNQLEX67Wv/IMYFqyosTPJe1vriDJJgke1Q/LAT0+2lSXaS5oF+QHnwNPM/jmjgj3CsDzzp0H9ahIhpuwd6gNtHBo0Mny7wxX4LSqjJ/dQABgs/zN2J2Kyor2VGlRVRg33Ii1YCG+zFWxQC4yyObkLu7ZKyfnZXWIEE05ckcGF8yLtngIpd+2Imzw+gwmtq4O7XqVjUpExvNssvsfycapp24w2+/bAG6UI8N+PHsqD62RhYdPGWUh9u5s8Xn8c1a2jhEMGAO2PAxXYJgbvTXIhBEMQqp2XcKfFtLE+drzGFrp8irzRgKHakwWb7w/CkWWr7SvYF8pxRiCA3pcjQppqndwvHWlysgyzDxK3wH89bexhBx+mYrZXNPP5fAZmsv/jDG2ZRLw+8W/F8Sbsg2W4BuwzmQur7m/bBeBTLyifR4q4XaYrVzGZ1w+d5I7+8Zcwvv7f/NpsbAI4e2GLXyz1hLSxyGmOvuSJ9XI1X30px+HD0KBpCAD4G/08OeX6eRUSPci0O/B36h/
 y7ytAO7G
 jOFZjBuKTz+2rtXtvBgicYI7q7qhR3TLHWi6NOKQGagQEs50rZB3p/ZoQh0XB5nUU9E7K8tkL0nLuBMSfVaITjMrmRs7aQzJ55bkGiNvb8lbYsScQFcBOnqJjLCt0Q7ArH4/lsysIG0P67o+OP5SCbkQmepDhsU23GCO54fEs6+1k21JcOb6/8/J/8mLOGL6M0bk2vuCOzMg3hD91Oe73OiiiuAMhFobvOG3aTrW4kjFoy4bAQIaLA25s7yeWiJ/QJvA3j3BEw27dHBjndqnhmkb+3k/7yUwbJTw8g/LZFprTaeJ1B9sDbO3zT0hJRz2YWX5SwDbiqLU218VacoqGOww3U7hFuMDzZiwCQgl7kauOiNM8UlpJclB36iyyN99DfbOX1g86Ca21puRNhne4MAl69RoyZqPzMkEYkBLmRoXh2CmFtdQ16+xLJM3ztiqeCoZX0xtl9gF1+1HR9mg+b+tkwO/xEEb23rXNs5t1Ur7GWqtET1MPhCCFUwct9dGvMf6odOLFOyYVqVijrWzAso3X/5SzRIwDY4kgklJvC1a9tf7pXsRRClsj//RzVgMXOnoiwRPSd6vqKty9dQUCQyJ/mPUghrvuPxP/rO4Gk9Cmkq0c5I8SEX6n5gZj3ZwSidk57V6gfHbzFzUSAAVrxmCkf4OJuenLaoODbLpWp/mavacpmG/Yg8iGp5DRh2SP5OhO/atqhw+6X18QWsoh+hPQ6Qj0P0l5wkxrTASahf4J2qM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 11:01=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.o=
rg> wrote:
>
> Over the past 12 months 354 series touched the swap entry, drawing 1,568
> replies.
>
> Kemeng Shi - no replies.
>
> Remove them as a reviewer.
>
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

Thanks for the clean up. I emailed Kemeng a while back regarding the
reviewer status and got no reply either.

Acked-by: Chris Li <chrisl@kernel.org>

Chris

> ---
>  MAINTAINERS | 1 -
>  1 file changed, 1 deletion(-)
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index f18bc3cf07e7..09c169c86b72 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -17874,7 +17874,6 @@ MEMORY MANAGEMENT - SWAP
>  M:     Andrew Morton <akpm@linux-foundation.org>
>  M:     Chris Li <chrisl@kernel.org>
>  M:     Kairui Song <kasong@tencent.com>
> -R:     Kemeng Shi <shikemeng@huaweicloud.com>
>  R:     Nhat Pham <nphamcs@gmail.com>
>  R:     Baoquan He <baoquan.he@linux.dev>
>  R:     Barry Song <baohua@kernel.org>
>
> --
> 2.56.1
>
>

