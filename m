Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7FCF0606A32F
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 02:48:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bLXczadk
Received: by kanga.kvack.org (Postfix)
	id 855BC6B05B0; Mon,  7 Dec 2026 21:48:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 82DF26B05B5; Mon,  7 Dec 2026 21:48:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 742666B05B7; Mon,  7 Dec 2026 21:48:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 3F4A76B05B0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:48:23 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id BDA6340BB0
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:48:22 +0000 (UTC)
X-FDA: 85519282044.03.38F07B4
Received: from mta1.migadu.com (out-40.mta1.migadu.com [95.215.58.40])
	by imf22.hostedemail.com (Postfix) with ESMTP id B7BC4C0003
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:48:20 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=bLXczadk;
	spf=pass (imf22.hostedemail.com: domain of roman.gushchin@linux.dev designates 95.215.58.40 as permitted sender) smtp.mailfrom=roman.gushchin@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796698101;
	b=XMcA/idFLrAbTt96GQN98egHdlk2HgMv8iKQOlQANvwe2rzBuDI33GyLoLEAEHv3z3sDKL
	KeV1aG5Ky9K0kOI38eH/w8B3pU0XBYGmOZb2rwu3kj1G8AD2i8wXIhxgpw7A3LS2KKcDNi
	QuZBlRfiGDxTHGR+gtBBzgwwoTLrN14=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796698101;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OgzA+Wzg8hxSU1nkM8j2RAm0IhJJY67CCmW7Wu3wGeQ=;
	b=fnAVTz/QxKIAE2TDwOWOlzaabWR6GkRqibm0VWcLXRFi+j0FbHAPF5nmfr7bQ+q4WHuhk7
	z8hpUZ3e2tEUS1f6Cl4ceRLUAdq0Op+1fMM0xEdJ6YEvcAEZgoKg1YNFd5eax19cfB0PNb
	jtIFn052aJidpeZsg6KiGS+Lz81t7gU=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=bLXczadk;
	spf=pass (imf22.hostedemail.com: domain of roman.gushchin@linux.dev designates 95.215.58.40 as permitted sender) smtp.mailfrom=roman.gushchin@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=ZkFme9MZMXcQ/t1jQ74lMcaemqTSZBwklM2ePyA4A8s=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796698099; v=1; x=1797302899;
 b=bLXczadkEPJQbJTvJMpPtymWN+9cDgR+CWSq3Mb0Ih3f1Zko6FfB2LtOtJhy9AEfdLNbEU4m
 jRoAu7S1jSl4LlROVAGVqE5GxV6hW24tXD/1/4pffOp3G+ljB9y+wsTvXA6V+s5hAryjQTrwUoN
 hyhMn4hSo+FmoF1Re8yy+GDw=
X-Envelope-To: linux-mm@kvack.org
Received: by mta11.migadu.com with ESMTPS id 4e8af013cb31896c;
	Tue, 08 Dec 2026 02:48:19 +0000
X-Mizu-Trace-ID: 4e8af013cb31896c
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (1.0)
Subject: Re: [PATCH mm-hotfixes v2] mm: memcg: always move nr_pages on reparenting for all zones
From: Roman Gushchin <roman.gushchin@linux.dev>
In-Reply-To: <axdh31IhAVHrPvkS@fedora>
Date: Mon, 7 Dec 2026 18:48:01 -0800
Cc: Harry Yoo <harry@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>,
 Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>,
 Axel Rasmussen <axelrasmussen@google.com>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 David Hildenbrand <david@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Johannes Weiner <hannes@cmpxchg.org>,
 Muchun Song <muchun.song@linux.dev>, kernel-team@meta.com,
 linux-mm@kvack.org, cgroups@vger.kernel.org, stable@vger.kernel.org,
 Chris Down <chris@chrisdown.name>
Message-Id: <94305B24-3670-4AA0-868E-6124A27B9B75@linux.dev>
References: <axdh31IhAVHrPvkS@fedora>
To: Baoquan He <baoquan.he@linux.dev>
X-Mailer: iPad Mail (24B156)
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: B7BC4C0003
X-Rspam-User:
X-Stat-Signature: e7364gxxq57bxscaqpznnsboz7dwarg7
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796698100-115487
X-HE-Meta: U2FsdGVkX1+oIQSVbY+bbgbPBsyYh9tNCVXOkhX8E0oI6R8rgVeXodCEOgyc1ZlorU59aJoPgWqgSjWmnbvfLQe+6qi2BrL7+U4fYpOHp0Z/2VoqP2CAx+7ESjWkNdXfQF/je1YKFyH+wQS7NWqgvSXvBQycKrigY/+l//ntNOIE0YumZChu69LubDw4D7WDHr8RUXPIkwOw4Q8AR6mihT2FB3yE/JLj3DYOGw7Via9fSkSt4TW5wIvZE7IrN/zyJsdaYRzU064XpEsnZJicjRzg++OtNWNzjIMznRACVJoaSdZmaqpO4ErQLDGSZcpG3OQsdm9EQic4CxcMVPcG4b601Bu3DrnNYfVHXuWhref5+PVYCyd561FSRCBcFGW1nDXDkmhBbITxR6dDLbGaT+FXH7dpVwSV2UnqXqPacPUPE73Iki2ssLQLQC+TAF76EaO5e4Pq1pSA0u+FgPqB2TTVuh0Aen4sMZKhEsZ9C5nIVoYUUVe6w04SS2VvgtIPgl/kVXYl3hew5f47gid6XggMvB05RC1u7M6rZkpiA7wrJxM4yu/CTDmovKfwv+w0M0goDjO4sjtRXDzgkxFq1KPswhGn25xIWTdDJuz2gRqHBNMIshdVI7HeKK2YA9PRUl631Z2blxOqmddQ5JwZcsBJy81ipMVXdYYTntqMJ8F2PLWU1BX+RtQs2P/QI2lVk/RwcgLXguFkaQ9Eg80mh7XkOSlTGtZIF+ZjoNXBzHaQkLZn3LtMFHkT8KIt9CPJRd6h5stMOVluOmA9EyA2NizQ5RzMQB3xa9S6A7q5Wivmn2E3U6NZZvWS+RLNGQlJqtinPFsBxNxdqVL0XeBI6dxNB6TvU+34ItRl06/dUdir3FdWhcFtg67HcR5X3uNl+ku/i37AVPRqt8naYjD3EP71DvLEOPxusF//qj4asv4kru9q6473bBmMM2PMP5uunZFwfJ7BYRUYWYcUoc6
 VL2zYrGy
 MmSZJi98S66cogKqHwfQsCktkVWYDsRKjkSclrJXmOegnqVKET1A9zTo+f/TI9tvHfvmLnAU4hCQnfl9guitNI7qmrvpdgJj/SuJORzlw1zHO39QSL13zBSVXHg0gEW4W+JjSClDW3IwUSad3W+cO5Sbsf+nnXav+dfGSlQ9hNU5McT8H3hk7rlVKk3QaMW5SkxUUKU7lNdEjMyUMboR8XFTgfH4fXmUfR2wPKPf8OtBqSNBiTAI1oPFQsXNQRUwr9TGevd5llMi9dFLO/dza+DeHBNttz6IdtZv+WYxVBLnQuhMwatudrN0s4lHn1QDyyKA7tECRaBhDgtrz+epnt8MxDYscl3CZiZRl9fuSWsufM7oLAJd+KL92rJosxCIcSLSNLqHk9+qjJA+M121fI8UQvRChQtTK2lHbukdLK1fcXFuxo/tCuJXmbuvzXbUhsJyPKTNfLyyB4Eb71/fZlJBPBgs6Cm+LSdVNLyH5r2yUCjUEndsFHn6kzzCXzC7ut42guKKNnXkPiy8v5A6qDAyeVIR4+jXjO3Rw0HjHLJmcs/R3/x5kJX8V5O5m8al8TiIBGdfTYUNfWYfasPyRAPXRaoDNkPBNEDQlNt/7eBCV5CGKORUIrUpI4kFy4fXPUzso+wV79lJUa8PmZsMh9dsYCqfFhTIhMZ1/PTlpbCVRp6M=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


> On Dec 7, 2026, at 5:48=E2=80=AFPM, Baoquan He <baoquan.he@linux.dev> wrot=
e:
>=20
> =EF=BB=BFOn 12/07/26 at 10:12pm, Harry Yoo wrote:
>>> On Mon, Dec 07, 2026 at 09:07:25PM +0000, Harry Yoo (Meta) wrote:
>>> When a memcg is dying, commit de4660898b7a ("mm: mglru: fix stale batch
>>> updates after memcg reparenting") made the MGLRU page table walker apply=

>>> its deltas to the first non-dying memcg to make sure they are not lost
>>> on a child memcg whose memory might have been reparented already.
>>>=20
>>> This implies that the parent of a dying memcg may have inconsistent
>>> lrugen->nr_pages[] until the child is reparented. The deltas are applied=

>>> to the parent first, and then the child's folios and nr_pages[] are
>>> moved to the parent at memcg offlining, so the stats become consistent
>>> again.
>>>=20
>>> However, if either 1) MGLRU is turned off or 2) all memory of a zone is
>>> offlined while the child memcg waits for offlining with its deltas
>>> already applied to the parent, nr_pages[] stay inconsistent and will
>>> never recover. This also leads to inconsistent Active/Inactive LRU stats=
.
>>>=20
>>> This shows up as a warning in lru_gen_exit_memcg() when freeing the
>>> child (it triggers even when MGLRU is off) due to a non-zero value
>>> in lrugen->nr_pages[]:
>>>=20
>>>  WARNING: mm/vmscan.c:6223 at lru_gen_exit_memcg+0x2e3/0x3c0, CPU#2: kwo=
rker/2:0/32
>>>  Workqueue: cgroup_free css_free_rwork_fn
>>>  RIP: 0010:lru_gen_exit_memcg+0x2e3/0x3c0
>>>  Call Trace:
>>>   <TASK>
>>>   mem_cgroup_css_free+0xc0/0x190
>>>   css_free_rwork_fn+0x121/0xfa0
>>>   process_one_work+0x98b/0x18b0
>>>   worker_thread+0x4e6/0xdb0
>>>   kthread+0x314/0x3f0
>>>   ret_from_fork+0x5dc/0x770
>>>=20
>>> Split __lru_gen_reparent_memcg() into __lru_gen_reparent_folios() and
>>> __lru_gen_reparent_size(), and add lru_gen_reparent_size() to move only
>>> the sizes. Move nr_pages[] during reparenting even when MGLRU is turned
>>> off at runtime.
>>>=20
>>> As pointed out by Sashiko [1], walk all zones (not just managed ones)
>>> during reparenting. This means __lru_gen_reparent_folios() will now go
>>> through all zones, but the reparenting path should not be frequent
>>> enough for that to matter in practice.
>>>=20
>>> Fixes: de4660898b7a ("mm: mglru: fix stale batch updates after memcg rep=
arenting")
>>> Cc: stable@vger.kernel.org
>>> Link: https://lore.kernel.org/linux-mm/sashiko-outbox-253315@kernel.org [=
1]
>>> Reviewed-by: Chris Down <chris@chrisdown.name>
>>> Tested-by: Chris Down <chris@chrisdown.name>
>>> Acked-by: Kairui Song <kasong@tencent.com>
>>> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
>>> ---
>>> This was found while testing Kairui's MGLRU-FG v8 series. The series did=

>>> not introduce the problem but patch 7 made it much easier to reproduce
>>> the problem as it exposes a new path (folio_mark_accessed()) to the race=
.
>>> ---
>>>=20
>>> Changes in v2:
>>> - Skip gens with zero nr_pages in __lru_gen_reparent_size() (Qi Zheng)
>>> - Walk all zones instead of managed ones only when moving nr_pages[] (Sa=
shiko)
>>>  - I was able to reproduce the issue (quite artificially by inserting
>>>    delays) without disabling MGLRU and confirmed it's fixed by this patc=
h.
>>> - Collect tags (Chris Down, Kairui Song)
>>> - Link to v1: https://patch.msgid.link/20261207-mglru-reparent-fix-v1-1-=
b089a00a960b@kernel.org
>>=20
>> Now Sashiko looks happy, good.
>>=20
>> I'm bit less happy because I feel like I'm overcomplicating the fix to
>> optimize things prematurely.
>=20
> After fighting with Sashiko for a while, I personally feel that we should
> not follow Sashiko's threats and suggestions completely. We need to find a=

> balance between maintainability, readability, and closing every gap to mak=
e
> the code bulletproof in theory. Sometimes, when a scenario is very unlikel=
y
> to happen in practice but closing it would greatly increase code complexit=
y,
> we should have the courage to say no to Sashiko. Personal opinion.

Absolutely agree!

Also I periodically tune sashiko on feedback from maintainers. If nobody obj=
ecting,
there is no signal to improve on. Obviously there is no way *everybody* will=
 be ever
happy with sashiko, because humans disagree on so many things.

I generally think that critical/high deserve at least a comment, while low c=
an be ignored
if irrelevant/low value/not a priority.

Thanks

>=20
>>=20
>> This should do the job.
>> Or did I finally lose my mind?
>>=20
>> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
>> index ec5acc3f8303..5f067a8e7e42 100644
>> --- a/mm/memcontrol.c
>> +++ b/mm/memcontrol.c
>> @@ -313,6 +313,8 @@ static void memcg_reparent_objcgs(struct mem_cgroup *=
memcg)
>>            lru_gen_reparent_memcg(memcg, parent, nid);
>>        } else {
>>            lru_reparent_memcg(memcg, parent, nid);
>> +            /* MGLRU may have left nr_pages[] behind */
>> +            lru_gen_reparent_memcg(memcg, parent, nid);
>>        }
>>=20
>>        objcg =3D __memcg_reparent_objcgs(memcg, parent, nid);
>> diff --git a/mm/vmscan.c b/mm/vmscan.c
>> index a44cdbb30569..26f05db685c9 100644
>> --- a/mm/vmscan.c
>> +++ b/mm/vmscan.c
>> @@ -4772,13 +4772,18 @@ static void __lru_gen_reparent_memcg(struct lruve=
c *child_lruvec, struct lruvec
>>=20
>>    for (gen =3D 0; gen < MAX_NR_GENS; gen++) {
>>        long nr_pages =3D child_lrugen->nr_pages[gen][type][zone];
>> -        int child_lru_active =3D lru_gen_is_active(child_lruvec, gen) ? L=
RU_ACTIVE : 0;
>> -        int parent_lru_active =3D lru_gen_is_active(parent_lruvec, gen) ?=
 LRU_ACTIVE : 0;
>> +        int child_lru_active, parent_lru_active;
>>=20
>>        /* Assuming that child pages are colder than parent pages */
>>        list_splice_tail_init(&child_lrugen->folios[gen][type][zone],
>>                      &parent_lrugen->folios[gen][type][zone]);
>>=20
>> +        if (!nr_pages)
>> +            continue;
>> +
>> +        child_lru_active =3D lru_gen_is_active(child_lruvec, gen) ? LRU_=
ACTIVE : 0;
>> +        parent_lru_active =3D lru_gen_is_active(parent_lruvec, gen) ? LR=
U_ACTIVE : 0;
>> +
>>        WRITE_ONCE(child_lrugen->nr_pages[gen][type][zone], 0);
>>        WRITE_ONCE(parent_lrugen->nr_pages[gen][type][zone],
>>               parent_lrugen->nr_pages[gen][type][zone] + nr_pages);
>> @@ -4800,7 +4805,7 @@ void lru_gen_reparent_memcg(struct mem_cgroup *memc=
g, struct mem_cgroup *parent,
>>    child_lruvec =3D get_lruvec(memcg, nid);
>>    parent_lruvec =3D get_lruvec(parent, nid);
>>=20
>> -    for_each_managed_zone_pgdat(zone, NODE_DATA(nid), zid, MAX_NR_ZONES -=
 1)
>> +    for (zid =3D 0; zid < MAX_NR_ZONES; zid++)
>>        for (type =3D 0; type < ANON_AND_FILE; type++)
>>            __lru_gen_reparent_memcg(child_lruvec, parent_lruvec, zid, typ=
e);
>>=20
>>=20
>> --
>> Cheers,
>> Harry / Hyeonggon

