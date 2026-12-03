Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 87D39606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 00:53:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M/tsw/4l
Received: by kanga.kvack.org (Postfix)
	id 805456B05B2; Wed,  2 Dec 2026 19:53:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7BBBE6B05B3; Wed,  2 Dec 2026 19:53:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6A4E16B05B4; Wed,  2 Dec 2026 19:53:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 47BC76B05B2
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 19:53:40 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 138CB40529
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 00:53:38 +0000 (UTC)
X-FDA: 85500848916.03.AD68224
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id 63BEC180010
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 00:53:36 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="M/tsw/4l";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796259216;
	b=y3YkQJugwoae0y5MYvHznLukl4loJ+uolsD1uOUEs62eVNX1YgABhFkiEzPCMMyE1R+Hrp
	pSTR06y6tIBVG1q9Fiy8LKpQrtVXzVN8i8RlzH2P9Gr0H6KUzf48F2VZtUVC/iElFZxuAO
	fPRlWJNZboWqy1IgbxkiYfPJggy9b9g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796259216;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gMszZIqiiYuVNGWfw6bZPAhTjv2Qr/5v0uNTU1PhmX8=;
	b=OmxLMBlsAxL/z+pTvZjS2ynSf8vPbIbhspoIwrVFwzQMj3Xo8iXhzpJKRED7fi54FQldGC
	IXH3P4oKcxTltaSbXR0MNMWMAjq8RzHQ8GCL2oM+HUHy6MJiMH4RUfQtVvI8WPzmUXyEaS
	nlsZStC16QNMk04hsKyDGlioXFN5Wbs=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="M/tsw/4l";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E8F9561B23;
	Thu,  3 Dec 2026 00:53:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AEBC1F000C1;
	Thu,  3 Dec 2026 00:53:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796259215;
	bh=gMszZIqiiYuVNGWfw6bZPAhTjv2Qr/5v0uNTU1PhmX8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=M/tsw/4lYsI2LNsmAbj2PFYkWku+Kb/iGVBH9zdiRBFIo6mnqeoaQc1F5lWMw4m8o
	 JBlnsRIhT9HLIG/0NqRCvE3E/rAar5UIYqfSLR7HsxuYSMqQ9GT+fagvehgQpIBLjQ
	 SjJsj+R9EgkhQhWX1P9P5w2G/Ks49ErbaPgUDrOmeXxEzWX29e4iyUILh0G2njt+AT
	 5H915V4v205Zi0qlziDpTI+1pnOuCDRIk/227qCvjooLCIqTv0fCowDpJjBfLb/sho
	 cWKTAks6DK/uRAyUTOmkdVtAs9z6mCKM4YMXQioVj++l/sRNI2XJ+vch4OM5bxPwp1
	 CApm4w+xc2GBA==
From: SJ Park <sj@kernel.org>
To: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH 2/3] mm/damon/core: apply damos core filter in __damos_valid_target()
Date: Wed,  2 Dec 2026 16:53:27 -0800
Message-ID: <20261203005328.1139049-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202194022.8775-1-ravis.opensrc@gmail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: pfmpjrtoph114pnfzok6uwtery6tyhxk
X-Rspamd-Queue-Id: 63BEC180010
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796259216-780374
X-HE-Meta: U2FsdGVkX1+glgSzRY0lS91ifhkw7jfG7aeoS2iSLZI7br9htM7fAN1ROwprxBh0Vpj0jYAW8pJcRf9YkDcA0n29n7H8rGLe4cUA1zUTSUPHBM1e7qaIzzJ4IaAI78zw+Lnc5ZCPL/fr7TUEhxjbzF1wCSLDMeL4qRwwK7jsDS/v97od97F32Pbnz6EiF1NI5PcifFMsfIUII5wRXf1up/D4OQVItAyM09+7RRNTQcBaDwKUweZhTCyfbh9kLrE+ExZEmW10sqfxHdHtL5Al6yN7s4mFcJ1NsZQ8JbWZS0TTOgmWchC5fBHPVCbS6lc20Yco6evo3IuchFA2uplgVEUQt8y7cFo5ok1I7bPWW350EWLwbTPO5x9D8Nsqtw5XZXfiBFGV4jxTKV/R9SyLRJejFiLh3VWuEwzSEa+N9ulo8Gvw65fUNnBlQqQoMe0HVv80DtCWngqaxMkq7vdP/SUulgEnYaxAUbDre0h4AZKsLtLGtCvkkLqh7ckx9duvmHKm6IV1wZaLeFpWsqKZhqWLT3gT4dTxaXK2HGpcZIJ8jBDAGpUYSA2K8In2ecuYLE5H1HcxtswLgibYnV4uGaKBrXmUi+EGexI0WEDuy749lF+DwLyKQMrGBaQ7KH7GhdNGqJVBvH0k2QzMe/VR/3REoo21Ub7LHksYw2kXRiwfATvXI7KnpT4Pz0tb07FV6lJrdbZe0aEbIQHeM5xqLdQ1Q2RkER01vlZU7ZsaH4GJj2oZPCmriynXuK0PWw1KXg//1uBSIcNO51w+HjsuniYQ6HNMWmf2pM5qh3M7AawI+Lb3zIlwhrXpWKmoRK7dDyoVZLS8ITExYsEvXT+Uq2Pezg3UVCjjOodY+ZotSuHc3pdjr6K+NDjIOzDJWlQqxjZxlc88uFKnmBqAR4puwZwwNaJGrbfmwQGJqQxvtHmnz8kYMHIBrgw8KEcHAdltwsaXN1sEwKj9KWNpTXe
 CXszB5aH
 VQ2qqoB+3uIcht0pq/JFd+4h4UefOFmLKEh1zISJwbF0OTe2csPbhk8mqx1y8FVMzFijcLH435u4joC86RKlgOoRuIgPvom/Z59BEauj3HUFo+NRtPbH+wPUejIBC/n5c6L6ClJk9wPlJ2luzPBwo0tLSBjBUPYeGi4SndPfCvZbZkb/CgAd9VYDX6PBmAefOip3+JjFzx0FRgXGLAA3fcVLJyJJHSnnBNVL/VPlcqJ37jFzbn2fK3xjpR0UyVXwmAn3NHozIEfISRoKE6Vz/zt2NeQq9EUk76Zp7bxxpPr6qiQOnv4FQ29Na5ZuruKofCydzZTI0L4VCyx1BzS2zyDglmRl8nsxpZEfA7Z0Ve2dR4ZumTi9cn/wLr7auRhjvBG9/aL5CHGVRJ52OM8Hb2VnGs2Ciz8u/XhwvQypUkzJwFTNzcvJqIIxv0djxgf9v3VNjJn714IvDQASeyIQpASyDoDXYWQ+9rDpgyoPzQJcq74FTGvAVZ7fs8gpO1OcHqE2f6UwOxE6WDtqx9XzzRp+mgwHr2zNNUo/M7cZZ04tjO58F9mErop/d+BV4c8Uh3tkUC7lE4oChiwuUiOUdqImZuZl/h/juu5LN
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ravi,

On Wed,  2 Dec 2026 11:40:22 -0800 Ravi Jonnalagadda <ravis.opensrc@gmail.com> wrote:

> On Wed, 2 Dec 2026 07:15:16 -0800, SJ Park <sj@kernel.org> wrote:
> 
> [...]
> 
> > One consequence of this change is that DAMOS_QUOTA_NODE_ELIGIBLE_MEM_BP
> > will be aware of the core filters.  It is a sort of behavioral change.
> > But it is hard to imagine users who really depend on the old behavior.
> > The new behavior is rather more intuitive in my opinion.
> 
> [...]
> 
> > @@ -3218,7 +3224,7 @@ static phys_addr_t damos_calc_eligible_bytes(struct damon_ctx *c,
> >  		damon_for_each_region(r, t) {
> >  			phys_addr_t addr, end_addr;
> >
> > -			if (!__damos_valid_target(r, s, c))
> > +			if (!__damos_valid_target(r, s, c, t))
> >  				continue;
> 
> Hi SJ,
> 
> This breaks the single context memory tiering setup [1].  Each scheme
> there has an address filter for its source node, but
> node_eligible_mem_bp needs the eligible memory of all nodes.  With the
> filter applied, the DRAM node is never counted, so the goal of the
> promotion scheme reads 0 and is never met.

Thank you for reporting this!

> 
> Could damos_calc_eligible_bytes() skip the address and target filters
> and apply only the others, as RFC v4 9/9 [2] did for probe_hits_wsum?

I will post a new version that keeps the old behavior.  To keep the old
behavior, I will make it totally skips core filters.


Thanks,
SJ

[...]

