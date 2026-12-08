Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B1E54606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 18:38:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=otTqeCrA
Received: by kanga.kvack.org (Postfix)
	id 7C0E66B05B1; Tue,  8 Dec 2026 13:38:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 771746B05B2; Tue,  8 Dec 2026 13:38:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 660126B05B3; Tue,  8 Dec 2026 13:38:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 3A9996B05B1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 13:38:50 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id C69081A01A3
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 18:38:49 +0000 (UTC)
X-FDA: 85521677178.07.4FD15C9
Received: from mta1.migadu.com (out-125.mta1.migadu.com [95.215.58.125])
	by imf20.hostedemail.com (Postfix) with ESMTP id EFA611C0010
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 18:38:45 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=otTqeCrA;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf20.hostedemail.com: domain of usama.arif@linux.dev designates 95.215.58.125 as permitted sender) smtp.mailfrom=usama.arif@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796755128;
	b=T5eCX3daN+S3tbH6CqE2zmWH24kDzSGSX3RGvKu2Y06nWxFBqlWZSzDQzwIyA2QofDlPC3
	0yZrk9Vsw1MWcCZEl23dxqae4aXDIQmfO7vC54Uvjnx6t1XmjCfqsXYnF2Ux4j9szbQD7s
	ZLGZ+3xo2FGBrs6uOTgBqRjJQSAQD3I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796755128;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yac65avu5UzgIg6+qs1seK4JmzwAdLoduO93r8+uRso=;
	b=fHGXbxVwfwDsUCOoBBRY/4JaPWbrnys1OVLnkN+MeUTSI3/7Cvs5SwVbjUR8WF7+V4xCjy
	7iuzGNlwOEiJz8J4MmSdCkN1CGWJ5xaGoUaF2cvrZ4BftAmvbhUroRKgLVNQtFSaUUUNcQ
	Jerswc9YGsGXxAZaLZ03wblIdWPkNSg=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=otTqeCrA;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf20.hostedemail.com: domain of usama.arif@linux.dev designates 95.215.58.125 as permitted sender) smtp.mailfrom=usama.arif@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=olmDU2zk5cBFBYbRmWqlP187b3FAaGIbrX1KHi/Hhlw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796755122; v=1; x=1797359922;
 b=otTqeCrAsUHYax28ULo+mDueS4UuWP0Ns/K1IjJ3O+uKyAnSMlY9DNJJRHGFTuyukJ6MIl06
 OWXv6T/CdVs+1Qyke+dHhXvHMmgyx3TL2yicO8tgj+2RdNN1GqD7u5Ic9zbigmuPHdNQwgmdTp8
 k4VdreXjWED/5HMJVCU3ufE8=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id d8bc69b3f7464fe0;
	Tue, 08 Dec 2026 18:38:42 +0000
X-Mizu-Trace-ID: d8bc69b3f7464fe0
X-Migadu-Flow: FLOW_OUT
Message-ID: <cf1b8697-4a6f-45f3-8b44-e2b56f0887dd@linux.dev>
Date: Tue, 8 Dec 2026 18:38:40 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm, swap: prefer nonfull clusters when zswap is enabled
To: Nhat Pham <nphamcs@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, chrisl@kernel.org,
 kasong@tencent.com, shikemeng@huaweicloud.com, baoquan.he@linux.dev,
 baohua@kernel.org, youngjun.park@lge.com, alex@ghiti.fr, hannes@cmpxchg.org,
 yosry@kernel.org, chengming.zhou@linux.dev, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
References: <20261207210723.703678-1-usama.arif@linux.dev>
 <CAKEwX=MWn_tE+mCkedWfr6wcaiT97supip5PV_YKsZ7GzvH4sA@mail.gmail.com>
 <CAKEwX=P+TKOw8nm2BY7zR-uEfa3AWkUNmg8EpjDk_Uper=_5UQ@mail.gmail.com>
 <8b5fedbe-1c38-45ed-acc4-255b5c7f68ca@linux.dev>
 <CAKEwX=PHyL16_ZVbozH6vcQpdqP-J2T0wUaNjhifEHq6H0qVkQ@mail.gmail.com>
Content-Language: en-US
From: Usama Arif <usama.arif@linux.dev>
In-Reply-To: <CAKEwX=PHyL16_ZVbozH6vcQpdqP-J2T0wUaNjhifEHq6H0qVkQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: ns6xrso51spqy3j7yi1a57cpjypwx4fj
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: EFA611C0010
X-HE-Tag: 1796755125-519597
X-HE-Meta: U2FsdGVkX18qVBPnQvlA/+GeFFr3Eh7XyDgEpfUNlX4/fnJ1v7FNkFFc++rT+ZtII/RA1GrsaPkJ9mC5n+x9I7QKX8JlDY92eDVy1Ld7rI1UxP4INanjm8NFOIWixM6xIY3QlKXokuHLGQpZv/2ZYogX6N9BBdlL8KvqaNm50wjeKKR2r83JSoHLB46iFlWfoX5n6ZzhT6A2qFSpv11cAsUkOeSgpVYRJQnuNFQgPe4rKN9zUW/86iMdTdBzo9UGgqKWATfXMhKokoh0YQSkwbbulwTmZxgQbsrAannmMeEPeZp/TbFWCxTJxNC8iAqCvhdKCklRZNQ1E2VTOejgtaqzsasf/Q78t2lf0rVPbZPKk6gJXUqqwkHX4Dnhk5xaz/Vps4AjOJourbyzgJMlrk/MNkB0DPQWq1s2PNHjHhiSWyPmqequ3UG+HbVzx7ofk3a6DUD/t6RwWZoZ/wzwLSTVIj6X9AJo48eZfEomBk7NwHx1l8roA9Hpsmp1AGvvM78LAgVB+ZGA3hGrTR4xmwziS+dvuFibBzdsPyrrbRo7tT70Sd6Iope/rpJEhwPxqg/KyeFW+hrEoHAkvR8VvOI8EIRjzdU/2rw1RxhVxQ4vWSlT7VHKE/PYySbNz4x3kx3OZe+5wN2QACvdB4UEF5XuFhu6RVBkm2913fseySVpbXEsersfp4VSI7tIIYuOvnzkjgdnOanD8OgSh8sjkSLFkLfPPyXnnTXGaz4V4GbCJk7us8JAoHxbUMhxcpeqrjJnz5++FZ5K7hOojpsQU9FoRVL69D02bWVaS01tB4RHtjXtYoEqLFEIZP1UBoicKHcH/4DlY/uwLuBu6iRc7pIXrNCK0BPHdSTTeoS+n1WL4Lybt/t+70I5QGr5gP23mSdZXNy2akX4t9Pp1uURmW3n+waoltr1TenxZVxpUdTSsXsRlSS7BYob4Y+TpwB8SCbvlBtxsfZTODoe5S8
 q7xuzbc+
 Wh99RPAMZa5wsmtYJ+fVVuxm2equbmQRSyfOLWfBwV3LzFZ2+rG8K+tkpcT1HELmmTW+8Hcvegz2DoXcePIuozPTZLP0NLVkF24KfMKpNdCrMFKEZjt5lymQCvijZuyi2O46rEFjRyYoQnd3bFCN/0KJhazGkGsJG8hOLOPOCrnB52Ls2Dt5rcoJMCzaIqA2V0wBDqD/w1pRdeo3zsH4YV1Dgs3iGWAt0aKdAf1I04OBGNOv2UPvFJ7mMioAEEhSN3oRcA8xnzNL08C3PLYYbyrEmRF1506Ec0GE9joHxn6+4PP+aoB6ipq321n3CAyKlwYmJF/Mb0QiUQ/iCzHwvl92/bUD6Wj0rIL0Pg7saR35OIvAOB2JAKXtvt5p0E8PCB7fvt5H8a7+3PAuGal06in+VKMqgXQHrKfUbR3yxC9kF2tM2mveXtQOmt5N5apL5Pl2kSZ3eVYNQ1xP/W8aCtL1lyJFwHJ5WxrqBkpnKRwPF3XXq1ovYCs51B8d4+nAATUJrV1S/T5TT0RcMkbL1mQ5pm6b2NCnjgshGL3pRhVnJywZi+y0r7vNPbQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 08/12/2026 09:58, Nhat Pham wrote:
> On Tue, Dec 8, 2026 at 8:54 PM Usama Arif <usama.arif@linux.dev> wrote:
>>
>>
>>
>> On 08/12/2026 02:13, Nhat Pham wrote:
>>> On Tue, Dec 8, 2026 at 5:04 PM Nhat Pham <nphamcs@gmail.com> wrote:
>>>>
>>>> On Tue, Dec 8, 2026 at 4:07 AM Usama Arif <usama.arif@linux.dev> wrote:
>>>>>
>>>>> Commit 2ec6ad932675 ("mm, swap: only prefer nonfull clusters on
>>>>> synchronous devices") made the allocator take free clusters before
>>>>> nonfull ones on non-synchronous devices, so that the slots of a reclaim
>>>>> batch are contiguous and their writes can be merged.
>>>>>
>>>>> With zswap, swapout normally doesn't write to the device, so there is
>>>>> nothing to merge. But slots still pin metadata: a cluster keeps its
>>>>> swap and memcg tables until all 512 of its slots are free, and the
>>>>> zswap xarray needs a node for every 64-slot range with an entry.
>>>>> Preferring free clusters spreads long-lived entries across the device,
>>>>> so the metadata grows with the device size rather than with the amount
>>>>> of swapped memory.
>>>>>
>>>>> On a Meta production host with a 256G swapfile behind zswap, replaying
>>>>> two hours of swap slot allocations and frees with free-first populates
>>>>> more than twice as many clusters as nonfull-first, ~180M of extra
>>>>> metadata, and it is still taking fresh clusters at the end. Left
>>>>> running, it would populate the whole swapfile, for 640M of swap tables
>>>>> alone.
>>>>>
>>>>> Let's treat zswap like a synchronous device and fill nonfull clusters
>>>>> first when it is enabled. Discard devices keep spreading their writes.
>>>>> The cost is that pages zswap still sends to the device, on a rejected
>>>>> store or on writeback, may merge less well.
>>>>
>>>> Guess who predicted we would need this? ;)
>>>>
>>>> https://lore.kernel.org/all/CAKEwX=ML2oK4+8aaz89GFNgq=AwmEdXusG_EtkDNY8cbLbGtAw@mail.gmail.com/
>>>>
>>>>>
>>>>> In a VM with a 768M swapfile and a mix of short- and long-lived swap
>>>>> entries, free-first ends up with all 384 clusters populated; with this
>>>>> patch, 129 are, against the 122 needed.
>>>>>
>>>>> zswap_is_enabled() can change at runtime, so evaluate the policy once
>>>>> per allocation attempt. Otherwise, a toggle between the two checks in
>>>>> cluster_alloc_swap_entry() could skip the free list entirely.
>>>>> ---
>>>>>  mm/swapfile.c | 21 +++++++++++++++------
>>>>>  1 file changed, 15 insertions(+), 6 deletions(-)
>>>>
>>>> Reviewed-by: Nhat Pham <nphamcs@gmail.com>
>>>
>>> Aaaactuallly, on second thought.
>>>
>>> Say we have a system where some tenants use disk swap and some tenants
>>> use zswap, relying on cgroup control to select the backend (so
>>> zswap_is_enabled() == true).
>>>
>>> Would we disable Alex's optimization for the disk swap tenants? Do we want that?
>>
>>
>> They would lose it, yes. I looked at a per-cgroup check, but I don't
>> think it buys the disk tenants much.
>>
>> The policy only matters when a CPU picks its next cluster, and that
>> cluster is then shared by every cgroup reclaiming on that CPU. With
>> both kinds of tenants active, a disk tenant's batch still lands in
>> whatever cluster the last zswap tenant picked, holes and all, and the
>> zswap tenants' long-lived entries still strand the free clusters the
>> disk tenants took. A folio-based check makes the outcome depend on who
>> happened to need the next cluster, and adds a memcg hierarchy walk to
>> the allocator for that which I have seen to be costly in other places.
> 
> Hmmm I would think there is some degree of per-reclaim-batch (which
> will belongs to the same cgroup, i.e same swap backend)
> CPU-stickiness, no? Otherwise Alex's optimization wouldn't work in the
> first place...
> 
> 
>>
>> The disk tenants also don't end up worse off than before: from
>> 9a42aed48421 until Alex's fix, every device without discard was
>> nonfull-first, so on these systems this keeps what 6.18-7.3 did.
> 
> Yeah it's no worse off than before Alex's fix. Would be nice if we can
> get best of both worlds though :)
> 


You are right, a reclaim batch comes from one cgroup, so
the cgroup that fills the current cluster usually picks the next one
too.
The check only runs when a CPU needs a new cluster, not for every slot.
And zswap_store() already walks the hierarchy for every folio in
obj_cgroup_may_zswap().


I will send a v2 doing what you suggested.

>>
>>>
>>> I wonder if it's worth it to do a per-cgroup check here? We already
>>> passed the folio to cluster_alloc_swap_entry(), so we might be able to
>>> do some best-effort check here?
>>>
>>> (This is indeed getting really annoying to fix without vswap lol).
>>
>> The mixed case is what vswap fixes properly, since zswap entries would
>> no longer take physical slots at all. It is the proper fix for this
>> problem and I feel something we really need for swap overall.
> 
> Yeah no arguments from my end :) The core of the issues is really just
> the weird coupling of backends which have completely different optimal
> allocation strategies. Vswap (assuming we set it up right) just solves
> it at the root of the problem...

Completely agree!



