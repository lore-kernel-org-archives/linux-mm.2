Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E576C606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 22:07:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NIA7DzbI
Received: by kanga.kvack.org (Postfix)
	id 83C356B00EF; Sun,  6 Dec 2026 17:07:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 813CB6B05B1; Sun,  6 Dec 2026 17:07:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 74FE86B05B2; Sun,  6 Dec 2026 17:07:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 417C26B00EF
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 17:07:51 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 88A101A07B9
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 22:07:50 +0000 (UTC)
X-FDA: 85514946300.10.947A619
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id BC27AC000C
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 22:07:48 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NIA7DzbI;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796594869;
	b=rNQN86Wdmj/xHKMlk0x1aY1fuzi255DbRX5YXiK06xLNVjisPJmAxDFBIXrxpaFCMnfIf3
	li0IijT37mLgevXs+EpPf8D+F+77cTo7I7DlH7cq4kCgSNO0vG9HGixcfpPZPKq1Xsz14f
	f9o/DAks2DwHynWXW1e2r3590tijU/4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796594869;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CW3ifcN/E1JHijO6eRosnXmPIJ0TocVXqkHL85fawBQ=;
	b=Rmbb2THZrEfJyATbZtl/smCOrJPhYWLILnhCKFSBwJQfNbPhZ78ISq0mGDNIfj3V7VjuRR
	89xSmui213FKb/QE6+x3YMcqleNE5UVNoZNK0S7DEaX3bSAsg4EuZFTw+NRcx0KPaS0eQI
	TSbSBV8ZUdlWXeTpqgvRq54cvnego/c=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NIA7DzbI;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E6B2A408AD;
	Sun,  6 Dec 2026 22:07:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 990621F0093B;
	Sun,  6 Dec 2026 22:07:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796594867;
	bh=CW3ifcN/E1JHijO6eRosnXmPIJ0TocVXqkHL85fawBQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NIA7DzbIqaXDX4LJKal3DCIr//wWsaaaB880GVoTEJdZZJNSEV+DKBxi2LCdazWfR
	 l+2kuTHvHIWXZhpImwHmqxeRsZVw3yq4pVnjLliODgWTiIctoAgwRs9nI5/TImy2Yp
	 mIETbdaerkQJL9NDib97wmo7MRdOS4niCq5jEcC5rv7LTf60yvvS2pIABh1IJz9D+o
	 sZk4lNDpCCIgoYyWUz063zlIdXvE6HRPKsPRBDiTchaLT9WSmqR42SBh/O1e4TZ2sa
	 BINN01O99QNDnio1t+7kEn6HDqAGrV0B+EgD2ZqCTP3sQLloW1iEN42gPv0WakRMWi
	 ktfm6rzfyGpEA==
Message-ID: <sashiko-outbox-252947@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH mm-hotfixes-unstable] mm/damon/paddr: return only
 valid address from damon_pa_phys_addr()
Reply-To: sashiko-reviews@lists.linux.dev
To: "SJ Park" <sj@kernel.org>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Quanmin Yan" <yanquanmin1@huawei.com>, damon@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261206214519.85869-1-sj@kernel.org>
References: <20261206214519.85869-1-sj@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 22:07:47 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: BC27AC000C
X-Rspam-User:
X-Stat-Signature: ztp6frth87xnfw5pw8sd1nxud4bk6h9o
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796594868-196762
X-HE-Meta: U2FsdGVkX1/G0CgMO9cTurXcmjl7hKrQUiS/IQOGRksfFWX616QTQsDp0kO2fUraV/ZOO4WXGmw/dt+Ff2ISUpppse/lDUakh+z5Ft/FsFBUq7j4nOeSG0DIQLUJLI0BjbwWhE7EqCvaiAmwQf+SO3C/PoKN78xYf27PtxlQ6e9TgXyHmPclU/YJ2dgT3CbbmvmAw43FXGVcPehNgDp15gCT8w//SCP2ilTVPPfuIYxVlcX/pGX5XXrGTS3TlnxN9LJ3vnKwzZCpQYGZiPG8bw19Sy58Lc4ANuVaVDtpZJ7A/7SM8PRdHtDUV86vQr1NaYAJy6pRz1enZ+zfhddD0yl2vZunRWs3GBG0+ANL1tR+sSn77IWmHujocAxUakto/5xrwKlMOST6CmUZicqgtRrXIiXYuCxZM6211SBETPrxWu56V4ElgDVBn0y9SeFJgnB6YHTLXj8kipRIW7TxUEIxu5ey4dlnry4fa/fxMevGy/9Mj9q0ojSovX5sBmgegXLE0/b1HQx314ridEnxMbzM8mRRk/ooB96bpKEZYUoap0UNWnAzLoC+jHJZI5hdjcIinuQtnuwwMMMSyJYDWB9VpZK87sipyO3B2/gVAQiGzuJ9aChgx/Y1Qp6pK1kDUKx1J0Nzhnnxz+Nd2PEEBEl77gG/nOVikwcyWS01bTtzJ8uGITBPnNrMWAGgEbSlPZIEaelupbyqTQ/FkU3mNyMtP0K70d01U1OcheGIujw8LcGa623PJbmlmUHlwmlflU1RGvKzBqezKV4Tn+P5Tahz7+AuXORfaaTlO17zJvkYSmRWWVIaz53q7md1iYrbueErtbpZc+S0Pwgj9kFobxPryo8Tfb+Tq4VhJYMd0+3ovPM4q1wgqTF/mPc+N+4WBJXYq8blxhK9CLWIJeoml9tUFNlqdGH53kteHOMawjJFWsFtgWjc8yrz/oQyGSrmp4KJjc3ZwA7pyEzMgHM
 Xo+lqhOD
 TMotyp5jP6eHjD3O5cgMspR/cpdVXIhvH43Adpiq9IA93fL7+yr9ZJVNnZ54W4M8vQXZJBh50zVZ4CsTJk2svWc2gwBxdcjC5VkKTK+8X11dfaY6b7CLAYhAI7B+qos3PuAID+8tjTVj53gHA/0CzPMmGLWuAo38lkOYfIXRRnJvXLWt7UFO3Mk2LBTnpQNqSWGy7Dqwk8mymxEpmY6OOFN9cyqX6/hsecOWCJ4onTQ46+TNRYkpRis6fQC0BgczOsQdntRq87Ca4sF13sEafG0fUCRoyFZcu1diAlMa3PCZ1k8sYa42V62BiqJ9s9j47oNtX19faiW9EKiddhHyRd1GFc7UnIhF2vCREkgwA7FgSYZAZwvdSNUMXiKg73MqLJLwuY8MqZEZqgT6DmItEsTpFRKNB29kZ9Fv9hO4IueC4U4GXeRJqi4ArQOdSqv/u2+tNVas0B/JK3LfTNseSb3BTb5BM0/n/zaMqR5ls2yXTLOjW8bixnjLam0XqEcRYgjA+Qb6kQzciJjdpQqBDOaWP2XgnjoAxSQyE8+3l17QNfQs2DnFh9oVRX6BIgy75vrGpxDMS+HzKWW0OQt68TKbrjGbLQlfiMXSpy58kgQX86KrMExk0OHWf48pLhdkSKP0OlNjnkc8GiejsUfl+5ZScWC0bcF9DT/CMtqxwJsrl04SoXmCHpSm2Aev8fGrHoYbyGj/fDnA/d8fybGiNE6wm0uyh2Sd9o7nm9lm9Vtwe9uwkWiiURwyzrst3fqMMrNM2890nuBbnVhj0kaL155SlVZyS64y0zF4KCrR8CRAAcbriY8nWVmFiVH2rI4vAONpcYIFAgeKbdDpuy0fmuoheU3BI3IMu7aojpucnkfbnH0U=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] mm/damon: PFN_PHYS(max_pfn) - 1 overflows on 32-bit non-PAE
  and max_pfn =3D=3D 0
- [Medium] mm/damon: clamping damon_pa_phys_addr() to max_pfn breaks
  hotplugged memory
- [Low] mm/damon: Fixes and stable trailers dropped below --- and wrong
  Fixes commit
- [Low] mm/damon: commit message overlooks core-to-phys conversion in
  core.c
--

commit 00e8ae678e42dc8556db435ff687f6decf41ba1f
Author: SJ Park <sj@kernel.org>

> mm/damon/paddr: return only valid address from damon_pa_phys_addr()
>
> DAMOS action handling functions for the physical address space, such as
> damon_pa_pageout(), walks folios of the given region.  The walk uses pfn
> of a given physical address to find the folio.  PHYS_PFN() is used for
> the address to pfn conversion.
>
> In some systems, pfns and physical addresses could use different types.
> On 32-bit systems having Physical Address Extensions, a pfn is 32 bits
> (unsigned long) while a physical address is 64 bits (phys_addr_t).
>
> If users set a region of addresses that are extremely high, the address
> to pfn conversion could wrap around the ULONG_MAX.  The wrapped pfn
> could again be used for next address calculation.  Because the loop end
> address is calculated in phys_addr_t without such wrap, the folio walk
> loop could infinitely continue.
>
> The issue will not happen in real use cases.  Real sane users ain't have
> such a setup.  But the consequence is bad: infinite loops.
>
> Fix the issue by limiting the physical address to the highest address
> that is available for the given system.  Calculate the upper limit using
> the max_pfn.  Apply the limit to damon_pa_phys_addr(), which is the
> single function for all core address to physical address conversion.

[Severity: Low]
Is damon_pa_phys_addr() really the single core-to-physical conversion
site?  mm/damon/core.c:damos_calc_eligible_bytes() also open-codes
(phys_addr_t)r->ar.start * c->addr_unit and
(phys_addr_t)r->ar.end * c->addr_unit before walking folios with
damon_get_folio(PHYS_PFN(addr)) without clamping.

> With the fix, a slight behavioral difference under certain rare setup is
> introduced.  Let's suppose the user sets monitoring target address
> ranges beyond max_pfn.  Then, DAMON will effectively map every
> beyond-max_pfn memory to the last (max_pfn - 1) page.  The last page
> could be monitor-sampled multiple times in a single sampling interval.
> DAMOS actions could also be applied multiple times to the page in a
> single DAMOS apply interval.
>
> The impact is that DAMON could be suboptimum on the specific and rare
> setup.  But it is much better than the infinite loop.  Sane users ain't
> make such a setup after all.  One possible workaround is using an
> invalid but safe address as the limit, e.g., PHYS_PFN(max_pfn).  But it
> makes damon_pa_phys_addr() return an invalid address sometimes.  It
> could require callers to take care of it.  For code simplicity, allowing
> the suboptimum behavior under certain unrealistic setup is a reasonable
> tradeoff.
>
> Signed-off-by: SJ Park <sj@kernel.org>

[Severity: Low]
The Closes:, Fixes:, and Cc: <stable@vger.kernel.org> trailers were placed
below the --- separator (along with a duplicate Signed-off-by line), so
they were dropped from the commit message and stable automation will miss
this fix.

Also, the misplaced Fixes: tag cites 85246435b249 ("mm/damon/paddr:
support addr_unit for DAMOS_PAGEOUT"), where damon_pa_pageout() still
advanced addr monotonically via folio_size(folio).  The backward jump from
a wrapped PFN via PFN_PHYS(folio_pfn(folio)) + folio_size(folio) was
introduced by:

  Fixes: ac733f921d4f ("mm/damon/paddr: respect folio end for DAMOS_STAT")
  Fixes: 1613ac9edf38 ("mm/damon/paddr: respect folio end for DAMOS actions=
 except STAT")

Finally, PHYS_PFN(max_pfn) in the last paragraph looks like a typo for
PFN_PHYS(max_pfn).

> diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
> index 2cfdc356b4157..41bbd47fb415d 100644
> --- a/mm/damon/paddr.c
> +++ b/mm/damon/paddr.c

[ ... ]

> @@ -19,7 +20,7 @@
>  static phys_addr_t damon_pa_phys_addr(
>  		unsigned long addr, unsigned long addr_unit)
>  {
> -	return (phys_addr_t)addr * addr_unit;
> +	return min((phys_addr_t)addr * addr_unit, PFN_PHYS(max_pfn) - 1);
>  }
> =20
>  static unsigned long damon_pa_core_addr(

[Severity: Medium]
Can PFN_PHYS(max_pfn) - 1 overflow and underflow to 0xffffffff on 32-bit
systems without CONFIG_PHYS_ADDR_T_64BIT?

On x86-32 with CONFIG_HIGHMEM=3Dy and at least 4 GiB of RAM,
highmem_pfn_init() clamps max_pfn to MAX_NONPAE_PFN (1 << 20), so
PFN_PHYS(max_pfn) shifts out of 32-bit phys_addr_t to 0 and subtracting 1
yields 0xffffffff.  The same underflow happens on Hexagon, where max_pfn
is never initialized and stays 0.

When a region end maps to 0xffffffff (for example with addr_unit =3D 65537
and r->ar.end =3D 65535), damon_pa_phys_addr() returns 0xffffffff.  In
damon_pa_pageout() and the other folio-walk loops, advancing addr past
0xfffff000 wraps 32-bit phys_addr_t to 0, which is still below 0xffffffff,
hanging kdamond in an infinite loop and leaking isolated folios and the
temporary young filter.

[Severity: Medium]
Does clamping to max_pfn break monitoring and DAMOS actions on hotplugged
memory?

Generic memory hotplug does not update max_pfn.  On LoongArch,
arch_add_memory() leaves max_pfn at the boot-time end of DRAM, and on
RISC-V, arch_add_memory() assigns max_pfn =3D PFN_UP(start + size) without
max(), which can shrink max_pfn below existing higher RAM when lower
memory is hot-added.

Any online region at or above PFN_PHYS(max_pfn) then has both start and
end clamped to PFN_PHYS(max_pfn) - 1, so the folio-walk loops execute zero
iterations and access sampling repeatedly hits the boundary page instead.
Using highest_memmap_pfn (updated monotonically across all architectures
in memmap_init_range()) would cover hotplugged memory as well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206214519.8586=
9-1-sj@kernel.org?part=3D1

