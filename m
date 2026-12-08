Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 676DA606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 01:44:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mf984Tve
Received: by kanga.kvack.org (Postfix)
	id 559946B05B5; Mon,  7 Dec 2026 20:44:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 50A126B05B7; Mon,  7 Dec 2026 20:44:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 41FE76B05B8; Mon,  7 Dec 2026 20:44:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 2270A6B05B5
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:44:57 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 90D01C0B62
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 01:44:56 +0000 (UTC)
X-FDA: 85519122192.06.C988989
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf04.hostedemail.com (Postfix) with ESMTP id DD29B40004
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 01:44:54 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Mf984Tve;
	spf=pass (imf04.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796694295;
	b=kMt1V4BJ4NCBcjaeKb+5/1ryTu4kzFuWAfjbaTyVtj/cdU/Lf1Fezs4Qle7LYuAs0OSPJZ
	5RLjrZ37OV1Vi9kF7noVn7edPJR3O1VL/6IzMStMLH9KiURCsSZf0zGuxjRQ8rX55l0NVy
	njhNSE0rbgSdDzzF0oZijWRKdX8MZVY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796694295;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9Da4BpbyRCGZd6V/t7NwzELxq6Qu4y0oXujSZ15Njl4=;
	b=XFOdKl1FfqzbaE1HZGQhFqpaD8B2AIAktKiED66wZ9MjeeH3/JS7DhPlqukOvGFaOIv/S8
	IxkzZOS40c2KuW6zT6tCXgfwRgyCksnzrdfCJeXyoce4DABk0BvA1QIYsYkPyE+RGzMrWj
	YDkSMSCMtJe0h+KFTbzrM0Obzp49YSo=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Mf984Tve;
	spf=pass (imf04.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6682060210;
	Tue,  8 Dec 2026 01:44:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E37F91F0092B;
	Tue,  8 Dec 2026 01:44:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796694294;
	bh=9Da4BpbyRCGZd6V/t7NwzELxq6Qu4y0oXujSZ15Njl4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Mf984TveNSus4Tfb/IeP3GHScJ2UTRvBcJ+Vd7g4BjC1sYZRsKFBllSRW5vMVVydB
	 vbn4zlzqUuTBv6Ab04BEu/Hl+R7jDg9Bd3VTaWCib8KbzkpR0zZ1DTPcqZEjlUA9u6
	 3OwrL2va9vFfzyEWKlfTq+owS2WIxf4F7SR4v02tXqm5oYyKUOZimB7JO3v5dvTWmg
	 y0sO122hukD6Lfd9rM3jTpLcVZeAaOaMHazEMgHAlsqr/sL2SWn4zkhmnUKJdaKe3P
	 mbnwDjJQsZaw7wVyI6TX22RNL0eMgh8G+TpQukBXy4Z69VB5aMdaFt6jZ3LQbxMkPe
	 Hh7m1J8bKcOtg==
From: SJ Park <sj@kernel.org>
To: sashiko-bot@kernel.org
Cc: SJ Park <sj@kernel.org>,
	"Andrew Morton" <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [RFC PATCH mm-new v2 2/2] mm/damon/paddr: return pfns covered address from damon_pa_phys_addr()
Date: Mon,  7 Dec 2026 17:44:45 -0800
Message-ID: <20261208014447.94379-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-254554@kernel.org>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: DD29B40004
X-Rspam-User:
X-Stat-Signature: y7efk9khthot7gucexb5i6x1yki7g9fe
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796694294-194895
X-HE-Meta: U2FsdGVkX1/bmjErdtcxR9T1zfadrMsOwYXUPbuc9Il0R0ivBbwiJ2ezTTYL2R5RGKj+JP7FxcueBoxCdo7dKZXT4kB4Fpq+MoLpSo13XsmbifbNSdw4NymsubSd7X27V2ThXuGeromGflzcAYYRPopT/dpp8pxKCb/wIMebvqGEXB5njLbwyV9OwfGlucY7X0kEs40REh7nYTzRc3fK9QCxSmMjMoF2rBo8k4Crk+eyChrpRbMHMkHNbdHKO178aKsWmTaoSkXCOKIhA5/SuiDlTiga+GIXpYb+HtQc8Uu+dsqBwP17QaHwciPPGKBovoAtP3Uk3e1iR+oitnUcEkBlVQjOt0T1x/daREZQaW+E4koHK1fyAmLwTnitNuVyHofDGZunAgbtxLCQmhXflh1/T9P82TKjstZKa4bCvr7OUx+fe09ZWrbTXl483I5ypUEQ2yTDBGIxtPe9Q8xmLfS8vftBvMbBGcsyN86tnUclYQ5O/uLUXJumDZTaMZSI+98QkV0UylW+AP5oMpVgVN2azJaX1mqXOUfvfZFLsVYAUgZHux15QGGeVmZHWbbDA3P5h2TvxaBoJc3bE+AZtqCc9THvQF9V02UKxh+TwcQrpynAvk0xnhINIpIBO5Kofj9diqxYIBUQQRMO/bmP1W3A260D4SNp0zKdnTYfGHJwXpMU+Y6DgxwRWfBhUrFAqP1gEZvLBM9wUYtE1ajmR5QKAwACaJ5PfqVXcuevL34B3Tl0zUmU46qCHEPRHj5lXKZoaW1JhFfFX2Hfg6hvi25bVmVIPO1waSxLEBwh3w3IXeUoHqw/650Kni9ntBpWMFE4gNmU/Lg+xnw1kuiSD8EnGb9XerQcw9uZP3Z1cE6829pxO1mUI50c4LyFqOe4jED6jznabnVBoFz1s/vLrqlStW4gCPR56kU6Hr75ANojtBZaF6ADzlwgujdrwRagcQgDLsD/OestqtW/xjy
 pbmWiy01
 dmUSOHG1v6q71jwV9xO116emmLo6v2RqevKEl+Jt3dpX6LjwgE2hEJ0XWPf1jB+d95yBOOyZiNey+XBNcz3iJoD0tvBmIulR3FtrDGFHquGyJSL2ihBV0svA9ftmt40/1w9X2EPZ7Y3O655DQQh9IwS21IeWFouiOpq2iHqfMtgOvzlJs3Kkt7DYz2vqLFO3V6INJ+q5ZYhydGQvcq4Om8eoD7pzpH16opt6lfs7soipO4KD4hXg9HWnakppe1gpHezQokKH7H07/+VhQKsRKEpQkw/Vz/Wg3QV5DDSwLGx8XmHfwuC0tWhjxx/jH4luQOQTAmxYlXLbzF79RukmmbolEjEIgPOYktnxHqIlfTjU5SNPJswtgswI22q4k66LWUAPzB6nrZrVNP2ocoT4MqfpCpPYUbDvbWxMhtfIr3mxauEiTsrf1tYEIcG21YM48cKdOMsBVuFwBGWvK6oxlbzfJQaRX25Ur7bUwDuDBNbM/t409zahSxdnTJv31x/+l9GO2TxYPUGXxcKsRNvsl1ruIQMb/o0KMGKDoAzsruIC+IWRLBwpTjLKeyzGYLGV7LPQqjs2R6cHu1rh0NcMMe2BxOw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 07 Dec 2026 17:10:42 +0000 sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Low] mm/damon/paddr: unused memblock.h include and stray
>   paddr-kunit.h edits
> - [Low] mm/damon/paddr: damon_pa_phys_addr() duplicates
>   damon_phys_addr() in core.c
> - [Low] mm/damon: incomplete Fixes trailer omits commit 1613ac9edf38
> --
> 
> commit 6631e0a70e1804eccdb8b79dcad1822c84cf5559
> Author: SJ Park <sj@kernel.org>
> 
> > mm/damon/paddr: return pfns covered address from damon_pa_phys_addr()
> >
> > DAMOS action handling functions for the physical address space, such as
> > damon_pa_pageout(), walks folios of the given region.  The walk start
> > and end addresses are calculated entirely in the phys_addr_t.  To
> > retrieve the folio in the loop, it converts the current walking address
> > to pfn.  To advance to the next folio, the pfn is again converted to the
> > physical address.
> >
> > In some systems, phys_addr_t and pfn may have different types.  For
> > example, in 32bit systems having Physical Address Extension, phys_addr_t
> > is 64 bits while pfns use 32bits (unsigned long).  In such systems,
> > converting a high physical address to pfn may lose some information. The
> > physical address that is converted back from the information-loss pfn
> > could be lower than the original address.
> >
> > As a result, the walk loop can continue infinitely.  The user impact is
> > bad.  From the user's perspective, DAMON stops doing the expected work.
> > The kdamond fully consumes the assigned CPU.  The kdamond does not
> > respond to any user request.  Users cannot stop the infinite loop, until
> > the system is rebooted.  The issue is not likely to happen on real
> > usages. The real users would not set such extremely high address
> > regions, and test their setup before deploying to the production.
> >
> > Fix the issue by setting an upper limit of the physical addresses.  The
> > limit is set to the highest address that pfn-based conversion can be
> > done without the information loss.
> >
> > Closes: https://sashiko.dev/#/bug/linux-05c97aa2-c84c-453e-936d-ddab87da4f5b
> > Fixes: ac733f921d4f ("mm/damon/paddr: respect folio end for DAMOS_STAT")
> > Cc: <stable@vger.kernel.org> # 7.4.x
> > Signed-off-by: SJ Park <sj@kernel.org>
> 
> [Severity: Low]
> Commit ac733f921d4f ("mm/damon/paddr: respect folio end for DAMOS_STAT")
> only changed damon_pa_stat().  The same PFN-based address advancement in
> damon_pa_pageout(), damon_pa_de_activate(), and damon_pa_migrate() was
> introduced by commit 1613ac9edf38 ("mm/damon/paddr: respect folio end for
> DAMOS actions except STAT").  Should this also include:
> 
>   Fixes: 1613ac9edf38 ("mm/damon/paddr: respect folio end for DAMOS actions except STAT")

I was thinking having earliest one is enough.  But, good point.  I will add the
second Fixes: to the next version.

> 
> > diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
> > index 4104b8eb76f63..26d29b6c82071 100644
> > --- a/mm/damon/paddr.c
> > +++ b/mm/damon/paddr.c
> > @@ -5,6 +5,7 @@
> >  
> >  #define pr_fmt(fmt) "damon-pa: " fmt
> >  
> > +#include <linux/memblock.h>
> >  #include <linux/mmu_notifier.h>
> >  #include <linux/page_idle.h>
> >  #include <linux/pagemap.h>
> > @@ -19,7 +20,12 @@
> >  static phys_addr_t damon_pa_phys_addr(
> >  		unsigned long addr, unsigned long addr_unit)
> >  {
> > -	return (phys_addr_t)addr * addr_unit;
> > +	phys_addr_t pa;
> > +
> > +	pa = (phys_addr_t)addr * addr_unit;
> > +	if (sizeof(phys_addr_t) != sizeof(unsigned long))
> > +		pa = min(pa, PFN_PHYS(ULONG_MAX) - 1 + PAGE_SIZE);
> > +	return pa;
> >  }
> 
> [Severity: Low]
> This isn't a bug, but damon_pa_phys_addr() now duplicates damon_phys_addr()
> added in mm/damon/core.c by commit "mm/damon/core: use pfns covered physical
> addresses for eligible_mem_bp".
> 
> Both files already include mm/damon/ops-common.h.  Could a single shared
> helper live there instead of keeping two copies, unless they are kept
> separate for independent stable backports?

Yes, this is for stable backports.  I will do the dedup as a followup.

> 
> > diff --git a/mm/damon/tests/paddr-kunit.h b/mm/damon/tests/paddr-kunit.h
> > index 547e1b3c989fb..4ebb896608546 100644
> > --- a/mm/damon/tests/paddr-kunit.h
> > +++ b/mm/damon/tests/paddr-kunit.h
> > @@ -13,7 +13,7 @@
> >  static void damon_test_pa_phys_addr(struct kunit *test)
> >  {
> >  	KUNIT_EXPECT_EQ(test, damon_pa_phys_addr(0x1000, 1), 0x1000);
> > -	KUNIT_EXPECT_EQ(test, damon_pa_phys_addr(0x40000, 0x1000), 0x40000000);
> > +	KUNIT_EXPECT_EQ(test, damon_pa_phys_addr(0x40000, 0x100), 0x4000000);
> >  }
> >  
> >  static void damon_test_pa_core_addr(struct kunit *test)
> > @@ -33,6 +33,7 @@ static void damon_test_pa_addr_over_4g(struct kunit *test)
> >  
> >  	KUNIT_EXPECT_EQ(test, damon_pa_phys_addr(addr, addr_unit), pa);
> >  	KUNIT_EXPECT_EQ(test, damon_pa_core_addr(pa, addr_unit), addr);
> > +
> >  #else
> >  	kunit_skip(test, "phys_addr_t is 32-bit");
> >  #endif
> 
> [Severity: Low]
> Are the #include <linux/memblock.h> addition in mm/damon/paddr.c and these
> mm/damon/tests/paddr-kunit.h edits unintended leftovers?
> 
> Neither file references any memblock symbol.  In damon_test_pa_phys_addr(),
> changing 0x40000 * 0x1000 to 0x40000 * 0x100 shrinks the test expectation
> without explanation, and damon_test_pa_addr_over_4g() only adds a stray
> blank line without adding a test case for the new upper-bound clamp.

Good catches.  Indeed unintended leftovers.  I will clean those up in the next
spin.

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261207153830.92070-1-sj@kernel.org?part=2
> 
> 


Thanks,
SJ

