Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 07784606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 10:37:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IY0suim7
Received: by kanga.kvack.org (Postfix)
	id BAB586B05B2; Mon, 14 Dec 2026 05:37:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B83BE6B05B3; Mon, 14 Dec 2026 05:37:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A9A9C6B05B4; Mon, 14 Dec 2026 05:37:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 82CCC6B05B2
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:37:20 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 10136A80AE
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:37:20 +0000 (UTC)
X-FDA: 85542236640.11.73E34C5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id 1E962100012
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:37:17 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IY0suim7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797244638;
	b=0Q+7bcYTSq1HAZwu5+ubbRoThy6R0lGUKbBXJKvpPlCGBivEBKommx9s7nNbQmEPtODmW7
	ds05Y6gAG2FPmhIXOsd3GlbDLz/bxPFQJ4j3fq1ZUZwPt9NzHqrspuH/+iQ6C7sx1NfqFm
	p3dTTK44+S6p8D/18G5uJ7FHAqWwOuQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797244638;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZJXrQZ901vzbVwkk1rhP2Y0ZWykGteOkKi2/daB6ZPQ=;
	b=CqnDo7u/WqqsmIuWYfvbaC3bs6v7cSVZKqcAbNHSYCahganwvrvg63LMDZvZaBISnTqdiW
	SrTIH8yvU1CM/pWMTKsdC5U1BENSlvAS9Qf68CehjsegbZ4Jr1J2BszjCoCfAdq7VukVfx
	nyOF8kADiFqBaw3kTo7rQn29N0PxAUU=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IY0suim7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 37A0D45360
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:37:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DE921F01563
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:37:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797244637;
	bh=ZJXrQZ901vzbVwkk1rhP2Y0ZWykGteOkKi2/daB6ZPQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=IY0suim7OktO73HlSSSOvWDAvk9izmKTF6+akVe4AjnnkooeYEiFICFd/U/CKKAWn
	 iOI5xqkszxBrjGTnBzONUOkaceWO4t8xcR0SxL5QzLKgHpiNI/uW8+MbRSdBv90OZO
	 ++6it6EptkJY8wAx+w9sPN3KEtfeuy5uhzypcm2yPROedp+1B9eKs6l7xXSW0DtxiJ
	 K4nVR5aqvNy1SRg6YdR74bT/YogpG6yl9fpN0kGRKge5MG5w2uqudjmIL+splSqvbd
	 IRTxGlG9GnnMPkBVFjjsk/ZA5hBOcSzpCRz9uHjEfGA+iD7f4b4QVzAGjpThnwH0MF
	 6RHbF9VS4Yc9Q==
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-94960131b30so303565985a.0
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:37:17 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH+Il8nZdp7pTrJL7bSjceU1wFY4PGzImruaN2jV3etpbwdVCadIhg7c+r74eNcPL+DdK+bSpczDw==@kvack.org
X-Gm-Message-State: APuU4Z9BEJmRJcfNfpIjY0hyrWYo/8xLIa3V5HVcYv8zYwDwJ54fmeCZ
	ubHjVnzp1AhwG0ZzxYPm+zWstRaYt0CCps8nhKtS2VMRg43t1aBce+veukTsPnqAKlLLyrvK/9J
	LSO+tb32ESjjubWlDatq0UKG7y3EaiBg=
X-Received: by 2002:a05:620a:258b:b0:947:832b:5527 with SMTP id
 af79cd13be357-94b00364517mr1250985085a.42.1797244635706; Mon, 14 Dec 2026
 02:37:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214-cleanup-inactive-mm-maintainers-v2-0-01225afefe67@kernel.org>
 <20261214-cleanup-inactive-mm-maintainers-v2-5-01225afefe67@kernel.org> <ax_GFxmdNpSlLMyo@fedora>
In-Reply-To: <ax_GFxmdNpSlLMyo@fedora>
From: Barry Song <baohua@kernel.org>
Date: Mon, 14 Dec 2026 18:37:04 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4yCKWUO3EyPHvuwbqa0SYrAWbF6MRsZDJ06dNFE6H9Tng@mail.gmail.com>
X-Gm-Features: Aa3M54rfR2fv4msLqvuyQ67TaaK0iscVJMvjRSYrQ2A-CALnJFuwEsTv06y_kik
Message-ID: <CAGsJ_4yCKWUO3EyPHvuwbqa0SYrAWbF6MRsZDJ06dNFE6H9Tng@mail.gmail.com>
Subject: Re: [PATCH v2 05/13] MAINTAINERS: remove inactive MGLRU reviewers
To: Baoquan He <baoquan.he@linux.dev>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, Naoya Horiguchi <nao.horiguchi@gmail.com>, 
	Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
	David Hildenbrand <david@kernel.org>, John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
	Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, 
	Matthew Brost <matthew.brost@intel.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
	Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>, 
	Michal Hocko <mhocko@kernel.org>, David Rientjes <rientjes@google.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, 
	Christoph Lameter <cl@gentwo.org>, Roman Gushchin <roman.gushchin@linux.dev>, Chris Li <chrisl@kernel.org>, 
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
X-Rspamd-Queue-Id: 1E962100012
X-Stat-Signature: j8hgfqnzztq8b1saue3znx9zdbd1n8gw
X-Rspam-User:
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797244637-785664
X-HE-Meta: U2FsdGVkX1/2euAr07zYz1ni+l/3XbEs1bkthafTPrfOolii2tSLrc7RNI2A2wXlLxy3JykTQnso6gbScbGCE9fwRUV0eukn37Rs6I36XKMY5Jzv1Y69B5Y1G20Rs35eyuLTFPua0Rr1whg8SLba1ysfrtIX1buGU2sygsUllEYDjEVmqUbz7JaBJ/dgpQKv7HF/XZ5ETfeEfZu+MifLh4PNvUYu/4SaYW8wF/F5AkqG3jG6OU0s8mQmYn2HViZz7Jm1QWcCUTPDM1FmK3Pzav2kFOLup9QqmQXlusqO6gTBzaFVnkCPR4OB+NP/295e9tDHuvgF3V3PRUxm8JLytOWz1d7ybaYdl5RsGbBIiU2jlll6fMTmPboxjDi5w+mro9W63MEKSbu0S2aPrPiLi05ZMqBdgkvBu8bSlwbGjfW61OkzRkkPAPgEyPsPVXhBCVskyJda8n8CeADtHnfzgthoiG73LphtGzoanwPeRuscQLWPfA/xf/b6q230b7yvq06zDV4Kno5PAXXIP7qD+tZK7kMPxZZ2w6sa8Lr3mjL+fZ+a9o1HLi7FjiXIc111o1N+wy2nxCdein7xPRxAQKiszIkniWZMfdYYBVmJbJHqpZuCWSaXrHD67CRw0WP/XGTyuRvwiB/dkF58ORB7GfYYpEeKNLsXSzHHAGSyNdrgGRtZQ6vHT+oRfeGa18asn9PqkAhJG7+EEyzC6t4NE/mV2f7fq0a6KZ660TeJ/HGtfL1NDORjhtPnHCI5SifiY4ZwJbk0RZS3B2JNmDffrMLXmiaXlRD8Gk+feVFPoyUuA/Kyo1JZKqL2DFzIBbCe16tiUEjPLtw1O7R1UNT6A3fR4sqqVLFNvmnzMQEH2WhtYFQggW5rI61E8fxgiGz4aNs97F5bgEoO2nGf5+J+d4N23xqHZ6E1ckmuEXGdioX8M/fwOiTAV4GvN3M8TZJFfvT69YbsCkFYD8NwA+5
 P9hXQDgN
 GDmL0YupNMCkf91rCrdvDShmq51YE5P3In3l6ATSbhmgqu9hErCnogxQw+3GkU+xBjold9hZW6zS5euh6bA7JPfz8bjGiTTrr+5u7VKkD0LjJKhlrlR5cpGfnKNAdy+LtJB2B5nszHQ3B4d/kabS3WPyq9/YVGtSgQe3zY1i4q9mwvqfCjzwhMMW2EkA/3e7Hzvs7cQlsBxcJ2LUcI/m2MjlbSLOGSL1CpmhWCCbW2DHz+EwXHk02kg/FfCEci1C1qJ6Wyyw7wY5OvRK5dzrYUs/0hYeFt79iqvmaCT0BVjT9QCOZsdajdfvaaMZjiWXhCrTB7lfavIYnk290uNacpcub4o/2++j3+So0BUXYTehU1l3eNuAODTMqfNRQjxUGPZXv0ZC9dNon7+POuQq7pXswe5IjsSCjv7kFf8rCdxE4GyOjp2PbwY83kLu5UZNcJXFeAa1N1zeuKo6BNtuB+vI4D8n3+boKPDgc3oXJlzS/KMN/hzCJY3ADuus+uxp2XonfCVr0UwTvzAO4iP5pUSCQvfKbhAiO6XGKV1jNUAmivMAp3gTdYso+z8N1w+4HJMLQ3Kpn8NGue9OhWOrnvXDHk+oPPAvW7JDTD6YZEYlIUoKzYKUqqYhsB8zE555Y+Wku
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 6:34=E2=80=AFPM Baoquan He <baoquan.he@linux.dev> w=
rote:
>
> On 12/14/26 at 10:13am, Lorenzo Stoakes (ARM) wrote:
> > Over the past 12 months 651 series touched the MGLRU entry, drawing 2,7=
56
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
> > @@ -17627,8 +17627,6 @@ R:    Barry Song <baohua@kernel.org>
> >  R:   Qi Zheng <qi.zheng@linux.dev>
> >  R:   Shakeel Butt <shakeel.butt@linux.dev>
> >  R:   Axel Rasmussen <axelrasmussen@google.com>
> > -R:   Yuanchu Xie <yuanchu@google.com>
> > -R:   Wei Xu <weixugc@google.com>
>
> Yuanchu and Wei are always welcome to come back when both of them
> have free time, we can add them back.
>
> Acked-by: Baoquan He <baoquan.he@linux.dev>
>

+1

This change makes perfect sense to me, and both Yuanchu and Wei are
always welcome back.

Acked-by: Barry Song <baohua@kernel.org>

