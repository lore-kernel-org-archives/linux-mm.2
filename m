Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3823D606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 04:59:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W1AVEb74
Received: by kanga.kvack.org (Postfix)
	id F16206B0617; Tue,  1 Dec 2026 23:59:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E77F66B0620; Tue,  1 Dec 2026 23:59:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DB51A6B0625; Tue,  1 Dec 2026 23:59:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 6F84D6B0617
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 23:59:21 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id ED44CC016C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:59:20 +0000 (UTC)
X-FDA: 85497839280.24.32A38F2
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf13.hostedemail.com (Postfix) with ESMTP id 185C520002
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:59:18 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=W1AVEb74;
	spf=pass (imf13.hostedemail.com: domain of yosry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796187559;
	b=2EMe1p8hHo0V/ZKvrzFI9hAjgdE7FtN5OH0GDbECLMPZloeLlt+Wmh7vFFGaSFgw4PWPFZ
	RzMGMfPK0V3edFOb0Posec8Yovzw3cnoywxioakgP80N0W1+G9AWf6d4IHs/YpnGJI6g70
	F+BTnDlxlj2dpokNvSoC2NhTZYTR/zo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796187559;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=psu4jehkK8GcplfUd8PTIFzS11noXmWXL0WbgB0+uQs=;
	b=qvriqz91Z4oVNHO3YU84/SzrAYEkaGGUT3SJYl2m+j0yp10t82riqYHXN6XSJ9EGiyJJ8s
	ftD8EfwWyUUrc+yGBP4fCuS7Q4vO8IBCujHAe23vxJ3jj4rMXtq2sGlh9UxQY86cN7Ounz
	EcAwpBZZ5H1IZF+w0coC3iF/Yi8eEak=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=W1AVEb74;
	spf=pass (imf13.hostedemail.com: domain of yosry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9554F60D67
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:59:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4933E1F0092F
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:59:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796187558;
	bh=psu4jehkK8GcplfUd8PTIFzS11noXmWXL0WbgB0+uQs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=W1AVEb74fAqTzU9+VE4nC8U7wXk0U3bex9KU6bU1opF8quNA3XBfo282ePUIRdbBE
	 BAySvtFTyoEVPQidPN3s8Ajny19RD5DtIJAiVdabmvAhAoMZhFRL03HGYDtN31r5xP
	 /gFtVCeN5MIdI1TX0WZ+cpsJn/6PtxJGwzOIPvoygKgqQg4d7fmhgJI8374cykigZi
	 aZFajuXh0dX9S0jOHOpnb2G5KlWy+gwow/v6s2ovNqmLyf9rC/yqLa+wFMzVm71SXx
	 9/kwieyUxpzJDVxjq7xyTQGqAujdc7ytPwwkv8Fxkm+V9XDkS+P2I8nZ3c8oB/C+mf
	 Q7RcHmVQKq3JQ==
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c4322d310e7so1153940366b.0
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 20:59:18 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHUav66wPMPPt4k5Dmx9BZGF2JpXTIb5bzBj5XHtreE9s4ek+zDQl4dHLFBhRv/qMgBtEl862eDGA==@kvack.org
X-Gm-Message-State: APuU4Z8q+TzbzZhSquYEL9OhxpHNrnkYssDVXzSdn5F8MsbOmql0CFiS
	bqBn7PPfWY0HV9Lc5Sx0diw152PvZ9jz2/1rH6QpiHn5Twr1t5gJ0vNNj8t+LRogNzU0/KZaZpX
	zr+wnqhW+NVR30jDRooIb0TH0mfJNhSE=
X-Received: by 2002:a17:906:994f:b0:c4c:eb16:b567 with SMTP id
 a640c23a62f3a-c513aac2425mr2300856066b.19.1796187557233; Tue, 01 Dec 2026
 20:59:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201175729.790028-1-alex@ghiti.fr> <CAO9r8zNR+SGOEvLN6d6y7BHeK-MjzJxXqkSVV4UkAUwqo1ZbvQ@mail.gmail.com>
 <CAKEwX=PmXNgxfaKSGD8NvpMx68pyvH5HU6cTKRKFXZh8nK6Yuw@mail.gmail.com>
 <CAO9r8zPqGhpkwXaWj4Odxf0Pd4aLpMEyctnGqYLerVbyjHU6LQ@mail.gmail.com> <CAKEwX=PPfqKKDFUPSoxEqnbjywCJzXdNzUS8HcC7PgYVsHtM7g@mail.gmail.com>
In-Reply-To: <CAKEwX=PPfqKKDFUPSoxEqnbjywCJzXdNzUS8HcC7PgYVsHtM7g@mail.gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Tue, 1 Dec 2026 20:59:05 -0800
X-Gmail-Original-Message-ID: <CAO9r8zND4+r5WhixfvSfdYQ51GX+2m0G6E=e8Xf1nivvr91woQ@mail.gmail.com>
X-Gm-Features: Aa3M54rUap2NYe4sqSNXVg39OgkAOfAP-CCs7-Mq_skikFn67rWdhSjHY_QfI5s
Message-ID: <CAO9r8zND4+r5WhixfvSfdYQ51GX+2m0G6E=e8Xf1nivvr91woQ@mail.gmail.com>
Subject: Re: [PATCH v5 0/3] mm: fix workingset refaults in the zswap writeback path
To: Nhat Pham <nphamcs@gmail.com>
Cc: Alexandre Ghiti <alex@ghiti.fr>, Johannes Weiner <hannes@cmpxchg.org>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Chris Li <chrisl@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
	Youngjun Park <youngjun.park@lge.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Joonsoo Kim <iamjoonsoo.kim@lge.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 185C520002
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: 74de16yzj3gf1sa4wabw3z75oepu6s6w
X-HE-Tag: 1796187558-862195
X-HE-Meta: U2FsdGVkX18bphN2EuQ1XhLEHeOMZmxmuAwLz98BjgxUb6FVzZ06j/+AsZ/Geui6/m8rDbNT50K6pHEmJCMGlwjjsFsz2dgDnONKvnObzKFvJVRKqNlAgrccgUxqd9Kf6tfzZApZZmEV6Gl7FMLsR8rioWhDjZt5Vj2nUfpH3EZGi2HOKO9EsxHhS4mjIQBlL31OrHi/doZuy7uv6wqrtVqCzL8Z6U7h9ESRGiXr27NCAcJurpQTtZ/8gt4DCbZnE0MnU/WXdeCIBVtzITjzBULldLose76Ng2ouO+0c2slE9EAIMLG5qm0OwWLGjpZfPncWdnD6blndvlyZwoa9upKOlYwsoe79arYQV22VjWfLm4J9m5qs4T9tgXn2LphqCm8GY4KRs5j2vhcPDI0feLw8HEeG/yzs7GUZPq0+X32ojTMD7ZB1GHGv/Wdu8xh8azbQVCz4f3Jsv6EbEhDQUYk461Y295mI8p7QLvs0TRGuY4p1nM1XoZ4W5q0Mg/oOwPLm858v17ewvzQk6bGXdx0ehqDT/KuyFCoccmtdEL6O0DPSswJ/1VK0IOTur3z7xMv7dkQt9b7H1VWwQIKIUSfaO8RAS5rcybKVF5WWQ9af1BfvJsp6YuxjSeRUlSaDReThiqNIrTncdfqiG1JNxNC7T+1psh08lnj+UAFZ8gA38usMQt1xxE7BBJMuHTVtzcMvu6hfLeb+OfWvoXJ67WJS6WBpqtSdMmzGoKr6Z89mD1jqW/ObanwG+LVLVsc3e27KmX84kR1xv6wsysv0p0mI4r9dDsX3YWJBdgByrhWcilAlZ62JAix2/rgBo6Hg+H+hdPVNcx9uZXaojfbf5+UBfVU5k117VwNV5VAv29sRabV40yTFq5MOW/VBt2d3gUcTQy4OSwWPtBcvEFWQs1vP75IbdyPtW6zx3Z/gZGRl4uYG92uQVpG5HwWTzuFa+eJgZdHllBfXsxPa15o
 5s0/voyW
 xTNZM2oxd9S+DsdQwv7yN3Deqo4z1+svdSQEAYz70IwzOGJoFmIOikTEPo4DNRgp1fQZ0+wZVHihQ1uWksIc8czxp5XRJP2sCuxybCO33qAHRxLzIuQZhMxNcSsQGluYn77yW1WX0jOo58jjedU+v6WN+rlPYBqwmyGSFirld23t3tPIbs66S/f3s0dTBWXydBy8agDRiWl3LGbTDNp1pb8NWSr51YAlg1yjW0YrZUu5Z7Wo2OET7HREZlR5QkndcbovwOlqGbPRnokCM3+P6jYpIpRNO/JdnCYEvoQXZCRNlTXy2/L1CFlRjJoCYy2jn0hofScxgelGPdXaijzTG2Ww+qBV1fA6Pwv4b+qEmUiFSEMxLBjJab2pcGa51y+o43gQyhJqRMTE2JdMl0a9DkVjE8ZLlGPnzsvrOffSBIROC9rpIEnC5+DuboRcd5cXUpXpAalocTDgQfkn8S4Cjk714FeVfMnswu1okWjpuy+vChsizsO8zwASRRQdw628LLHh9ZVGvFSZt+07s3VHsblYuZYjm74fa4J6TiUGj2xXG9FQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 8:40=E2=80=AFPM Nhat Pham <nphamcs@gmail.com> wrote:
>
> On Tue, Dec 1, 2026 at 9:33=E2=80=AFPM Yosry Ahmed <yosry@kernel.org> wro=
te:
> >
> > On Tue, Dec 1, 2026 at 7:33=E2=80=AFPM Nhat Pham <nphamcs@gmail.com> wr=
ote:
> > >
> > > On Tue, Dec 1, 2026 at 11:17=E2=80=AFAM Yosry Ahmed <yosry@kernel.org=
> wrote:
> > > >
> > > > On Tue, Dec 1, 2026 at 9:57=E2=80=AFAM Alexandre Ghiti <alex@ghiti.=
fr> wrote:
> > > > >
> > > > > When an anonymous folio is reclaimed, workingset_eviction() store=
s a
> > > > > "shadow" (the eviction cookie) in the swap slot so that a later s=
wap-in
> > > > > can be recognised as a refault and, if the refault distance is sh=
ort
> > > > > enough, the page can be re-activated. This is how anon workingset=
/refault
> > > > > detection has worked since commit aae466b0052e ("mm/swap: impleme=
nt
> > > > > workingset detection for anonymous LRU").
> > > > >
> > > > > zswap writeback breaks this in two independent ways:
> > > > >
> > > > >   - Over-count at writeback: the shrinker allocates a buffer foli=
o in the
> > > > >     swap cache, and the allocation path counts that folio as a re=
fault.
> > > > >
> > > > >   - Lost eviction cookie at reclaim: adding the buffer to the swa=
p cache
> > > > >     overwrites the slot's shadow, so the original cookie is lost;=
 when the
> > > > >     buffer folio is finally reclaimed a fresh, inaccurate cookie =
is minted
> > > > >     in its place.
> > > > >
> > > > > This series preserves the shadow within zswap itself, without any=
 new
> > > > > swap-table or swap-slot state. At writeback, instead of erasing t=
he freed
> > > > > zswap entry, the captured shadow is parked in the zswap tree in i=
ts place,
> > > > > so it outlives the writeback buffer folio.
> > > > >
> > > > > Finally, the refault evaluation is moved out of the swap-cache al=
locator
> > > > > into the swap-in callers, so allocating the writeback buffer is n=
o longer
> > > > > miscounted as a refault.
> > > >
> > > > I admittedly did not look at the individual patches yet, but this
> > > > seems to be too invasive. I also wonder how this would interact wit=
h
> > > > incoming vswap and swap tiering work. Seems like it would become a
> > > > generic problem whenever we need to move a page between swap tiers,=
 we
> > > > have to allocate a folio in the swap cache, but we want to keep the
> > > > shadow intact and avoid reactivation.
> > >
> > > Yep. We rely on swap cache as the synchronization point, so
> > > unfortunately it will be a problem for all form of backend transfer
> > > down the line.
> > >
> > > >
> > > > Seems like both problems can be fixed if we can teach the swap cach=
e
> > > > about a folio being added for paths other than swapin? Patch 1 read=
s
> > > > like it does this, but seems like we still need patch 3 to keep the
> > > > shadow alive inside zswap on writeback. I think patch 1 only moved =
the
> > > > refault out of the swap cache but kept allocating a new shadow?
> > > >
> > > > I wonder if both problems can be tackled at once if we handle this
> > > > within the swap cache, and if the implementation would be simpler.
> > >
> > > Porting this solution to vswap kind of gives you the generic solution
> > > that you're interested in.
> > >
> > > In vswap world, we add a per-swap-cluster array for the backend. So
> > > instead of moving the shadow to the zswap tree during writeback, we
> > > will move the shadow to that array instead (and everything else in
> > > this patch series stay the same). That is plenty generic - it will
> > > work for all form of backend transfer mechanisms that rely on swap
> > > cache as the synchronization point.
> > >
> > > (I'm not sure if we'll have enough tags in 32 bit systems though -
> > > might have to add a type field for that setup).
> > >
> > > So basically, this is another reason that you kind of need vswap for
> > > efficient and sound backend transfer :)
> >
> > I agree that vswap provides a better place for this, but I honestly
> > don't like shoving the shadow into the zswap entry in the meantime.
> > Would this be cleaner / more generic if it's done within the
> > swapcache? We can always move it to vswap later as needed.
>
> What do you mean by "within the swap cache"? The swap table slot that
> used to hold the shadow now carries the swap cache folio, so we can't
> really store it there. I guess we can tinker with the folio's fields?
> Not sure if that's cleaner though...

Hmm yeah.. I honestly wonder if we should table this (patch 3
specifically) until vswap lands. More motivation for landing vswap :P

