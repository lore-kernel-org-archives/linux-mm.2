Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 60CDD606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 23:32:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lag2FPmh
Received: by kanga.kvack.org (Postfix)
	id DF8F46B00EF; Tue, 15 Dec 2026 18:32:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D91B66B05B1; Tue, 15 Dec 2026 18:32:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CA8156B05B2; Tue, 15 Dec 2026 18:32:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 9BAA56B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 18:32:42 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 5DB0BA0910
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 23:32:41 +0000 (UTC)
X-FDA: 85547819322.10.37D5801
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id AA729180006
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 23:32:39 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Lag2FPmh;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797377559;
	b=7fB92a8i0cocmahGFN+IqI/vXN2JFuzN1fY50Bd7vdlWPwWEEY/bCgH6dn3cLHVxotjKmA
	rdaSQpkNJjdmJuRMzAFbe28QkKMSCN/Qw1ax0TstS+ZJxomi8lvofzT15WeCzGBK6o0BKo
	agmBwC5x+8StNfzhh+42PlGp+rL//4s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797377559;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3yiDOAC0ibpLIop6QqDaa8ChU+w5dPZtDCiQDQvvw40=;
	b=uce1G8sTVvqCmm5CstmfgH+bzXX2dEQJ2EN4HM/UiOzAZuoL/uPArOcJuTzsdYB8knlw8V
	fiPtXklTIwvD/l9UeHJ9+I1UsDwtKQfG2RGoByb/wSTEaLs5YCEV4mRhbJ7UuqAhWVuGc/
	CzgtuqqE57Ru7Ycte6TgWDaFYZ4pkro=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Lag2FPmh;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6BFBD6122C;
	Tue, 15 Dec 2026 23:32:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B298B1F00936;
	Tue, 15 Dec 2026 23:32:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797377558;
	bh=3yiDOAC0ibpLIop6QqDaa8ChU+w5dPZtDCiQDQvvw40=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Lag2FPmhEXFVj18nG8guUYae4iX7yVEtZW02fBYIEUt75gNLnErj1p4A2iCjh0VIg
	 tG3lw5ijMd6HgsRkfBRynkyjtlqkfKKYxm5oZnZyIPCQVbAfXoFC0xRMhJOXX+19O5
	 tfax4r8t0MKI7pPvdXy1ld0JKDUh1Sbtl/KuB6ZlJjepH6pUtRhLtDWL+CVledGCJ5
	 Fr/JmkWOS7JUIau3PRJagukVLcVM8Et0ZpHUtaW/RhDh7JgLGEvm6L50GIhWvDjZfJ
	 aWswaAIkV0Kd3HkutcxmXrv8W3CSoXIDA3+CdOQvS5XS4dZ+H60znd9e399gTSRRL6
	 cWiybXQ57Z1gw==
Message-ID: <sashiko-outbox-271592@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] selftests/mm: find the VMA containing an address in
 __get_smap_entry()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrei Vagin" <avagin@google.com>, "Shuah Khan" <shuah@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "David Hildenbrand" <david@kernel.org>
Cc: "Liam R. Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Michal Hocko" <mhocko@suse.com>, "Lance Yang" <lance.yang@linux.dev>, linux-mm@kvack.org
In-Reply-To: <20261214233158.1683994-2-avagin@google.com>
References: <20261214233158.1683994-1-avagin@google.com>
 <20261214233158.1683994-2-avagin@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 23:32:37 +0000
X-Stat-Signature: utr79epqgzy3emjrjigeis8qt871ekqi
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: AA729180006
X-Rspamd-Server: rspam07
X-HE-Tag: 1797377559-822856
X-HE-Meta: U2FsdGVkX18N/NKXOixxN9dbiX9pkiCcn9rOvTrex9hLaHAqRENHEsnxPr+VTZ5nCphjZl45WGVuKwsvp0KJh2/upJ6Q1wt0P1omL9Fi4ANwX6CjvIkz9K4obvDtr0/8g1oi1ZWGArw5vsaHsNd+BsDw9+sU7o/c1vijiYn3cJy+o1ve44bMKhAyXKahQC11RTwbVweU0CVdsM5cJzLJp35UU91lRYIJ5slaFCjwhX/j1UjgLho+QJe9qy4lbWhzuya2tdErmdk2bJFc6xaOg206wyzAyIYjkK/K9Roc6WfCQowT8KOcUJ4ko5agT3qPN7rb/cyGResSPUYjSto50KYCLh2lcQJMCPJ9Y2Hfz9CK0/wj35wa6quJSUcfjsgzDLtK9XvJgW36Li6DHjWQc6XIizKKy8W/cOwnECNUxDdOzPY3Nkqm82oV4Ra+ddFv/uXjoXk0wjvEupvsPJ21Uy68oSTxIPyM5kb0soH1oMozTidO0l1VsPjBMFg5cefGxnCGqdd3QAVBroGEx843W7bcI3+4RJhgG6bRDOeMS170cT5C2wowPhPtayaAEOBADj18LoRv0f47OHUp4mzvht1czE35nm+ry1VJYFrlMvdo/HsSi+CJyleg3WvXgQ6IglDzve5pgjO0FUwDUF13AHryxrNq6psle4QgUN1ZhMjIVaFXyB6nvk0ZefA7lAD2HaU2AinBDXO7DeN7ABpNpgDEjSlaBT9E8dmZmuTAtm9mbFSJCOHnfSR4clLlMHvtezrGpNorJ33+vu3yBI+Rdef3E1oEHad5d/O9KLHISL8CjC7uvHpvIl82y+B39UoStfVUvhvbsnIWRkH85dKgdpkHC1KZj9am3atr66kot2at5S/Z2KwdN6pL7EW1f1WwAU5/pLh3TJdn93ujBsTV2jTicar+mlchf+aNGenZlwKgz2OquV3waxf9wueo48LiJ8I22qmDwOYzAns9gmo
 QLbmba0S
 e5gUrrWEkmx2mS57JxVMKK2W5uLGF8PBdEsP7s/2beKcHDMADUUiZWRcqeOVpy/AgQS0khhXFc6/N4be+LDlNS1kR+7LRNc1CDSZ9FSgAUNa/21b9KKE5UMWMTWd1WEbyfb44+ZL8tWXrFNehjEmmsGN/1oTEE+zzrcTxjj1Bm8J1UeEH8rSg3dRSdyL4pL3qnYgSOTqGwb/jlpViQtzXiWwHxgrgqjiiiOsJd51W6G7u733M3PORlvWhoDjCkt13E954HsUeO+C8y0Kdw0mqpZf/2C9OWZst3YPhU446mwgDHW6TxsAgd/RlFVB5iuSJqwjZuw6bHthd9WMlCj/2ZR5EyolslDOclqBF0RCzEUvpyLaFFtx9DdJs+SLGVCgEUgLug/27WHUjDTqBX73wx3WPVEWVIbACR21JcFipU527bvahENQ5lwMU4FBiAV3bVqMi5AEx45ROdFuy6FiUHz71EjyBM5Nd1r24NfCjnumi2MmQVdyPjptxlSy4fL2QKvFQhUC6pBdAYiuOgDdlAUli+sPC2c5qSpkb7R8V3J3LyiLjwTTbDUXE6Yi2YnoZ88gPt22qRcI3u/8pfDI7US1gBlywYG0aXtrSTIA89Jm/QBaURV9aXT0VL2h1n9x1PsfBVtGvSq+BFrU1zLyLkniYtKc6N0le8DOgSvxHKObkVwTBJfujQoHr6dbQb6NIPEH+gUrGt9VdZrSgzvB4lS3E/8v7YBje7hQ3Y3F6MoqgAeSUa4br6fw4G1mgjncfBwsHbxt6jXq4UYbJE8eYVCmzJuCPJfA8wxY+DzeK+l0NVT4TCdBsDZzs90nry8zQX/8N
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/mm: __get_smap_entry() misparses split long smaps
  lines
--

commit 158074cff854aa79b1cf5a7c4a304c506d0c029d
Author: Andrei Vagin <avagin@google.com>

selftests/mm: find the VMA containing an address in __get_smap_entry()

This commit reworks __get_smap_entry() to parse each VMA's address range
from /proc/self/smaps so it finds the VMA containing a given address even
when merged with an adjacent VMA, and stops searching at the end of that
VMA.

> diff --git a/tools/testing/selftests/mm/vm_util.c b/tools/testing/selftes=
ts/mm/vm_util.c
> index 515031b8283da..1bf127058f2dd 100644
> --- a/tools/testing/selftests/mm/vm_util.c
> +++ b/tools/testing/selftests/mm/vm_util.c
> @@ -316,37 +316,43 @@ int gather_folio_orders(char *vaddr_start, size_t l=
en,
[ ... ]
>  char *__get_smap_entry(void *addr, const char *pattern, char *buf, size_=
t len)
>  {
[ ... ]
> +	while (fgets(buf, len, fp)) {
> +		/* Each VMA block starts with a "start-end perms ..." line. */
> +		if (sscanf(buf, "%lx-%lx ", &start, &end) =3D=3D 2) {
> +			if (in_vma)
> +				break;
> +			in_vma =3D (unsigned long)addr >=3D start &&
> +				 (unsigned long)addr < end;
> +			continue;
> +		}
> =20
> -	/* Fetch the pattern in the same block */
> -	if (!check_for_pattern(fp, pattern, buf, len))
> -		goto err_out;
> +		if (!in_vma || strncmp(buf, pattern, strlen(pattern)))
> +			continue;

[Severity: Low]
Can __get_smap_entry() misparse a VMA header line in /proc/self/smaps
when the line is longer than len - 1 bytes?

check_vmflag() passes a 500-byte (MAX_LINE_LENGTH) buffer, while a
file-backed VMA header includes the full mapped file path and can exceed
that length.  fgets() then splits the header across iterations without
tracking line boundaries.

Because the trailing space in "%lx-%lx " matches zero or more spaces, a
path continuation starting with two hex sequences separated by a hyphen
makes sscanf() return 2.  On the target VMA, that breaks out of the loop
before VmFlags: is read, so check_vmflag() aborts the test.

Tracking whether the previous fgets() chunk ended with a newline to skip
continuation chunks, and requiring the permissions field in sscanf() (as
seek_to_smaps_entry() in mlock2.h does with getline()), would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214233158.1683=
994-1-avagin@google.com?part=3D1

