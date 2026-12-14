Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4689D606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 14:27:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q3GnaGbp
Received: by kanga.kvack.org (Postfix)
	id CA3146B00EF; Mon, 14 Dec 2026 09:27:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C53C56B05B4; Mon, 14 Dec 2026 09:27:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B41E96B05B8; Mon, 14 Dec 2026 09:27:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 8280D6B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 09:27:15 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 0D08A403FB
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:27:15 +0000 (UTC)
X-FDA: 85542816030.29.74C2B2A
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	by imf29.hostedemail.com (Postfix) with ESMTP id 00C59120017
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:27:12 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Q3GnaGbp;
	spf=pass (imf29.hostedemail.com: domain of jthoughton@google.com designates 209.85.218.42 as permitted sender) smtp.mailfrom=jthoughton@google.com;
	dmarc=pass (policy=reject) header.from=google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797258433;
	b=optAWr5/tBkJczUFvaKgHwzktaSAFndyBhEHaWp3v/GqIA0AaLJ6riNYAv2giiOwbyLFXI
	12DsA+tXg8q0svvuyusr1Z0INwIyUP0/OmQ8UhzB2lNyR2KcvkuxCU+2FKUpRyRphJC0jy
	YJyKpsxV3m0meMCZlDyOqqX/VOVrsyE=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797258433;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0LBT7OFFgjOnom7hHQ33OO6dMsiEZZuM3oT+m8une74=;
	b=H8q2vGgqT3el3bLh2ynPl/p8CaA8mOYzxCwCl1eP5qpFr06F4apqJjC9t9INdcfndQ0wmY
	D1qhnUhvT5BFvR8vvSd1pme30rxiZdbigIh0Cy0VoF5N6hV5r1UgqcJxhS5AGugg6mJjCH
	ufZ/irVZFBBnM+fLSpRRl3lmstcFmfw=
ARC-Authentication-Results: i=2;
	imf29.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Q3GnaGbp;
	spf=pass (imf29.hostedemail.com: domain of jthoughton@google.com designates 209.85.218.42 as permitted sender) smtp.mailfrom=jthoughton@google.com;
	dmarc=pass (policy=reject) header.from=google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5198302d38so501578666b.0
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 06:27:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797258431; cv=none;
        d=google.com; s=arc-20260327;
        b=Tz4dmxIZdoQhOjYbN/I4hP3VpBC3kggMU8t+ikR7qBjxYMagGnWho4zZYj1/0B5bu6
         +2/Uk13gheXJOyrqQP4osrxmQ8SI3UpZYpklbR4Rr+v50X+7aFGcg+w20x9nrb2UHqb/
         UlsDEPCDseyI/sK2R/h5AMJ2k+aOhGC12s2GzatcYgvwvyBxhZbX9KnlTBRtb8tPLFUi
         OOVDQtqtEZDtc7EfYZTs+Jgsozp7ogYGNdi9q1JT5HV72ES/9VegskMXV2YZutlRrYcz
         ecqjhkZwPV30dRhsU103hlk87uf5PtFxznkkwXFJc/BVrDrLXwUOCU18DFUwDsLADDYH
         y2/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0LBT7OFFgjOnom7hHQ33OO6dMsiEZZuM3oT+m8une74=;
        fh=d8dGNwXokIRX06ryP1WmhhgY37XmkGmkldTrd8jajdU=;
        b=MCi34iL8NHRAYPUh3JjM3J73VwdSY6CvYHtqCKzdsd+6YeH/7oVkToPl9T+XUfZ7vP
         0Jz5A8ve4AE/q0yVaiFATbKc07EBTDGIhFbmIkIn3j9EXUZR7TLr4fw4FFs+NWt+k7Ny
         dAcvH1S6dJLFJvBjVayPnRtDqJF6yXjezjBjpKbYBk/00XdZE5zvoDtpvaNWIz1zm6cv
         /xLFthxwS7OrUBHehUwKVI/0T2u1rAXanVri9B1uX981P9axAuIBUp/b7hvpXIWufJb/
         qDesUN7S+UbIejVngGIKKTNdgusw9VrBWM005nG18hGDIsM3z0XQsOhLwDX58C7Atzg2
         Rc4g==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797258431; x=1797863231; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0LBT7OFFgjOnom7hHQ33OO6dMsiEZZuM3oT+m8une74=;
        b=Q3GnaGbpOGx+kKWwYUa4TNUrWm7/O6b7ZP/CcbS1b8F8AJNLN5viU8Ml1eGgtGXFk6
         Ysxwl7oVhMpfcmkWAbH5goZRxKGg6P48qSGe5HTb97LdcXFwi1kjAWP+avCFTXFfKiSg
         Bd0xOXVcEtFMNz81X7p+W23GOhvOHzDmVOpZaGMJZIcQTTG34Rzi/3XdKrbDcrmudini
         kD8G7itMXMXPce7yNlVBCs+pRAFIFBhR6DzVNkb8VqcyFn0gtvRIOny3A8+NLTYPDOKG
         A5Phl+WCWM793HVWQcGKAcHvXpf9E91IyDnvw3z+MiP+X9vdDKd9G46pyu74IpgZjttL
         nbsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797258431; x=1797863231;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0LBT7OFFgjOnom7hHQ33OO6dMsiEZZuM3oT+m8une74=;
        b=AzSuAq7cXXaF5vSqui91kJBP6Oo7smF/COK5Kwk3aHG6CCBbPbPyMlsWbn4sut8Kgj
         fqBhBvznQ+PC6eYoIV54A1GruGKpCJWwGKyT1XdolO3fTkTMM5P2/bRU91FyXgT1eLmG
         KgZkjs0uIr71SqeoXL7TwlzlDC2fCP8f/0tmyEEllb7XLNoblISB2MQtcP6NoBAXt5ex
         29AjU658U2yN4UWHlwVoUcSSclVdnesJn0LLuWIftjaYKqHiq5rbFEC2H8AFRONk0Z/0
         O01SiElmPzzv6wiDEBEN5PYysPAmYBFeRYAPcTv8iEia1XmECC5r+XWDovUtrjqsFxni
         nYTQ==
X-Forwarded-Encrypted: i=1; AL+hErFdOQ3e5/z47COpN1xBvjABD8f8uf+pjssj4hrDpOHIsUU418PX09E274OXqy4XT8Qy6/A9N+37+A==@kvack.org
X-Gm-Message-State: AB4q+uHWTeZUCD/oWiLcJGM2IVje0kvA/XjTuvGCjjdl/dW4DhZ4uLk/
	EzmyUXXm4ulAi+eU1tV5gXtNiBoUzS7VniHiCQntqPd8V+LDM3JShav6rbyUuw7t+D8iIpGXBtU
	hQyqLNSHJ1vcDhOCZ7PBXrRWLKoTz00PSN18Yk/Sv
X-Gm-Gg: AZFdTZfm88T1DA/bIKjT1E99ZKvsgh/tPFD/TxjiJYw21lFcl+qyJHlBiQqkeALjgCt
	aL0G86i4X8UgiEOJYZErbcM2tLwCqERameA3G9SBsF2BSptwx69WT2wQYAdF9u4Rnb7wa4Mo0Zp
	M4xYH6iP1VdDyHZMHslWs6EStXAmqvG9yMaBj01/+APMfCXhhe6KhdnUMN6sAE9rWvd/ExKAIef
	xFZD9VIZW+u/Z329nL/KpUVhmBb3QzKrebR0zojEvonJ38C2Dmgv4dkqeac7Nn5JXIyWZ3IyQNw
	X1j/53vJVV26uyUn8cAC6ktxvDyENzgH+lcpNl30IpfhsfGSbi2jPxd4h8dq0EVzoG677kb6uX3
	LAbo3gNsUukp7Sv/Ag7r0sudP2KpcKqE/1rR3/gigQEyPf1uoBgrcY60j39kx1+SkWkLOi8O3x2
	uCPnw1uoRs8wyzRItvogoZHf+EBQxAEbMajTgGa/aWJfO2jChrHQKWYdozQSihGN936USv6Zc=
X-Received: by 2002:a17:907:c23:b0:c50:aa10:d898 with SMTP id
 a640c23a62f3a-c55edb27b94mr548963866b.26.1797258430770; Mon, 14 Dec 2026
 06:27:10 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210032427.1373164-1-jthoughton@google.com>
 <92036D1B-FCE1-4DDC-A775-50CFD9831899@linux.dev> <1EA16D12-B744-401A-9DEF-20FD36B8CF53@linux.dev>
 <CADrL8HWK=tHZqZb034eOYas4DEV+PRczeW0bZN2thgg262GcUQ@mail.gmail.com> <AD346DF6-403E-42EB-A4ED-1AB11DD5C182@linux.dev>
In-Reply-To: <AD346DF6-403E-42EB-A4ED-1AB11DD5C182@linux.dev>
From: James Houghton <jthoughton@google.com>
Date: Mon, 14 Dec 2026 14:26:32 +0000
X-Gm-Features: Aa3M54pC4Chf_ElPWXRL7MK_I75tMuRZIPo1hx_17-FQgXzHlXPBtKPrOvH_xpQ
Message-ID: <CADrL8HWV5TnZEa8BDNKS5eU-Frx8Wm+dO6iHCp2+LRTA=K+KpQ@mail.gmail.com>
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
X-Stat-Signature: u5917s5oib57i6akw19g35z9g5u838tu
X-Rspam-User:
X-Rspamd-Queue-Id: 00C59120017
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797258432-374380
X-HE-Meta: U2FsdGVkX18VQ+MjguS37yorvY2yDXnzH2+5DbsNxWtFcIRw5jrwUN4G2av+QM2pk1gWwlEKYJduriPZvqFJr3VV9jFXLpDNjNtZdSj7YqGm15n4fxGTRnabeN8exP2mD53RsPOy7u1VHHitzSsYE6eT4bO0j6TaLbyk2EJKNt8XrnzC+pV9IN+D5RvYgMPA0BGoJxag0/HwCMByaVqZ/T+vQt4JJJgOF2b0Do8O0TllJrCV4CvIqoYucziSUFq6Pec35h5vZBBtTSR91rBojYDISCxfrbYWwZ+rEZ005VaZaBEmegNzBEqi6hwUJ+dLWyjlk3Ok2v/J9SU7ECBd94hh/ArkDbkeLxs+u3r0X+4YebGDQzaF7hjjiFY2J54JCbybDVS1zp8voNDg0YMiYzedrUKnOoaFfmcIOrfgfc7HSnRH+XfNr+sCL/OLAeEd341fetcJn3fq0Sw9znYCR+8sa/KKha9L0HRoL7yILWzw7sQaKuEDWNgL7ikn8hGqkAdRfir0uNSXL8owr77sUM7uyLK7riUtZDfy23PYsZhro8zcbe1QinmMPj6/n4KIasGFJqYSrEZrtJOlbO9g729baDoedb+SzvGLzQlUbJOyBM1SnuGbBETsQQMkab6P2GxhKP+u7amm5mAU9zq00ktIOgorm1ZWXfMJU4T8GIcSz1Dy/PtBRO7VaPzUwlgVBMhObxrrC+cwrqKsrlIFnePZ5LPvHKKNKNJorH9jIebxY2uT2Sp3xAEO55EgcCotqEiP02f1M3NeyMgfq1q4xbhtprJqdRe7djTh829eqmsIhEZXgk+K0LWLUjhIzVIdv2TM6y/h+8QN41MAtfdyaKljIx+AuV35jMLOEGvx/+A/LtyGQzEqtgw8dD/v+3KE7s08J4rHjejfJY/BvAQnJofs3DbyE2RaeExZHaGnRRG9CRCXK3qeXNaGFsh3QQYYczzrueXyjuEIoZguxX8
 +q5atReo
 aZvpuNDQtgoxJtoiJM3mfAPcqbJE5yW2SbGils3lEVrWLIRGXBUhuVlf6mBGwTS1i5KRrRh3LEcOQVt0ry6l1vgVFa0/Q/SZKQUnAuEJBriNRxmAXwRblPNcYACkPFCPdAHMVlpjCuQinkbc2wYibInmTP/CFbvwS+5RV9eEYRQh+P6VZq1gtWiG2Q/KzqAHYz2dE+97+5yn6pwKhUM5mHMRBVyzdzeMiycPKp8zMYxZo+WkBllbxBpuG+L+ghpjmLOvYvdT67LuJN7ziFasI4IUXmeOdC5Ld0z/N09UPnuf4bBiWz/EcBoHMXIgB3q1Glja4JFGGqxJBN4opFpWXbgUYJ/0hkZVor5ZsE3MJcDsw7VOmAoMzwpj+i4PQziE15UfWk49CbniWL0zeHr6EQk7txlV7PaJI6YfnGJYqt4lcBADxnGIX7R5M/10YhRcqO0wUhFNVeeEu3lD8K+4cggjbxp759A0XVUkBQtC4n9tSbdc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 4:45=E2=80=AFAM Muchun Song <muchun.song@linux.dev>=
 wrote:
> > On Dec 12, 2026, at 00:16, James Houghton <jthoughton@google.com> wrote=
:
> >
> > On Fri, Dec 11, 2026 at 7:02=E2=80=AFAM Muchun Song <muchun.song@linux.=
dev> wrote:
> >>> On Dec 11, 2026, at 17:08, Muchun Song <muchun.song@linux.dev> wrote:
> >>> Hi James,
> >>>
> >>> I've been going through the v5 series and would like to propose a dif=
ferent
> >>> alternative for the boot-time decision on arm64. The idea is to decid=
e
> >>> once, from the boot CPU, whether HVO can be used, and to let the exis=
ting
> >>> section-based vmemmap optimization optimize bootmem gigantic pages in=
stead
> >>> of optimizing them later with the per-folio path.
> >>>
> >>> Current structure:
> >>>
> >>> v5 disables the section-based optimization in arm64's
> >>> vmemmap_populate() because arch_supports_vmemmap_remap() is only know=
n
> >>> after the cpufeature framework is initialized, which is after the vme=
mmap
> >>> has been populated. Bootmem gigantic pages are then optimized in
> >>> gather_bootmem_prealloc() with the per-folio path, which requires the
> >>> dynamic "false early, true later" hook contract and the
> >>> skip-already-optimized logic in hugetlb_vmemmap_optimize_folios().
> >>>
> >>> The BBM-through-AF capability is ARM64_CPUCAP_EARLY_LOCAL_CPU_FEATURE=
, so
> >>> a boot-time secondary CPU that lacks the feature clears the capabilit=
y and
> >>> HVO is disabled; only CPUs onlined after the capabilities are finaliz=
ed are
> >>> rejected.
> >>>
> >>> Proposed alternative
> >>>
> >>> - In setup_arch(), after parse_early_param() and before
> >>> mm_core_init_early(), check the boot CPU's raw feature registers:
> >>> ID_AA64MMFR1_EL1.HAFDBS >=3D AF, BBML3, CONFIG_ARM64_HW_AFDBM, and
> >>> whether HVO was requested with hugetlb_free_vmemmap=3D.
> >>>
> >>> - Store the result in a stable vmemmap_remap_supported flag;
> >>> arch_supports_vmemmap_remap() returns it.
> >>>
> >>> - If true, hugetlb_vmemmap_optimize_bootmem_page() records the sectio=
n
> >>> compound order and the generic section-based path maps bootmem gigant=
ic
> >>> pages to the shared tail page while the vmemmap is being populated.
> >>> There is no late per-folio optimization for bootmem, so the "Optimize
> >>> bootmem folios that were not pre-HVOed" patch and the skip logic in
> >>> hugetlb_vmemmap_optimize_folios() go away.
> >>>
> >>> - Model BBM-through-AF as ARM64_CPUCAP_BOOT_CPU_FEATURE: the boot CPU
> >>> decides, and any secondary CPU that lacks HW AF/BBML3 is rejected. If
> >>> HVO is off, or the boot CPU lacks the feature, the capability is not
> >>> enabled and no CPU is penalized.
> >>>
> >>> - arm64's vmemmap_populate() no longer calls
> >>> section_vmemmap_optimization_disable(); it is identical to the base.
> >>> Altmap-backed vmemmap is still disabled by the generic
> >>> __populate_section_memmap().
> >>>
> >>> - Device DAX does not need in-place remapping, so the hook is
> >>> HVO-specific and does not gate DAX's section-based optimization.
> >>> arm64's vmemmap_free() already drops the per-PTE references to the
> >>> shared tail page with __free_pages(), so the teardown works.
> >>>
> >>> Open questions
> >>>
> >>> - Is rejecting a secondary CPU that lacks HW AF/BBML3 acceptable when
> >>> HVO is enabled at boot?
> >>>
> >>> This is the main policy question. I think rejecting the CPU is accept=
able
> >>> because HVO is a boot-time opt-in, and the sysctl is read-only; the u=
ser
> >>> can boot with removing hugetlb_free_vmemmap to keep all CPUs. The ker=
nel
> >>> should log the conflict clearly. The trade-off is explicit: current k=
eeps
> >>> the CPU and gives up pre-HVO; this proposal keeps pre-HVO and rejects=
 the
> >>> CPU. The benefit is that the section-based path never allocates the t=
ail
> >>> vmemmap pages of bootmem gigantic pages (the late path allocates them=
 and
> >>> frees them at gather time), which lowers the boot-time memory peak an=
d
> >>> leaves more memory available for gigantic huge page reservations; it =
also
> >>> drops the late per-folio path and the dynamic hook.
> >>>
> >>> What is your thoughts?
> >
> > Muchun, thank you!! I really like this suggestion. I've applied your
> > diff (with a few tweaks).
> >
> >> If we also make CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP_DEFAULT_ON unavai=
lable
> >> on architectures that select ARCH_HUGETLB_VMEMMAP_OPTIMIZATION_SYSCTL_=
RO, the
> >> policy handling becomes simpler: HVO can then only be enabled explicit=
ly with
> >> hugetlb_free_vmemmap=3Don, so the arm64 early_param handler can set th=
e vmemmap-remap
> >> support flag directly from the parsed value and the boot CPU's raw fea=
ture
> >> registers, without a separate init step after parse_early_param(). Tha=
t also
> >> makes the CPU-rejection policy an explicit opt-in: it only applies whe=
n the
> >> user has asked for HVO.
> >>
> >> This seems like a natural fit for the boot-time-only model; I'd be int=
erested in
> >> whether you think it's worth folding into the series.
> >
> > Selfishly, I'd rather keep DEFAULT_ON available. It's easier for
> > me/Google to enable this in our production fleet (where we know there
> > won't be mismatched HW AF support) this way.
>
> We still need to configure the number of hugepages via the command line, =
right?
> Why can't we just add hugetlb_free_vmemmap=3Don to enable HVO while we're=
 at it?
> DEFAULT_ON only saves that one token.

Right, but it means I'll have to go and change the command line
configurations we have in the fleet (or carry a downstream patch). A
minor inconvenience, heh.

>
> Moreover, regarding DEFAULT_ON: I don't think most distributions will ena=
ble it.
> Since it only makes sense when the user already knows the hardware suppor=
ts HW AF,
> DEFAULT_ON seems tailored for customized/private kernels rather than gene=
ral-purpose
> distribution kernels.
>
> >
> > How about this: I'll make DEFAULT_ON `depends on
> > !ARCH_HUGETLB_VMEMMAP_OPTIMIZATION_SYSCTL_RO || EXPERT` (with a small
> > comment). Does that sound reasonable to you?
>
> Therefore, I'm not convinced this change is beneficial.

I'll just get rid of DEFAULT_ON for
ARCH_HUGETLB_VMEMMAP_OPTIMIZATION_SYSCTL_RO, that's fine.

Thanks Muchun! I'll most likely post v6 in early January, and I'll be
a little slow responding to your feedback if you have some more.

James

