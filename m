Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7113D606A682
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 16:17:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OtS3YABk
Received: by kanga.kvack.org (Postfix)
	id 9AED16B05E7; Fri, 11 Dec 2026 11:17:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 960356B05E9; Fri, 11 Dec 2026 11:17:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8295E6B05EA; Fri, 11 Dec 2026 11:17:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 530506B05E7
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:17:16 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id E774E80AE3
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:17:15 +0000 (UTC)
X-FDA: 85532206830.16.1819B81
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	by imf19.hostedemail.com (Postfix) with ESMTP id BE3A51A0014
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:17:13 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=OtS3YABk;
	spf=pass (imf19.hostedemail.com: domain of jthoughton@google.com designates 209.85.208.44 as permitted sender) smtp.mailfrom=jthoughton@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797005833;
	b=s8ObSbnQSa0YOwZCJmsvXj+Pm8CVXBU/xXbOm6sEH243gEdgr5Q1P6S6a5lS0G9Er+gK9k
	vVgEmEotsH3egC5jWs8safM78MCQBg1h4MDiNhdFc3m1zR7cgG4ldJbz8suIKR/Mg640PE
	XXp6ynqDqlDxTfq7J6GKVOZwDXzZYmg=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797005833;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WBIga33KSnvl0vzr87xugYvSTo2n6jm7VJZ/gZ4H9aY=;
	b=Cc0pnDab/dJO2RQAIsshfT4ZjvFvRvjUKCv9bY5e7ICk2hsZjH6bwVV7VxT3hbWxKYsJKJ
	ayrtnL6BDdXcm3bAUo1q4GQKCK9bwcY5cbU7IQAS9iJnbaOelwt57Df0wDZ0yxOnC/9juq
	6NHzrcl/pKNlNDq7PVk+wVVE2HPBsJQ=
ARC-Authentication-Results: i=2;
	imf19.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=OtS3YABk;
	spf=pass (imf19.hostedemail.com: domain of jthoughton@google.com designates 209.85.208.44 as permitted sender) smtp.mailfrom=jthoughton@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6ae305e3bd9so1804211a12.0
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 08:17:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797005832; cv=none;
        d=google.com; s=arc-20260327;
        b=R6jFaPymP3QNYUgW22o527VH9PIbUy52Df028CG0/ES9c1f0k+cKZyYd3uMzO7NdqL
         aO61JI7vQHMDOyNHp18/GsznLzfb3ZVsmXI1Z7YDsHB8j8HIAzdBr4/OEDE1TZio8/dF
         GyW49DaU3PzKrCBOBi8IJP3Tw3DkeCV7ysfvTaseS9Rrcyl5Kog3vYVboVb3czE7SmBB
         GDKAcHrqEiLIaRICvRRzmj/dvgS8TIkWbVZMdT0WMjuIH24H0xi4/RCQnSJWUvOllO9O
         AXEAhfAjNGPkNjhWNqBqNJmTbRvjhlAu8hupX7pHqU1/a2Ua93sGiJ3iaeXLfnTSOgpK
         VCAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WBIga33KSnvl0vzr87xugYvSTo2n6jm7VJZ/gZ4H9aY=;
        fh=rXmbBXg1GmnazpvM+3TODW/gGTatQSrcegAIGvv02Kw=;
        b=fSZYfhCxcU6eCfGfP0l21+ly8mAH0Ukc7WkGBje5Wg4W5KNQNfQ+ZKPOwRBvEKrhBr
         lx1HZL97yYM1bwzxvfLBcdzGcVxmU835dUMLB77+0vBDsDZwKO9qeOMOeKG7oe1fIy8F
         rDqXcrpF8BtbD+Phl4KdJLUWt1DBe+7H1RBrRrBXuuEVIO47zMmUgOx/YKhEz1IePP8m
         cr/WsZc3Qp7UV/g8sDbWBILJMS8FJPozqhH3i1jlXqPvSCL3Gz7fsw4Ityqg8Kz88KTP
         FpXiMH0QzCf6SYVehHN5nMTrhxWK+VoJtIxMtBOgyjOX8VuPaVQhywSL3WfCi+6+ldS7
         XOmw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797005832; x=1797610632; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WBIga33KSnvl0vzr87xugYvSTo2n6jm7VJZ/gZ4H9aY=;
        b=OtS3YABkHXcJfIb8Jylf4hQpzDwDhMtDYmu9X33rJ61Y0PwRRpzrV4BPjguJCp5uzb
         dvbnOwQX1Tp/G9fYsGVgyB6eRyNUV3V5bNeAbEjpYgd7uwkOoAlyaTnlMwinWx4+3tA5
         6Z3UwBqwnDA3wcMGss0sC/mv68uNfmHoSMKiCP2+tQPGXUWUE1WZP/c2oX2BGw7LVUqJ
         j11hjD2IpGpPncykchok4BE9fh91QMfhm/vilPXkIkNHr0UpmtvaOhZxP0XT/5aqfEh3
         2B4wWbC27daLgg1FgO4cL2YcNskjC0BCsQnACFnKO274EkBtLxWeUC3AKjwwVih1T5Gd
         Dq0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005832; x=1797610632;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WBIga33KSnvl0vzr87xugYvSTo2n6jm7VJZ/gZ4H9aY=;
        b=l2ZNnkB+4N2sLpIV+Gpkj8nLYjAsYw7vqjAZ2Z0tI18L2JTVeZcjplfJYxy9asn6yC
         ZYehWgk/a8TlXNSyZAiAK5IC/SzRuCXwHCzObhSpWNPMFXnnY/yYAxv4gXYaj0Dungwn
         TCPsnFR6j3rgdQkkYX326jWRMmPhyZMdleIz1OJqY14kdC2jsVI5UqdGDMKcFCwqqmS/
         Adn8g3zlBtIAg0qMWF6MbqT947Z2hvlkkZqTm3xb37zXfpriPfHJS0/DqLFyoljzqRrt
         yt11lIlvj4Sc7QIL5Z+sDnk2mGuhVa3BX9CUjYjzKq+Ia0sDFSo71ikA6ml1XN6dZCYY
         R1Jw==
X-Forwarded-Encrypted: i=1; AL+hErEEerQXbdM/IyoLJFCX18YUOU9J15UkLXJXW/C8KULkzdu8Xk4m8x6Qs+NvBASF0lpwexrGKYMsAg==@kvack.org
X-Gm-Message-State: AB4q+uFUF2thfTpOb2fk0fOln+0k9ExLOOKg6c+4xHkCGzr1NQgY60C+
	1hq2C+wR6YXOUhUgqQ3UuzvWLehr3NqYOyGV1LgQxOgOl+kh6h54lvW2UqOd5IIAIo1t6qTFaoa
	v7WIe8hgvFInuduxe8l2qFjGeOkfFQsroCrTsLHqG
X-Gm-Gg: AZFdTZc9WDHVM5UEMlFjxtdPddTB2KeIYgueDwsbcX83XO6iLToonOCJreLupakJa9d
	eX6ngEd7T+Xd0h/JBd/F3w5AT9AmlnmkOwt0a6FdCLfm/ae8ndijQ8Lj+zfzoF/rybd+ydiSJ6P
	HO+crVRfoPxqPzsIDPeqj9+8inZl0PR+zMf3TNhyxt7t7PYoutgcSUHLbyoRdwhd57CjucEPr7Y
	aD8Rrmcsnul40uTvenHaSg5SJpwsz5sy0tXjBk91eeGUVtHUUzEm2OR/aE2usuqTrrIF5pVAmCv
	jA7icDnU1Z4adyTApFaLO24L12evADHd3oRyLVO8Fp5mWSnBl1SZfM9o3moTwtcMarUMRaakBWY
	lCM6vNjNG6y/bEznWEPZrnOLMQVusAkmQQujpzUFgbe9DtDJ3wjOxlVJ0ePvOCE/6Qzz4OIrdep
	ff0f93m8YQiKt7qxWSv7jBPQopfspIkfCYkmV1eLZSmMzn7EhDtX2Rt+euXaIYz2/oK5Sfy4LtD
	RG4z/Au6ZpQRnZ01XKwfzwXBV4gvVXTRg==
X-Received: by 2002:a17:907:3ea7:b0:c24:4128:c19f with SMTP id
 a640c23a62f3a-c55d10fe032mr248275066b.11.1797005831673; Fri, 11 Dec 2026
 08:17:11 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210032427.1373164-1-jthoughton@google.com>
 <92036D1B-FCE1-4DDC-A775-50CFD9831899@linux.dev> <1EA16D12-B744-401A-9DEF-20FD36B8CF53@linux.dev>
In-Reply-To: <1EA16D12-B744-401A-9DEF-20FD36B8CF53@linux.dev>
From: James Houghton <jthoughton@google.com>
Date: Fri, 11 Dec 2026 11:16:34 -0500
X-Gm-Features: Aa3M54oUKhjRD8ctrvtJzUnPt3ylhpe_0Kj8Sb2rd4FwoFME-NA7quVKXpRLOAI
Message-ID: <CADrL8HWK=tHZqZb034eOYas4DEV+PRczeW0bZN2thgg262GcUQ@mail.gmail.com>
Subject: Re: [PATCH v5 00/18] Another attempt at HVO support on arm64
To: Muchun Song <muchun.song@linux.dev>
Cc: Will Deacon <will@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Oscar Salvador <osalvador@suse.de>, Andrew Morton <akpm@linux-foundation.org>, 
	Kefeng Wang <wangkefeng.wang@huawei.com>, Nikos Nikoleris <nikos.nikoleris@arm.com>, 
	Linu Cherian <linu.cherian@arm.com>, Mark Rutland <mark.rutland@arm.com>, 
	David Hildenbrand <david@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, 
	Nanyong Sun <sunnanyong@huawei.com>, Yu Zhao <yuzhao@google.com>, 
	Frank van der Linden <fvdl@google.com>, David Rientjes <rientjes@google.com>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: BE3A51A0014
X-Stat-Signature: 3n7cgikppnwotmcsk76x4gs5n9pizofk
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797005833-232364
X-HE-Meta: U2FsdGVkX1942dxc3LSP1swz3ZKGkalsxpTbfdVdrqmi0lMZ3Zrg+lQq5VDG98g0wf7Um2PQnvfZgXjG3HICuIMJN37XfIk0R4j+NYq5aaOvjiiGZf8P+nLsi0wyJji24WXEjYiBZgncxNpdRqSWNTLgc1bAoOyqYm6YKF1CWYbaseJtxnkaOlLSjDkC7ZIxAMBS58nGz3uiG5owxVQdsPfxM+cf0RPFaf8s1XbP10CaopiprWzGHOVwHnq1+hqu0LxD05ys3RYnCAD1b0hy74Glj5LT7XISkRcklXvu/SJJPkyv875gmZZ124xG+T3INN+rI6AOrwKlRI75aPIG0H9UAjh2qF8yoVfQsHDEFfJhC6fDDMunh8Q6EHxVkEYFRAKIIxvTX1ClrKRXG6NEVcdbuFj1PN4RXI8HHNVR9nBI5UQqfzxhjGUnB7e9r3MwTCBxZ3lYxMi05eUNaE2O/m9j8u25WyVhGxmXHJQugiI4kRohJv+Z8W1hm2VMhoWBQByQILpLMedlw7ER0U5f9EWNfcRGTqAvlOQy9TtDgZbW0q67wClMPZxOOImvgdfV57AyGWaslcNgzFZZSFb4AggehuNukArMjH6x/Yf0SiYjY2m2DilRWfX/3SzI3CMMfrUecPRK1O+i1dZIEsUaQ8tW6je2WibZtLKXEkFxlyZQr0AdeHPf64kUfSXFCS96mypl4JyYLxag82B5CzIt0+3zYM5HETAc6uYJJCN1OJ8R3L4zUj1HcsBOdTAXn2N7S7w0w66NCv9N3eJDzr7vnNkLkvDGjpg5n73l1gHPFt7uqPBvw4Z1mrf7r5Owrlzn33BkpV2pSbPKm/AZj9fqfkih1scDqgGDCWdOVZ/ZShx+Mzo8/JuWem4IzUfjwziQlTsiKG9FEPA/6yzD06YdTwLJWNb9SMbIvl560ci/JwU0C+KcMrp8lC/+PWxZ2Sqb91/rnHdvB6hNCEs3/Yq
 I8Ct1TS0
 n94kju+Fch6I0LTdq4Qks2haswixQWmEmu9d9O8IJ5Pp3ftOMd46MvtcvS1u0sJWC/aiZLaALPowY2uSfnYiu+DQ2tb9QZzmgBOJDu6ne6NgeXdj/qDlUkcTOSLiGT7UiYcleJtc+j+C6uAwfCuzPehpLhZ3ccl++7BKIrDRae20nktYJKcl1ZmO5ImraNzSLaqCaqqNTf8Th7WNDRCC1wrSHlR2zzK72x9iVASAc73qPfmNqhz9LEG+6RP+La2jeKtaqrZgTYuBh0aIJC+eokUuBJdqtPOIqFvZY7ycBrkKaQ3dZTS8yqm6UKmv20EW4ufXzpbNiM9KdwcMBYhxszNaO7J1PWBQVN7xDFHLhPDLUVQLahvgY9X1zpp06FTewMmaLAwUoDkZDX83nFWaS6gJTmMxYEhtxE3FjHoxHdKlctZ3AtasYzaK9H77qhoE3zMujsY5b6MW8UbMZByVboocq4g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 7:02=E2=80=AFAM Muchun Song <muchun.song@linux.dev>=
 wrote:
> > On Dec 11, 2026, at 17:08, Muchun Song <muchun.song@linux.dev> wrote:
> > Hi James,
> >
> > I've been going through the v5 series and would like to propose a diffe=
rent
> > alternative for the boot-time decision on arm64. The idea is to decide
> > once, from the boot CPU, whether HVO can be used, and to let the existi=
ng
> > section-based vmemmap optimization optimize bootmem gigantic pages inst=
ead
> > of optimizing them later with the per-folio path.
> >
> > Current structure:
> >
> > v5 disables the section-based optimization in arm64's
> > vmemmap_populate() because arch_supports_vmemmap_remap() is only known
> > after the cpufeature framework is initialized, which is after the vmemm=
ap
> > has been populated. Bootmem gigantic pages are then optimized in
> > gather_bootmem_prealloc() with the per-folio path, which requires the
> > dynamic "false early, true later" hook contract and the
> > skip-already-optimized logic in hugetlb_vmemmap_optimize_folios().
> >
> > The BBM-through-AF capability is ARM64_CPUCAP_EARLY_LOCAL_CPU_FEATURE, =
so
> > a boot-time secondary CPU that lacks the feature clears the capability =
and
> > HVO is disabled; only CPUs onlined after the capabilities are finalized=
 are
> > rejected.
> >
> > Proposed alternative
> >
> > - In setup_arch(), after parse_early_param() and before
> >  mm_core_init_early(), check the boot CPU's raw feature registers:
> >  ID_AA64MMFR1_EL1.HAFDBS >=3D AF, BBML3, CONFIG_ARM64_HW_AFDBM, and
> >  whether HVO was requested with hugetlb_free_vmemmap=3D.
> >
> > - Store the result in a stable vmemmap_remap_supported flag;
> >  arch_supports_vmemmap_remap() returns it.
> >
> > - If true, hugetlb_vmemmap_optimize_bootmem_page() records the section
> >  compound order and the generic section-based path maps bootmem giganti=
c
> >  pages to the shared tail page while the vmemmap is being populated.
> >  There is no late per-folio optimization for bootmem, so the "Optimize
> >  bootmem folios that were not pre-HVOed" patch and the skip logic in
> >  hugetlb_vmemmap_optimize_folios() go away.
> >
> > - Model BBM-through-AF as ARM64_CPUCAP_BOOT_CPU_FEATURE: the boot CPU
> >  decides, and any secondary CPU that lacks HW AF/BBML3 is rejected. If
> >  HVO is off, or the boot CPU lacks the feature, the capability is not
> >  enabled and no CPU is penalized.
> >
> > - arm64's vmemmap_populate() no longer calls
> >  section_vmemmap_optimization_disable(); it is identical to the base.
> >  Altmap-backed vmemmap is still disabled by the generic
> >  __populate_section_memmap().
> >
> > - Device DAX does not need in-place remapping, so the hook is
> >  HVO-specific and does not gate DAX's section-based optimization.
> >  arm64's vmemmap_free() already drops the per-PTE references to the
> >  shared tail page with __free_pages(), so the teardown works.
> >
> > Open questions
> >
> > - Is rejecting a secondary CPU that lacks HW AF/BBML3 acceptable when
> >  HVO is enabled at boot?
> >
> >  This is the main policy question. I think rejecting the CPU is accepta=
ble
> >  because HVO is a boot-time opt-in, and the sysctl is read-only; the us=
er
> >  can boot with removing hugetlb_free_vmemmap to keep all CPUs. The kern=
el
> >  should log the conflict clearly. The trade-off is explicit: current ke=
eps
> >  the CPU and gives up pre-HVO; this proposal keeps pre-HVO and rejects =
the
> >  CPU. The benefit is that the section-based path never allocates the ta=
il
> >  vmemmap pages of bootmem gigantic pages (the late path allocates them =
and
> >  frees them at gather time), which lowers the boot-time memory peak and
> >  leaves more memory available for gigantic huge page reservations; it a=
lso
> >  drops the late per-folio path and the dynamic hook.
> >
> > What is your thoughts?

Muchun, thank you!! I really like this suggestion. I've applied your
diff (with a few tweaks).

> If we also make CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP_DEFAULT_ON unavailab=
le
> on architectures that select ARCH_HUGETLB_VMEMMAP_OPTIMIZATION_SYSCTL_RO,=
 the
> policy handling becomes simpler: HVO can then only be enabled explicitly =
with
> hugetlb_free_vmemmap=3Don, so the arm64 early_param handler can set the v=
memmap-remap
> support flag directly from the parsed value and the boot CPU's raw featur=
e
> registers, without a separate init step after parse_early_param(). That a=
lso
> makes the CPU-rejection policy an explicit opt-in: it only applies when t=
he
> user has asked for HVO.
>
> This seems like a natural fit for the boot-time-only model; I'd be intere=
sted in
> whether you think it's worth folding into the series.

Selfishly, I'd rather keep DEFAULT_ON available. It's easier for
me/Google to enable this in our production fleet (where we know there
won't be mismatched HW AF support) this way.

How about this: I'll make DEFAULT_ON `depends on
!ARCH_HUGETLB_VMEMMAP_OPTIMIZATION_SYSCTL_RO || EXPERT` (with a small
comment). Does that sound reasonable to you?

James

