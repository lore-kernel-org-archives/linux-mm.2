Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 22854606A31F
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 15:47:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e9nNCCuQ
Received: by kanga.kvack.org (Postfix)
	id 214056B05B1; Thu, 31 Dec 2026 10:47:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1EB4F6B05B3; Thu, 31 Dec 2026 10:47:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1282B6B05B4; Thu, 31 Dec 2026 10:47:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E28876B05B1
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 10:47:33 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 55835802F7
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 15:47:33 +0000 (UTC)
X-FDA: 85604707986.08.7C403F6
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf14.hostedemail.com (Postfix) with ESMTP id 9F7D710000A
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 15:47:31 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=e9nNCCuQ;
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798732051;
	b=6MsTv3esncyFYTtXrhl7UHit9sgRCRY6f3Fp/hUp4lfOfSiKNXpvuxdZZOvVGslz+YLgv9
	4FxgnMCQqP7L5MhKyTtVuauujpsLUzuTHDWb91kdMtlz+BrEPR4aJaTRINBvhg2136FiAQ
	XjiwpgbnEGk7r0PYCOk6fYhL9XR2BEU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798732051;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YUgmD1SXfkbAXF+Ra8VZ5m1KkcVKJPiKLPF0uiwogDc=;
	b=i2AnZQyXboat+EZjKEiRgw6xJZVjFLtBpfWac9jsxIt6zGPBERTZ4bKpkK/NSz7/K/mj+z
	h4QSk4ezgNm2iax3quG0TG+LLwhNU/zgggj9ESedz1K9GmpbyFKetKw+kPuqI6Qzl2/1B9
	EJimn0t3tvU8An7Lbbowa18NnpYzd1g=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=e9nNCCuQ;
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C9C6F60DB0;
	Thu, 31 Dec 2026 15:47:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 052781F000CA;
	Thu, 31 Dec 2026 15:47:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798732050;
	bh=YUgmD1SXfkbAXF+Ra8VZ5m1KkcVKJPiKLPF0uiwogDc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=e9nNCCuQN0YrnHfgoStmGdi+JjI2zI7J7XNtAlmdvUlkUToE+sbSNh3IoK78rLwd4
	 ddMFcDvWTjYX4M3+3uSIkLAoxwuYU/3++BKIGbSKTqTnTxSAbSUeJmPKat3SHUF04s
	 0bc0Dje4sK3qSZgp05sud+4AuxZWFEwtfy/UUzvbb5rOEkFdD9iKIs3JaXgZHC+gpj
	 fZQkywePfG26VtQRgrYhyTlXvYGffh8RY3jJi8tn51rZbx1B5egVg0iBRbaReLOzhv
	 2nW2+KcbVAWbYCUiclmL/olN1N91SZ+5U+xjf3wNLkG3OPpRUrhj4pa6vliaNPOR1r
	 0bMOKTSyrTazQ==
Message-ID: <sashiko-outbox-294079@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] mm: page_reporting: report pending pages when
 isolation fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xavier Xia" <xavier.qyxia@gmail.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Johannes Weiner" <hannes@cmpxchg.org>
Cc: linux-mm@kvack.org, "Alexander Duyck" <alexander.h.duyck@linux.intel.com>, "Mel
 Gorman" <mgorman@techsingularity.net>, "Michael S . Tsirkin" <mst@redhat.com>, "David
 Hildenbrand" <david@kernel.org>, "Suren Baghdasaryan" <surenb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, "Brendan Jackman" <brendan.jackman@linux.dev>, "Zi
 Yan" <ziy@nvidia.com>
In-Reply-To: <20261230154405.3950339-1-xavier.qyxia@gmail.com>
References: <20261230154405.3950339-1-xavier.qyxia@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 15:47:29 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 9F7D710000A
X-Stat-Signature: 639m5ry6hjrrqrp1mqog6niqhbfn9jfp
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798732051-435879
X-HE-Meta: U2FsdGVkX1841RbUYLzcIFSrpAxQR+E87xACG0pXgyOem0eBDPFkSdFL4U8xelQ8K1diPzwl5OiRs3lsdO74qwU/la80oPSoKDp/AQPbdX4kmCWfTiYJ1qHa0706+FlsueBKW/0OkeFH37uZ/ZbtKLf8BJbCNpKvt7i0mJ7Qtdn6uswG7xRNGiSSM5PukxDf7NS6AGWPfz5gTzScYxEJKcxYntc6fDJQXE1cI1FfIckJGfQ5lkcNhMbs2XxjrvcMCSLgIFfXghX4EPDtunVvodg4dpaAKdoSiWYmwPtEipAiZF8ZgYjccB9A+DqBbD55AYE/4Xqt8VUr2VlKdjOJLh2B+ejQu6mLcWeXDj5ZR47M7U2ynnBygToROwENxp85S4cMdslzJds1EadetYNQJ+q2Y+7mgvUeQEqJylpNrTr7Krch3eeyrRBgbxNoylC1P7NxzP3JO6J5zH1b9QUfJN8Sm7DAqbCTllJPweBWffU6cll3OyLzsVqdM70FOO73o8B9Zul3IbacbRBAdmOqWB2xWqYtJzFCTJ409bnIaq6muqvCEzRCIB3rM6hMFvwlACFZAjqcqcSeaFmmlkIQZOtpLzRgfUWoxWBrs21UjGXfYtw1bkk5QcGqv3Yo5cx7622luMAyqtYkNTiprZCk4dgWzfqdsRqL3xA4WsFBj0TgLeL+S6NCveNW5ZHobCvXZOvsH1gqgN2eTTIxxCagCBw7JrqIBhpL7u+4G+hOv9SSb/two08ziaFvekl373q85lPlp/jKOqtthzT5RS6JiaiXi4YCnlr/c+IeTvTS956eXcmRn1PZw6f4InjhaPhxe00AXX6M+otzyqIwkCLu8JNEcJuyepBgnnoPSSeBcAI0mnN3LMUle2Gd6GjbO6w3Ww6xHcq/PrvUQVcCM4hk2y3oJgJA11IxmvGouzHtwMN+iAJ9TL8DLDumUQ0ShsyiP6gVd7jeXTWYuCgp66u
 CKaAFEfZ
 KbbxeBKEj1VgL3CS6mb1TYhsurrDsU85b9M8oQBikqkREeGlVdIKTfE1AQGhFDjP9lCF0gTCAN5nrz4Am8mSBQ5lk3qbYyyb/TWbaKnboPsQwTzd4rLyPx0ZpejtvGdS8L+d0JaW4heIYywRz0bdN2VjkF29VSoM+NwVRMl8GeKGhUa0fNuuwaDmi6f5BItfrEP+h1nVMmGRK4kT8f5kvJq0UZkdsKhPnDMIYgsTnUr6YI33+1dQ0lq2V0HNExcyic4782h/UVU6PlKvwxTwJBoxU1VjevEOFayXadxkECc3M8RyyfbmCoL0qMOjhFh8Iibuiss9CjhP8Y/SGpEOKQ68z8KTs+zYO3WN4xz2ik4mtsCQ2Dmi3PJefl5YXcCGZlAKhsBA8GpBN4POV8TNKkNepbaOb4z9gW5kn3yfbpd5KrQb4gdLiMrO6it0+Ee91NL13sdAHVl41qFznb7XONGIleJoYE9zgRszhr1XUCg5rhs4HWqvchOYlt3AK2Kx6IaqTvg7jRgskbYeKqE6PZIy1SoYTibh4tt3n1inAPFZSNND+Uh5i+82l13ftKGY369EVMwtrgsReFHBVOUbht4w26xeGQTUGwe00sUl3OMsOl4KARg1xBCd5pO+/AzV4DPfq8r6kET5S+2565xQskN6ljJnKn770nZnWlbGJ2HA0IQGY7Z6pW6nySUdmmXqJdkXAmWnTRdDnv6PnT73jmH6b/p2t0v9YnGRsVSbO0is8GQlZjlDhuzZPj82TO6U8Pmkb2EvgHcWVhahPgXLf5V4VHP+8jrQckeQbbfgz/35/kte/3rkga6FWe1IYElG0veibN1Nn0migIuAVKiyO5nm0Y+IZSWdLLJAtLLRhMoLSD5wRtzSlvqMpFJkWrJjyv0jm0+KsSAvW6yM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: page_reporting_cycle() low-wmark break does not stop zone
  pass
--

commit fefc962063ca6525a70d7f7a8d5e1dd24b2e748a
Author: Xavier Xia <xavier.qyxia@gmail.com>

mm: page_reporting: report pending pages when isolation fails

This commit changes page_reporting_cycle() to report and drain any
pending pages in the scatterlist when __isolate_free_page() fails, then
retry the free list unless free memory remains below the low watermark.

> diff --git a/mm/page_reporting.c b/mm/page_reporting.c
> index de587be178010..a399152e5bc99 100644
> --- a/mm/page_reporting.c
> +++ b/mm/page_reporting.c

[ ... ]

> @@ -253,6 +263,15 @@ page_reporting_cycle(struct page_reporting_dev_info =
*prdev, struct zone *zone,
>  		/* exit on error */
>  		if (err)
>  			break;
> +
> +		/*
> +		 * Stop retrying after a partial batch if free memory is
> +		 * below the low watermark.
> +		 */
> +		if (nents < prdev->capacity &&
> +		    !zone_watermark_ok(zone, 0, low_wmark_pages(zone), 0,
> +				       ALLOC_CMA))
> +			break;
>  	}

[Severity: Medium]
Does breaking here stop reporting for the rest of the zone once free
memory drops below low_wmark_pages(zone)?

page_reporting_cycle() returns 0 with *offset reset to prdev->capacity,
and page_reporting_process_zone() only exits its order/migratetype loops
on a non-zero error without re-checking the low watermark.

Because page_reporting_drain() restores NR_FREE_PAGES and
__isolate_free_page() checks zone->_watermark[WMARK_MIN] + (1UL << order),
each remaining (order, mt) list can isolate pages in the gap between
WMARK_MIN and low_wmark_pages(zone) and run another partial report.

Before this change, the un-drained scatterlist kept NR_FREE_PAGES near
WMARK_MIN so later lists failed immediately and at most one leftover
report ran.  Under memory pressure, issuing a synchronous partial report
per remaining list pins free memory near WMARK_MIN and stalls allocators.

Propagating this stop condition to page_reporting_process_zone(), or
re-checking low_wmark_pages(zone) between cycles, would end the zone
pass after the first partial batch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230154405.3950=
339-1-xavier.qyxia@gmail.com?part=3D1

