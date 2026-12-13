Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 44FBC606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 00:08:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hQ08jDjT
Received: by kanga.kvack.org (Postfix)
	id 352876B05B3; Sat, 12 Dec 2026 19:08:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 321DE6B05B4; Sat, 12 Dec 2026 19:08:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2384E6B05B5; Sat, 12 Dec 2026 19:08:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id F35AE6B05B3
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 19:08:29 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 34A521A04E0
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 00:08:29 +0000 (UTC)
X-FDA: 85537023138.19.3E51A8C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf07.hostedemail.com (Postfix) with ESMTP id 8D20C4000E
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 00:08:27 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hQ08jDjT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797120507;
	b=4bYSLg6pfFIXeZdRkrVi1HJz3x3wTIuxQcftvzjlxnIr7l0ieivPedWMdXXC7bZ0OM7UwM
	M54ANKTXQ6W1/Sh/JdBKtkqz1/bSEOWDPOrczirYzWlGzeIHilfuTugNj5Etk3TGAwiqvx
	D1SgxiHZE6sDyrPkGfhgcJrCXRyeJKw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797120507;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=N18hV1UjIFrfxB+iPmbowT77FBzMz48296FR9HxaGfk=;
	b=dPLftaoYmo2Ev4xPS8w1ka9zwKj79nGdCzwLWs3UwGiUJxyYCDn9OBuh/UAgePHg7DrJKO
	tObG0G2/EVyQj51D4ds857xKX9VRyln24leoV0EBekmoaF9wHeFLvARuFaDgJtyNH9QmcX
	zk1qXnAtmupm7WWjgLR/lgwiCYe8P58=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hQ08jDjT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 07B4960E86;
	Sun, 13 Dec 2026 00:08:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B44C1F00936;
	Sun, 13 Dec 2026 00:08:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797120506;
	bh=N18hV1UjIFrfxB+iPmbowT77FBzMz48296FR9HxaGfk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hQ08jDjTqWZE3cD5xpt5rJkLUy1ppFpK8wWFO51ckO9sb8ZDXk85ONeV9CNePWgT8
	 G99Bl3vkmbEPIwRErit5F6ECFEKmOTYmrZgrMRQG2ZhkQWDC1mO5PLZmQAhNEWVu4p
	 YyALOrkbqyoTxpW6AyPWedQFpjvlgKxh3X1b0TG/IKhKqxk/EV2LGxNxhbmxCjrQiO
	 GcVdpRB5+3LOS1umpRxi9nwastxjEOdz0tN8D8lRkAV+l1tw1DMh0j40JlCCgefRyg
	 fQxGnBtefzahSPon8Kwzl9j+JWtBJktYdXIIc6/sayefGnyFwQTrB3E3WWZvYLRjLh
	 eXARykKJJz/0A==
Message-ID: <sashiko-outbox-266136@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 2/2] selftests/mm: add hard memory failure anonymous
 HugeTLB test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiaqi Yan" <jiaqiyan@google.com>, "David Hildenbrand" <david@kernel.org>, "Miaohe
 Lin" <linmiaohe@huawei.com>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Naoya Horiguchi" <nao.horiguchi@gmail.com>, "Muchun
 Song" <muchun.song@linux.dev>, "Oscar Salvador" <osalvador@suse.de>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Suren
 Baghdasaryan" <surenb@google.com>, "Michal Hocko" <mhocko@suse.com>, "Brendan
 Jackman" <brendan.jackman@linux.dev>, "Zi Yan" <ziy@nvidia.com>, "Matthew
 Wilcox" <willy@infradead.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "Liam R
 . Howlett" <liam@infradead.org>, "Mike Rapoport" <rppt@kernel.org>, "Shuah
 Khan" <shuah@kernel.org>, "Harry Yoo" <harry@kernel.org>, "Tony Luck" <tony.luck@intel.com>, "David
 Rientjes" <rientjes@google.com>, "Jane Chu" <jane.chu@oracle.com>, "William
 Roche" <william.roche@oracle.com>, "Kefeng Wang" <wangkefeng.wang@huawei.com>, "James
 Houghton" <jthoughton@google.com>, duenwen@google.com, boudewijn@delta-utec.com, linux-mm@kvack.org
In-Reply-To: <20261212000759.1879770-3-jiaqiyan@google.com>
References: <20261212000759.1879770-1-jiaqiyan@google.com>
 <20261212000759.1879770-3-jiaqiyan@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 00:08:25 +0000
X-Stat-Signature: b3gs87hpuahmnxkzs4pfctd5jjxa4p3a
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 8D20C4000E
X-HE-Tag: 1797120507-853346
X-HE-Meta: U2FsdGVkX1+ygsTJt2bpEsSu+jAwR7xyIO1RcV+hiJv7ZOgqQG4gQL9utubxiZS9anzMp8uyWPg55m1O+tXXYyLDmsHWwuafGNr/M3xp6zzsLx2qe6owj9OgobHH8YG76OApbxx+K77ufo7aBizFyMmiGAXs6zvNkQVX0KNasOS4wkcB7dS3qQ6F/lY4uU4WZTXCGwengBhHdoaKXyREp8LiIRfmlSukwm5obUXM8pv6nl4J29Qk73ApTe1ysdOQbwmHc+NT4oRgOCThhaOX3i7YYZUECbWp/izWRwRi+R0N+q+0YZKxKhvjCLVrzSedLsIfQT+xvhWDx74LW+dxujxGozebsZ8igUucBbXczK51Ejc0WCiLRCiTMI8wtpl/143awQxggy7nuRALJbRX+X6Q2VbFQpU3MW9TVUghwFlwQUI8kVwggZljTbj2W3ZaltW2enemmVLpEZvcuWJD7RJvBo0rZEpJgkUJCgSwiNbN9xtXvH1JTm3GqOYhCbXwdG3PO5CSzLGnkIN8JPgWbFW6eKwNfbvV9iVMVdY5+G3QKvtzglaRGAiJ3Hwr3QjTlv8F0c7siYSAezItRNpJpKAPWiWmuPnEeNlNinWtvn6RlFzUvTY+6P/PnYcMZMpWySGd6QhlMPxhZ8yzRStelgDH3m9VSocIWfhmj9/2eh4x39sStBB3VLi6ldnALI/MdAO8GJiE3dTK0aWVM3EpmfScRRFRXAkZrSsdIBkKpzcCHG5qolWsIFe4rqmUMlZVTJXXkmXeWzD3RXwufCwdHIjHtjUUKPGSy30+Ovar27Be1GQoa+YH4RjHrSW70ARi9IRXCl+0DT4DnurInj6MN350n5Zyltk/3g2ErM+jJat4W1uARLl+ZFYhade0C+gsFf/tOicMhyhcdGA8sScV89rejPnejwTIVeqeigPOQSVwFhOaknb3ewRroxF7JU+gy/0XwiGkKlSCOyk7+RN
 +CrqyoLO
 JJ4EV/qACBQSUPdvfVYUgLqF7pwdFPJJqgb7z5FpIMTX+U7An/QpK56/DIvKEyPIixSaYjYR/Ptfgt7fPYvH5d4ByBarhfSdUIHinPEOHIOxDkiOPAq0+GTXMgyTp2AGpvkrx642Tea3vV/YhogbktUReGMZYBFOLVwnoXznjndtceo3XsFECt9+Z8QotAzMgGYri27WXcTUMo2CSObMLHbjIurj+Dcg1g8T1GDP47izahimKYSZ8qxq4yFmWfQLd19fIlnpr+WmPS9fBl3oGwSuBuh2Zo8fWhSL0D+AtSWlS5nbXVcQOBHNwIkKQAxt3I1Twp/sTqx+H7D/dGImXBeP+OHSGwGSxD51QD1eqFi7wa0mx90R1IGDs1YgsDPo21utGrvSNFBUOlsOZ9aTB/dmvSYEHRjEgEeDOAJ/FX0zn2ifvWsMvqxg9/pf0ax6YJuw8JK1CkJ1mOFGE23eJTIjkNAzq59S7y/0tDgmnjYmInIzEd+ZNwh5zkRNLJlMsKR45l0fi0AWOJLqWtN6WxjFjOZVyHf5kyLzxucK2m+Ijgo5LlhNR9bbPSlktkWCZYhDhhS4WU98RBHcYsDIoakbhH0vS83dbv3VC9HOxtBzq44RZoPD1pib95ApjtMZ2sGpgYr0poL1ApXjZ+8pew5pY6fwcZ0IVsEyM77uOOEHmjLb9/7vTIlvzwZ/q3bt6yhIPrlvYh73OxevMcSCLwCO/SJGhWz0ZprJWH8l2nD7ecfw0dPjJAMCED+R/LF56OX3Gg918qb8sf2o6hKjJTqf/bp1zgNa2yl1AQlm+P9OQTVnD8rykmVJ2FSWdy6ACNA0Rwr9W5FyUdKrm4FW9fzkfRw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] selftests/mm: anon_hugetlb leaks hugepage in non-destructive
  test suite
- [Medium] selftests/mm: HUGETLB_SETUP_DEFAULT_PAGES() aborts on sysfs
  write failure
- [Low] selftests/mm: anon_hugetlb fails with EBUSY on non-runtime
  gigantic hugepages
--

commit 7700cc1d2820aad1938563aaecd3a3238c7ebcdd
Author: Jiaqi Yan <jiaqiyan@google.com>

selftests/mm: add hard memory failure anonymous HugeTLB test

This commit adds the anon_hugetlb testcase to
tools/testing/selftests/mm/memory-failure.c to test hard memory failure
injection on an anonymous default-sized HugeTLB page, and defines KPF_BUDDY
and KPF_HUGE in vm_util.h.

> diff --git a/tools/testing/selftests/mm/memory-failure.c b/tools/testing/=
selftests/mm/memory-failure.c
> index 135a2e8069ba5..4a043554c7408 100644
> --- a/tools/testing/selftests/mm/memory-failure.c
> +++ b/tools/testing/selftests/mm/memory-failure.c

[ ... ]

> @@ -41,9 +42,14 @@ enum result_type {
> =20
>  static jmp_buf signal_jmp_buf;
>  static siginfo_t siginfo;
> +/* If set, only record the SIGBUS siginfo, without jumping. */
> +static volatile sig_atomic_t sigbus_record_only;
>  const char *pagemap_proc =3D "/proc/self/pagemap";
>  const char *kpageflags_proc =3D "/proc/kpageflags";
> =20
> +/* HugeTLB settings will be automatically restored when test exits. */
> +HUGETLB_SETUP_DEFAULT_PAGES(1)
> +

[Severity: Medium]
Does HUGETLB_SETUP_DEFAULT_PAGES(1) break unprivileged runs of
./memory-failure?

This macro installs a constructor that calls hugetlb_setup_default(1) before
main() or FIXTURE_SETUP() runs.  When run without write access to sysfs
nr_hugepages, hugetlb_set_nr_pages() calls exit(EXIT_FAILURE) with no TAP
output instead of letting FIXTURE_SETUP() skip on /proc/kpageflags.

Because hugetlb_save_settings() already registered
hugepage_restore_settings_atexit(), that exit() recursively calls
exit(EXIT_FAILURE) inside the atexit handler.  Even when a free hugepage
already exists, the atexit restore still turns KSFT_SKIP into EXIT_FAILURE.

Running it in a constructor also mutates nr_hugepages for -h, -l, and filte=
red
non-HugeTLB runs such as -t anon.  Guarding hugetlb_setup_default(1) with
if (!geteuid()) in main(), as madv_cold_pageout.c does, would avoid this
regression.

[ ... ]

> @@ -261,6 +278,76 @@ TEST_F(memory_failure, anon)
>  	ASSERT_EQ(munmap(addr, self->page_size), 0);
>  }
> =20
> +/*
> + * Inject a memory error into an anonymous HugeTLB page. memory_failure()
> + * unmaps and dissolves the hugepage, and the whole hugepage is kept out
> + * of the buddy allocator because one of its pages is HWPoison.
> + *
> + * Each run leaks one hugepage on purpose (2M with the default hugepage
> + * size on x86_64): unpoison_memory() only clears PG_hwpoison of the raw
> + * page, and never returns the hugepage to the buddy allocator.
> + */
> +TEST_F(memory_failure, anon_hugetlb)

[Severity: Medium]
Should anon_hugetlb be gated behind RUN_DESTRUCTIVE rather than running in =
the
default memory-failure binary?

./memory-failure is executed unconditionally by run_vmtests.sh and by
ksft_memory_failure.sh under make run_tests, whereas existing HugeTLB tests
that permanently remove hugepages (hugetlb-soft-offline and
hugetlb-read-hwpoison) are gated behind RUN_DESTRUCTIVE in run_vmtests.sh.

Running anon_hugetlb by default permanently leaks one default-sized hugepage
of RAM on every run until reboot, and when nr_hugepages is initially non-ze=
ro,
restoring nr_hugepages on exit allocates a fresh hugepage and hides the
accumulating loss.

[ ... ]

> +		sigbus_record_only =3D 1;
> +		err =3D variant->inject(self, addr);
> +		sigbus_record_only =3D 0;
> +		ASSERT_EQ(err, 0);

[Severity: Low]
Can ASSERT_EQ(err, 0) fail with EBUSY when the default hugepage size does n=
ot
support runtime dissolution?

On systems booted with preallocated gigantic hugepages where
hstate_is_gigantic_no_runtime(h) is true, memory_failure() -> me_huge_page()
-> dissolve_free_hugetlb_folio() returns -EBUSY, so me_huge_page() reports
MF_FAILED and madvise(MADV_HWPOISON) fails with EBUSY.

Skipping on unsupported configurations instead of asserting err =3D=3D 0 wo=
uld
avoid false failures on those setups.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212000759.1879=
770-1-jiaqiyan@google.com?part=3D2

