Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AA059606A681
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 13:54:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oj3auSje
Received: by kanga.kvack.org (Postfix)
	id B57436B05B1; Tue,  8 Dec 2026 08:54:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B08256B05B2; Tue,  8 Dec 2026 08:54:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A1DCB6B05B3; Tue,  8 Dec 2026 08:54:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 801E56B05B1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 08:54:24 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 18C651A0B8B
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 13:54:24 +0000 (UTC)
X-FDA: 85520960448.07.3330FFE
Received: from mta0.migadu.com (out-82.mta0.migadu.com [91.218.175.82])
	by imf09.hostedemail.com (Postfix) with ESMTP id BF607140005
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 13:54:21 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=oj3auSje;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf09.hostedemail.com: domain of usama.arif@linux.dev designates 91.218.175.82 as permitted sender) smtp.mailfrom=usama.arif@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796738062;
	b=AzF7XC5M/b3ugW+EiGbhPCI2TYCRY/uzEP/karlKQVVJAfHu5lFgxvmI1ZodAb6DB8Uypc
	rxcxVb1t2lLzUNOCCtJfupaIy5W0gShI3+nFZfZ5yVi/YOdZoboRgrcR3D/JCKG6+4CwZm
	4qURLP9vwtElTerJJuJBZ08dacnlDuE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796738062;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vY0qbRRgKf5FOgJKdTfld5E+cOmeVkO1AVYObLjMrLY=;
	b=v+7cfLkz9Dg9ggwPlTV6B+9SWWl0s82aiIwDaQ/zfoDRQxBPn036J7mcN+m9XAd5R7/ttN
	amumHHnA7DImiR0HL9TSXca+wNKTXpisRBW0XjBw9XecTKgWLZo9b6hepY7fgtx/b4Q2FZ
	duwjjUpBw/U3mY1H/rvm3nV5SEzOeqM=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=oj3auSje;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf09.hostedemail.com: domain of usama.arif@linux.dev designates 91.218.175.82 as permitted sender) smtp.mailfrom=usama.arif@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=xsNAoFg6l3Pc5GuUz81hPZLDhQScghTVCze4Hy4Zoes=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796738060; v=1; x=1797342860;
 b=oj3auSjeRqc4RcpP0bTCrXGaMDWuMhk0WIXb3Zf2ww/yq+hRWwls5TmF+aRvnKxuva2VNw/u
 2Fs7VgBUB9iCbK2T2p0rZgzj+U40SU1Bs0aRt1kEH13LbTvGRRg6RyCPO4DCrG4Jfifv7X14Pe3
 Lw0bZ7cUhMbnezJ4p+6tO0ag=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 881f54fa9cf711a0;
	Tue, 08 Dec 2026 13:54:19 +0000
X-Mizu-Trace-ID: 881f54fa9cf711a0
X-Migadu-Flow: FLOW_OUT
Message-ID: <8b5fedbe-1c38-45ed-acc4-255b5c7f68ca@linux.dev>
Date: Tue, 8 Dec 2026 13:54:15 +0000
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
Content-Language: en-US
From: Usama Arif <usama.arif@linux.dev>
In-Reply-To: <CAKEwX=P+TKOw8nm2BY7zR-uEfa3AWkUNmg8EpjDk_Uper=_5UQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: BF607140005
X-Stat-Signature: fr36hcyh77gkgoqk7rb58g8pii4z8yqp
X-Rspam-User:
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796738061-873347
X-HE-Meta: U2FsdGVkX1/VKI8vulvM+uoA/hFRyDAJiFG7uwCyJXexsA68SqzxScHtcQM8e6YFFV9BqKuA0Dac8ZnjGV9vOE7t9OjrKmqLMlgGpcu/b4fG+qTKkmdYlcmqD2V8AEq/YRpvLgNFHxGRb3uLAbnSrNj5jIY8qbWxI3phjz37mxOFSYrNpKP7f/Vb3RV7p1IoH4e9Uc5QleCADQkJM3d9ezTj5r54bxL5c0o/DqkfYAuJS5fkbZ0JA+xZGKklZiLgwdTK7mlwGoHKnplgNHjUJtidB+OXyNopofosrWJVP34WqqJ16qOFpAV2OdP9gcFq5WWqUjFZGVXIhSm8pzeupJleoo1zgZKH3YUkGnXqaCSCS1Ze7OiUqTNiGjR/reksAdmdRl1e8iQFFNdBtoffdkmtcma/V5RGlSfEKOyjFd4BebOjeB4mcaI27q3tXRvtDyFK2e9G3C0bhWC8HtSP4AGXsjAwTsH9XGK8zkldMBmnhoAphgTv6+/+uMhee4NSByHpCSxnGX4TKoUDe0pZuptSGZg+DLRkcyjRf9ahByCP9abFr5ZOa2M4bIjlKmcwCJVH/UxVEsAbWPOnzUXQ84VL+O0K5irwJUMock+kg27brGpoQkicoF34sOlP2K1ThNMhjOMfoIlKAiapY5AlRFO+w89CbEQY3fljIBUFNKu2fFnNXd1cX/3IpC8EtFnNY8eAh7aeqt4C1n1qRMfPFsRpVA4YI5ktSzN7fOOOkwKQvIjiQr5kzZJVOZbpocKBx2vQOEAGDCdutshd4S1BYQAecG6Sky3O6ktO+kK3GKHBSsqZsbIgvTWc8CLmGX8Fg9nDrbXFDKErxNkhE7jW3E87IvgQF/kS/iqTjPd34tiytfYThAmX0+5TWkfHC+sUGkzIVjco67lhEyilrsn1lTp4xOebudnYlmLmZZmB8NVnMNyt558F+a1DpR9L8rvxDDgEeg34vocT/bK4w9V
 bJ3MblJY
 m0UayBDjGc/FwW5+xrUWV6XR38fCKmlRYlMIP/W2l+ED3bIfc2WN4LGZfY2GGUAFJ56bZQ7AFuZ+s1iaDtlbKGxlm/ek64nyZ1zKR5PgvBwwTGnzW+JNTSHaXP6HEg1ftwq1y6c/qw2zx5xVKKd1a+Wml/48RCej/Mko7Ft+tLulNQNQpXkTvu8vxj2jTrtYnu5rSuvOiF7lSoUxXSWohQRitdVwGhuJEOzYOWaAbyNO9Iyqr89mhVi4djni40L5Konb4g4XQOk7BgMWJYOfhp5tC8JeBUJloRhehcBiEQvaYcuSyFhBGp7QDC1haXCQdHThHF55SxPL6c9VTZZO2oEKPjvH5CgiKoDqjkoH0bJdOHADM46+iPSdGwwn5hiujGY9c52tw1Ga7jFOpuh+XV7X7kwOlHWvDGa7Vjn2DRMRP0ud3rCo2CYLNrP/HaHwEeEOYZJDas5/9X9yAW6RZoFYyUl2r1/5mWqRo7z5+4NRb1fsLMl4ROa+/5QtMVaURKFQTmpWW8Lm9J8yLvCK8bCAsU85hdAHYjVl1Co2wMtWOxA4wzg3Te44lvg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 08/12/2026 02:13, Nhat Pham wrote:
> On Tue, Dec 8, 2026 at 5:04 PM Nhat Pham <nphamcs@gmail.com> wrote:
>>
>> On Tue, Dec 8, 2026 at 4:07 AM Usama Arif <usama.arif@linux.dev> wrote:
>>>
>>> Commit 2ec6ad932675 ("mm, swap: only prefer nonfull clusters on
>>> synchronous devices") made the allocator take free clusters before
>>> nonfull ones on non-synchronous devices, so that the slots of a reclaim
>>> batch are contiguous and their writes can be merged.
>>>
>>> With zswap, swapout normally doesn't write to the device, so there is
>>> nothing to merge. But slots still pin metadata: a cluster keeps its
>>> swap and memcg tables until all 512 of its slots are free, and the
>>> zswap xarray needs a node for every 64-slot range with an entry.
>>> Preferring free clusters spreads long-lived entries across the device,
>>> so the metadata grows with the device size rather than with the amount
>>> of swapped memory.
>>>
>>> On a Meta production host with a 256G swapfile behind zswap, replaying
>>> two hours of swap slot allocations and frees with free-first populates
>>> more than twice as many clusters as nonfull-first, ~180M of extra
>>> metadata, and it is still taking fresh clusters at the end. Left
>>> running, it would populate the whole swapfile, for 640M of swap tables
>>> alone.
>>>
>>> Let's treat zswap like a synchronous device and fill nonfull clusters
>>> first when it is enabled. Discard devices keep spreading their writes.
>>> The cost is that pages zswap still sends to the device, on a rejected
>>> store or on writeback, may merge less well.
>>
>> Guess who predicted we would need this? ;)
>>
>> https://lore.kernel.org/all/CAKEwX=ML2oK4+8aaz89GFNgq=AwmEdXusG_EtkDNY8cbLbGtAw@mail.gmail.com/
>>
>>>
>>> In a VM with a 768M swapfile and a mix of short- and long-lived swap
>>> entries, free-first ends up with all 384 clusters populated; with this
>>> patch, 129 are, against the 122 needed.
>>>
>>> zswap_is_enabled() can change at runtime, so evaluate the policy once
>>> per allocation attempt. Otherwise, a toggle between the two checks in
>>> cluster_alloc_swap_entry() could skip the free list entirely.
>>> ---
>>>  mm/swapfile.c | 21 +++++++++++++++------
>>>  1 file changed, 15 insertions(+), 6 deletions(-)
>>
>> Reviewed-by: Nhat Pham <nphamcs@gmail.com>
> 
> Aaaactuallly, on second thought.
> 
> Say we have a system where some tenants use disk swap and some tenants
> use zswap, relying on cgroup control to select the backend (so
> zswap_is_enabled() == true).
> 
> Would we disable Alex's optimization for the disk swap tenants? Do we want that?


They would lose it, yes. I looked at a per-cgroup check, but I don't
think it buys the disk tenants much.

The policy only matters when a CPU picks its next cluster, and that
cluster is then shared by every cgroup reclaiming on that CPU. With
both kinds of tenants active, a disk tenant's batch still lands in
whatever cluster the last zswap tenant picked, holes and all, and the
zswap tenants' long-lived entries still strand the free clusters the
disk tenants took. A folio-based check makes the outcome depend on who
happened to need the next cluster, and adds a memcg hierarchy walk to
the allocator for that which I have seen to be costly in other places.

The disk tenants also don't end up worse off than before: from
9a42aed48421 until Alex's fix, every device without discard was
nonfull-first, so on these systems this keeps what 6.18-7.3 did.

> 
> I wonder if it's worth it to do a per-cgroup check here? We already
> passed the folio to cluster_alloc_swap_entry(), so we might be able to
> do some best-effort check here?
> 
> (This is indeed getting really annoying to fix without vswap lol).

The mixed case is what vswap fixes properly, since zswap entries would
no longer take physical slots at all. It is the proper fix for this
problem and I feel something we really need for swap overall.


