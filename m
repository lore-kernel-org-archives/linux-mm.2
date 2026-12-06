Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C579F606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 22:43:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b2XbJZmJ
Received: by kanga.kvack.org (Postfix)
	id AFCD16B00EF; Sun,  6 Dec 2026 17:43:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AB04D6B05B1; Sun,  6 Dec 2026 17:43:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9C30D6B05B3; Sun,  6 Dec 2026 17:43:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 2C2C36B00EF
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 17:43:08 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 98FD7160766
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 22:43:07 +0000 (UTC)
X-FDA: 85515035214.29.DA3397B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id DA00A20008
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 22:43:05 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=b2XbJZmJ;
	spf=pass (imf13.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796596986;
	b=oQY9Ijw6YfgBzr192ns3hLXLNdJYhIu1fPHX+XrLtm+woY93MRd1SA05qxrdnntaAZ/arC
	OC7vf4vUp89Y8KB7hMly9va/TvbJsehbHK6EpHX1FFdRgWzAuN1zb4VBS9Sbs3ic5Y0dso
	tulDosJ8psOAQP/kRskWIq2zmEPFTxc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796596986;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+Ooi6mU3EJkF277PYma8/y2qxZ9DEVs6V4/FUqCjsf0=;
	b=uwa5B90UhFWbOuHHsCUm4ibUtdUEz5ImfVW+WPkhlsNRGzZ7SaQpQuAy1F9nvxty8vZP2T
	u17qXWfsGS7wrFuHMLj99Ou2lv81KQ2SouR34wZeFc9UtbJKVlcQWwXRwldWvoDvGNSYWD
	13LnIKxtKn+kaWt5y9Fp6jds18LZGK4=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=b2XbJZmJ;
	spf=pass (imf13.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4F9CA435FF;
	Sun,  6 Dec 2026 22:43:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F25B21F0093B;
	Sun,  6 Dec 2026 22:43:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796596984;
	bh=+Ooi6mU3EJkF277PYma8/y2qxZ9DEVs6V4/FUqCjsf0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=b2XbJZmJgblf/wABgMIoeu25G8D63D3MO99dCW5OBefJ0vPMv0R7adOGnl5QS2v5D
	 km7awV4PfnlVU0qfZUz5kKTnMnZTv88MHqQKCzYIYGcVHSKc8olMhgp2cQDQ1IHeXx
	 Y6K7Y05NU0Nk2gpH/ts61HoVXTgPpCqpOQcV7FGOJhJKdkoXtpanif0GPoqASj8wys
	 wrGFw4GJgJjaK/vTzYiNxGiKjH0xdE8gE8GCmK0tAKPV3KzJ1c8+jhrVBqq4T6cTQE
	 W9yR/vsPK4KCj8qSqXytA1hMxX+9FuIvHu/8/2MAdFxMxLuCX5+AaizNJ7u1wTXUba
	 YvOkKvy+xh66Q==
From: SJ Park <sj@kernel.org>
To: sashiko-bot@kernel.org
Cc: SJ Park <sj@kernel.org>,
	"Andrew Morton" <akpm@linux-foundation.org>,
	"Quanmin Yan" <yanquanmin1@huawei.com>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [RFC PATCH mm-hotfixes-unstable] mm/damon/paddr: return only valid address from damon_pa_phys_addr()
Date: Sun,  6 Dec 2026 14:42:55 -0800
Message-ID: <20261206224257.113697-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-252947@kernel.org>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: DA00A20008
X-Stat-Signature: gqapo75utoraon8atphmoc369e66sutd
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796596985-604242
X-HE-Meta: U2FsdGVkX1+b8Xhsj6/L8nOecfqb5MF/RVbWQcipun3EnM7rhRiTCCHhRO1hBP3HPCiD1nyrvkvVKR1qdbLfZUhgHIb1i//31wAdiTO5Fd2wOkxckHNdYUOD2nocga3P50lnw1EIFWwebHJJT1q+79WhEPoL77Qw+F5MqVEjOHHcIdkcFaNgk1BsGbheMvnuCh7O5fTmgbD3C5rHXsAVI5jPVJqgRM4sSaDIKyJcT5ZUjWV3+39sCPRAxUfbO5twjSwmh96Y1WNocmPqOK30ZQ/gVuadJm7az97Y0oPTIpk73yJDbDPH0awfVcwlgM9VNjhul1jZKPtTAQEKOV/FJzGyyA+y0+SlFmIYTAJQMXa/g+VcROZQmiaWxulYAkHMPWT2MXjdYfbzL7jduQka0Qf2qor9OrPGIDzjbrRNkOw1s9kcNFmvKWScE9kUDpAfIGXEmT8jQ936KJBDfjNBhpHzonrujcSFMRFWZy+8NhC9hj2cNvyoyyl1O+xLsQYADo49zsq+CAJnyaWZDT+xtKxiqDV6PijEjBZ08ohKXEZT5NQ3uLGTGQFiYoRdPxoUzSGWt6J0laz0KV6bqj6BsHm+XomEewh2W3zVQWq3+DGhaCYmZbC3CfuxJiBTPKC/fQuZnXufySGp4RRIF21u9Pz9Rq6jU5s4DoLx6N/ytnn37TgXjWFo5V2dai5KrCikvEyOpnScTkA/InLMKdJmerE+wpfzTsrLtla8JUY2MzIvJCi39RiB2mi5hR4Pk1nSFcK5zPRX7T/3bIJ9pfPZDUrP6wu59oFA+fQG2CVHIPrFB66OHzJBIzQw5DtFRyCH4c9RarVrTnxfRxNDL2fhLfjnbglCcLp0HSZDlgxhvSXE0OMuk6ZKyrNF0LWUmQqZvAjlm5MZaz7aYscm8mYYqPNIFrAfCZNeysOD0E2yUSvBnpUuKLbb8pyDPS3PjlFCtDPQT7RC2Z1boqTQS3O
 7xlje8Y7
 P9dpJWdxTGHlj+43JmNBJsi7oKbmhDbs4tAKICntS8S39i+B23rPiLdTvUsdFYrwan+00awJRqTfO5JyBi396p9sp5OyLtdMvFY7p7ZLnzj8zmE6oKb2jquxDqiTqaRoN2YxgAvMqrWWlXItggda8qIbdTQe80tkzIew9FUeplmv4t1+CyupdzsK1eQTEGTZDHhDzFaLZRrmxmvGZ6S4sPYDmbPl6l5Yc2WgTfonKXBRBBNeuOY6GRHPzw9hfNZ+s0+DIYbCt9P3aRG8KgsKpnvLxSzTbpfBmyRfPvjE6g+LhHTuQzoxTQ+RD/CuNVx6K+GL6mzqsgwr00brkMFDhGF/daX+cIgcwyU3u2ehs5vst1ScA6Y34RabXE9DTNO//SajJW/m793CicF8e0NQKcpzd6un8k+B+UtGuFPv3mCqnBGpi9cAxSKTDJvl9eLybzgiXx0J71TX/4ZhA85O5f7RNSuiyDMudYWvJy4wK3n3r4JbIGn0UeFNjv9jtN/FZO/qhgtk143oZsA8DenlGTwAhTREBUcwCYsR4f6caZKTIAm5bo/BakI0sG6mscnQZx7jyk9Aru1nSR/4p8tdoNuIBhrcwTph2DM8w
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 06 Dec 2026 22:07:47 +0000 sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] mm/damon: PFN_PHYS(max_pfn) - 1 overflows on 32-bit non-PAE
>   and max_pfn == 0
> - [Medium] mm/damon: clamping damon_pa_phys_addr() to max_pfn breaks
>   hotplugged memory
> - [Low] mm/damon: Fixes and stable trailers dropped below --- and wrong
>   Fixes commit
> - [Low] mm/damon: commit message overlooks core-to-phys conversion in
>   core.c
> --
> 
> commit 00e8ae678e42dc8556db435ff687f6decf41ba1f
> Author: SJ Park <sj@kernel.org>
> 
> > mm/damon/paddr: return only valid address from damon_pa_phys_addr()
> >
> > DAMOS action handling functions for the physical address space, such as
> > damon_pa_pageout(), walks folios of the given region.  The walk uses pfn
> > of a given physical address to find the folio.  PHYS_PFN() is used for
> > the address to pfn conversion.
> >
> > In some systems, pfns and physical addresses could use different types.
> > On 32-bit systems having Physical Address Extensions, a pfn is 32 bits
> > (unsigned long) while a physical address is 64 bits (phys_addr_t).
> >
> > If users set a region of addresses that are extremely high, the address
> > to pfn conversion could wrap around the ULONG_MAX.  The wrapped pfn
> > could again be used for next address calculation.  Because the loop end
> > address is calculated in phys_addr_t without such wrap, the folio walk
> > loop could infinitely continue.
> >
> > The issue will not happen in real use cases.  Real sane users ain't have
> > such a setup.  But the consequence is bad: infinite loops.
> >
> > Fix the issue by limiting the physical address to the highest address
> > that is available for the given system.  Calculate the upper limit using
> > the max_pfn.  Apply the limit to damon_pa_phys_addr(), which is the
> > single function for all core address to physical address conversion.
> 
> [Severity: Low]
> Is damon_pa_phys_addr() really the single core-to-physical conversion
> site?  mm/damon/core.c:damos_calc_eligible_bytes() also open-codes
> (phys_addr_t)r->ar.start * c->addr_unit and
> (phys_addr_t)r->ar.end * c->addr_unit before walking folios with
> damon_get_folio(PHYS_PFN(addr)) without clamping.

Good catch.  I will fix it in the next spin.

> 
> > With the fix, a slight behavioral difference under certain rare setup is
> > introduced.  Let's suppose the user sets monitoring target address
> > ranges beyond max_pfn.  Then, DAMON will effectively map every
> > beyond-max_pfn memory to the last (max_pfn - 1) page.  The last page
> > could be monitor-sampled multiple times in a single sampling interval.
> > DAMOS actions could also be applied multiple times to the page in a
> > single DAMOS apply interval.
> >
> > The impact is that DAMON could be suboptimum on the specific and rare
> > setup.  But it is much better than the infinite loop.  Sane users ain't
> > make such a setup after all.  One possible workaround is using an
> > invalid but safe address as the limit, e.g., PHYS_PFN(max_pfn).  But it
> > makes damon_pa_phys_addr() return an invalid address sometimes.  It
> > could require callers to take care of it.  For code simplicity, allowing
> > the suboptimum behavior under certain unrealistic setup is a reasonable
> > tradeoff.
> >
> > Signed-off-by: SJ Park <sj@kernel.org>
> 
> [Severity: Low]
> The Closes:, Fixes:, and Cc: <stable@vger.kernel.org> trailers were placed
> below the --- separator (along with a duplicate Signed-off-by line), so
> they were dropped from the commit message and stable automation will miss
> this fix.
> 
> Also, the misplaced Fixes: tag cites 85246435b249 ("mm/damon/paddr:
> support addr_unit for DAMOS_PAGEOUT"), where damon_pa_pageout() still
> advanced addr monotonically via folio_size(folio).  The backward jump from
> a wrapped PFN via PFN_PHYS(folio_pfn(folio)) + folio_size(folio) was
> introduced by:
> 
>   Fixes: ac733f921d4f ("mm/damon/paddr: respect folio end for DAMOS_STAT")
>   Fixes: 1613ac9edf38 ("mm/damon/paddr: respect folio end for DAMOS actions except STAT")
> 
> Finally, PHYS_PFN(max_pfn) in the last paragraph looks like a typo for
> PFN_PHYS(max_pfn).

Good catches, I will fix.

> 
> > diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
> > index 2cfdc356b4157..41bbd47fb415d 100644
> > --- a/mm/damon/paddr.c
> > +++ b/mm/damon/paddr.c
> 
> [ ... ]
> 
> > @@ -19,7 +20,7 @@
> >  static phys_addr_t damon_pa_phys_addr(
> >  		unsigned long addr, unsigned long addr_unit)
> >  {
> > -	return (phys_addr_t)addr * addr_unit;
> > +	return min((phys_addr_t)addr * addr_unit, PFN_PHYS(max_pfn) - 1);
> >  }
> >  
> >  static unsigned long damon_pa_core_addr(
> 
> [Severity: Medium]
> Can PFN_PHYS(max_pfn) - 1 overflow and underflow to 0xffffffff on 32-bit
> systems without CONFIG_PHYS_ADDR_T_64BIT?
> 
> On x86-32 with CONFIG_HIGHMEM=y and at least 4 GiB of RAM,
> highmem_pfn_init() clamps max_pfn to MAX_NONPAE_PFN (1 << 20), so
> PFN_PHYS(max_pfn) shifts out of 32-bit phys_addr_t to 0 and subtracting 1
> yields 0xffffffff.  The same underflow happens on Hexagon, where max_pfn
> is never initialized and stays 0.
> 
> When a region end maps to 0xffffffff (for example with addr_unit = 65537
> and r->ar.end = 65535), damon_pa_phys_addr() returns 0xffffffff.  In
> damon_pa_pageout() and the other folio-walk loops, advancing addr past
> 0xfffff000 wraps 32-bit phys_addr_t to 0, which is still below 0xffffffff,
> hanging kdamond in an infinite loop and leaking isolated folios and the
> temporary young filter.
> 
> [Severity: Medium]
> Does clamping to max_pfn break monitoring and DAMOS actions on hotplugged
> memory?
> 
> Generic memory hotplug does not update max_pfn.  On LoongArch,
> arch_add_memory() leaves max_pfn at the boot-time end of DRAM, and on
> RISC-V, arch_add_memory() assigns max_pfn = PFN_UP(start + size) without
> max(), which can shrink max_pfn below existing higher RAM when lower
> memory is hot-added.
> 
> Any online region at or above PFN_PHYS(max_pfn) then has both start and
> end clamped to PFN_PHYS(max_pfn) - 1, so the folio-walk loops execute zero
> iterations and access sampling repeatedly hits the boundary page instead.
> Using highest_memmap_pfn (updated monotonically across all architectures
> in memmap_init_range()) would cover hotplugged memory as well.

Thank you for the above two findings.  I will fix both.  I think the current
fix is too complicated because it tries to handle all setup at once.  Also it
is unnecessarily ambitous to limit the return value to real memory address.
Returning theoretical address should also be fine.  Maybe the next spin will
look like below:

'''
static phys_addr_t damon_pa_phys_addr(
                unsigned long addr, unsigned long addr_unit)
{
        phys_addr_t pa;

        pa = (phys_addr_t)addr * addr_unit;
        if (sizeof(phys_addr_t) != sizeof(unsigned long))
                pa = min(pa, PFN_PHYS(ULONG_MAX) -1 + PAGE_SIZE);
        return pa;
}
'''

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261206214519.85869-1-sj@kernel.org?part=1
> 


Thanks,
SJ

