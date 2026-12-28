Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 590D2606A31F
	for <linux-mm@archiver.kernel.org>; Mon, 28 Dec 2026 23:54:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fqdIs1Fa
Received: by kanga.kvack.org (Postfix)
	id 1AA006B05B0; Mon, 28 Dec 2026 18:54:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 15B446B05B2; Mon, 28 Dec 2026 18:54:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 047DC6B05B3; Mon, 28 Dec 2026 18:54:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id CEBEE6B05B0
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 18:54:48 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 3F547A0752
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 23:54:48 +0000 (UTC)
X-FDA: 85595049456.13.4AE3EB5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id 4B00420013
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 23:54:45 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fqdIs1Fa;
	spf=pass (imf31.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798502085;
	b=Z6eNOJkntaSVc1g5q58v5OTznGRcLrtwS0uHXCuAoJYtmSTkvaGU8IgWQVeq/DlUb53O6F
	8/AImDS/76vHaIA3qFeKPxqdtHkCPCMNYBZ/cCwF9zhHoyKpRXRKDFkMajvx0yIpFfoCDN
	Frwq6aqxOCIzwjwqpGMyp9FkTOXRGzo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798502085;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=L9vAWcUO9OMqw8twyGFn0AkUZ4vmL8eVNKvi4rBFunY=;
	b=DJMyAMtN9gHFAwh3+ZGT63XODbX787B/iAJmtB+UiJRs8X0d9K4vZn5EtX+8DKPzsVEBCz
	iXDKjqiByPaV5KJL7DU2ObPpBJIvzJod2wvNykdbe9Eiyrp4LiRV3sdapHxl+jMuD6R7Gq
	n0TfX0jUukE37aLre4FkrtlaIC3Kx5U=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fqdIs1Fa;
	spf=pass (imf31.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 27C86444DF
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 23:54:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E1E51F00AE9
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 23:54:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798502084;
	bh=L9vAWcUO9OMqw8twyGFn0AkUZ4vmL8eVNKvi4rBFunY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=fqdIs1FaU28DwWgE3OVHZ/hsmNyReIA4evQql36di8DCQT/J0eb1Q2v/MrJY+ZIW6
	 t7h3snsXl+XD5LKfD9daYKDTma+QkgiwxvUhPBoitNhO9haVJAPoEpm6cVFLrHB4/b
	 Vz4UzTbN2NUD+0X4zYYa6tKud/Fwim4yDAkEl0S7uBk5cP+GZC4K2m6nWIfumMtAAR
	 5VwSbY2mTQfnempbPkIK3beXURTVmW6TUf+3ZPo0AGDvwf+EGISg6H1vmhfMIuHtXn
	 0KoM8xtrDj7ZBo+Mf1pabw0THoXCUtUMo/kb6VJcATfqNk4lzCfw0akO6OPGbASCEa
	 jDE00uphQupDQ==
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-95270c9b52eso640621085a.0
        for <linux-mm@kvack.org>; Mon, 28 Dec 2026 15:54:43 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGn6LIsBuIQ27gbP7RrbznkgSDXN7V8DMwI11YakNB1vr8bp9QG9KGIlNyipOKY6jHdo51GzJB3jw==@kvack.org
X-Gm-Message-State: AB4q+uGK4w5iH5xe5YBijLBMbvJkQQdssuoIiuYj8uxadawm+7aSZ+Ow
	xqD5tjt37wpgZ34FzybmLH0abyl/C7tUEOZOHcwu2L6ALhJ5N5rbIYd7cI27kGhLx0TmukKlmdC
	I/thQ74LpSEdsKQb/3gqvys9jSuDTOzw=
X-Received: by 2002:a05:620a:f03:b0:93e:c12c:f147 with SMTP id
 af79cd13be357-9562c0043f2mr4030335585a.81.1798502083354; Mon, 28 Dec 2026
 15:54:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261227122107.169580-1-matthias.goergens@gmail.com>
 <20261227122107.169580-2-matthias.goergens@gmail.com> <CAGsJ_4x4C3fZjPFKfecu+MRwJkJ2S4X3k8TLu3Qqgdq7Dj2f8Q@mail.gmail.com>
In-Reply-To: <CAGsJ_4x4C3fZjPFKfecu+MRwJkJ2S4X3k8TLu3Qqgdq7Dj2f8Q@mail.gmail.com>
From: Barry Song <baohua@kernel.org>
Date: Tue, 29 Dec 2026 07:54:32 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4zezi+HyztTteNKD=AarNYVTPe+wdUwmy+1Gohzu=GNPg@mail.gmail.com>
X-Gm-Features: Aa3M54p18rLdFV3qgTgPTx_PKr8ywIOh2aPrGWR-nn_bkizHiziLwvxwpX9qk68
Message-ID: <CAGsJ_4zezi+HyztTteNKD=AarNYVTPe+wdUwmy+1Gohzu=GNPg@mail.gmail.com>
Subject: Re: [PATCH 1/3] mm/vmscan: wait for a contended rmap lock before
 giving up on reclaim
To: Matthias Goergens <matthias.goergens@gmail.com>
Cc: akpm@linux-foundation.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, David Hildenbrand <david@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
	Lance Yang <lance.yang@linux.dev>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Kairui Song <kasong@tencent.com>, 
	Axel Rasmussen <axelrasmussen@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Minchan Kim <minchan@kernel.org>, 
	Oleksandr Natalenko <oleksandr@natalenko.name>, Brian Geffon <bgeffon@google.com>, 
	Steven Barrett <steven@liquorix.net>, Suleiman Souhlal <suleiman@google.com>, Yu Zhao <yuzhao@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 4B00420013
X-Stat-Signature: jzkecmrkoje4ctphg941dw3aodtuko13
X-Spam-Status: No, score=-6.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798502085-443877
X-HE-Meta: U2FsdGVkX1+/AGbLjNMzqMchLkQAJfFvzfLlmJtAdLeeYY6+NXqNxHr9Qowvl5L1SIQW5pa/tjsSjwu+fk5KX54MLlrZpCd6u2JElaYbk8ZItyoQJ20wbB+Pz2DC61Ux0VOv64+cL4e7ftmkkTZgJlec2KVXDpRY9j6kNTe876HGPUJ5DOvg9xm1dEiPl5mtPBf/giO7NMpXrJg45yhw6lSSQATICvJwv2MnyAOOqZaZo7wKEwLyOMVSvoHrwQ964zlerR/rhJ6HmN2ezthRx1fi6ReZXKQFu7XVEqbXkmU6CRnUIyjoreHTVH85mBbJ0cHUWGNdPnYlE+KQ5Eq6wef92yYyM/bpT6zFC8cabbItlrDoGJREqZT/87NTBuE47I/D5FTqnyA7KdnpmTYF5MeaUA643wV6xkO4vKbVmEtg/fWCDpQrvse5I4k21KZehnKMaHOBkZOSM2+B6zrFch9SK1V6Cnp/fVLKLeVYZqO78VFYFz1Z78lDI9KVMCNfuCmoi8FQMLZ5nBhWWtSHArcz/0SKhTJ+fpmRgILJWhXQYKdT9CL1TOuRSfwzMXe2TTIL6eTgpTdARtTFSKrn3mfeNyrhP7E8zOjmuSJu2NMvj6OlRJD4fY6VnqtFGIV5+0u4yEa00KDLtjBx0opIK+9AWMlL5kqZgmpZ49h/MbcLCwYOIOkRYLQY9z8Oh+cl6V8G/yHLTxdiOLNKirHqbSpdglXlxh1pIEQ8k1YQfLoVv2C37+5AnFfShnfWAiCu5EGUVu1bYfOUXfhfTBl4q8P4K9gOcColTk+6OTKF2WM5NHwzZmrSpIJPYRMugZD+rw8SICHpIzF1DRb9SYjQYcxp6V7NbQ2T18JQ5uCxZe8fJBJmXWKnEGKgQ830BsRXMi2RaIwzrA0yIEn7L/HN9EQiFR9SgPWVOCTVXoJxOD4RjaJKC63ImsdT6RAE8JzkamPwiVMK6jd05ZxSzzs
 4Qm461q8
 QyNpMIFYnatpYGTn/Hd+O9FU9gHfnEu2vpYNiQpsRJ868AuR0jrnjahBHPSfoWkclknd5a2SaIqGR7mJMY5LZQV5Yrawobl1mg9EJEaKc7Qzn6UkoRHYiCQ2QhPusT6R/r1v3gVj33FOhUS/Sc0i4O096gM49rVm6kTkHq6YTLwqoGBy3s8nar4b+WHe1IzN5axW4CsOyIp0vCIT17j0PX93ZI8xBBsfCUlHQtezF0rlmIC5pEqp9tOcP1tlEYvIh36KVyycxOxTjLooavwyUHUYq8yJjPSzq6553E+mmlKU96XZFwRbu4nf3s2bqxp95thWvFy0gz24iHju/ERmQ8lwva4eCPR7n2He4poOomyZAm7LDP3ujAvfpirWMsIoj4Slm2xDvAyZtl9aR8FkvASg0t1/J8Np3Stx+XlEr4wvMd70mp7Ts/Iz5pIb7dFD4pLxyC09f618Z/S11t0ZWltWQRucyPTMurvPqVB8C5Ot/W10/WEksET6IA2sMwLm8+eaudEbh9yjoDZgK37DgTd4qgb++IopoyC3UT4KkkUQ4/aSv/b0NIFCpeu1A8hAbzm2sRP89nH3EgnIDKkWeLb0guehzLYfCuoTXNmq1CbhNCuM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 6:23=E2=80=AFAM Barry Song <baohua@kernel.org> wrot=
e:
[...]
>
> Could you provide more details about the kernel version you tested,
> whether you used CLRU or MGLRU, and whether almost all reclaimable
> folios were subject to rmap lock contention?

Sorry, I missed your cover letter. This is exactly the extreme case
I was referring to, which seems very unlikely in real-world workloads.

Nevertheless, it is indeed a problem from a correctness perspective,
and I suspect it would be even more problematic with CLRU?

However, the fix might introduce a regression in workloads where rmap
lock contention is rare and we would rather skip contended folios
and quickly reclaim other folios. On the other hand, adding a counter
to detect whether reclaim is stalled due to rmap lock contention
seems like overengineering.

Could we wait for the rmap lock only at sc->priority =3D=3D 0?
This would address two concerns, at least to some extent:

1. Unnecessarily blocking on the rmap lock at priorities 2 and 1.
2. The potential impact on kswapd, as pointed out by Sashiko.

Would priority 0 alone be sufficient to fix the issue you reproduced?

Thanks,
Barry

