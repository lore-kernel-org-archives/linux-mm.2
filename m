Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B0BBB606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 10:22:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DgA9DGsr
Received: by kanga.kvack.org (Postfix)
	id B5D826B05B0; Tue, 22 Dec 2026 05:22:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B0EEC6B05B1; Tue, 22 Dec 2026 05:22:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A24686B05B2; Tue, 22 Dec 2026 05:22:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 818F06B05B0
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 05:22:50 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id F2D24C028B
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 10:22:49 +0000 (UTC)
X-FDA: 85571230458.11.72E8915
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id 3673F4000A
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 10:22:48 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DgA9DGsr;
	spf=pass (imf12.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797934968;
	b=A0wRGWfuCYRNoXwCSJUThP4OdXSR5LAmJ8q+H76iU0nSZaZoLDJPZO8PWBMbIneLKK2Mhq
	aOh/My4BTlUNiMOOiKNRCGGr2d6WDxnPdCieb+fNBuu24GG1pw/yBKJVUoeIJgGN+3JNTx
	5WekO3lejFkyeVoHMAcGBAMr35lesjo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797934968;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qI3A3Bto/p6xYW48xg4LRwcPbpt8NCJL9DcWlltqXMY=;
	b=maDXqKw1d3TqVHV8p47X7x+Wva1rFYfAEEPWopHTAU2bAFrihE415tcOnW7cFgfUKZEIPJ
	/VhX1zER5OU9Ope8n6xBC7fBpJMMliyzwQSrHBa0iWzeRv9HGPUhIUBflknofvVcdHkaF9
	mNJPM3HaJxPmvhLU6q12KchWoUdVlbY=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DgA9DGsr;
	spf=pass (imf12.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6A4B5440AA;
	Tue, 22 Dec 2026 10:22:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6B621F000D9;
	Tue, 22 Dec 2026 10:22:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797934967;
	bh=qI3A3Bto/p6xYW48xg4LRwcPbpt8NCJL9DcWlltqXMY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DgA9DGsr/21/JRFBU0wFSHeRYbXIINAcICGugZNogIf2K4pJeQ8xNEJOBCZ3qBhxT
	 LLacSvyeeTo2nN18F14w8j8if/SWFVgda3eH5jh4d8aMTWMddR8lhtNLUR/c9+wvDZ
	 qSkv+Q9+VrQgwZV07FStTJjbZWLVOZ5U2NBp3QxukB/D8sjYluN1BL9Hl7bEV+MlLb
	 X79lK9GSEZCA4cWNq5iU7DorGP0aGsF+/mayFLiALyg1LKgUVfoq/dxDmW4MH5p/Mi
	 dnMMX9B/oMR8y9aK/ZTa0csTZ1HQ5Dzlia66BUIXkIYnrSzUOMHNXl9mk8iCMqZ4Tn
	 PlNCk4pbcpc9Q==
Message-ID: <sashiko-outbox-284126@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/madvise: skip the shmem swapin walk when nothing is
 swapped
Reply-To: sashiko-reviews@lists.linux.dev
To: "Peder Bergan" <peder.bergan@gmail.com>, "Lorenzo Stoakes" <ljs@kernel.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Suren Baghdasaryan" <surenb@google.com>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: "Vlastimil Babka" <vbabka@kernel.org>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Pedro
 Falcato" <pfalcato@suse.de>, "David Hildenbrand" <david@kernel.org>, "Jann
 Horn" <jannh@google.com>, linux-mm@kvack.org
In-Reply-To: <20261221-submit-shmem-willneed-zero-v1-1-fcbdd62406dd@gmail.com>
References: <20261221-submit-shmem-willneed-zero-v1-1-fcbdd62406dd@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 10:22:46 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: 3673F4000A
X-Rspamd-Server: rspam03
X-Stat-Signature: d5jbg45nbw6e77mn9x4anrfiaohfnet1
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797934968-331758
X-HE-Meta: U2FsdGVkX18Kyq29VZrVzXBzqPz0+TPMlmVDfLVAN4TYKrAvjZ1QZfIdLCuPhwCIdQrvjik+0vvJreUonaNvMrECX+Di8JcG3Xa1+VPQFBEv+FovitI4HOF0qRu5rXefvQGiBN8QEoZPDPeNOxcZoJB5C/Mc+C9kRtts50DfxW9SQYVjSsPA8eX5BPyyjt5hBd33ZLBVlYAfD2stJmnvr9nHJfwDYRdTnUIzq0NoZZup73oj+89+6MoKOBOTMFsnpBZesN3oFvFMT9ZaJDZ5xq/QU6oBJKYaPm3VZt2VnFaCa41RqSE/8l5iKSgO1KqUdPoMca3tT8Va8Qqoa6wkZCF7WlgmKaq/kdoUyK5p0Avh+JqDz9pC6lfFdgPFNJ+7sOLfTyoC7eaF3OsMV8hwiORb9/0opfaQZjgf679FgakS4EGxEdHLH6pCECbtFVKn1rk8CFClMBAwEr0QKr4NrbA0s/C1HL7u6b3IEfLYPa8h/+qzfYzfsfsWUIAZnmB4dTHxQU1NmIRL6x3orfqoQ7FgrX/zb2zWqm0hGp7fwHMwGx7I6AQKeNrZCDkayZwBjrbCBOa8pkhdfOayObztnFFh3dOUmuYgv/1R9B4KN3BhQ2gw5gyqYmRUTNmMSs9b6BNkbHf+j8Rpl6Wa52tgrtxdEreAviHybQ7YSRG8rKskSOSleKW4O+gQpbOkjT5EfjKyVT1mnnuhsQQAfjgXeKzIbzrncwlLympuy8xiqzzmo+VeVhKLo/b+NDcbbmI8Xgby7RdBedu+Ogd2Mwl613Z6Zg2H7NqDV1iTOLufK67K41x1u82rb5xJJYt5mnZ30eN+Ses2r1gHCJwN722/nhOg6F9OcUuWbJTV42mEeB8YRUhubsD5HPlnauadnwjzLrWmbVdIeFj4YJcq4zuJDD8ukIH8Za8U/iGV8FD5Y4+Uxv7oVCSG3IwuHNiIBCkSJkEwQsyCd7ctsErVbgY
 vndLdcO8
 8BtkgGRGhH/FuwjtaPkcDNYMoPyOTr/ceLirml/Qmvqrl0jLSvtVdNs/Y0xRL7I6bOni5i2zq0fOkY/EjmoOnFOAcW7Y7m2Sp8fDkGlQknsETq5gMXN14FdBD/3l9TSOAyFBZ3733U1h1dMhO5xWk0xEg5CeOkErXjcnTOBbnsjKzPaeyJag3pzeRA5g7MmiuOjtrVTk9YYS36kZJZ6odt9c40fFaZ1yCYVbMLTUGHpasYaFvndln54qZQXBgjtsCqb9sGHQPl8qiRdpqmwazI4+jY9mo5QFuS9Ozs54qELhAJ0QNSj6aXEJRaueGMhmJDeE/cj7zGD/VDzH2ui3phRJ2Wbo1ApKeI6sf+yttU8jdu1YpidQhoR46NLsyqCidJxhZ2WGB6+6TNAwTR+Bmj+7yNUYQ3muU9xJJ7w1VtZFIIUiG0DASAtkbVJqrSExIqmLKB4nqljrk+gXThFjflmSmhImiOgB4kOFcakz+wbFsZNPFbiGTjY4//+fKmzctLihFmPyNtH/RwMRvCK27tn7W3gLp5+JUc5K0dsKYnwApFtCI8byNMqfbRAIJz6gnZqojvG+LMWbTeMu7aZinGVewVD0eSA/bHzITntMgv1vCY3xuWrGDvv58UCwAqG1lMZ3+7uAacxKb2kI+5wTKSnECzytMNWoRtCXu7AnxZWUAyy6U/WSDygfCDGYKCSMeb2GPrABprXTVCMP87xc+MfAK8CIKLSR104LCbY6AfBD5tX4CVXPm94Bf8T6RTFbNKLk7A+p+cVACkkVMNu+KHX3WxNnhf4qS+LqaQYjD22C4X9DHzSejCrGAA5dJJR0e9nSRC9iljNbbBk4ULqHb+d+Ippb9+15utj+H
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: unpaired READ_ONCE() of info->swapped in
  shmem_swapin_range()
--

commit e271524711b431ef0aa07d2e3bfe5161d69547b7
Author: Peder Bergan <peder.bergan@gmail.com>

mm/madvise: skip the shmem swapin walk when nothing is swapped

This commit adds a lockless check of the shmem inode's swap count in
shmem_swapin_range() to return early when no pages are swapped out,
avoiding the page cache walk during MADV_WILLNEED.

> diff --git a/mm/madvise.c b/mm/madvise.c
> index ebb4ce7daf6cb..adbd756993a16 100644
> --- a/mm/madvise.c
> +++ b/mm/madvise.c
> @@ -249,6 +249,10 @@ static void shmem_swapin_range(struct vm_area_struct=
 *vma,
>  	struct folio *folio;
>  	struct swap_io_ctx ctx =3D {};
> =20
> +	/* No swap entries to prefetch in this shmem object. */
> +	if (!READ_ONCE(SHMEM_I(mapping->host)->swapped))
> +		return;

[Severity: Low]
Does this READ_ONCE() on info->swapped race with the unmarked write in
shmem_recalc_inode()?

shmem_recalc_inode() updates info->swapped +=3D swapped under info->lock
without WRITE_ONCE().  When madvise(MADV_WILLNEED) runs concurrently with
shmem_writeout() -> shmem_recalc_inode(), KCSAN does not treat the plain
compound write as atomic and reports a data race under CONFIG_KCSAN_STRICT.

Updating shmem_recalc_inode() to use WRITE_ONCE(info->swapped,
info->swapped + swapped) would pair with both this check and
shmem_swap_usage().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-submit-shm=
em-willneed-zero-v1-1-fcbdd62406dd@gmail.com?part=3D1

