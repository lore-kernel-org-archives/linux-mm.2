Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 82CD5606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 03:26:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EOfLFsKT
Received: by kanga.kvack.org (Postfix)
	id 48B766B05B7; Thu, 10 Dec 2026 22:26:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 43B906B05B8; Thu, 10 Dec 2026 22:26:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 32BBD6B05B9; Thu, 10 Dec 2026 22:26:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E1B606B05B7
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 22:26:29 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 123CAA84D9
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:26:29 +0000 (UTC)
X-FDA: 85530264498.15.C4E5D4E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id 6832F8000C
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:26:27 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EOfLFsKT;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796959587;
	b=xm9rAhPRW0gDN5mmcqrIewoA4b6z0gIBBMu+v9lm3Lf96pzmtUdo3J5apNfdEl773toNV/
	+6m2s4CbeNwKn5Eg1Wn69H3Y9VRACscC0JFC44wnxow1Op3kUsbC5D9yZ9/9jpMTeqUBvb
	dop9lyzL2NdYQiK7nnk+w537ysPmYKM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796959587;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0YvwNQ88ENLhR9suBtaXLKnpuv2wpo+5jN+dHcKKIU0=;
	b=KDZYBrCT89xFuiCvAr8Q5cFCS624j+igUh9nIWmvZBR7bdkeeU/R84iiq32ADel8uFjhou
	ba6Ei9Su2HIs93LemllL7WeqvEXi4UTAznPZ6v2T2J+weO/97FCnN+XvQsbvNVJ80VM7sV
	SOFRbpduuBt6J/v5W5z6nJsqL6bfH6I=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EOfLFsKT;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 04AC661367;
	Fri, 11 Dec 2026 03:26:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0545D1F0092B;
	Fri, 11 Dec 2026 03:26:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796959586;
	bh=0YvwNQ88ENLhR9suBtaXLKnpuv2wpo+5jN+dHcKKIU0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EOfLFsKTWy9oQgJGQRBRL28lUzFqefNXj0ZaRuFhSeolfBUu2nzuXbJfuOGKEfg2o
	 /qVGnyBYI7qT+rGu29iEDe+pZouYJ7tO63UjiKnkCJ38xEZPd/yfNeBOQg/NVWuHHr
	 Ef7mSl/euQYjrF/mW7pNe4xPZxstjDit583pbfKHfWZDEPeVvL1msOwtBkbFt9qVtH
	 p7+geeY0tPflYl7maiGOBBbKXlXn3p4Csl+n+J0Qi1P0mJjeZp8KbUleXZVSiyWAH9
	 Fw2I1WE7vhIRZQbWnNRaoXOsjijzQeY6pSA39dFbeTanLNhdBBXVEAaHSylb2mcxiA
	 WDZqEVxZnWPRQ==
Message-ID: <sashiko-outbox-262493@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 09/18] arm64: Implement vmemmap_update_pte using the
 AF trick
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Houghton" <jthoughton@google.com>, "Will Deacon" <will@kernel.org>, "Catalin
 Marinas" <catalin.marinas@arm.com>, "Muchun Song" <muchun.song@linux.dev>, "Oscar
 Salvador" <osalvador@suse.de>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "Kefeng Wang" <wangkefeng.wang@huawei.com>, "Nikos Nikoleris" <nikos.nikoleris@arm.com>, "Linu
 Cherian" <linu.cherian@arm.com>, "Mark Rutland" <mark.rutland@arm.com>, "David
 Hildenbrand" <david@kernel.org>, "Ryan Roberts" <ryan.roberts@arm.com>, "Nanyong
 Sun" <sunnanyong@huawei.com>, "Yu Zhao" <yuzhao@google.com>, "Frank van der
 Linden" <fvdl@google.com>, "David Rientjes" <rientjes@google.com>, linux-mm@kvack.org
In-Reply-To: <20261210032427.1373164-10-jthoughton@google.com>
References: <20261210032427.1373164-1-jthoughton@google.com>
 <20261210032427.1373164-10-jthoughton@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 03:26:25 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: 6832F8000C
X-Rspamd-Server: rspam03
X-Stat-Signature: pjodpdzz3bkkchxq8fapr9b1km6f5fzz
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796959587-158090
X-HE-Meta: U2FsdGVkX19Gc5Eu38YGG9cQuKogo8U0YvoTJZQWp6CUMusIPNRNqxAwjw80Nj3lz7eHx5DWOSO8zW5W92ssG6Yt+ZIsu0wevr2AVJUvtduptHJ8jd4RyCWeaBsfKU0kuLmdDVWt/fVBT7fEgbzUlecsakmfSUVIJJ7EUZ75gLD1xgzUhDtAphEO2ngS+j5nqws+KyLvpnPSGWXjTS8jb6YFT4XcNMS5B2QNpk8NPkAYNvEKh8viK9L4LIazrKb5eZcoe+9jJAxH2QLJGYWuX0DU8TeSyiqRljtzAaHGQ27pSoKrdrTrxzF6L0izZd8auMANvI/zDb3ynQLVioXD+YTk2mTq79VmPeeIExES3DhRV95zbtORCQ3EcAP6oMp/x+2Yv5VNcNkNrKR499f/0+CNyegw+ghb+j3q0GG/nLmnm04mx9SZDmgcTaaJxKtZ/VqwrptLepVbSjq9h1tOJSTHGqgXm/cwBUIg7FyavOBTFpLwQIgeoZWpzC+07MHXyuP/dbNMt/1JJ2ZxoEfRxh/0kp7VDPjoN45BKbIvX1P0uuxznLUYHh4XVuiBGMK9dddQTjmm3zdVht+hlBak+Cfml5OH9reskD5hyGYFgtIQYvfHjerTitqORmGdix/0AkpHOWdYHcts5dQ55iofpsOPhNK1ONGP1ERChVHFrqTbNDOqRDka9j7yRO8TIs86eeyN01ihA5fNeKmwM/WoWjO42T4e8PuBuy3jcjTWfH9IZdEDNmsXaXKx6Mf7voIKr3zF0Y+kD7QF3GTeYJMZyiy2hStIyq3EJLjaq3kheDaMDiWlG3vGw6VLKlWjtdcT2Pq67tVcA6GCem0RqVigEX6HZ6PutyyUny3gUc0dF69pH8N9tb9gOl2SlGmvWhV52xtTObWgLEiM3XeXc83DF+eORl2RjuuamuZY/CCrt2UzDitw20N6teFNOAAnvAIDzBytP+E4kEvz3JeR8Sc
 BeFz0klV
 /pgH81/L2AnxxUnNMRzTmIgSIvSA475uZ3i1S3RK1e8YsapyuGTcBH3uvFrP5CnBw8tMPngc/J+VaoeIkxDZq4gyx5yDrl52V086RDID7woQEW/dKitHx4OTR+EsK/ZB10YIp6RV8o9cr0Z72hr0deWerlV8ajaw7KM9ktWbCnTAzhw/9/i6XJJU3HG/GZlNCwbdgrvUHFk71YLjCGJbnYCc9aP3ntmnNNYEwz1SZmAsIHu8hr8kWEFeicN5APIWKOycBgI231pJmAQdVZ9N+SG8SWSzbXZcBVHudG6z54xARERlawIyfyLhVQJb4kg4si8pBddoVZgL4U/9ibwUu8mIpK6L72t23dv6SCx5dI2OAxflYbAvMMKAJRirn6zIdk2O4AEvtSMgxsRY5E4Gxv+smhG4MZBruQ9LsbxxvBOuhXy0aoyj7M68qT7dF8pG/O98xNpPusnpyrHAjVw9delqfvQVVT7e6CKHN6VTGDTKwwgFDoZEMrGXobd3OsG9oOSZrzgP9ZpkQvgctacsXmCT/2+3WL6FeDsIcvaoJ9yvXuyGMKJBzOmE6iwGqzPFwe3AhKxC5NitEfFhEeApFMaVDN/KdDLoDs2nobbP3KaRfltv/ms/WUmFpVMVBODtJ5NlJ1qQt77KTHuL31duvds3wiAdaOQjrnXyXUij6a1uRZE5SazdfwfJWg9R8bfibhUKHfPtqTM9QeZKwEmqfHxGxDte1/YLJULnLzGaytJjt5LogMQu3ugF8JiUj7N5EnbQW/I2gYn7cpy/Yz7Opk7eUc8rMIs65f0ST2HjK0WuOE2cFCvtx0E6PD3D1KxAUd7lL
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] arm64: unverified BBM exemption and HW AF atomicity in
  vmemmap_update_pte()
- [Low] arm64: vmemmap_update_pte() omits dsb(ishst) after
  try_cmpxchg_relaxed()
--

commit bad55e390cf7fe0e2c8a17c3a86cefe6974ed473
Author: James Houghton <jthoughton@google.com>

arm64: Implement vmemmap_update_pte using the AF trick

This commit adds an arm64 implementation of vmemmap_update_pte() that
clears PTE_AF, flushes the kernel TLB range, and replaces the valid leaf
PTE with try_cmpxchg_relaxed() without break-before-make, along with a
__ptep_clear_young() helper.

> diff --git a/arch/arm64/include/asm/pgtable.h b/arch/arm64/include/asm/pg=
table.h
> index 4285b7e7a6a7c..199ca086b4308 100644
> --- a/arch/arm64/include/asm/pgtable.h
> +++ b/arch/arm64/include/asm/pgtable.h

[ ... ]

> @@ -1921,6 +1931,48 @@ static inline void clear_young_dirty_ptes(struct v=
m_area_struct *vma,
> =20
>  #endif /* CONFIG_ARM64_CONTPTE */
> =20
> +#define vmemmap_update_pte vmemmap_update_pte
> +static inline int vmemmap_update_pte(unsigned long addr, pte_t *ptep,
> +				     const pte_t pte)
> +{

[ ... ]

> +		if (pte_young(old_pte)) {
> +			/* __ptep_clear_young() returns the overwritten PTE */
> +			old_pte =3D pte_mkold(__ptep_clear_young(ptep));
> +
> +			flush_tlb_kernel_range(addr, addr + PAGE_SIZE);
> +		}
> +	/*
> +	 * Translations without AF cannot be cached, so we can replace
> +	 * them without BBM.
> +	 */
> +	} while (!try_cmpxchg_relaxed(&pte_val(*ptep), &pte_val(old_pte),
> +				      pte_val(pte)) &&
> +		 ++attempts < max_attempts);

[Severity: Low]
This rests on an arm64 architecture detail not confirmed in the kernel
source: after clearing PTE_AF and flushing the TLB, can a direct output
address change via CAS violate break-before-make, or race with a remote
hardware AF update without failing try_cmpxchg_relaxed()?

If so, vmemmap_update_pte() transitions *ptep to a new physical page without
ever writing an invalid descriptor, which could leave stale or conflicting
TLB translations for the remapped vmemmap page.

> +
> +	return attempts =3D=3D max_attempts ? -EAGAIN : 0;
> +}

[Severity: Low]
This also rests on an arm64 architecture detail not confirmed in the kernel
source: without a trailing dsb(ishst) after try_cmpxchg_relaxed(), can a
local or remote page-table walker still observe the pre-CAS AF=3D0 descript=
or
and cache the old output address alongside the new one?

Other kernel PTE installers such as emit_pte_barriers() and ptep_try_set()
emit dsb(ishst) to make PTE stores visible to the hardware table walker.

If a walker can still observe the AF=3D0 entry here, callers using
VMEMMAP_DEFER_TLB_FLUSH such as hugetlb_vmemmap_optimize_folios() defer
flush_tlb_all() across multiple PTEs while immediately accessing the
remapped page, risking a stale hardware AF update or conflicting TLB entry.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210032427.1373=
164-1-jthoughton@google.com?part=3D9

