Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C049E606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 02:35:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kY6339Ts
Received: by kanga.kvack.org (Postfix)
	id 9C0946B05B0; Mon,  7 Dec 2026 21:35:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 996EF6B05B7; Mon,  7 Dec 2026 21:35:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8D4536B05B8; Mon,  7 Dec 2026 21:35:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 5DE7F6B05B0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:35:40 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id DACCA1C466B
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:35:39 +0000 (UTC)
X-FDA: 85519249998.28.8505F12
Received: from mta1.migadu.com (out-196.mta1.migadu.com [95.215.58.196])
	by imf20.hostedemail.com (Postfix) with ESMTP id AB64C1C0004
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:35:37 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=kY6339Ts;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf20.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.196 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796697338;
	b=7RQWsRqvDtkIUfrY6a3KpuN3ddMdCwvbpfOlTLgYItJQrcxjLWeIM2t2X1DsdAZaFnxBvg
	4ZItdFEmWzhN5f3Yfa8o7A2joQ0BzSWZ+StpwCXykScOK5LhIjBeQus62oiS7LrdKeyUsO
	1e7l4RCo+OBJ+JkUY4eH0NTekUvR/TE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796697338;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tbDdJ3CAcVBeqktBYgAWVyI2S8Ys9PI5wXqEPXCQESE=;
	b=uDXX6sp2j/IrVmTleQKWyfRQ91GYAtyhhHjgByJs/InB4SuZQgDQzB9pC7DtjGF4ggM7uo
	JV5wCjYgsYs9WogxiVmBkfGDIoPdiWd2BYbmplyPK+rlf5sbBZBxptxNuvGxHRJFVm2cKG
	VSeELQer0AjMwLp8PkGl+hU3yxyWM0w=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=kY6339Ts;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf20.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.196 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=vnRs9grqSJ2GpPujbmv7Be0gngqB140yuUu8b90jJhM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796697336; v=1; x=1797302136;
 b=kY6339TsboxvOBdjcfTTIVvbnaiccU3BiGKf/zZfmJzwgYFEfjdVxVy6N4lSYnM/111DK5BM
 +ZQxwymhdVxaOtmahndbBdxKiS0evcG1xXyWr1aW37urych7uY7u5HWva5hymwnieRq221uhYnm
 T0H9Fm/vYcS7hbq9frqp6BX8=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id e1b6060bfc3b4a1d;
	Tue, 08 Dec 2026 02:35:28 +0000
X-Mizu-Trace-ID: e1b6060bfc3b4a1d
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH mm-hotfixes v2] mm: memcg: always move nr_pages on
 reparenting for all zones
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <axdh31IhAVHrPvkS@fedora>
Date: Tue, 8 Dec 2026 10:35:09 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Harry Yoo <harry@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Kairui Song <kasong@tencent.com>,
 Barry Song <baohua@kernel.org>,
 Qi Zheng <qi.zheng@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Axel Rasmussen <axelrasmussen@google.com>,
 Yuanchu Xie <yuanchu@google.com>,
 Wei Xu <weixugc@google.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 David Hildenbrand <david@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 kernel-team@meta.com,
 linux-mm@kvack.org,
 cgroups@vger.kernel.org,
 stable@vger.kernel.org,
 Chris Down <chris@chrisdown.name>
Content-Transfer-Encoding: quoted-printable
Message-Id: <7F23A447-9C76-496C-8982-E14AB2A6F3CB@linux.dev>
References: <20261207-mglru-reparent-fix-v2-1-a8bf706f8b62@kernel.org>
 <axctWWujs0DKWQF4@thinkstation> <axdh31IhAVHrPvkS@fedora>
To: Baoquan He <baoquan.he@linux.dev>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: fty3fjznbt3r6pp4gppgs8xn43uqkh5t
X-Rspamd-Queue-Id: AB64C1C0004
X-HE-Tag: 1796697337-525839
X-HE-Meta: U2FsdGVkX18hP+omx2Iwfo+WJi9Xg8hlWg9FVoxAA7D5xtfd/RBJ44z5g0o4PSJWIAYMdtaiotD2zPN8y8hkQ9fZtr5ZeT/G6mV5Wy542O/2vcmXsbon6sF8UbiVUH/X+Y5MoEDsXIrJCFerHjBKnXOQgBniF7fw4ghAx+8dq4yQVQxxz85vQZz9JM2sSWRa7W95eq1KZCreERP+1IP3FLfZNoZiDmKgNIFg1QLOncg4yEWctRf+VNf/+OWkcnwdTzFmFRwXJYOZnl2Lq2nOg/G7aqsL07dRGOrtQypVsiXiuLIuxNTE1YQwUFoG7MtwKu37WB6A9RG5Nr++Ly/vupOn0CQfHGSsCH/nWLWq27SHdfiOvMzEa8NGjJAh+5rqKy3v57NRRcnI38RkVSu6F5Onz9OKNYStHLq8c0+cQSGOZjhEUsHoyhBGwb//rTLjpjzdEbNviO/JIiwnaNKkmP/cvHYJvPE6r9+adc4MJombODNcBZN29NtQOh/Y35As5le/sEuNPWl0YtGXpoAq8VgdAmGZX0EBAARGq9M8Bj6cNxuH4B4x1kI+kSaJF8nEI5JYmjZO7jd9++hKKT9MKIkd95PiORLSqw6bDEvV7lPpkaPQuZzq6xXd1nWAAuIIlnba31hCIVms9rIS0x+ZKfrAQ+ooSpT0Q1JrjHBKZijFSKc1HCyV6k61kEJmDyD9u0YWAOPE6RFV7xYCAPWTXByPUsF56MCCl1XhMQrrU04zbvU8ISMsc2U52RYLmFYIdTL10ikURDFMe+mzbxhXhUrToZ6Gjshms3CSLCaC6JMbXPWkkUfAAK0+hYRIBxNZKPIpTKx5sJ2VU+4VBOG6sKwI32jm/T1d5FlsnclQzmhxKSHIr3rgFIzAB5Kx8nBKI9VtWen5Kpdg4vKMV2ERI7QHdrtOdamTYDZEevrYYQ0aO19wy6bam50O7h/mKzu+9rJBDbF4axsMfLge5nc
 XYD3Ihmc
 VfVbXP+euJgMLiazRE3p8+u9tgv5kGGCfaK05ncKu1KjdC4Zb+ql/45af/gBUVNStx0zjKmPfoepnqUwwSEk0AHmwj3apVjLaAtDqX+yNLK/TqYr4F8k1bNguoi//phBzqW9kLGFpzYmGjxPPkqjexYwOCxFrziFFm0GPGoINiGt8FdBT2JsQvtgt+LyJ+Xz0qcHz8WLCwkjRLwl6j+KB1onIeMpmN1m+TKXgg7s6rnY1DcLQ3ryQAtbc1WDxzXkqU5Ptb48QfU7NRtJ2T9ARiwFqd6yyzkZ3UQieMHAN2ColAShMEy+SpSYZGZQfkA3UykUOvVBgMUfXnprm18u3PoJ7jW/E4quZhB5YUcLfJET5Ko8dzvy2yFQO1U0AtnFEMi6DEy5ThjY8/7VaSBsM986lY/jN/bvVnLvJxqRccEnNHN1J98H8/PX84iAKwmbbDOGyLT7YKlngrZbfjfwvgey9xkSuucee3R7XaWns/Tko/cftalkal5gtBu7M7qD9KfWOo5iaBPi5VbVXysXKFKxqqCphQOnS5hqmFdX0zTvPYz+WFXAFsoYaJ5slSqnGxQ0SOihFMBCTv7tniYe1+C5Bkh1PDgUKKtUpcDUACHHwgaTyNi6YwtOXln0uBkd7cn+utzDLpupekMLFd2Sv0HPLoQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 8, 2026, at 09:48, Baoquan He <baoquan.he@linux.dev> wrote:
>=20
> On 12/07/26 at 10:12pm, Harry Yoo wrote:
>> On Mon, Dec 07, 2026 at 09:07:25PM +0000, Harry Yoo (Meta) wrote:
>>> When a memcg is dying, commit de4660898b7a ("mm: mglru: fix stale =
batch
>>> updates after memcg reparenting") made the MGLRU page table walker =
apply
>>> its deltas to the first non-dying memcg to make sure they are not =
lost
>>> on a child memcg whose memory might have been reparented already.
>>>=20
>>> This implies that the parent of a dying memcg may have inconsistent
>>> lrugen->nr_pages[] until the child is reparented. The deltas are =
applied
>>> to the parent first, and then the child's folios and nr_pages[] are
>>> moved to the parent at memcg offlining, so the stats become =
consistent
>>> again.
>>>=20
>>> However, if either 1) MGLRU is turned off or 2) all memory of a zone =
is
>>> offlined while the child memcg waits for offlining with its deltas
>>> already applied to the parent, nr_pages[] stay inconsistent and will
>>> never recover. This also leads to inconsistent Active/Inactive LRU =
stats.
>>>=20
>>> This shows up as a warning in lru_gen_exit_memcg() when freeing the
>>> child (it triggers even when MGLRU is off) due to a non-zero value
>>> in lrugen->nr_pages[]:
>>>=20
>>>  WARNING: mm/vmscan.c:6223 at lru_gen_exit_memcg+0x2e3/0x3c0, CPU#2: =
kworker/2:0/32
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
>>> Split __lru_gen_reparent_memcg() into __lru_gen_reparent_folios() =
and
>>> __lru_gen_reparent_size(), and add lru_gen_reparent_size() to move =
only
>>> the sizes. Move nr_pages[] during reparenting even when MGLRU is =
turned
>>> off at runtime.
>>>=20
>>> As pointed out by Sashiko [1], walk all zones (not just managed =
ones)
>>> during reparenting. This means __lru_gen_reparent_folios() will now =
go
>>> through all zones, but the reparenting path should not be frequent
>>> enough for that to matter in practice.
>>>=20
>>> Fixes: de4660898b7a ("mm: mglru: fix stale batch updates after memcg =
reparenting")
>>> Cc: stable@vger.kernel.org
>>> Link: =
https://lore.kernel.org/linux-mm/sashiko-outbox-253315@kernel.org [1]
>>> Reviewed-by: Chris Down <chris@chrisdown.name>
>>> Tested-by: Chris Down <chris@chrisdown.name>
>>> Acked-by: Kairui Song <kasong@tencent.com>
>>> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
>>> ---
>>> This was found while testing Kairui's MGLRU-FG v8 series. The series =
did
>>> not introduce the problem but patch 7 made it much easier to =
reproduce
>>> the problem as it exposes a new path (folio_mark_accessed()) to the =
race.
>>> ---
>>>=20
>>> Changes in v2:
>>> - Skip gens with zero nr_pages in __lru_gen_reparent_size() (Qi =
Zheng)
>>> - Walk all zones instead of managed ones only when moving nr_pages[] =
(Sashiko)
>>>  - I was able to reproduce the issue (quite artificially by =
inserting
>>>    delays) without disabling MGLRU and confirmed it's fixed by this =
patch.
>>> - Collect tags (Chris Down, Kairui Song)
>>> - Link to v1: =
https://patch.msgid.link/20261207-mglru-reparent-fix-v1-1-b089a00a960b@ker=
nel.org
>>=20
>> Now Sashiko looks happy, good.
>>=20
>> I'm bit less happy because I feel like I'm overcomplicating the fix =
to
>> optimize things prematurely.
>=20
> After fighting with Sashiko for a while, I personally feel that we =
should
> not follow Sashiko's threats and suggestions completely. We need to =
find a
> balance between maintainability, readability, and closing every gap to =
make
> the code bulletproof in theory. Sometimes, when a scenario is very =
unlikely
> to happen in practice but closing it would greatly increase code =
complexity,
> we should have the courage to say no to Sashiko. Personal opinion.

My personal view is that if this is a frequent path, we should do =
everything
we can to resolve all the race. If it is an uncommon path, I think we =
can loosen
the rules.

Thanks.=

