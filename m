Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 076A7606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 12:06:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=YXCAo4y6
Received: by kanga.kvack.org (Postfix)
	id 2F3E76B00EF; Sat,  5 Dec 2026 07:06:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 27D326B05B1; Sat,  5 Dec 2026 07:06:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 146AE6B05B2; Sat,  5 Dec 2026 07:06:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id E7D126B00EF
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 07:06:31 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id A2C27A0505
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 12:06:29 +0000 (UTC)
X-FDA: 85509802098.22.BDC10CB
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf13.hostedemail.com (Postfix) with ESMTP id A1BAD2000A
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 12:06:27 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=YXCAo4y6;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf13.hostedemail.com: domain of catalin.marinas@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=catalin.marinas@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796472388;
	b=TKrQsggTnX+EO8+bjXdO57niHhBzymL1JKlT/SwRkfG2nTd4ra//iNzmVB3VPKM4h5scva
	g0spKsoG2KXFyIecfPXyPSPIHSPPh/zhp1I0518A08TevteGSaTTeSMKcP0/jpc2M5O171
	/sLVMsDeq7wcOUpVwhzHWR2i6aeSbK0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796472388;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=b192qnDDK6l+BdXz+7wRzL/7clU9tRORT1+GrIjxVRY=;
	b=Ux7zOABlPBJud/8wBNMI5JuDh0IokuUULzh8qFXWUpNtbwLiBBsLFEwdoHbLjVyelOzTj2
	09ks665spVPW6ksmb6i68fkdCzpMRsY4FjtqOPCkQVGh2+GDF2MBXIf4UwEeRHeVvsu1K3
	nAy1qPF8XJ4kBNnpLwhcdq3nVJLkYRs=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=YXCAo4y6;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf13.hostedemail.com: domain of catalin.marinas@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=catalin.marinas@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id A2E9914BF;
	Sat,  5 Dec 2026 04:06:22 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 5FC6B3F632;
	Sat,  5 Dec 2026 04:06:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796472385; bh=oRff1DfyaVLw9FqfUqLTbd0Lv4jqbAKGojbBapYzCZs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=YXCAo4y6y6jJJ5AhUsKqC/rS3nS6xpupPXNrXi9FX84zzitsEU1HyyI4tQFrVHJCk
	 7q6HDNvteDcxrX591PU+lrqqOW6SpH1HEDkm+VSQQjE58MDxbkW/gguCmWRERZ60JK
	 0LipHlwLdzg6GRKhZ5t8BxnupJIprBrkxiirSZ4w=
Date: Sat, 5 Dec 2026 12:06:19 +0000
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
Message-ID: <axP-O7j86s8DqrFd@arm.com>
References: <20261113151837.123795-1-ngocthang2710.1999@gmail.com>
 <0e626675-c6f9-40d7-a4ae-de069154ada2@kernel.org>
 <avzduIJralOKBgxK@arm.com>
 <av3NBYxYXyYk_tjS@arm.com>
 <awbq19zVSt5cqM2V@thinkstation>
 <axKZT5kyaNJW56yb@arm.com>
 <axKxt_M_jhbaj5Eq@thinkstation>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axKxt_M_jhbaj5Eq@thinkstation>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 5zw5rw98fc7jypxynfrken6wigoms441
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: A1BAD2000A
X-HE-Tag: 1796472387-8782
X-HE-Meta: U2FsdGVkX180difYgCaIZ94OtIlZmzBibkGvshc60NPdwIszrF3LTrm6zhqjE0fcpcrwcss72gzMix919OO3DjJ/FmZcDGJNq0vAMCpGgjap9rGfvwjHdGQ+CTGxV/J3maRJxUlxjhoH523VWMlwS43N4P6UtjWMawUr4SKA6eklSbi1s8GSOnkIh9e0YDgtUjsGskHMyhgqwLoPRJjnkmuZPDCiZdNfZteHJqjdWmfIyRoZnup3WECnyezPE/F55YfHQVHzaeNRQH+umBGYHnxm/Jl6iPdUvB+zR3Yr+5v8zO2l/Mou5cUNg3uhd5tmrvxdjbMBU0tWujo9XrOG1ywT7zHBCKWpWdbe68w0yaWXSQXDe31YDRGaSyZ8daooyoNWHs8pch13k91mV2GaXMjEmzmisoIiO1CDPa6Bae995Qodu8fpcmobFywkBlZS60ht0dootiWIdrXYTZlLs9PteDsJuYyLa428X7uXzmfvSB5O4ezZL29TGKVu4Pqnvs0GIBPigsSGI4AKCan6bJ+LXA+l2ZlgxhcxaPN9PBuvQ5gkoq7B92ri7/IcF/mlDwWw6pLSd1G6/F+jyTrg/jbMeqUQVL8osKgGirDjVBDDteqjIFXcnjaaJPbFDGfIzpId5NYAB4Rrq5D1bBtTQReaFpDNWxNU2N+pXA69gDiUt9TZWvUR7H7tzypYqiaVfpgweTA4i7V42IQ+5ltFOvt/6Yq/jMphJWYx8QywqKD2aGU4URsKoso3Q1YZbuO/M4Jo3KWlcBDbLWpqxnR4PB56bqT4RPjOk2HwCBefic+oEVDy70qrU9ln39lHYU9ia+75qIJs5V4/fhUGNBqhmLy+qCqwWdicZ7uGkqH4hRMf+92PcHniKpqHcnrTcSt6CnsEYw5zq2O4cHscFPhuJ2CkPKDl3UAp6aFTH7QXZCFa0nOmBX61fTJMlBk430RyHwFlD1EVEGG6BZVdRik
 TkAyaFoN
 BiVntN+KJehDx2QsDx5ExsD1XDPEvSUhEocTessFSxV2TbpQ1kxapICMv1Nz3ibZrKMqKT5Ri6lmL28Eqx6i98qVju/Ta88f70sL7caIG4FQ1Wtm+kjpY//iYybSpDRxOnZFhnU77WelgblTmTv8wOTV0Gk39JVwD3znbVlOZczQ+TWm7p03+U5ILZOseYVa6pt+K9j6JQyI+AbVUoiuf0wAGUEY8q4VcX1cBFl5oTYtNuIYd5JAemySIKB10lnKWEKdS9LPcon4/eqhCEJRK4JRQOW9EnHGZqinut+kOhHIgAOMTFRCtaSnQJ9u3WQ9NCuMl8aBUdpOhduf9J12+tt1jp53KgEbCoeav4+gQegUwyG7aAvMUmj+wceuDzVn3UpjlBeL6IxcRzOwjvR3d1RvdXPj3c6Ez+V0P9QHwpOaQyV2RpA9r6gjYtTLr5MRRTSsXALsPouC7mU7hnfPfbL9zHLtxDO4+kcXor5OJ0fy4spKWYX/W7n2/5bDPGGrUR8LoC/OGKYTz3LkfuYb+4hAxUZOTCdFeHChLQkVN45auVZngyyJsvHLnjHcwickemdCeLF4K/LKdJT1nq9q/vhcRD04xsROI1v2Xep4hFkNe+MOCIJiHygOZ+gy3pLURp4TxRUZ0BaSUdrHhUOg4lP9hsWNElKIqAt624ajOVsP+rvg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 01:04:42PM +0000, Harry Yoo wrote:
> On Fri, Dec 04, 2026 at 10:43:27AM +0000, Catalin Marinas wrote:
> > On Wed, Nov 25, 2026 at 02:10:45PM +0000, Harry Yoo wrote:
> > > On Wed, Nov 18, 2026 at 04:06:29PM +0000, Catalin Marinas wrote:
> > > > On Tue, Nov 17, 2026 at 11:05:28PM +0000, Catalin Marinas wrote:
> > > > > diff --git a/mm/slub.c b/mm/slub.c
> > > > > index 45e077c7526c..13b8e57d6dae 100644
> > > > > --- a/mm/slub.c
> > > > > +++ b/mm/slub.c
> > > > > @@ -6278,6 +6278,14 @@ bool __kfree_rcu_sheaf(struct kmem_cache *s, void *obj, unsigned int free_flags)
> > > > > 
> > > > >  		local_unlock(&s->cpu_sheaves->lock);
> > > > > 
> > > > > +		/*
> > > > > +		 * A sheaf allocated with kmalloc_nolock() is not tracked by
> > > > > +		 * kmemleak, so neither its objects nor the rcu callback queued
> > > > > +		 * after it would be scanned. Fall back to defer_kfree_rcu().
> > > > > +		 */
> > > > > +		if (IS_ENABLED(CONFIG_DEBUG_KMEMLEAK) && !allow_spin)
> > > > > +			goto fail;
> > > > > +
> > > > >  		/* Don't wake up kswapd, it will cause deadlock under pi_lock */
> > > > >  		empty = alloc_empty_sheaf(s, __GFP_NOWARN, alloc_flags);
> > > > >  
> > > > 
> > > > For the objects queued in a sheaf, rather than the !allow_spin fallback
> > > > above, it's simpler to move the kmemleak_ignore() call in
> > > > kvfree_call_rcu() before kfree_rcu_sheaf(), so they are treated the same
> > > > as on the non-sheaf path.
> > > 
> > > No strong opinion on this but kmemleak_not_leak() would let kmemleak
> > > track objects queued in a sheaf?

[...]

> I'm kinda debating whether v2 is ready to be queued to slab tree as
> it doesn't handle a sheaf allocated with !allow_spin and you suggested:
> > For the objects queued in a sheaf, rather than the !allow_spin
> > fallback above, it's simpler to move the kmemleak_ignore() call in
> > kvfree_call_rcu() before kfree_rcu_sheaf(), so they are treated the
> > same as on the non-sheaf path.
> https://lore.kernel.org/linux-mm/av3NBYxYXyYk_tjS@arm.com

I think v2 is fine to queue. The remaining !allow_spin case only affects
objects queued in a sheaf allocated with kmalloc_nolock(). IIUC only the
slub kunit test_nolock() can create one. There is no other caller of
kfree_rcu_nolock() yet.

If we want to cover the kfree_rcu_nolock() case as well, I guess we can
do a separate patch with the !allow_spin fallback. Moving
kmemleak_ignore() wouldn't help since it can't be called on the nolock
path, so I dropped that suggestion.

-- 
Catalin

