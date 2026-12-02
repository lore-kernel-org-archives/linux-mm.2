Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 264F1606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:20:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MT2ZLYau
Received: by kanga.kvack.org (Postfix)
	id E06866B0649; Wed,  2 Dec 2026 04:20:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DDDF36B064B; Wed,  2 Dec 2026 04:20:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D1B8D6B064C; Wed,  2 Dec 2026 04:20:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 6A2636B0649
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:20:38 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 09B821C2350
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:20:38 +0000 (UTC)
X-FDA: 85498497756.19.7883C66
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf07.hostedemail.com (Postfix) with ESMTP id 7730D4000C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:20:36 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MT2ZLYau;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796203236;
	b=CT3HcpT9+vo6dzfgoJHiNCb7x8TXz2OfDXoFL37kFwH+GvZIBrTxpeaf5fSnT7kJvsYf1N
	CZUKylq990pHJdIBx1ZEC2duyz1I6yPd18zvlwbFNX8u2IPD3Re/eJDQzUArUr2hnyp/60
	V0IuPJOS7w+GyHivqOJevBku2AlAEZw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796203236;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/dPG6OixsymatLTdoZ+u0mJ4NrDTywUKCxtcW0jJNfs=;
	b=qgjNLsUNe7Ne0jGyxMmgRfpJ1FZQn/9ImwnfT6KBvEZjgViGcPtZ9hQsrZIqU5Ycdx9vdi
	51E6Ty+GfKDNMjwg1Fk8+aC33XpSFk8heaJdEJO7rl7PuYsCA+OeyXlnhAmD+iqLBebFg2
	TqZC6p3UKDpsOSqKMF26Wc++KcTeJXs=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MT2ZLYau;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EE3D861FA9;
	Wed,  2 Dec 2026 09:20:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D34251F00924;
	Wed,  2 Dec 2026 09:20:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796203235;
	bh=/dPG6OixsymatLTdoZ+u0mJ4NrDTywUKCxtcW0jJNfs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MT2ZLYauwcq6EdgnPT1z/TD1d1QZ7QtTkGHsitfsXDSzFMMRCwayJ6VlnI8p7SJV4
	 0cp7AQvtSy7zuxJwNuUivyo2TSTcIofxf3VozIBs1fUA/WGJ7ePDoAd1gvfv7s28le
	 AIWaARbP5ydgDxH5NQFve5OrvGx4wSFmJJHWEL2kXxGC80+gOfQE0nUB4vSV6SsW0j
	 7wwntxYY5qmngOdmX/Y3ToLwzBCx2cUQ98TePFVPxl+e/1rBo1ZUdNyNLDZ5OrHB7h
	 ueyNHPJRX6QNwqdpjrPPVmdfUa2f+UwQpqrQwrW42k6q3ToEar6dHh9dHgT6rLfVu/
	 lrf9QbI21vjRg==
Message-ID: <sashiko-outbox-245283@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v4 15/18] arm64: Implement vmemmap_update_pmd using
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
In-Reply-To: <20261201150801.2239894-16-jthoughton@google.com>
References: <20261201150801.2239894-1-jthoughton@google.com>
 <20261201150801.2239894-16-jthoughton@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 09:20:34 +0000
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 7730D4000C
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: iemm7win7mtropscpd66bi3ek3ch38c6
X-HE-Tag: 1796203236-40324
X-HE-Meta: U2FsdGVkX1+/w5ul1aDCpHZMVNhfrcJRtJEZCsmxzNlbJObykpOcFvtpUJj2AhlQXZjaN5momrSsFiQrUvlJ+fdwJLR1azMkaaXFlxLtlehYipNppBka/UwUvFX0ZsEQkfi5zpdnoiM0wnaY7v0SCjl+b/7FALEuiMuAOqMdMDmdM8opK7EY4v8U4qf3oMML4JeZ9yiMmKXx3vdToQdYihyEbz+kP9+proX7T5Z9SbHGg0yhExmuVJtlOhlUFto/H933sYplBkihgRqd4rHPcGwEcG7gfoA+Py1lETgB/rzO+W+a5ej6AH7oz5/pjvV+/5qMyrsQ8i8KJQ2/LNtGtcVY+bSwjAMN6E2AG0mkKVV4oze43iwX7NXe0uwfmn6OJBp6X/eqfZMx4dmPZm40T6RyAHJcQxaDrI4kL8qww+pwp49kAzuClWibjb+sbRdh0s0dufTfFx1xvA2dstARGt1No6+MbWRQnKaALCVzNGBN7aHkdxR7k5hpzlSDJFeTPyKlWW+1/pSKzzMOP8V1tSxPtUNJ7hf/3+8WjoFjoa1536ehS76+4/PUcAapu45Xh++FcPXYlvCOCn/orMpz2rEotHSJDYBEdzo6ZjmZdf7WO9VG7CwqRdHB9edXUJIx698CnklrufcHJeILtndMlX6QNOdYTDvDYHi/T/56FnO8xRuUM8Yc2L2NatUNs8q6nhI8o1p0zAbYAEtdfqxdhAjRx9WE5Q7bU7cAmYQIm2gJygKXT91MJ45wb5H+BW81Tvd8KbNgnIpC8gSiB5VyVb/XmbruClPQ5NWulnDZn9mo5uYAVgH7wUM31/LFWlirr46WUkZT8d3H/kbAbA32TZg7OYz5knDWJEO1U1S82Rb3RIgNokMz0GQZK7xHypNWFgCy1TR+C1nvRPKVrBM1O9a/yR+A9KSaNym9t2hRWFV9jUgWxoDq3Nh9PqHL6nmtb16awGJ/2rb/nsk60IP
 H3h9gFPI
 06wi+kUHZ3221lmU47QQ1hl17wljlEZjunBKCLH04fV7yqQ5qjPZlaQnATKk9g57FDWkO6US0SepbzahlYZU28R0ZrB6MvSdZXZgeec48aJvQ5SG//oa/DyojY0AG3tGcqDlbFxSlsknvgik055cevxvKDk3AqmcsloLncJ4DVGvpBj3115X2l1VwNCXYB+qveKoAVd6wmc3n7kbVQ16EA3k6cuNdj19Oui/nuLxNO5Ergw2IDnfc1a528DK37WG0KGhRGwwvZsaqzqqiHs3916BBRDvC2wjQ7hFQH/AbIUObzKYnlFbu8F3TpHhZr8geI7dzgJ5bVW8nSA0nnXnqNMJztGSkPNbz+98LckhfmbOFH9hZame9kIDYdmy3y/NxQ7zRFZI3DtQ9w0t2JlvchEywLBRhDUpcxgiP2H9KfRpON89klk6mdPLVuYNLYqGXIQShKhcV+tNJBdFWPVehOpq1F6D7Pb/fe2I1Nijz+gWXzmfIDtvX9H6oCSg74UByRRsNnt5HVWDECzX2Huj+EOY7ojhzmPRtckd71Y1dJBiZEVIKBwr0bCGg1XyPVXacSSXIx7ganKcwmv6OZbhT2KiyH809Bu/Ocrla1pAhVpTsL4ulImOYetNiw91HTtrTeHrFPxS1eFcjFM2TO/qjjpqrfWgn8VeQM5t2e9glPQ0jPZCP0W4tN3skgpOv95sx59S6UyhsOgumixU33kF5wcLvNX14GSXyWbVUuOizMIZKbT36w6K+cjd2TkNxFoFhwAYbqy0D+0VpMV5rBfjMp93iuu5yEbBU4xFEIcnjMy0HyKKsCVwJr2vggLt9IzWxXBoyZqYIU97WxwQkfC9elFaaFKLAVJgdafc7kPoGzCjE5nY+/BmCNdjcqnk1QANLhiRLvAls3k17FteaY9wPdjd09IHJWlpTEoudY3793XVn0rSBczAdem7uwA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: direct AF=3D0 block-to-table transition in
  vmemmap_update_pmd()
--

commit ef64645c78de81cfd597c18e0356d261300b74d4
Author: James Houghton <jthoughton@google.com>

arm64: Implement vmemmap_update_pmd using AF trick

This commit implements vmemmap_update_pmd() on arm64 to convert in-use
leaf block PMDs in the vmemmap to table descriptors by clearing the Access
Flag when BBML3 is not supported.

> diff --git a/arch/arm64/include/asm/pgalloc.h b/arch/arm64/include/asm/pg=
alloc.h
> index 421e07545cfd0..54a68f7bdb535 100644
> --- a/arch/arm64/include/asm/pgalloc.h
> +++ b/arch/arm64/include/asm/pgalloc.h
> @@ -125,9 +125,61 @@ pmd_populate(struct mm_struct *mm, pmd_t *pmdp, pgta=
ble_t ptep)
>  static inline int vmemmap_update_pmd(unsigned long addr, pmd_t *pmdp,
>  				     pte_t *pgtable)
>  {
> -	/* BBLM3 is required. Its presence has been checked. */
> -	pmd_populate_kernel(&init_mm, pmdp, pgtable);
> -	return 0;
> +	const int max_attempts =3D 16;
> +	int attempts =3D 0;
> +	pmd_t old_pmd, new_pmd;
> +
> +	if (!system_supports_bbm_through_af())
> +		return -EOPNOTSUPP;
> +
> +	if (system_supports_bbml3()) {
> +		/*
> +		 * BBML3 allows block->table transitions if the PTEs underneath
> +		 * do not conflict with existing, potentially cached
> +		 * translations.
> +		 */
> +		pmd_populate_kernel(&init_mm, pmdp, pgtable);
> +		return 0;
> +	}
> +
> +	new_pmd =3D __pmd(__phys_to_pmd_val(__pa(pgtable)) |
> +			PMD_TYPE_TABLE | PMD_TABLE_AF | PMD_TABLE_UXN);
> +
> +	old_pmd =3D pmdp_get(pmdp);
> +
> +	do {
> +		if (WARN_ON_ONCE(!pmd_valid(old_pmd)))
> +			return -EINVAL;
> +
> +		if (WARN_ON_ONCE(!pmd_leaf(old_pmd)))
> +			return -EINVAL;
> +
> +		/* We should never get a contiguous PMD here. */
> +		if (WARN_ON_ONCE(pmd_cont(old_pmd)))
> +			return -EINVAL;
> +
> +		if (pmd_young(old_pmd)) {
> +			/* __ptep_clear_young() returns the overwritten PTE */
> +			old_pmd =3D pte_pmd(pte_mkold(__ptep_clear_young((pte_t *)pmdp)));
> +
> +			/*
> +			 * A non-contiguous block entry is cached as a single
> +			 * TLB entry, and invalidating any address it maps
> +			 * removes it (see unmap_hotplug_pmd_range()). Flushing
> +			 * the whole PMD_SIZE range is unnecessary and may
> +			 * escalate to flush_tlb_all().
> +			 */
> +			flush_tlb_kernel_range(addr, addr + PAGE_SIZE);
> +		}
> +	/*
> +	 * Translations without AF cannot be cached, so we can replace
> +	 * them without BBM.
> +	 */
> +	} while (!try_cmpxchg_relaxed(&pmd_val(*pmdp), &pmd_val(old_pmd),
> +				      pmd_val(new_pmd)) &&
> +		 ++attempts < max_attempts);

[Severity: Low]
As reported by Catalin Marinas on v1 [1], can a CPU walk cache or TLB
retain information from a valid leaf block PMD descriptor with AF=3D0 across
a direct block-to-table overwrite without Break-Before-Make on systems
without BBML3?

This question rests on an architecture detail that cannot be confirmed
from the kernel source.  If it can, skipping flush_tlb_kernel_range() when
pmd_young(old_pmd) is already false or directly overwriting the valid AF=3D0
block descriptor with new_pmd leaves stale walk-cache or TLB state active
while a table entry is installed, which could confuse the walk cache or
trigger a TLB conflict abort during concurrent vmemmap accesses.

[1] https://lore.kernel.org/r/aoSJcAFMNJ1nPl2H@arm.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201150801.2239=
894-1-jthoughton@google.com?part=3D15

