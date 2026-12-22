Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 85DDA606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 17:49:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=K+MXRTyt
Received: by kanga.kvack.org (Postfix)
	id 4EA256B05B0; Tue, 22 Dec 2026 12:49:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 49A8F6B05B1; Tue, 22 Dec 2026 12:49:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3B1476B05B2; Tue, 22 Dec 2026 12:49:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1287F6B05B0
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 12:49:53 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 6CA758031F
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 17:49:52 +0000 (UTC)
X-FDA: 85572357024.08.A371D9C
Received: from mta0.migadu.com (out-124.mta0.migadu.com [91.218.175.124])
	by imf09.hostedemail.com (Postfix) with ESMTP id 180D7140010
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 17:49:49 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=K+MXRTyt;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf09.hostedemail.com: domain of usama.arif@linux.dev designates 91.218.175.124 as permitted sender) smtp.mailfrom=usama.arif@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797961790;
	b=m0se3oJoyN4aY4lPVJUyNJDVh5uWJL2RVJQZt+BktcFGSsiiKWVkNrBk6lh6Y2ov2dIZOo
	COvyn//UDQJztzaPY5Hp/mRUWbAMKTkMrlcYLZnl74zNjKtC4AuCNZpHnpJpDja9cJFzr7
	43ciUMiQDUo8nxmp74/8t/uwinVObuA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797961790;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=R3KsWl7KvP3Fb7aP2b5C1oftU6aA+7bu5ULsSZQDgKI=;
	b=8l8ngUL2a9EzvFsbzslQP5YZ2xtlfrMumjkAj+Kv/wrlXeuJbmDPIEg9DtmK31C1hy4BSq
	bgekbUH0baMh/UGOCWUoGa9x8qx2XxTuBFKoWI5uiCzUhxFuD9LJzw26lb7+pjSh5QZrOs
	9jygnNJVb1eusmU1qi9DYJGPvhFVluA=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=K+MXRTyt;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf09.hostedemail.com: domain of usama.arif@linux.dev designates 91.218.175.124 as permitted sender) smtp.mailfrom=usama.arif@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=E5t99S8qdmiFas8Vd/jJmShBzu5E7jRzwstyOz1Pwak=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797961788; v=1; x=1798566588;
 b=K+MXRTyt5ejDM3PQqkgpcryPU8lmBQLAbq9qw2xo41JJWbSJ9DnY59xg+1G//OMbkEnHe3Ne
 37+dNil8o0qFZGcuOfbzUjG1j/WDPEjT46/2VPz3ZHZUhPaRYsFwaI3k6aEDSXN8McFrpIHqBm3
 Oeye9LSI5+REyKHgyO57Sc+0=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id de1b6f8c1e675c89;
	Tue, 22 Dec 2026 17:49:48 +0000
X-Mizu-Trace-ID: de1b6f8c1e675c89
X-Migadu-Flow: FLOW_OUT
Message-ID: <347652fc-1c80-46a3-b9b3-06e98a2bd865@linux.dev>
Date: Tue, 22 Dec 2026 17:49:47 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] mm, swap: prefer nonfull clusters when zswap is
 enabled
To: Yosry Ahmed <yosry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, chrisl@kernel.org,
 kasong@tencent.com, shikemeng@huaweicloud.com, nphamcs@gmail.com,
 baoquan.he@linux.dev, baohua@kernel.org, youngjun.park@lge.com,
 alex@ghiti.fr, hannes@cmpxchg.org, chengming.zhou@linux.dev,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <20261217141511.3973653-1-usama.arif@linux.dev>
 <CAO9r8zOE0BgzA049Rq+QQibvxmyrhaRPqbd6U+1Ae4W2hH-uHw@mail.gmail.com>
 <e897bb93-3cdd-44a3-b4b5-a9be122b47e0@linux.dev>
 <CAO9r8zMa_GvsSAN=3_4RNt_FAnDLAbmYiAEkmf-Z2FnNj-XwCQ@mail.gmail.com>
 <e5cf78c9-35df-431a-82e4-bc06340d153e@linux.dev>
 <CAO9r8zP6ibRdzndW5HFm+i48Jekskh8rcQ1aDMG+J9bqQXTNRw@mail.gmail.com>
Content-Language: en-US
From: Usama Arif <usama.arif@linux.dev>
In-Reply-To: <CAO9r8zP6ibRdzndW5HFm+i48Jekskh8rcQ1aDMG+J9bqQXTNRw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: tkkupjtdtm1397cn9j1hr9dk1ex18ci7
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 180D7140010
X-Rspamd-Server: rspam07
X-HE-Tag: 1797961789-232781
X-HE-Meta: U2FsdGVkX1/L+e2YI9YA2sc5NrEU4V9VOiZRSoL1v//2gLo6Hu/TbDfFifIo0j0tXfhDuJSIiwsg4xgfpaiyW5Fmsag2/e3sjRhkBvXnMhwguPTdTLjfmXDeZPVAWtL+/nAGT4G8py5U5IsW1hibr9/njW10TlTFcENNEQNpxQoDo429+C47PoaNFRLbNgZrzMJ9Lvf7Htjy4wSbuUlhUHBWh2Ky7FPZyz+2XZiFi0jxmPi1ARBBBaeF9Avf3si9kfhmjLpjTWoWx5EZ98b1DPbjepW+oXjbcsPrnjwSrXutkOrqQP5UPC8GEM/9FdyppuswnkqxGI+2nhBlpQWXg8BLOupKjdMV/8j9/IZ/L1shnj8E+lkX7B18FH7iJ6QPhVKicK8wFTzGvG9PpCzaImscsATIdc/LOBZ0w+dzI7Lhn/9wBPyVrayT64wUjokY1RReMwYvT+NwtXIca3Z3GGcBZof8l+xEVR24iINseSVbbTF7Wnzd//CHSCB4peFIhc6UDXrwytjkQrvvfuH1Crn3UMnVRZC58b1GJHistpT05Cksb9jDYGxT2rkk9X+8CoR2YNYQOPh1XRN8p3yeTxYwvpeXFHKZAgCLI91L3gYFY5RbTCcemBj8qZTUOo3h3mya6mVV+GCDWcBjHCeM3CQJjmxAFxDgGECvEyypINXbtE9yDlWxDlLQMLFYk76UpfNULC4FWwFTvLnNBVfb4AYfx+yAInzWTd7feebNrN+9G/WHuMFGoRKX3iigguTLWpRx1/EGvi8AwPO1ajHcB/XPKv4AELo7zo3ENJLpYLOd0LEAIUUG11CaOluOUpZ7WtrhIib5wrxCMp2G9+OWaIe+sN/jvqn0kuM7IhLo0YDNxBOpplld4gSWzJXXvPJBYmZr3QzX2q/rgFuv3XbRp+LkF2UFPSS+wH68xrnYlcfzos5r4O0FPepSf3aqb5Bw3yciiYMwYET37z7fu0d
 NeiGJXyX
 srp5eBOz9S8U0RmaKvnVUQWGuWHJY/xkhZtfSDNxO7KJTT19wdRvljbvwBkqPtLBYo8IvR0Je1yOzfFccl+Bx2BEccAEaiQEksFHpIQ8tQHYq++SD5i6SVupPFRE+q6BWZZpcudgyJAKs9yURNZzlfctEl9LY95GfRW11H3dM+horBEjIcZ0hmsDdYRaRfCvgUG2PnLB6hOAc7E5VwEXVOpkIXlhDigU5Hs5qZf7YvWQWbDG9X+XpkW72ZW907l45P1Dk6iS+54+LHtE3isWHTM0vkLBw2tokfCLdR6FLQ7LlvAtD33uBgrWOxDqFfZ2VM0u0u6z1c19e7TW4Hc8ciDO79RaqbsSzCJF5ZvzQ2v7UmNU4Ccrl4+1yVSoUfKGz8XgMfIJGt6jkVRFNpIVDEHCCwBl9WDTNJ0U6xS0CEOIOtBabP/SbibW8CxWJF2PkbZfZ0lNdPsM5+z00YwkkgdKj/6qhy77maEnzNJPSyzpZbC8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 18/12/2026 07:56, Yosry Ahmed wrote:
>>>>> zswap_pool_reached_full is transient, unlike the rest of the items we
>>>>> check here. It could be a sign that zswap is heavily used, and even if
>>>>> it goes below the limit it may hit it again soon, but it's all very
>>>>> hand wavy tbh.
>>>>>
>>>>
>>>> It's transient, but while it's set zswap_store() rejects every folio
>>>> until usage drops to the accept threshold, so those folios go to the
>>>> device at swapout, and shrink_worker writes back stored entries at the
>>>> same time. The flag can stay set after usage drops, but only until the
>>>> next store rechecks it. In a VM with the pool always full, a cgroup
>>>> writing 192M to swap needed 244 write requests with free-first and
>>>> 19,623 without this check. With a small pool that fills and drains,
>>>> the check removed a third to a half of the extra requests.
>>>
>>> But do we often hit the pool limit in practice? I wonder if we should
>>> just only check the shrinker.
>>>
>>
>> Not often: on a given day about 0.4% of our zswap hosts hit it. But
>> the ones that do usually hit it thousands of times a day, across a mix
>> of workloads, and about half of their device swap writes happen while
>> the pool is full. They run with the shrinker off, so a shrinker-only
>> check would put those writes in nonfull clusters, which is what
>> 2ec6ad932675 avoids. That's the 244 vs 19,623 write requests case from
>> my last mail, so I'd rather keep it, but I can drop it if you feel
>> strongly.
> 
> Yeah let's keep it if we have data to back it up. I thought you just
> included that check for completeness.
> 
>>>>> I am generally not a big fan of this heuristic, but IIUC this is just
>>>>> temporary until vswap lands, so it's probably fine, as long as we come
>>>>> up with something reasonable and not too tailed for a specific
>>>>> situation.
>>>>
>>>> Yes, it's meant to hold until vswap. Once that lands, we won't need
>>>> this.
>>>>
>>>> Until then, hosts that only use zswap regress memory usage as soon as
>>>> they pick up 2ec6ad932675, for e.g. upgrading to 7.4 will result in
>>>> increased memory usage of ~180M without this patch within 2 hours
>>>> of running one of Meta's big workloads.
>>>
>>> I was gonna say let's revert 2ec6ad932675 instead, but apparently that
>>> fixes a regression from 9a42aed48421, so we'd need to revert both. Not
>>> sure how people would feel about that.
>>
>> Yes, as Alex said, reverting both wouldn't help zswap: before 9a42aed48421
>> every device was free-first, which is what 2ec6ad932675 gives non-synchronous
>> devices now, and it would bring back the zram mTHP swapout fallbacks
>> that 9a42aed48421 reduced. Reverting only 2ec6ad932675 brings back
>> Alexandre's regression for disk swap. zswap needs nonfull-first for
>> the folios it keeps, on a device that stays free-first for the ones it
>> writes.
> 
> Yeah, it seems like we are stuck between a rock and a hard place, and
> the heuristic is probably the easiest way out of it. So I am not
> objecting to that.
> 
> I am curious though, when did all of this start? The swap table
> rework? Or were we always doing something similar and it's just that
> new workloads started hitting that problem?

The swap table rework. Before 6.18, swap_map and the swap cgroup array
were allocated for the whole device at swapon, so slot placement
didn't matter. Now the tables are per cluster and freed only when the
cluster is empty, so spreading slots costs memory: a fully populated
256G swapfile needs 640M of tables, against 192M for the old arrays.

9a42aed48421 made allocation nonfull-first in the same release, so
free-first and per-cluster tables didn't meet until 2ec6ad932675.

