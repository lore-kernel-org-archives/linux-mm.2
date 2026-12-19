Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B7DE8606A331
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 08:00:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OQNrnbMp
Received: by kanga.kvack.org (Postfix)
	id 6283D6B05B3; Sat, 19 Dec 2026 03:00:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5D8E86B05B4; Sat, 19 Dec 2026 03:00:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4C7E16B05B5; Sat, 19 Dec 2026 03:00:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id E507C6B05B3
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 03:00:08 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 34511C0C5D
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 08:00:08 +0000 (UTC)
X-FDA: 85559984496.26.E5D1126
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf18.hostedemail.com (Postfix) with ESMTP id 62C6A1C0009
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 08:00:06 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OQNrnbMp;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797667206;
	b=P9Y4LMklJ8kNTsc7O7fERA3LVNAl/3xGvQJSWq2sLJS1x4e/Kc3qHvvC9fwmuYKykjqbxs
	N1lZezwRQCp6H7v4VffMwGJgx33Sm6FEz2hohFaKUch0bCdCf7tRHconz8sNnlrE8FtnUk
	H1HhoT9m/HKogdnmOWweV34S+uwheNI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797667206;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FudmGEHthzeLETy6IUuhiXqPCBc/e5/sb2YgZt7jrt0=;
	b=gtznCe1foN7l5rRLFLt8fGaxty4mtPvqg9agUq/OVNVrtanjKqVa2C9K/toPyhWZfyAJvm
	jgqLW4p5Aic+5UiEOl2AaexI87UY5GMmUaw/ow5DLgDQjGIAbvb+pUgCaofBZWSGvnj+N+
	NfUsSyHTWNHMV4rWh9MVmuiQphgAmrw=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OQNrnbMp;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 46B95447BB;
	Sat, 19 Dec 2026 08:00:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C26321F000DA;
	Sat, 19 Dec 2026 08:00:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797667205;
	bh=FudmGEHthzeLETy6IUuhiXqPCBc/e5/sb2YgZt7jrt0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OQNrnbMp70OaC8dOIhFuXwFTgqEj8ViHnMkLMzMAhUCi5BzNLDxZjKm8VpL6zlsIf
	 hBhKzi0zXlfIvt7miZYWVtRjyMLwDpRPkMMI9Sn2p0hP/yujOGfdXzy0F060ku7Wkl
	 035fAI+iUekKiy1pdZ0/BFqRZWVrIT3IL/ozAsH3+aEp5Qz8n+R9ut/LHYCD+bOAck
	 ca7yOSWQO/o0Uy+kRfGdoxuFpYhSkkRSGC6UKxY/JhTq2HYWDD4qnrwikWB4ysOXoC
	 sgS7Anfn1K5zApPwhwP25++RhJwttbT6GJZwZ5/lbXlFHBB4R7WcUEo7bMksJwnzSt
	 TkAZPcgfWsBoQ==
Message-ID: <sashiko-outbox-279211@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm: page_reporting: report pending pages when isolation
 fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xavier Xia" <xavier.qyxia@gmail.com>, akpm@linux-foundation.org, vbabka@kernel.org, hannes@cmpxchg.org, linux-mm@kvack.org
Cc: alexander.h.duyck@linux.intel.com, mgorman@techsingularity.net, mst@redhat.com, david@kernel.org
In-Reply-To: <20261218075639.940070-1-xavier.qyxia@gmail.com>
References: <20261218075639.940070-1-xavier.qyxia@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 08:00:04 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: brznf3hzuehxxxw6pr9qfpnz1apqojrh
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 62C6A1C0009
X-HE-Tag: 1797667206-105497
X-HE-Meta: U2FsdGVkX19UiwjZ/iNLUUCa0eLMCzDTxr46maLHeD8Zn+C5tAwkPKQf0TudBqE4orOPuoE7LQjsWC7brLV8fITyhs4SAAwN5wCg9rOISrwDPKM/EJHgoIa/icdnS9zWwCFJSLosLxDxzJwCB4+jiapeq267cDp4e1hsKYYs/k0jVSLuuMEk5gT44yHyAGnt+x2djQbTej4AyGrMCcNifY9GZMgugrhRn7Ja8dESDHbI0p+gPcg7lzJH/ho1iVi1P+Rh9AKavSJHAzXLWWcPJvemCSuNYTKto9qsoGO9LQsrsqlIkzG0eRDWEsqCANQvnAUuUMkGvHtmyNaUDPxqYyzEga6c6jy5tiEA2QQl70K6NQK8U4qCHGrp5/OnoXoRhYdSxjemGgecBdd29Ad8wthQKxVBm7xVHzpyk8MkPkwexB0YgpLpss6nbYnGzQgZj03hk18w8QtOLtU4uj4tlPpAZ3fJmJU/FYIJY9zmCWuhs3yP4TPATxFN1oJnwNfJQaBCv7EdupTasW8wetMNARXFd7Yu8kOTdekfkKQ+XxmQ5K9fqkboZi5ay84kxEHSQN+NtFNcPLTGlWrOpm58EsXR0Ntw6WoOPFgVUryZuHq1h+QrN4lDmc8HpobQRrf/jtua8rG3/wUCh8HvFadABi8aoO8O60K3/MrQ5gwZp5dbf+A/qK9DI//pL1PLqsYT+IN9s4Cj8+xlNOJ5oolJqSh49ZuTZdIJPdekFgUj5FUn2DQhFHIF5ltSvwF+iV08qrVI7QSrjo9AyqZsbUc3tW1aIzHO7XNwAsFWmym3r6yz+xQL/XTkma/JSYPqtDqdzel+SkIBDSKFKO8Vct35NVA6n0QOHFlzfLpQ6QveLZVGlWNPasTMXfmbIfigMo0a1WGYuX9zC9p0kv3XPODAVczTKRzqqUInnoiRxGugN2WlKOZlZajU8c9QTEXOTvNAtZOayY8X7N/4EJfjBQ6
 ABV1gbGc
 AvWfaQllvyeeTy16OE4vktBrbfXCU23DD+5T8gXX6kif/VgdlB8pVH8Wd4OcZIQf+fHav7NtpOrceVPL5KiMQtyFSR2/jFTT27WFUZHK6GKCknEQQ0Ozinq/3rhc0+P6/7+i6PY2S5u7NZpTIG2b6nuKU8TN6r+P4qORfiK1+dOoq0x/1g3YskmgM6BKEy9RwGdAEiDfTO6N7ggRzcW28CYM2K7LZ5yuvGrIs/uTQEaLLiySdPxV36usxRJz4uNRTzFPkynH+vR5vLPMXH82xbPFgppmEzOm3zLGzn7QVnmODgkAVycpOTPIvk1XxgkThTKRfyoyKVGJvK/ixDavNrqzFn1zVfRc3rUPduAQjA7esEN9c2AoK1I2OTLvOjqZ/XKuckHKih1dNeYrRpGWJzRTf2Swam0BiFDBvL7uM/DZgA8qxj8B9s9uQNGxqyu0sg1AGc8C5DgEntVh5zdrJPR2DeSwTUq0FibO32mqI16Ca+gqYlZq7H5KG4CxllGTNDlcNl/csS0XJDrE2imlHdX0nwxapBx6FuHl4bQhSjrqA7O+E250rsbrwkmPGFgEwt+Ebhm9iFC1vOyAAAwUsEvl/hnFZ8CHGWJNkjN5WjkgGkOdr/0BJqXIT/j2owOsU54GROTfsPXJKDzGIOJj3QtK6OK6+9F9afGceGIpfcI3h7xcGVGN10Wol634lLElWOlO0ME0w+Ew8L2fpn09qm323Mvyo8whSQKzN+TZ0O0h7tnx+8Xb3J6xfThlIiJelNo7XzoJ5N4nhIYyiXknXp1vT3JXdHsnk7SyfMpnQThp3gvGoMqnKD9OrpMioBygf7gnW0/lvNtYM8ArAfjwkDhBhp5WdudG6ss6SjEoueHvGQ2f16xh3R2OCu9NszkCcrD9f3/THoaMHjl8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: partial-batch reporting degrades to nents=3D1 under low
  memory
--

commit 05d1cc53855017d580066a65e1a175ed78991344
Author: Xavier Xia <xavier.qyxia@gmail.com>

mm: page_reporting: report pending pages when isolation fails

This commit changes page_reporting_cycle() to report and drain any
already-isolated pages when __isolate_free_page() fails, then retry
from the head of the free list instead of breaking out of the loop.

> diff --git a/mm/page_reporting.c b/mm/page_reporting.c
> index de587be178010..96df2921547df 100644
> --- a/mm/page_reporting.c
> +++ b/mm/page_reporting.c

[ ... ]

> @@ -206,16 +207,22 @@ page_reporting_cycle(struct page_reporting_dev_info=
 *prdev, struct zone *zone,
> =20
>  		/* Attempt to pull page from list and place in scatterlist */
>  		if (*offset) {
> -			if (!__isolate_free_page(page, order)) {
> +			if (__isolate_free_page(page, order)) {
> +				/* Add page to scatter list */
> +				--(*offset);
> +				sg_set_page(&sgl[*offset], page, page_len, 0);
> +
> +				continue;
> +			}
> +
> +			/*
> +			 * Pending pages may cause the watermark check to fail.
> +			 * Report them before retrying.
> +			 */
> +			if (*offset =3D=3D prdev->capacity) {
>  				next =3D page;
>  				break;
>  			}
> -
> -			/* Add page to scatter list */
> -			--(*offset);
> -			sg_set_page(&sgl[*offset], page, page_len, 0);
> -
> -			continue;
>  		}
> =20
>  		/*
> @@ -229,10 +236,12 @@ page_reporting_cycle(struct page_reporting_dev_info=
 *prdev, struct zone *zone,
>  		/* release lock before waiting on report processing */
>  		spin_unlock_irq(&zone->lock);
> =20
> +		nents =3D prdev->capacity - *offset;
> +
>  		/* begin processing pages in local list */
> -		err =3D prdev->report(prdev, sgl, prdev->capacity);
> +		err =3D prdev->report(prdev, &sgl[*offset], nents);
> =20
> -		/* reset offset since the full list was reported */
> +		/* reset offset since the pending pages were reported */
>  		*offset =3D prdev->capacity;
> =20
>  		/* update budget to reflect call to report function */
> @@ -242,7 +251,8 @@ page_reporting_cycle(struct page_reporting_dev_info *=
prdev, struct zone *zone,
>  		spin_lock_irq(&zone->lock);
> =20
>  		/* flush reported pages from the sg list */
> -		page_reporting_drain(prdev, sgl, prdev->capacity, !err);
> +		page_reporting_drain(prdev, &sgl[prdev->capacity - nents], nents,
> +				     !err);
> =20
>  		/*
>  		 * Reset next to first entry, the old next isn't valid

[Severity: Medium]
Can this degrade page reporting to nents=3D1 batches under memory pressure?

page_reporting_process_zone() checks low_wmark_pages(zone) only once at
zone entry.  If concurrent allocations push free pages below
low_wmark_pages(zone) and close to min_wmark_pages(zone) mid-pass,
__isolate_free_page() isolates as few as one block before failing.

Draining that partial batch returns the isolated blocks to the free list,
lifting free pages back above min_wmark_pages(zone) + (1 << order).  The
retry then repeats tiny batches up to the list budget and continues into
every remaining free list instead of stopping at one leftover report.

Each partial report triggers a synchronous host roundtrip (such as
virtballoon_free_page_report() waiting on host completion), amplifying
calls by up to prdev->capacity times while repeatedly pinning free pages
at min_wmark_pages(zone) during each wait.

Re-checking zone_watermark_ok() against low_wmark_pages(zone) after
draining a partial batch would keep reporting when pending pages hid ample
free memory while stopping partial-batch thrashing under real pressure.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218075639.9400=
70-1-xavier.qyxia@gmail.com?part=3D1

