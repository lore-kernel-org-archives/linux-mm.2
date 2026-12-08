Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A5ECC60A262B
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 18:43:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eAYRj+Bq
Received: by kanga.kvack.org (Postfix)
	id 7F34C6B05B2; Tue,  8 Dec 2026 13:43:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7CBD56B05B3; Tue,  8 Dec 2026 13:43:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6B9DB6B05B4; Tue,  8 Dec 2026 13:43:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D8C246B05B2
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 13:43:26 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 0D4851A01A3
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 18:43:26 +0000 (UTC)
X-FDA: 85521688812.25.E14A484
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf14.hostedemail.com (Postfix) with ESMTP id 76661100011
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 18:43:24 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eAYRj+Bq;
	spf=pass (imf14.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796755404;
	b=lWnvz+tD/Xs6hdq2kGZU2O5NEyv1afYcXeCjmKShUxBnyfVo07Fb8Yumi+HF5QpcXhvw1D
	Y0Lm1MSc6u/2r4x2yOUZMNJH+K/I4ryhTLCVZNVutmufw60nZ+p0+bEtODza6/5ViOGBkV
	mCmuyY34TdefPTUSoouI3HkfKCswRc0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796755404;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Oc8lpdVhZ+qI9Pycl81Bq87T4Ohqc8zF0knwJ++uqtg=;
	b=h4CH7UWy9Z/EKtXSyyiCzGjx+sgT8FoUsZN6SqABzGkK8AZj8ZjNeXbE7CEBaR+l+nm7WT
	nq6/aIn7zf2Yciifq+8bXgKQGHkvgFVsrepl5sP73eImCXfdzv/n/56t0S6dCPEUvZPKKo
	4mcZ+qnpHZGIhXJYxGYxxpdl+Smsw3g=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eAYRj+Bq;
	spf=pass (imf14.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DDB5E626D0;
	Tue,  8 Dec 2026 18:43:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29D5D1F0092B;
	Tue,  8 Dec 2026 18:43:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796755403;
	bh=Oc8lpdVhZ+qI9Pycl81Bq87T4Ohqc8zF0knwJ++uqtg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eAYRj+BqgLB/jLRxBYayFhVnuy60eWoNZ+cUK9jRtW0Aru8r8S95Z/NxP/ZDj3vhr
	 vqf69z6Mt/cqphOqzg/c2iYO3KqLgUrCWu6n2ZYycVqVLnBJ5xusiGrxuB105+mJ/U
	 Y96uVaky4K0itkcRGUk72FbNDgp59dLaeBLX8yY42xn8qnfQkllsouVMZMXgyCHEhS
	 VH8MqktFRSIbiCv5FnfS9OUrS8dgG438y9Nqosiz+zbcDwQ8ECB2Fnri/WIdz1Fl/I
	 jzNsZcuJEW7wC6WCnOP96ZbsPL3EK6Qk76ifetcOmo4ypgvfTI0NE8HhSSeLK1SBBC
	 vffJ0h8koppbA==
Date: Tue, 8 Dec 2026 18:43:21 +0000
From: Harry Yoo <harry@kernel.org>
To: Kairui Song <ryncsn@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Barry Song <baohua@kernel.org>, Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Meta kernel team <kernel-team@meta.com>, 
	Linux-MM <linux-mm@kvack.org>, 
	"open list:CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)" <cgroups@vger.kernel.org>, stable@vger.kernel.org, Chris Down <chris@chrisdown.name>
Subject: Re: [PATCH mm-hotfixes v2] mm: memcg: always move nr_pages on
 reparenting for all zones
Message-ID: <axhNTcxU-BWU47mg@thinkstation>
References: <20261207-mglru-reparent-fix-v2-1-a8bf706f8b62@kernel.org>
 <CAGsJ_4yLKOUsYWuDekqLVFcw9_W3BRqYYaXrwdvXM9UoABHi0g@mail.gmail.com>
 <20261207220721.d233851aaa3539032ef61eff@linux-foundation.org>
 <axezbfycwzxsFa87@KASONG-MC4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axezbfycwzxsFa87@KASONG-MC4>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 76661100011
X-Rspam-User:
X-Stat-Signature: 5pr4khmh7pz5ycr53fptr1h1n31xuiab
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796755404-243222
X-HE-Meta: U2FsdGVkX1+YN+0eemg+ilL1bgE1DgS+5IsFuSNpUjguK9NEgp7Q9CnKrYXAzGpS9t/5/iAExJr6qZ88aA3EDKMUSr6ZvbhViti4aOK3mETU0f5E042zjhiWtf8ykdzQWTZGyPh1tLkQuJz+SsCtGAuAavuse4bnNwsQVFnOq5vJvk8u1Fy1zX4KhNaOZY/HhuM8kZsF2JvnK49OE/fw46f7d4CNJiPGPMRLRxpAlCRX/kTPQJBLIN4fyThksmdy5BL2N7RrIFCKpHzBGjgDRokBd1xhM2iQX44gTVZR19isU0lKMm0RsvMqUR4csXLNJ5RCob/RviK/WTRn/YJo7j1yIrhtfToYhww+s1yS6ecZSqphA+3RlTxdjw6dwz5M3LrQpnQP1zsBJ8mYV+Q3yn4U3VIB/2d6gmxQYVZ72GmSBEoPqB5VvE5QFxQQHe+nbqDUJ9XKFMuNfLRxHw2oaAbFLZX9Ry2LKAu0ag5K0fo6yS2jlyR1V5wPiEAux5b4YQlmD5pRXW7u24dXbzPPlpqiK4ZbYPt7i25+0VE++DWn4c5FosY8cldmadx6+DJJmcccbRVtUpqG0G8UcZTwoHCh/sVxWZZFi1gJU46BMyaUbBr7k9+Sl+97OfK6ckZ8IT6ltXzEblPrBLa22N0g9i97wYT16vATwpEW1XQ40BaRkl0tyvmld5Pu6tUF28LsEIduQLBTw+hXcXF8mn2rgrEfE2dTkKt70pqwN35j8LN3JuZNGoQ9TbUoglWvdoKO8is53qwi20V2ZsQ4mSxSjoERkMxotGTRxlFogHFGJd2jdwMteG1gOYi24lbZfk2xPzvxBFmUrRGX7ccx2yKq3gRaIoip0PCHTaw5U79+1OOMxFsAwQ9NnUYxWmZ8HzNGUQDUROJywbt+D0MWmb8xDQXKZoX3LUSBhAH64AgKDjyrAq9aM1eLffBiBZT/f0cbhKvZuYWn/wiRJviFL6t
 YJrtOgA3
 R0L2op0r57909fhMOlg4HFMuNxoJTx67IXJ8/Mja6UxTUVVNSYj2mHi+kve5XWpZkQtuAg7yWgnN0gHrjIOGe6+b2BYPYseFiuX9BUSwg9dx04zzP+RO+bqQO8HD+61Irf05SBF/aZAadefPu9KyT8Gjj3v9EthSKM1Rm28QlMnVQ6RkK10t8h+OpxBfnKu+zVrcsUOCtGMdNUc6QtJxWAfiJP9dTUKHa/8uYTg/JnHcGNcKvw03EeYza7eJKkprqd8Ut1zgp4HlkzHsTK+74iBt0p3PwvL6jALiSfZWBzNxEKU/aybbUBe/CdbQmYM1a0AFuAQhGCTarXv4zqIxXN4ck7x18Aelg8WjIictAprbhCLf/lFKhMC6PyICryAc8CgGwEIHYVb6vNW6LKg4XQpjfBxPEc8fgA1atkEZEjznYy0YSh8+ci8FaBcZ+Iht3+iqJScI0TJ5efopShv0NW5VpSLtAqqc6bGU4cG2bmilXikae0InwYV+DvOfgpvUCWoi5UaAZpfbZoIbF+UbIqNEYG4+TS8pKhOwx63U3N/qSp88=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 02:09:08AM +0800, Kairui Song wrote:
> On Mon, Dec 07, 2026 at 10:07:21PM +0800, Andrew Morton wrote:
> > On Tue, 8 Dec 2026 16:22:28 +1300 Barry Song <baohua@kernel.org> wrote:
> > 
> > > > ---
> > > >
> > > >
> > > 
> > > Hi Harry,
> > >
> > > Out of curiosity, in what scenarios do we actually need to switch between
> > > MGLRU and CLRU dynamically at runtime?
> > > This has turned into quite a monster, with tons of corner cases.

Hi Baoquan,

I don't have a strong use case for this, it's just fixing a correctness
problem I noticed :-)

> > But this patch isn't only about the switch - it's also about a zone
> > losing all its memory before the child is reparented.
> > 
> > That being said, the patch is quite a pain for my merging and
> > scheduling plans and it seems to be churning around a bit so I'd like
> > to pull it out of 7.4-rcX hotfixes and into the upcoming 7.5-rc1 merge
> > window.
> 
> I'll send a FG v9 very shortly, based on Harry's v3 I think, (I've just
> done the re-testing after rebase to v2 and just saw v3..).

Apologies for the trouble :')

> The
> conflict is purely because of code shuffle. So Harry's fix comes
> first I think? The conflict is still trivial.

That's the usual process I assume but I'm fine either way if it
causes pain.

-- 
Cheers,
Harry / Hyeonggon

