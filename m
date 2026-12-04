Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 273F1606A332
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 14:53:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YiVUBkoK
Received: by kanga.kvack.org (Postfix)
	id 4210B6B05BF; Fri,  4 Dec 2026 09:53:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3D1AD6B05C0; Fri,  4 Dec 2026 09:53:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2C12C6B05C1; Fri,  4 Dec 2026 09:53:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 149A36B05BF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:53:15 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id A9EB5A7F08
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 14:53:14 +0000 (UTC)
X-FDA: 85506593508.22.E923A89
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id 10B0BC000D
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 14:53:12 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YiVUBkoK;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796395993;
	b=XE/huUFBLiveD0draenk4b2ftcmgQZo0Oos/D3EGcVP4+/lUx9QWPCq6/TDwgjfb+HgWi9
	ESOAYCxze7Oc5V9Sfl1v8GFILqp/PXZ+QHCMTPn65T0Rd666tu1+0xGjBobybCtPxH8qCd
	cTLuJbHxI6ZnaVhaJeS5g+ho35qzxVg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796395993;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=A1vIBXHyHyyQECa+xDPESpga+2ag9Ei1ghC2QtpCxuI=;
	b=w+j9qey7zrlXRna9Zl71Gg3mkKBRViHkqQK2MclQjMCJxpkdWKVYdRjoh6OM0xjJJKW1hc
	IqVW4KwlnXiEqqO3SdT1LJne/n+evSPqHueGMIxhzbk174E4YG39nSqQ760+QhbZKe0vBR
	LqufvpIC8QxbYfc6b8fhXMrKN5elYB4=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YiVUBkoK;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 78380628E1;
	Fri,  4 Dec 2026 14:53:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA2DC1F00A1E;
	Fri,  4 Dec 2026 14:53:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796395992;
	bh=A1vIBXHyHyyQECa+xDPESpga+2ag9Ei1ghC2QtpCxuI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YiVUBkoKMR/Ij8dio7/z0aZVNlphhGWl43pHyZIcC6PQxA3aaMS7GvGF9qEUHxOzW
	 TlK3oBN8n1xK4gBY5VBuCcCo9NYkzynEEStKqEvCOSc2iQP4U6q+9dg5Syzy4HwwDb
	 uHPSkMcGDGjB06qo/3kmm1apJ8qDI5XNyRVSIMkAVjeZWyRzLPA5EYrFytj5G7vn1w
	 s8F1G/NcFMSYl9xRsXCw9fzDGBdsstUD4gJZhkyKlFELdY6cXBEBkXVUs8oQOCJMZl
	 WpXywDmlOqVVrD4xTHB8tn6dC2dt8E/foQ2Loy2tgoQVyEyKjsLc6WnjJU2uHJ06PS
	 KJeMZrfCa893A==
From: SJ Park <sj@kernel.org>
To: SJ Park <sj@kernel.org>
Cc: Kyuwon Cho <kyuwon.cho@skku.edu>,
	Andrew Morton <akpm@linux-foundation.org>,
	Quanmin Yan <yanquanmin1@huawei.com>,
	Aveline Noir <jm5905938@gmail.com>,
	sashiko-bot@kernel.org,
	sashiko-reviews@lists.linux.dev,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH v2 1/4] mm/damon/paddr: prevent address wrap in pageout walks
Date: Fri,  4 Dec 2026 06:53:04 -0800
Message-ID: <20261204145305.581638-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261204144750.581395-1-sj@kernel.org>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: gdwd8uytqxt4zxadbi957idezgj9qcue
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 10B0BC000D
X-HE-Tag: 1796395992-618489
X-HE-Meta: U2FsdGVkX18R0xstf9gwUT0a6fwBsr6d6SoE1Pz8W4ORjLjd7++/jvXhpVc6mI6vQtCoubjGg423vgiNchO/onrnefAX6GSRqbh1QT6IhtxDG1VRwlmNtg2uxGKWEIhF+klWF8N4grmGGdHDqxalPutiGUliqhIGG/JrOnoHqxhFkUSRkPx7+TBufk9Pyz60dDBTG5WWy0FnMuBW1uoe6TwdsvN1P2bIJ75vHeDtTufhAvaWstgnkDyeoq8zfpg2/plB/Oz89dmJ5jG1KCPgi8YCbhxeKma3+LalEWENawpBps2X8L+JDIQXMkLHt1SXDC55B13tcCDpspOZ7RlLKrkx5hWhpg5BQGTZnQZf+6MzIV9DHZ3omTsrjkggv9n5vzRSzptjQjEg3PwuJxz05JnnkwnyH0MNJMNzA2FqHB8S/1D70zKuXUAKbBYiRPeFxp/IIENyc+1v4Fh+9NMFjtr3i6CMLB7XFC3rUxep3KITNChk9u4Kjeb3D4u+uZoECj8pS3+ZL/ZQyS22+p75eP1vSTNqIPfz0yM2qEseNwlDcRIpOsuHEs6438TAMNgZb0+PvGD/AxB2OlcKVT/mqGprcGrTD++/7iXLVByWXzwxCumBDWDu1MjGfoFcoxzp1vnkdL6yZbG+4RLYMpyk5DhImcJ7ezlQdANPKRKtg1XzL6e7m/zcFq6JbfWPhtPrZ4WVqCeJxwvv2h27k0O1OIvft/rz+OGN9/VNUE0nWZfj9zBGJh7TDsHtKRE0Ais4GzoxxvKbycMA2k2hAEXPyutNARlpl8JkLucGQR06Yxg90uS8/shTMU8xm/rwdds/Pedqnl49oau8ZFAyCNguk/sFZ6M130+Y8M9L6/ZTiqY8w2Q+BXkYvbpZIlfdl9844XecVJfJUF9E2FM9QXw+5Y9G9jGC5JrZ3HFB89SHrVM9fTiUGernnHv9lIEKDb588wgy7X/dFWWT3lCtPub
 SoQjI6pP
 S0KEks9XwlnlifdKbj+GeoCAcAPX8Z3O4RfrLbG7z/VJTHDhhyVsfg1EuYKRmscoQOvw2ULp0b+hv4WbhXz8uvxeVIQ03EsQxOeXqmdNA+OjEZ0/9WNmaR7WhdqlvLCQYZhANXFufMnDFtcgyiWVuaw8hnuaMi/UlSmxvVJMECEmvDlNZ3rbB3VgQEL8iyuHNR+dfREXrluwqxb1knPROSfMjCLHIJr3cByVShSQpHm/h/GDmXpcfSi7FMgretR/9rcb4fl+2T3NZAools50ayDWxEMdhr67FTJxnLQZSLEea76tvBc4Ij658MysiKA6ekfhxWFiaStcTxheySXwt3BzEtemUxE4j8FBW7kaPW6MBJVlNi0se3Wy43QMiJNAOubHk6jpL37bSKyTV6k0GN6mMwb2G7XwUq4nDvbOypl3aXGtcV3InI0wOXnuObzqirqu6gLHIZl/wvQUTpmciCpxN/kGz3wcU/ZQhaRrQqvgLQB8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 04 Dec 2026 06:47:57 -0800 SJ Park <sj@kernel.org> wrote:

> On Fri,  4 Dec 2026 15:36:56 +0900 Kyuwon Cho <kyuwon.cho@skku.edu> wrote:
> 
> > damon_pa_pageout() advances its cursor by PAGE_SIZE or the current folio
> > size. If the physical end of a region is near PHYS_ADDR_MAX, either
> > addition can wrap the cursor to zero and make the action walk almost the
> > entire physical address space.
> 
> The v1 of this was describing the resulting user impact quite well.  But
> somehow it is dropped in v2.  Please add a user impact description.  Also,
> walking the almost the entire physical address space is already bad.  But I
> think the worst scenario is that this could be even an infinite loop.  Am I
> correct?  If so, maybe something like below could be added.
> 
> """
> Depending on to where the wrap makes the loop start from again, and the folio
> status and sizes in the address range, the walk can be repeated multiple times.
> In the worst case, it could be infinite.
> 
> As a result, kdamond pages out unexpectedly many memory and consume system
> resource.  Users cannot stop that since kdamond is busy and therefore don't
> respond to DAMON sysfs user inputs.
> 
> The near-PHYS_ADDR_MAX end address region would be rare in real.  But the
> consequence is quite bad.
> """
> 
> > 
> > Saturate each advance at the converted region end. Calculate the end in
> > the loop for now so this stable fix does not depend on the separate change
> > that hoists the conversion out of the loop.
> 
> Now I think the 'end' calculation should be done out of the loop, if we will
> use 'end' anyway.  Read below for more details.  So the last sentence could be
> dropped.
> 
> > 
> > Fixes: 85246435b249 ("mm/damon/paddr: support addr_unit for DAMOS_PAGEOUT")

Also, seems this Fixes: is wrong.  The issue has started before the commit,
isn't it?


Thanks,
SJ

> > Cc: stable@vger.kernel.org
> > Suggested-by: SJ Park <sj@kernel.org>
> > Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
> > ---
> >  mm/damon/paddr.c | 11 ++++++++---
> >  1 file changed, 8 insertions(+), 3 deletions(-)
> > 
> > diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
> > index d7e01f3fdcdb..a0a310e7bd80 100644
> > --- a/mm/damon/paddr.c
> > +++ b/mm/damon/paddr.c
> > @@ -319,7 +319,8 @@ static unsigned long damon_pa_pageout(struct damon_region *r,
> >  		unsigned long addr_unit, struct damos *s,
> >  		unsigned long *sz_filter_passed)
> >  {
> > -	phys_addr_t addr, applied;
> > +	phys_addr_t addr, end, applied;
> > +	unsigned long size;
> >  	LIST_HEAD(folio_list);
> >  	bool install_young_filter = true;
> >  	struct damos_filter *filter;
> > @@ -342,11 +343,13 @@ static unsigned long damon_pa_pageout(struct damon_region *r,
> >  
> >  	addr = damon_pa_phys_addr(r->ar.start, addr_unit);
> >  	while (addr < damon_pa_phys_addr(r->ar.end, addr_unit)) {
> > +		end = damon_pa_phys_addr(r->ar.end, addr_unit);
> >  		folio = damon_get_monitor_folio(PHYS_PFN(addr));
> >  		if (folio && !folio_test_lru(folio))
> >  			goto put_folio;
> >  		if (damon_pa_invalid_damos_folio(folio, s)) {
> > -			addr += PAGE_SIZE;
> > +			size = PAGE_SIZE;
> > +			addr = size < end - addr ? addr + size : end;
> 
> In the v1 of this, I objected calculating 'end' before the loop because it
> looked unrelated optimization.
> 
> Now I understand 'end' is used here, to make the above line shorter and easy to
> read.  I agree it is a good decision.  In this case, calculatiing 'end' before
> the loop and reusing makes more sense.  Let's do that as a part of this patch.
> 
> >  			continue;
> >  		}
> >  
> > @@ -364,7 +367,9 @@ static unsigned long damon_pa_pageout(struct damon_region *r,
> >  		else
> >  			list_add(&folio->lru, &folio_list);
> >  put_folio:
> > -		addr = PFN_PHYS(folio_pfn(folio)) + folio_size(folio);
> > +		addr = PFN_PHYS(folio_pfn(folio));
> > +		size = folio_size(folio);
> > +		addr = size < end - addr ? addr + size : end;
> >  		folio_put(folio);
> >  	}
> >  	if (install_young_filter)
> > -- 
> > 2.43.0
> > 
> > 
> 
> 
> Thanks,
> SJ
> 


Thanks,
SJ

