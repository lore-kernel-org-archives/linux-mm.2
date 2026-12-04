Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 79245606A33E
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 10:43:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=FMjtYk8r
Received: by kanga.kvack.org (Postfix)
	id 991756B05B8; Fri,  4 Dec 2026 05:43:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9421A6B05B9; Fri,  4 Dec 2026 05:43:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 857CE6B05BA; Fri,  4 Dec 2026 05:43:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 62C566B05B8
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 05:43:37 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id EF13A1C37E7
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:43:34 +0000 (UTC)
X-FDA: 85505964348.10.3190597
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf30.hostedemail.com (Postfix) with ESMTP id 0BEDD80002
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:43:32 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=FMjtYk8r;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf30.hostedemail.com: domain of catalin.marinas@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=catalin.marinas@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796381013;
	b=5llQ/BBvaugFCr4kf8K2UjF83Gd+pCzwvy+WXn2CieZ1FRo+C4VrdhCNoFLZ+BHKrw1u5V
	5I2d9dDGXUYF4utU9vW2ZJKzm1/ltAU/8r1jtlCfVMjdXuy5fk/HEBEkKAQ7ZfH/4c7u/Y
	QFhDjrHGOkwviYxsxoDpjyTx8KRT3ZU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796381013;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cC6FZNHgps4robaOTwrAIIRi8afOMaywj0zd6wKBa7c=;
	b=MaJHODv/Z+YZwJMVMzLB6KYSLdIjDtv1QOsClSy7gKZh+lvCMylO9ZxIL3eROrMXoDtxGC
	w9Rrw6c+OJC3bbK9BHHQyzvNVZRM3vG6eKjJzIlr7MAPJlE3Sd0xR3DCUjF76+AjjWptyB
	mpq8gd4HMz09dEaf8lljhrP9x5VWoDE=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=FMjtYk8r;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf30.hostedemail.com: domain of catalin.marinas@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=catalin.marinas@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 2C20114BF;
	Fri,  4 Dec 2026 02:43:29 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 4AE383F86F;
	Fri,  4 Dec 2026 02:43:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796381012; bh=N/iFpVK3OKjqIu2WCbqGO9jVhxsyPxKp4/zcuO+/+JQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=FMjtYk8rMk/UWHNophrYEAiZfbMd8WHvXOS6+I2RIIbg51RMxMPA8CCExWQUn+Ql9
	 FFureDrX1ru5WRfjMjV3j2vqa6a7Wk8MssO8dgjBiH/ZjsIRAQhn33MF2TA8SkE21T
	 retEW9NPSillm5AEteEkyTmhnZAlG8p3A7IS6cNM=
Date: Fri, 4 Dec 2026 10:43:27 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: Harry Yoo <harry@kernel.org>
Cc: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>,
	David Rientjes <rientjes@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Suren Baghdasaryan <surenb@google.com>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	syzbot+527fed49e5b988882c9a@syzkaller.appspotmail.com,
	Breno Leitao <leitao@debian.org>
Subject: Re: [PATCH] mm/slub: don't let kmemleak report rcu sheaves
Message-ID: <axKZT5kyaNJW56yb@arm.com>
References: <20261113151837.123795-1-ngocthang2710.1999@gmail.com>
 <0e626675-c6f9-40d7-a4ae-de069154ada2@kernel.org>
 <avzduIJralOKBgxK@arm.com>
 <av3NBYxYXyYk_tjS@arm.com>
 <awbq19zVSt5cqM2V@thinkstation>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <awbq19zVSt5cqM2V@thinkstation>
X-Stat-Signature: aw1wzw36gnq8a74rduhbtmc59a5kfs34
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 0BEDD80002
X-Rspamd-Server: rspam07
X-HE-Tag: 1796381012-24817
X-HE-Meta: U2FsdGVkX1+aiXsKovW3PCAmbXH8jJmMQ16DRJFruB4whMGyoCmYmeFbyKHHPyMH4ziAezSS2P88/RgXn4aZJ93cQ+ZZ4KRY5Jek/kz2+W5de0zkyI3teGgkDQ4WxtoXbdG3KxxFkGMj7jj+PPGH44FZQxlP8/LAj+761zDUEsWqqTcttiqnSy3SxSxCIvwaKCSy86Y9YuDnAnsmTnw/9eAIsKw9Zdan9kwxdKZKGcsiZgqSILC0E3sQ7BStV1HA3fYB32iikqSxtK0byfYhPbBruS3ibdFrzczQik5O/tQn4j1F1SAbs9812WcYDDOzesjXDGlCIb0DzUODYwygRkG6a7uVP0QXeR5kSgkYX1moGXMNBTw++i5WW7ducScQMZ7nEF5bnhChKiScGOqjp/Qub3ofMd2SF9AKxTxfEKvqkRZ0bS7InmTc86x8Pl1EhBTUrE3EDLZp2PoAVWioKK0gGXus55+eZp4EU3Dg92jHkmtICO4RJjqNzpHUqj1NaI+jPriRsGHaY25ArTGF1I9AHQTYoN9Ca3YjrdM6ctg40sn7fZyyguyQmj2lKqN7p7npQTUWOgakP4zbQ07B4vuhTeS85C7WyfgQv78mpVR5IHStpvi8ToI2jQteiot7YnZ5n0GkEN4u4a+b4wQ0Eg9ZmBkkpEakobKd2/0YfYio1FVGrTeQ0AMgRiMWuZ1MONe1VYrzqWj2Abanh/VwhuDDrN1Rkd3IWmuRM1kGRBeiAZctCZl0AR6MUk4IG6HpiieDlwHOZ35GFvnfT1fkjr84oV3YgAVQrCD+x2AU4A03UXo1MCaFCvnmfgLx6nTMQyX4qs/x7rBflgtiXS6avstNn/8VIMCA4/OcZFmPaiYIWDu9n/owV8WUCOx6tpngiP0Uems4Lhh05l59Cog2UIfV4u0AB9qV5EvomQLA4eOYTdHhgdzrFE8UHNlSU9FBAyMbxsE8tpFCLIw1bki
 87i/S/51
 9p21hptCGZZ2T+Ikw9g3j/wa+u5256ZgET5vFMj3KJYoTL13EdPQw+IP+0kaBWZg9W22y6JwRQ8TiH12t4oPpfxGUHVEC4QVr8heLEAwXaDakq8KHHRNgoywPs9LpM+5/7YUmHNacOaHeGAVVshe8nSx5xTgt/eAtG5qy3IChUUKxpZPwtaCQ757sSWQVEUdlU9CILztqmTNL/8VqQTwz7iXddAfIHF097saxFcMDsH3+dYjRqtNxCUTA9K9q7/UFYDeOcjJPVLGom9KRY/MutK6x9hpuhH+fA1DqtHQiutnaDA6VYjV3aC5JO28lvQL2338CDbTpejXI0sta5a3Ka6sb10VTSQZZULM6ITgE4TG4wZwEOTSjTv3F18oHMbBcoeS14NXktqTRU3/Wd2GX1OiUPj4CG//wqkTzaoZfDBB9IlR05poYYMYKPVAseETBjXD4S7ahWklpAp1+3XcVgGtvjJOwBrRDCnUkfaonjgJE2C6mC6F7BEo1PIxTnjMktFFj7WQqlfvvdLb7lV+0yt0wT7Wptj1Dryn1y16Nl537lrKqeDLJKWYctZtGm6gHt5peCSaK6iizLWSY3CzOczhadg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 25, 2026 at 02:10:45PM +0000, Harry Yoo wrote:
> On Wed, Nov 18, 2026 at 04:06:29PM +0000, Catalin Marinas wrote:
> > On Tue, Nov 17, 2026 at 11:05:28PM +0000, Catalin Marinas wrote:
> > > diff --git a/mm/slub.c b/mm/slub.c
> > > index 45e077c7526c..13b8e57d6dae 100644
> > > --- a/mm/slub.c
> > > +++ b/mm/slub.c
> > > @@ -6278,6 +6278,14 @@ bool __kfree_rcu_sheaf(struct kmem_cache *s, void *obj, unsigned int free_flags)
> > > 
> > >  		local_unlock(&s->cpu_sheaves->lock);
> > > 
> > > +		/*
> > > +		 * A sheaf allocated with kmalloc_nolock() is not tracked by
> > > +		 * kmemleak, so neither its objects nor the rcu callback queued
> > > +		 * after it would be scanned. Fall back to defer_kfree_rcu().
> > > +		 */
> > > +		if (IS_ENABLED(CONFIG_DEBUG_KMEMLEAK) && !allow_spin)
> > > +			goto fail;
> > > +
> > >  		/* Don't wake up kswapd, it will cause deadlock under pi_lock */
> > >  		empty = alloc_empty_sheaf(s, __GFP_NOWARN, alloc_flags);
> > >  
> > 
> > For the objects queued in a sheaf, rather than the !allow_spin fallback
> > above, it's simpler to move the kmemleak_ignore() call in
> > kvfree_call_rcu() before kfree_rcu_sheaf(), so they are treated the same
> > as on the non-sheaf path.
> 
> No strong opinion on this but kmemleak_not_leak() would let kmemleak
> track objects queued in a sheaf?
> 
> Wondering it'd make sense to mark bnodes with kmemleak_not_leak() as
> well instead of calling kmemleak_ignore() on all objects.

bnodes are allocated with __get_free_page() and these objects are not
tracked by kmemleak. Instead we'd need kmalloc_alloc/free() on bnodes
but I think the existing kmemleak_ignore() is simpler, it covers other
cases as well.

-- 
Catalin

