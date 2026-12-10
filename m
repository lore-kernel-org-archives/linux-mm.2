Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B4CB8606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 19:57:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hatEkoK/
Received: by kanga.kvack.org (Postfix)
	id 97F576B0945; Thu, 10 Dec 2026 14:57:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 92FEC6B0947; Thu, 10 Dec 2026 14:57:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 845706B0948; Thu, 10 Dec 2026 14:57:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 5D0926B0945
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:57:20 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id D86CD1A0473
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 19:57:19 +0000 (UTC)
X-FDA: 85529132598.08.4107A39
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id D8606180017
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 19:57:17 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="hatEkoK/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796932638;
	b=PUuDy0UMDKwgKY1/n0DHsohIC4/ZN+cL6qpKSH/AlsVf/pG5Fn9WKKTt82rCTzEYWLC0QC
	LqZru1rkKNj33dx2VNSExevcX8/XekiD0jvUrFvcO54n5rIZdyNYqwR/+T5zfpepFvSj6d
	fTzlfbPgZYhyZH9zUSON6Q9fhlWyeeM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796932638;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bVmB7WdMqgywhQLRr+p6tvomVyrAkpgYO94TXVYPx/U=;
	b=8WWlbvBUJFNpmxwURLC2ymDSViHgx0HFZl55Xtg0TRG+FRFJmM42NOacaoVzGPmhg+Gx51
	L2z+ookfVai4SfIUpgMsPtu75cNz05bncc7DAwKZA1ZwCzKtmAPB+ypmZsLV/f/up/T/NJ
	xyh7ExC4RD1oMgZbyUm8fDQbqehpQYc=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="hatEkoK/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F139545DBB
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 19:57:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B94C41F00A1C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 19:57:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796932636;
	bh=bVmB7WdMqgywhQLRr+p6tvomVyrAkpgYO94TXVYPx/U=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=hatEkoK/4yIbOI5pFMSoLTIzH0tEEFc/28dKxLoQBbQ3pcnR2wHCF1Rwrbb6B7bJk
	 VEC4tBTy+VnSGLE0hfYzlexOrUyMJkN5Kgv4tCcHOxafc/3shaTuVaZ8dgqpQCXzH9
	 YNfq4++EyD3EZxFUVwONMq28JAtBzxHQYIF/p95ewYIOYW71VR5yEyJbLq29vHVlc2
	 AG8XVxf0Uy2lmmfs8X+CW0TF6qNwMM4kVSGmi8VwTQonToPN1aW7ZXGiwH7+urI+Tc
	 bZ5KQ/xFBwnD+5v0nFNulZSehauqlQuo4dc0OtPdsdi/yxl07A/3Wab8Xh7humF35f
	 KNCCELV0aDKlg==
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c525b413cceso37294366b.1
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:57:16 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHEL8qO7oxoOIIhLVMxNG9qpO2ZW6sEc9O6savFxhVDC39SjfUKNBl0RFOo18B2pbfhjRDUGiPk6A==@kvack.org
X-Gm-Message-State: AB4q+uHlUJtoW+RvYlATTerz8eYoW5EdqKAvWST238cJx1a5nbFUJZkE
	RBXmOKrplovxmofx4hZ/WdzhKGLAmGJjtDN6mkGGxEVBKShtUct7leqimBcdznmDT7M1GGmqFMA
	/fpNUT7jKAKIgqF4Qcb67eLnZOMURl5U=
X-Received: by 2002:a17:907:930a:b0:c55:6b54:5ed8 with SMTP id
 a640c23a62f3a-c55d10e6c05mr22451566b.12.1796932635625; Thu, 10 Dec 2026
 11:57:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
 <20261201-cleanup-inactive-mm-maintainers-v1-2-a20c7610600e@kernel.org>
 <axHNXbFRzigP0e5I@linux.dev> <axcDUOjhaLGK3-0c@gremlin> <7ia4cxrcizu4.fsf@castle.c.googlers.com>
 <axrj5JJbBDtYRdjU@tiehlicka> <axrlo3Bt1EnMX7gN@gremlin> <CAO9r8zPvLNp46K-6sgeBSLKcJctUOw_+UqSyA1HxWhQeGs1t9Q@mail.gmail.com>
 <axr09x_uHPbyGMqF@gremlin> <CAO9r8zOadgaVHkbtp58dOYzvCA=ALyRzTBaGOHh_NXhfdod_GQ@mail.gmail.com>
 <6b61a4e0-40eb-49b7-9473-2e067111adb3@kernel.org>
In-Reply-To: <6b61a4e0-40eb-49b7-9473-2e067111adb3@kernel.org>
From: Yosry Ahmed <yosry@kernel.org>
Date: Thu, 10 Dec 2026 11:57:03 -0800
X-Gmail-Original-Message-ID: <CAO9r8zMUDJxtSR08ZmXS1QFnP_NPhkoORXnTaRsx0nWwfHGb1w@mail.gmail.com>
X-Gm-Features: Aa3M54rIAHqLRnzOU4dBgiFKpPRngjr8F0FLhwH0vPdenL9CqtQi4nDG1YN-Onw
Message-ID: <CAO9r8zMUDJxtSR08ZmXS1QFnP_NPhkoORXnTaRsx0nWwfHGb1w@mail.gmail.com>
Subject: Re: [PATCH 02/17] MAINTAINERS: remove inactive memcg maintainer
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Michal Hocko <mhocko@suse.com>, Roman Gushchin <roman@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, Naoya Horiguchi <nao.horiguchi@gmail.com>, 
	Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
	John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, Xu Xin <xu.xin@linux.dev>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Kairui Song <kasong@tencent.com>, 
	Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, 
	Matthew Brost <matthew.brost@intel.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
	Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>, 
	David Rientjes <rientjes@google.com>, Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Chris Li <chrisl@kernel.org>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, 
	Youngjun Park <youngjun.park@lge.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Kiryl Shutsemau <kas@kernel.org>, Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Muchun Song <muchun.song@linux.dev>, 
	Suren Baghdasaryan <surenb@google.com>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Rik van Riel <riel@surriel.com>, Jason Gunthorpe <jgg@ziepe.ca>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 4ohoqaekowkpr414qpzb8t1nzac74543
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: D8606180017
X-HE-Tag: 1796932637-427042
X-HE-Meta: U2FsdGVkX19I4dZr7WaJ7WNCPzMasCEWiVXpn5H03P/iN99iAIbxVGZosu2m1XQ19ZvptnECec48ETIlDKOXJnzOlXIkGD/aJsPfsp3iWZgeL9f7xYSzXpWntGRNT4Y0IWhrq6juHlF3SM5r7YQ8rGJA7+AFwJ1s7E1EXybJ5H32YoKKgcusvqQacco7J7FTUYYWJoPvvatDkCS/o9wsj8qDbOmAduuPoWrKulLDRpEIevApzLGLGRapqEkCY54iA9YVS/Ba2Jq678DVxEakMX3yb6rhl0xNS6a8sI9lSRK2Exn6SSBGjtOZtiMSyLPSoty9CvouvaykuNuCzLpnKJoIfEWbMMVaf4f9E78p+Hv259i20yVwyUgBSDGe45WNfU/ePW24HlssNRSzlxP4mAhO1xOUiY0RruLVE9e/3D9DxGMG1PwyhbIIuTkI4ShRjMkfQtGaWM0YfZYPXZrEiFLHs+gL42XRZeKzY4SXzsf4JrtimQ978YkFPgaTtuC8p4r/crjQP6C7HcwDW+Q3g7Xb5kiJMfkmuMQyeiGybJn84VAcln9HnIqP4T9qlCSuHFXb+K/y6miFkLT1mVNC77Cq0HsX/C9qdV+2Wnd0RH+TYoYH1Dnf85Ku2hC6/fDlWJGzO1Bk43kpdewn2jx5/y2qEMg+l5Eoe6Tq5MYi7LhrxCyYTgljec61muJvBsLW6c5dIQ42RBxbWG0jHcZe1+6nSBDRyOe6BSniclk2rmR+1nSeU+891x5PSm1Ezz5ByICAk4+Zog+sCc/04erWaPZjzBN3IUfPT45zdK3Yk8QGogVAEsQr9juJ8b+zFpRjj9TDd2O/dWQ9TKLXFrQ0RN9Xg2YrBWByypSKrv+9Doz6qDoEHD7IGW22LRxD6LkA3RGgXqZOY+y0X6LbVhWNLBZ3XhRlupQPfxMsxr7tVTo87WvYg2BHlP4I52IwKkB3e2aK+3/MXMNLWH9duO/
 peORttYM
 fMOowT1t6juc5Gw3neup2DJI+m1qVARycl573rKKDyRoiTrxcdL0j1BaQ3l0bX8ze2vhrF9nvN+nNokNnT2sUdZRgby0kUB8bxKqof9iSDTHbQBwxGdrQW/0TwmGZt6RcbFd4MQYdNWqsoZAchi5WYg5IP44hVxWpl8bW5UUSVK84DU8l1Rx0nOVlte9wjgB2PhPtdOV6xcQvitYk11PFaCuC3HzXsUjBhpTDdg9oPwRdimc2E2hICpWdsFbGasHphqC1Bn7Q7qMXPATdYSC2Z8LMEXqhLYPYWEVWIp4aGsgbTOd08MHWQvD0vMyfrJ6G0EiuUzzEc0ayPbc3WLwDdEt0xstxtURJIAYchuvuQcbfO0mTY+tkT2ulf3Jl1heFTdab/MbMlspreloL2PXsb089YaYaqGvrSXG9rxRwuc66djIM97pSkxKffFrU6Wbf+SEyx5euA/N+sZNQyHnu6eCjkehdKFVpPkMXPKCLYjA2VdGqeW6zHfiowiKRh95v6B52ma/9GhYOGOWrgnhTRCiz7pyqk5sdWCOwEAWhmeQS+y8eCis9Y3Xr63nh9IUNFD0lBif6l2Zfav/OTM0zDx302DW8G0UIInZRkTgsKw6DIaeNOP9hf69zlsFPH2AOkDH8gEop/yMgKX0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 11:52=E2=80=AFAM David Hildenbrand (Arm)
<david@kernel.org> wrote:
>
> On 12/10/26 20:33, Yosry Ahmed wrote:
> > On Thu, Dec 10, 2026 at 11:26=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@ker=
nel.org> wrote:
> >>
> >> On Thu, Dec 10, 2026 at 10:24:30AM -0800, Yosry Ahmed wrote:
> >>>
> >>> FWIW, I agree with Michal here. We can certainly use stats to start a
> >>> discussion, but I don't think it should be the ultimate decider. It
> >>> should be the people maintaining/working in the area, who probably
> >>> have a lot more context about why certain people could be inactive.
> >>>
> >>> Yes, maintainers can be reinstated, but it might feel like an uphill
> >>> battle that isn't worth it for a lot of people. If someone has to ste=
p
> >>> away for a while and then have capacity again, it might be
> >>> discouraging (or just not worth it) to have to fight their way back.
> >>> It's easy to lose people this way.
> >>>
> >>> Not saying maintainers should be for life, but that people should tal=
k
> >>> about it and decide, not solely based on the stats.
> >>>
> >>> Just my 2c.
> >>
> >> My feeling was that over a year you'd even out the totally understanda=
ble
> >> situations in which a maintainer might temporarily not be able to enga=
ge.
> >>
> >> However, thinking about it more, I think I was wrong to front-loaded t=
hings
> >> here for 6 months (I was hoping to get a sort of rough trend that way)=
.
> >>
> >> So I will send a v2 which considers only a year without the 6 month
> >> front-loading.
> >>
> >> I think in light of this in particular, that will leave Roman excluded=
 from
> >> the series in any case, as it's clear that such an agreement does inde=
ed
> >> exist between him and his co-maintainers.
> >>
> >> Again, to highlight, this is purely a statistical thing + not intended=
 to
> >> be a negative reflection on anybody whatsoever :)
> >
> > Thanks for reconsidering, but please see Roman's other response (which
> > I also whole-heartedly agree with). It's not just about the time
> > window.
>
> Well, to a big degree it is.
>
> As I wrote in my other reply:
>
> "
> Maintainers that are permanently inactive are not maintainers anymore, I =
think
> that's clear. I'd consider 6 months already borderline ... but life is fu=
ll of
> surprises so there can be valid cases where that's not the case.
> "
>
> So sure, if we expect people to actually maintain again soon, there are
> certainly cases where we should have exactly this discussion.
>
> If this whole discussion encourages people to actually maintain again or =
review
> more, that is *great success*. Lorenzo's push then actually helped remind=
 people
> what they signed up for.
>
> You say "that people should talk about it and decide, not solely based on=
 the
> stats." -- and that's precisely what we are doing here I would say?
>
> I mean, this is patch review. This stuff is not committed upstream yet.

Some comments on the series made it seem like this was a data-driven
decision that was kinda already made, not a discussion. Maybe I
misread the room :)

