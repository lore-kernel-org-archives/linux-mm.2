Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0E7E1606A320
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 04:14:45 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id EC35E6B05B3; Tue,  8 Dec 2026 23:14:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E73F36B05B4; Tue,  8 Dec 2026 23:14:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DB11B6B05B5; Tue,  8 Dec 2026 23:14:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id AAF456B05B3
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 23:14:43 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 243B5C02ED
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:14:43 +0000 (UTC)
X-FDA: 85523128446.21.D392271
Received: from lgeamrelo13.lge.com (lgeamrelo13.lge.com [156.147.23.53])
	by imf15.hostedemail.com (Postfix) with ESMTP id 9A854A000B
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:14:40 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=none;
	spf=pass (imf15.hostedemail.com: domain of youngjun.park@lge.com designates 156.147.23.53 as permitted sender) smtp.mailfrom=youngjun.park@lge.com;
	dmarc=pass (policy=none) header.from=lge.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796789681;
	b=VTkT2QuqDsllVShYRx/dF+2RIadu1C9mxchy4Hw0F0flVYF5cDVRVd3oLRRqDY49Baw+qq
	yPSeBuo7gju4blNbOYPVsVNOZGmQzRGV1DmdbtbwmWRYydyhP4ZPJvc8gOnD3GoQlB6xFr
	2M4dSk3C14nJ7ee/JiRXyq17uLCBVXY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796789681;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=sQaE2PfP9GbT2rxHE7wYs+iSItqIqAPZhUgFEez858Y=;
	b=lWalKLEMZMLSm5oLrIMos5JcANSpjVR7o6htgSOO3XaqrGU78PDPUUHyYX9BQ5Nnk5EFoh
	TEr5JwzICu9qLfMHikV/KfAwtcCu3fNsR+IggXfO/hSdtl1aRtvx9DZS/9vBeLMNpmnR/j
	pMYx0YhniIk9e54VRQi9evUGBcDXoBI=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=none;
	spf=pass (imf15.hostedemail.com: domain of youngjun.park@lge.com designates 156.147.23.53 as permitted sender) smtp.mailfrom=youngjun.park@lge.com;
	dmarc=pass (policy=none) header.from=lge.com
Received: from unknown (HELO lgeamrelo04.lge.com) (156.147.1.127)
	by 156.147.23.53 with ESMTP; 9 Dec 2026 13:14:37 +0900
X-Original-SENDERIP: 156.147.1.127
X-Original-MAILFROM: youngjun.park@lge.com
Received: from unknown (HELO yjaykim-PowerEdge-T330) (10.177.112.156)
	by 156.147.1.127 with ESMTP; 9 Dec 2026 13:14:37 +0900
X-Original-SENDERIP: 10.177.112.156
X-Original-MAILFROM: youngjun.park@lge.com
Date: Wed, 9 Dec 2026 13:14:36 +0900
From: Youngjun Park <youngjun.park@lge.com>
To: Barry Song <baohua@kernel.org>
Cc: Youngjun Park <her0gyugyu@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
	Johannes Weiner <hannes@cmpxchg.org>, Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Yosry Ahmed <yosry.ahmed@linux.dev>, Lian <lianux.mm@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v12 1/3] mm: swap: introduce the swap tier as a swap
 priority
Message-ID: <axjVrPF6qkUJU+Yk@yjaykim-PowerEdge-T330>
References: <20261202084826.2131931-1-youngjun.park@lge.com>
 <20261202084826.2131931-2-youngjun.park@lge.com>
 <CAGsJ_4x_2NZd84G2ymDmVunM-w0O4bTWNvFzTYonDGpcU937dg@mail.gmail.com>
 <axgOwnOPFp1GHCCB@gmail.com>
 <CAGsJ_4x5R-og8ietbytY2zSi5QMy6sfqqeX-T-Krqpwo8+QZPw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAGsJ_4x5R-og8ietbytY2zSi5QMy6sfqqeX-T-Krqpwo8+QZPw@mail.gmail.com>
X-Stat-Signature: 4xrgtg3k5dbhbioxbwgn7y6ddywk6wz5
X-Rspam-User:
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 9A854A000B
X-Rspamd-Server: rspam01
X-HE-Tag: 1796789680-262130
X-HE-Meta: U2FsdGVkX19A+ndYdx6+4mwE/iGAyu99d8mMy+qkStrpCotyi18T2+OKU8NIM5jt0zTBZG2scJS6mp5cN7420h9IgAjZoPuxM+MPybFbwtz+mp9GdXvY5arhRCRcAFolWMiPKaC+qxI05LFQ7si6EzC2CD//bBUpmoVtPtERXvhYWhDLm5eGOep7G08YUPUwog9kZvHaikfcCSMaZXfaCjOhJ/isUTAhore1s9GEMvA7Z0pCrg2ZJM86HYcPT0SEr6VQd1uncOwYQXzPqft8YTwuX1jf3IEYK115TKi+lv615eCQHnNnBTvv1z3rzAbnS+ju0lqYViTKYf1mdgjMNcYGAHZtx8l87XVAY8leDdvu/dbKq0BIe/G2DIyRJ1UgCfCYnG/zhgZJYC3ZaGg0hD2n0FKGOM55fCoMMPeHOrtv2gerf/SzuvhSfFV6qxLYSZsiy5cVGTto71FsrOZeHsoA9SVNl2vXvl40tzzuQNlVex/hhPC5s7M9wl1kQBnxcix5/QT9x0iT7+41mVLkqZK6khC8+PeX2xkfT9UMetzptS5Yi01ujYyymLuCQP6Z+VPaI2WE0C9kjdpNb9IkmXjrI0zSzyOQOUHHvB9wRuGBlGX+zqggJDM9FH2njGqE6T7HpMX7A/08hbvftYRwXZsyh7pX/SIpS+w1QIaTFniHT0DrPezWah7nYJC0rb+yM9u9g8lchs02mX7D43GXgzLVTmE+zpn3ZGXyYduYpJj8dDbirmZMB+6q/4IH8CD18GRo3NMu7o3zjPaNHbsq3uXHFUBTLuSUem7Wywq6tYTGjbsY5cgqNmcw8CAd8DrQG9PWivovksuUszb0vvYADePFVa4sL3XshISINAbI1kBqOy3svHJDSYveoJ3btEr2gSqf2VuDozHdlC86eqbMliB8ubH/saZ/qzZiz7JjvNqauNiKRxCxuxT+JpiJnm5LgWSMZSTHfv5hN7728qn
 dmYqmVV8
 i4z8oOLIijzSWAcqdq/kprUZXAg9zFvs9ihuT/L+a3a2aTqJPbJBCP9f4XV+eZsnUkhTGnVt8JkA1SD03d2nknbzUYjzOkAD0L1SPR5v5497xwtJF949KAtsby72y8T1SiBF8yLBX6LBtNbb6kPtQmhnThUNKKnazLwgdIPcyN7BGeYiapA0/imzaX0jW3fASMkK38zkDSMHYRpQa9mxRS+aZJbRV0iA75nURN91U565KsFO+Zj0miBXJNdX4XnyCGZxXh5uGu7I4G0T1DQtB5E3uPQMpAfZSyVicUu5dv1ZtakKNzU0pg5qVLzc2JLauKbvlFjPLKWD8Bchaabp/MDNWqLJ4tUUG8yHQQKiDkswYiz00e1bxDD2wGqAgTU4I52lcf/TRWwavd2XpbMhNKBoQkEJ0xC/+z65Sbyw167J2N57mqcVfvsOgBQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 04:04:50AM +0800, Barry Song wrote:
> On Tue, Dec 8, 2026 at 10:06 PM Youngjun Park <her0gyugyu@gmail.com> wrote:
> >
> > On Tue, Dec 08, 2026 at 04:25:48PM +0800, Barry Song wrote:
> > > On Wed, Dec 2, 2026 at 4:48 PM Youngjun Park <youngjun.park@lge.com> wrote:
> > [...]
> > > > +static inline short swap_tier(struct swap_info_struct *si)
> > > > +{
> > > > +       return si->prio;
> > > > +}
> > >
> > > I'm having a hard time understanding why a priority is a tier and
> > > a tier is a priority. Treating the two as interchangeable seems
> > > rather counterintuitive to me.
> > >
> >
> > Hi Barry! Thanks for the review.
> >
> > Up to v10, a tier was defined through a sysfs interface. Here the
> > helper simply says that a tier is the set of swap devices with the
> > same priority.
> >
> > As I have defined it, a tier is one group of swap devices with the
> > same service speed. Devices in a tier are used round-robin(possibly changed when we introduce interface)
> > , and ordering exists only between tiers. A swap priority already works
> > this way, so each priority is a tier.
> >
> > If it still feels counterintuitive, could you point me to which part?
> 
> My understanding of tiers is something like tier 1, tier 2, tier 3,
> etc. Typically, tier 1 is faster, smaller, and more expensive, while
> tier 2 is slower, larger, and cheaper.
> 
> Also, with tiers, we usually have some notion of promotion and
> demotion. For example, if I wanted to enjoy life a bit more, I
> might choose to demote myself from a tier 1 city to a tier 2 or
> tier 3 city. :-)
> 
> I find it rather counterintuitive that tier 100 (priority 100) is
> supposed to be faster than tier 50 (priority 50). And why would we
> even have such large tier numbers in the first place?

Hi Barry,

Thanks for the detailed explanation :)

Numerically, I think the semantics are the same. For visibility, we
could expose proper names such as "tier 1" and "tier 2", e.g. in
/proc/swaps, and in a future memcg interface as "tier 1 (priority N)".

> >
> > > Would it be possible to drop the tier abstraction entirely from
> > > the code for now? We could simply have something like:
> > [...]
> > > This would make the code more intuitive. We can always introduce
> > > a proper tier abstraction later when there is a concrete need for
> > > one.
> >
> > After working on the swap tier concept through v10, I settled on
> > defining a tier by the priority itself. I think this also lines up
> > with the per-priority allocation queue from Kairui and Lian.
> >
> > My use case would still work without the tier abstraction. But I have
> > been proposing it as a use case of swap tiers all along, and I think
> > the current proposal fits it well.
> >
> > What do you think?
> 
> Your use case makes perfect sense to me, and I'm perfectly fine
> with using the tier concept in the cover letter and changelogs.
> 
> However, if the current implementation doesn't fit the conventional
> notion of tiers, I think we'd be better off keeping the code as
> simple as possible for now. We can introduce a proper tier
> abstraction later when there is a concrete need for one and when
> the concept makes sense in both the design and the code.
> 
> For now, I find that it just makes the code harder to read and
> rather confusing.

I think defining the tier concept the community has in mind through
priority would help alignment later. Using priority as the term does
not conflict with what tiers are meant to do. For example:

 - fast tier -> slow tier migration is high priority -> low priority
   migration;
 - a fast tier is a group with a faster service speed, so the higher
   priority is preferred when swap entries are allocated.

It also means no new infrastructure is needed for the tier basic infrastructure.

That is my preference, but let me explain how I got here. The
direction has shifted a bit from RFC to v13. It started from my own
use case, and following Chris's feedback it was framed as a tier
concept. Since the community seemed interested in tiers, I tried to
push my company's use case while also refining the tier concept and
aligning it with the community. As a result, two things are mixed in
this series. landing the tier concept, and per-cgroup swap control as
a use case of it.

If you think they should be separated now, I can do that. Removing
the tier abstraction from this series is not a big problem for me,
and I agree with it :)

I respect your opinion. Since I have thought about tiers over that 1 year,
I would still like the community to review the idea of matching tier
with priority. So my plan would be one of:

 - Drop the tier abstraction in v13 (Chris, your thoughts?)
 - Introduce it together with Lian's patch
 - Introduce it after Lian's patch, when migration and the memcg
   interface come in

Or, if the idea itself doesn't hold, I'd like to hear that too, and I
am fine giving up on matching tier with priority.

Thanks,
Youngjun

