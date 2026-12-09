Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DDD7C606A320
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 03:03:57 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id C9D436B00EF; Tue,  8 Dec 2026 22:03:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C4DB86B05B2; Tue,  8 Dec 2026 22:03:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B63716B05B4; Tue,  8 Dec 2026 22:03:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 37C246B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 22:03:56 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id B3E94402B7
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 03:03:55 +0000 (UTC)
X-FDA: 85522950030.05.443C11D
Received: from lgeamrelo11.lge.com (lgeamrelo11.lge.com [156.147.23.51])
	by imf04.hostedemail.com (Postfix) with ESMTP id B864440004
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 03:03:52 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=none;
	spf=pass (imf04.hostedemail.com: domain of youngjun.park@lge.com designates 156.147.23.51 as permitted sender) smtp.mailfrom=youngjun.park@lge.com;
	dmarc=pass (policy=none) header.from=lge.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796785434;
	b=azYApovAmNTgqpocd1clfQgqPRVeB0PdejjuKY7R4iNuB5NAD2ExtLWAKK6G+CRNIt9A+U
	cUPjimNAFsA5WH8BzyF9GpvDw23V5EpIW9vRLcfSXPNnqLVlbFYOGJcFnVK64Wam+r6cZR
	VlMDK9EwYzbVNgVWUQ2Oj7/cXUe2zDg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796785434;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2IwAQbS+LwvjdMLPPOmAA1lZ/VVaa/uF+5EsteqjkhM=;
	b=BEnbAw4cCeGJYKa/fluZR8zWpOtbtE3TxwmKRSFdGBNP3zpWxyIKZYxxMycbZXI61gJZDG
	mzALToLNpun0T7Lq1Ibb8VnrNEiDVmDAoqpYxPSW6+lukZ4d8clBedYMbCZpBOzGOWOcXh
	Qc9Q4T1eURPMtpVNc4bDWT2YrCpM0d4=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=none;
	spf=pass (imf04.hostedemail.com: domain of youngjun.park@lge.com designates 156.147.23.51 as permitted sender) smtp.mailfrom=youngjun.park@lge.com;
	dmarc=pass (policy=none) header.from=lge.com
Received: from unknown (HELO lgeamrelo04.lge.com) (156.147.1.127)
	by 156.147.23.51 with ESMTP; 9 Dec 2026 12:03:48 +0900
X-Original-SENDERIP: 156.147.1.127
X-Original-MAILFROM: youngjun.park@lge.com
Received: from unknown (HELO yjaykim-PowerEdge-T330) (10.177.112.156)
	by 156.147.1.127 with ESMTP; 9 Dec 2026 12:03:48 +0900
X-Original-SENDERIP: 10.177.112.156
X-Original-MAILFROM: youngjun.park@lge.com
Date: Wed, 9 Dec 2026 12:03:48 +0900
From: Youngjun Park <youngjun.park@lge.com>
To: Barry Song <baohua@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
	Johannes Weiner <hannes@cmpxchg.org>, Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Yosry Ahmed <yosry.ahmed@linux.dev>, Lian <lianux.mm@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v12 0/3] mm/swap: swap tier phase 1: priority as tier,
 per-cgroup via debugfs
Message-ID: <axjFFOCkN0DaJ5ab@yjaykim-PowerEdge-T330>
References: <20261202084826.2131931-1-youngjun.park@lge.com>
 <CAGsJ_4wp5Eiz57WOx1kLKTV7ba=mn8Xp0KVpbaH20NooUH1Dxw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAGsJ_4wp5Eiz57WOx1kLKTV7ba=mn8Xp0KVpbaH20NooUH1Dxw@mail.gmail.com>
X-Rspam-User:
X-Rspamd-Queue-Id: B864440004
X-Rspamd-Server: rspam03
X-Stat-Signature: a8jx143498ju9yacybz76pyk9jbinhsb
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796785432-579135
X-HE-Meta: U2FsdGVkX18LDAnaA5li+AWd2wE6VuWqJnwYpV9FNtVPNmweP9UU+t83FsWXUyHYv0IvLZcYpDZGFlD87wzBcLo7YE3NNYIG9j+xepxQircMdj49DCqzBKM60+g3HcCVEIzjKu6HxRHomepajTdmk7jxKUnA6yY8FVPfzNtZ7gOQQcTStJb5ihtqZZBrZ1GR6QI9Z8EQ7LoGfCrn4zmd19yVmiUHAeNWP9JIj7gf5d5V0oXpL4kTeYC/D1Ue5kera/K7qaFYOKRfs1NvKjPeR07gnttJxU6J4juPSKREPPRI6Ix/+VUAhuYbjqL53D+d3m3/QomU10UOrn5mNnh05Y1rDXM7fryxHC+BrdmVUsjDCvPn6C9ZMRQyRGJHrG/+ZjjSWNjfEtU2bBujD2HSrneBUn6ISgYBrF5G7UpX5i1SHFQNBKI9ETPSKmBuNyc7yPXTbhoV5gLRxvkeit7kEFXYLGYoOrjOPyU57cl8SD5iFiuApEuUgg8FuxuTNY1VeoDXlzIIDnn8bXXtR+baytcrN8OZ0x5puV4sQmvpakEtiSB2Jijg9+c4ZfDBJ757gKSNj6OgCrjCt2ODJ9OHyOoRF6ydG8/fF1N/doaO8Dr2uBV86FLtFe1uqXK9N5WUgi9q4b875VdszRQaryYCSEPFgvbPvThLqMqjKMeq+jn/t0PPPHAYEdpZ+8DoWuoGBIEPo/R/O8MPN7/eU5psZ6gi8AnNOdAa9pb73Kjrt1PkLETtytBOWi0jVKC6Gf+AqJFquyMns8evdRL6myJuORBB9Ruc1HzJ0nayLYT1Hd0Ux/GEpUHoO1S9+1aCG1nNnIxUlVSI7XtdYD0cAHaUPR+RnVRVsli2L/w5R6UO1ynH0AWq3GDQHZLLTCdULssVGWsEfc7odw0gSOXZpooFO+qYJ6EfjgN3F6ZkLM9WChpYyIPW1iNzTYguAsJD3cJl+VEYL9hKCnnJjWmL1e+
 irvMReo0
 xTmd6rSaIjct36xK6dNrOy7q5pTEMxynTRI1QBXF7l9V6e19JLBpcBRxvYXGX+RA/ksU7mv04ok9RzlcBhuD5FgDrsGEyjnxGYUD0yfZNCMxTR3LtucG701cne4OWOt7Mde77DaFonT4cDVOMt1KYUCPKtp1bkhcXgeS8ak/m73fRVHy3/6g4XIidXzvmljAEkWdrP4TfpD0hvulNppOjsDPfrudEtji/2uq+CAm3AVYbl2ccsThQp0NvOgtYQ6XyEP8m7fQv9lqJmWE0ewBfWISDQorji6QRqMaav43/RvhIDD5qtCBe9P0Z7OjwHA+zyGUX504qbJDFW59pfxhW5FP1lIeP7dmgmBw4+z4q6z/i2Ltjd1DUCABQPmdPfn6960W6E59kOq3N9+X83ZRsxlSheA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 02:35:09PM +0800, Barry Song wrote:
> On Wed, Dec 2, 2026 at 4:48 PM Youngjun Park <youngjun.park@lge.com> wrote:
> >
> > This is v12 of the swap tier series [1], reworked after the v11
> > discussion [2][3]. In this phase 1, a swap priority is the tier, and a
> > per-cgroup maximum swap priority is set through debugfs.
> >
> > Motivation
> > ==========
> >
> > After the v10 discussion [4][5], I would like to first land the parts
> > that do not affect users, before anything touches memcg, with two goals
> > in mind.
> >
> > - Make per-cgroup swap device selection possible.
> > - Serve as a bridge that causes no trouble when the tier interface and
> >   memcg support are introduced later.
> >
> > Swap priority already gives us a tier-like structure.
> >
> > - Devices with different priorities are used in priority order.
> > - Devices with the same priority are used round-robin.
> >
> > So each distinct priority is one tier: a round-robin group, with
> > ordering only between tiers. The existing plists are already sorted this
> > way, so this series adds no tier list or new field. It only filters the
> > existing allocation walk by priority for a given memory cgroup.
> >
> > This is phase 1. When tiers are extended later, the same view holds: a
> > tier is simply named by (or replaces) its priority, and the debugfs
> > limit becomes the memcg interface.
> >
> > The swap queue of the per-priority allocation series [6] is such a
> > per-priority group. I think that concept could become the swap tier, if
> > the discussion goes that way. Kairui, Chris, Lian, what do you think?
> > Whichever lands first, I can rebase on the other.
> >
> > Use case
> > ========
> >
> > Interactive groups should get the fast tiers, and batch groups should be
> > kept off them. A top-down priority limit is all this needs.
> 
> Hi Youngjun,

Hi Barry.

> I'm also thinking about another use case. On Android, for example,
> people use zram, which supports writing idle or incompressible pages
> back to slower flash storage.

I agree. Once a backend transfer infrastructure exists, this use case
becomes very valuable.

> If we view zram as a faster tier and flash storage as a slower tier,
> this model essentially allows data to migrate from a faster tier
> to a slower one.
> I'm not saying that swap tiers necessarily need to support this model,
> but it might be worth considering if we want a more generic
> architecture that could also work with virtual swap.

My understanding is that with virtual swap, plus a tier abstraction,
an interface(by use trigger) and a migration trigger point (by kernel trigger),
ackend transfer should become straightforward, because a virtual swap entry can simply be
repointed to a different physical entry easily.

With zram, I see two options at now.

- If virtual swap is applied globally, it should not be enabled on
   top of zram, and the migration is handled inside zram itself.
- Alternatively, virtual swap takes over the role of zram and keeps
   a logical size. In that case we would need the interface and the
   migration trigger mentioned above.

Just sharing my thoughts here, not arguing for any particular direction :)

> >
> > Per-cgroup swap in debugfs
> > ==========================
> >
> > Johannes suggested [2] trying swap priority as the tier. Based on that:
> 
> This looks quite clean to me. Sounds good.
> 
> Maybe I'm overthinking this, but I was envisioning a swap tier
> architecture where data could migrate from faster tiers to slower
> ones based on some idle tracking mechanism.
> 
> For example, in zram, slots that haven't been accessed for a while
> can be marked as idle and subsequently written back to slower flash
> storage.
> 
> >
> > - Patch 1 introduces the swap tier as a swap priority.
> > - Patch 2 skips tiers above a memcg limit in the allocation path.
> > - Patch 3 sets the limit per cgroup through debugfs.
> >
> > The effective limit is the lowest one among the cgroup and its
> > ancestors (parent 50, child 100 gives 50).
> >
> >   # swapon -p 100 /dev/nvme0n1p2
> >   # swapon -p 50 /dev/sdb2
> >   # echo "/batch 50" > /sys/kernel/debug/swap/memcg_tiers
> >
> > /batch now uses only sdb2. Writing "max" removes the limit. Limits are
> > keyed by cgroup ID; a removed cgroup is shown as [removed:<id>] until
> > deleted by ID.
> 
> I'm fine with using the cgroup path. In MGLRU, however, the current
> debugfs interface uses the memcg ID, so I'm more accustomed to
> using memcg IDs :-)
> 
> Users can write the following command to ``lru_gen`` to evict
> generations less than or equal to ``min_gen_nr``.
> 
>     ``- memcg_id node_id min_gen_nr [swappiness [nr_to_reclaim]]``
> 
> 
> Either is fine with me, but is there a particular reason why you
> prefer the cgroup path over the memcg ID?

No particular reason. I used the cgroup path during the patch
iterations because it is easy to infer as a parameter of a memcg
interface. Internally I deal with the memcg ID anyway, and MGLRU
already uses it as a parameter, so I will consider taking the memcg
ID directly in the next series.

Thanks,
Youngjun

> Thanks,
> Barry

