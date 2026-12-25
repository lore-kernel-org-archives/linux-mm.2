Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 87498606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 25 Dec 2026 11:04:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M6nMd/oW
Received: by kanga.kvack.org (Postfix)
	id 93F566B05B4; Fri, 25 Dec 2026 06:04:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8F0076B05B5; Fri, 25 Dec 2026 06:04:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 806066B05B6; Fri, 25 Dec 2026 06:04:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 581896B05B4
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 06:04:57 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id C6F031A0D38
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 11:04:56 +0000 (UTC)
X-FDA: 85582222992.13.AABF6BA
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id 168221A000E
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 11:04:54 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="M6nMd/oW";
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798196695;
	b=lLEqLgWAE5hz+L2Vg7suhnGZ+OYyWTGTXqeEx+LkQ3h2ISuU/ltdBwim/EKL8mENrU1KqF
	Tlo51HKSrADBK4pW/k37zxLPvYlWUTPdYhZK3NSC7xHTpsa+Dgkj6n8snnHjR6oAzU759K
	yUAFCAafdwTPpoQeAS2a5APfURIdPXU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798196695;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SwwzTjKLQuy8CV0vfQ9hqchKx2A6cAbfMbdvKf11DUU=;
	b=hCqmI10FV94mj/U1V0IDhYgXVMM1hzVKDZvo9g51cZs/M2eE1M47rmsa/NeZlt6rLLAtbI
	6Dl/IsDWe++H9jwKyAwErn0Y3zVyHyslAgF+Tofk4qIMNNZg3DPcKodJ3SGd2w9ohoxLiJ
	72P+OZXLLgcnvIaEkL8b9ewRHQxtQ00=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="M6nMd/oW";
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4D8A743C8D;
	Fri, 25 Dec 2026 11:04:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6E5C1F000D9;
	Fri, 25 Dec 2026 11:04:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798196694;
	bh=SwwzTjKLQuy8CV0vfQ9hqchKx2A6cAbfMbdvKf11DUU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=M6nMd/oWreNFS64EmDJyQoyzDqqxS6nZtJfoXJJk4pUVtf6i1Eg8oh0PW5A92g7a/
	 0SNQhxDz6qTp8fiT5avfQ6KJlDylBT/GH1VyKeG2CH02t/t4816PAD5gdOcCXcJyOu
	 Xi0kbS6ihKlBMSHxyWwl6mZ11p9f8QX2YgOpMUVba/yF5suTpVz3y4Jl/+16ZMrVBQ
	 aXGBDggU916ooPDEeWL2L8jP1A7/nDFykt7nM48zwdhdHHZk0PJFAfcO3Ux+nfffsS
	 K7KTZUx2KWN2qwpZHiudBw/JqhSYfATLd3oD5dd00vsv/wflPpiMOYjznUi1a7ofGM
	 k2MIrEQ+19dYg==
Message-ID: <sashiko-outbox-288176@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/memory_hotplug: handle hwpoisoned large folios in
 do_migrate_range()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ziheng Zhang" <zyhengzhang@gmail.com>, "Andrew Morton" <akpm@linux-foundation.org>, "David
 Hildenbrand" <david@kernel.org>, "Oscar Salvador" <osalvador@suse.de>
Cc: "Zi Yan" <ziy@nvidia.com>, "Jinjiang Tu" <tujinjiang@huawei.com>, "Miaohe
 Lin" <linmiaohe@huawei.com>, linux-mm@kvack.org, linux-cxl@vger.kernel.org, "Ziheng
 Zhang" <zyhengzhang@tencent.com>
In-Reply-To: <20261224110420.1256975-1-zyhengzhang@gmail.com>
References: <20261224110420.1256975-1-zyhengzhang@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 11:04:53 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 168221A000E
X-Rspam-User:
X-Stat-Signature: xozchgz9nxqw4ihtjnudxwsj8cfqxdpm
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798196694-280003
X-HE-Meta: U2FsdGVkX191piiwkxsHcHIbkqUIsjcAbuWW7qJOdFFcvf9UG5tXehzf+AN/8O8OrnNY6oX/EKlPoXrWHee9KC7LPPiEgR95YSXCaZqL94uyTnz8J3ojVePhrIt1a3Z0jUut9CjBnpfZmQ6heQvGCvGnAuHmZG5uQMvhZEoCZ7NFsnTvdlj9l7/jYJk5UFuKfD0bCeK2h48qfMdRYveyMDWZJRNsO/BFmUvbZTo4bTWeYcZK7nPmUaMOzHoZaSiO4F+/VnManEpYW2sr8+43kTAcE46mWv2EBjW4HjH6WguM+sbgYAHJ6anqLsox4yeiBqezmnEURmi4HbTIcri6ROXIgd0dP2t1RIg71+jt0Dt4xhy0w5EkeFB3cFQ2X1VhCCvJ2/UjDYPvSl0Tc/PkbNe9r4htFXkzsBkY+eK1d48pJsqwwHCnAj+zfEYNyzSCRP80ESbSZ9xQPzCNZb87SDCohpG8HeQAZfGTTKunlvwMzbbUpn+TP6+GC3QH5yC2M3SqbAStm4BDb/enaGbP9+P61mMbp5v2ClhSDP0VK4hO1nkrgy+NZxaWxXYzQ3Npm6SuqRXQQykUJrvS2sdQZj3aN4TYWl4cq+kOw6jXQedHko2nzFG6Io3NCgXNw6aDUB4ZElbSvTXaxEai9lXQ11PxsEvqEu3Z4zVeS1Kc96f7csrQWggbTGWfdmIRnenhQMTMnK/29QggiQ4EWCTxuqjgLXQJwPMYoPq1k92vmKCOz1raXlSj8f+t9bGixa/yJqlSolqEFENhGRv8pUAZoKos42GWpPR/yue7Z0Dw7S4HAxOOIvr8ruNaVUM62volwTIZpRmlHdu5gbVt/8lMvGROAoLGVz/9+/Nxh3eLeooqT0e5p/hVhA1wjndTSaDnJbLKocVyTOUWyN2U9MisquQ3cCDCSXsSNjer9J9E4R7pbPsneY3dhjNKfuek+m3yqR7NFBfRUGYyg4LyUyo
 WOqU3HRB
 8rnqWlmzSIFWq2QVzBuMUt1eEC+LUj2ktW/JX1iPj+yEXpX++R47NNiSPVoM00+J1Fq+66AHQHvQ3L0s55VI8uighWqebBfHUB6aCflWnf1orqzjRediseKkeLeTXVcwux3eOi2ggDxNAv16S3nML9e6rTpsVZkIt6Y0ReBP1r4lxPzOwGPw/IP9J/w/gvdBKipCBi6QHcdPG+QknVR7M8vDSHQuuneuf/TzFEOD9p+GYLsk7juwDQpdDliJOUFbFPa4injqUnj32St98J47Jx7+lq8yayea6gBlKOeWr5JgwTd0NCbsOheFqo10dYGTyIg8pIutYOayVm8yGgcnJJU3ijorF901X0Wmf4lB3RXt+M22QuHTE1l0oOj1lTciZguqagQUj7e5HJcvsL6IUcwCg0zBxGTin/httHOl2LPxo+YE+REAyA9EFFBsAGc/Lfk5hz8uP58Q49yb5HzYYdL7g+a6TgDJcQGDKeS9fCOJj5IakDTXlKQgoC3Wcx2301e7Kk5fYCasrW3p7YB/tbBZP2k1HznSknsoV2FJcEqp/nBNxcZ9dTRcmAmtGb6SdXR7kyDullCJm5UbsZaegTFrPwx6feSkUtwtOLbv1472T+UDYREKuIQ3MT9E05SkVMVbum6miZ4PZgluChEz6bja5E9QyFoo4W9FnZ9jAnI53ovdpkAesxzijgGcCIoq4k2i6gf/p6HnQs24E/GJuuTsi4yVkiKlZB7L5pfiPbIFxkRRQ3d2pLAxXUzbg2Ej3SNIcB+rqxEK7hy16OfxsoOR2NVRzq/KUuZ8tETTpGMt95BJFh5Gwd9fkxSgApraataYsV84DOtbl86i+SBrPMDSnXugu9ZmGEon4kGdk7hH5vqw71Tev/d5NVn980R6tzqABu2YLVPBLgd8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] mm/memory_hotplug: commit message misstates split_folio()
  refcount pre-check
- [Low] mm/memory_hotplug: missing hwpoison recheck under lock in
  do_migrate_range()
--

commit 3c0ec6cc1dddef48af4f35cb0054d85f6f8f1e8a
Author: Ziheng Zhang <zyhengzhang@tencent.com>

mm/memory_hotplug: handle hwpoisoned large folios in do_migrate_range()

This commit handles hwpoisoned large non-hugetlb folios in do_migrate_range=
()
by splitting pure anonymous LRU folios to order-0 and returning -EBUSY for
file-backed or swapcache folios, preventing offline_pages() from looping
indefinitely.

Link: https://lore.kernel.org/linux-mm/8c9719f0-c072-40bb-b7f6-6f2cc41a31dc=
@redhat.com/ [1]

> For pure anonymous large folios, try-lock and split to order-0 with
> split_folio() as suggested in [1]. On the next pass, healthy subpages
> migrate and the poisoned subpage goes through the existing order-0
> hwpoison path, leaving no page-table mappings or cache references. Check
> folio_expected_ref_count() + 1 first so a transient pin retries without
> repeatedly unmapping and remapping the folio in
> __folio_freeze_split_anon().

[Severity: Low]
Is the commit message accurate about what the refcount pre-check avoids?

unmap_folio() already checks the refcount and returns -EAGAIN before
unmapping, and __folio_freeze_split_anon() skips remap_anon_folio() on
error.  The pre-check instead avoids anon_vma_lock_write(), split-failure
stat increments, and warning logs on each retry pass.

> diff --git a/mm/memory_hotplug.c b/mm/memory_hotplug.c
> index e5024f9349329..2934724a194f4 100644
> --- a/mm/memory_hotplug.c
> +++ b/mm/memory_hotplug.c

[ ... ]

> @@ -1898,12 +1899,46 @@ static void do_migrate_range(unsigned long start_=
pfn, unsigned long end_pfn)
>  			pfn =3D folio_pfn(folio) + folio_nr_pages(folio) - 1;
> =20
>  		if (folio_contain_hwpoisoned_page(folio)) {
> -			/*
> -			 * unmap_poisoned_folio() cannot handle large folios
> -			 * in all cases yet.
> -			 */
> -			if (folio_test_large(folio) && !folio_test_hugetlb(folio))
> +			if (folio_test_large(folio) && !folio_test_hugetlb(folio)) {
> +				int split_ret =3D 0;
> +
> +				/*
> +				 * unmap_poisoned_folio() cannot handle large
> +				 * non-hugetlb folios. Split pure anonymous LRU
> +				 * folios to order-0 so the next pass can
> +				 * migrate healthy subpages and unmap the
> +				 * poisoned one; abort with -EBUSY for
> +				 * file-backed or swapcache folios to avoid
> +				 * leaving poisoned pages cached across offline.
> +				 */
> +				if (!folio_test_lru(folio) ||
> +				    !folio_trylock(folio))
> +					goto put_folio;
> +
> +				if (folio_test_large(folio) &&
> +				    folio_test_lru(folio)) {
> +					if (!folio_test_anon(folio) ||
> +					    folio_test_swapcache(folio))
> +						ret =3D -EBUSY;
> +					else if (folio_ref_count(folio) =3D=3D
> +						 folio_expected_ref_count(folio) + 1)
> +						split_ret =3D split_folio(folio);
> +				}
> +				folio_unlock(folio);

[Severity: Low]
Should folio_contain_hwpoisoned_page(folio) be rechecked after acquiring
folio_trylock(folio)?

CPU0                              CPU1
memory_failure()                  do_migrate_range()
  TestSetPageHWPoison(p)
                                    folio_contain_hwpoisoned_page() =3D=3D =
true
  folio_lock(folio)
  hwpoison_filter(p) =3D=3D true
  ClearPageHWPoison(p)
  folio_unlock(folio)
                                    folio_trylock(folio)
                                    /* hwpoison not rechecked */
                                    ret =3D -EBUSY  <-- healthy folio rejec=
ted

A healthy file-backed or swapcache large folio can then fail offline_pages()
with -EBUSY and log a misleading hwpoison warning, or a healthy anonymous
THP can be split needlessly.  Rechecking folio_contain_hwpoisoned_page()
under the folio lock avoids acting on the stale check.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224110420.1256=
975-1-zyhengzhang@gmail.com?part=3D1

