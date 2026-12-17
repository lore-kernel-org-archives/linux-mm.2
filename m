Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 61616606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 22:49:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TTh3jnGh
Received: by kanga.kvack.org (Postfix)
	id 4B3436B0696; Thu, 17 Dec 2026 17:49:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 48B106B0697; Thu, 17 Dec 2026 17:49:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3A2246B0698; Thu, 17 Dec 2026 17:49:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 04BA36B0696
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 17:49:17 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 76D7F1C3C68
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 22:49:17 +0000 (UTC)
X-FDA: 85554967554.02.E71FEBC
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf13.hostedemail.com (Postfix) with ESMTP id C92462000E
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 22:49:15 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TTh3jnGh;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797547755;
	b=eeMd1E4vApajT/T3qXf7RCqxT1nZyUKuLKXc6ZqAYKUYN/T8YriFLBPewxXtGesyT2qOnZ
	k7mtVAA8A/BAfdEoUlBp4orz5vMif1vOsQZ9RRkgvLVjQpw3xiNBOz4k+ROprcB1BCNXnN
	g4VeffXP+2lzZAChUgVRlqsIeOe4k0s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797547755;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1LSLFpjbQjQ8ouWab8AZcOBDACn1e3i5Tds8bb+41CQ=;
	b=Om/09uLf6RiPs776kI8Bg9HloW1jJvup7wx3S7M+MKaCuJnetFVHENXSVcKr9iENgADStl
	nBjxehyWn8iQDLdsrYjewg33vDt0Lko7LYc4x2VoKuGUId5ImVKq1dOqeOHxdheyUs6fqt
	3b8dnPNUv45Q5uuXHrE4qw/waXfwEnw=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TTh3jnGh;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4D21960DEC;
	Thu, 17 Dec 2026 22:49:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A9CE1F000D9;
	Thu, 17 Dec 2026 22:49:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797547755;
	bh=1LSLFpjbQjQ8ouWab8AZcOBDACn1e3i5Tds8bb+41CQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TTh3jnGhnIkhlW2IiFOGuIBi1YP8RncvVWvPfI+rvxXzgsJbUzPWNOfOzFG3fFHzq
	 DGzFHnJJoMPa3KW/KTnbd6Phz/16DfXhQan/yzn3TrGo/A7TeaO3Ypr3wBWBWaqIdX
	 +abXoWGJ7blqoLrEKH1qAyJ9W7QFYXH8KcwViJQL+fIaQNSTy9lBnyE8q7uG2NkHgD
	 ctxmjZbqpYBoqzspxfNpBf+8NJMDrdjXmb3/lkpQJLAlpRPeJ6J7PZF4S/GvabTfQ0
	 GlaJpbxhB2G0RzRr00NAl4YcmJt800JeIajTTdHUtDsJXsJFF0mChnstUZNkmJVefY
	 rnGo12XUNEe+Q==
Message-ID: <sashiko-outbox-276352@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/4] mm/vmscan: reset kswapd hopeless in root reclaim
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Stevens" <stevensd@google.com>, "Andrew Morton" <akpm@linux-foundation.org>, linux-mm@kvack.org
Cc: "Kairui Song" <kasong@tencent.com>, "Barry Song" <baohua@kernel.org>, "Qi
 Zheng" <qi.zheng@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Axel
 Rasmussen" <axelrasmussen@google.com>, "Yuanchu Xie" <yuanchu@google.com>, "Wei
 Xu" <weixugc@google.com>, "Baoquan He" <baoquan.he@linux.dev>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "David Hildenbrand" <david@kernel.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Suren Baghdasaryan" <surenb@google.com>, "Brendan
 Jackman" <brendan.jackman@linux.dev>, "Zi Yan" <ziy@nvidia.com>, "Michal
 Hocko" <mhocko@kernel.org>, "Harry Yoo" <harry@kernel.org>, "Gregory Price" <gourry@gourry.net>, "Jiayuan
 Chen" <jiayuan.chen@linux.dev>
In-Reply-To: <20261216-fix-kswapd-v2-3-0e72f8810727@google.com>
References: <20261216-fix-kswapd-v2-0-0e72f8810727@google.com>
 <20261216-fix-kswapd-v2-3-0e72f8810727@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 22:49:13 +0000
X-Stat-Signature: qukpq8bbf1inf7erff9n6ywpounweyer
X-Rspam-User:
X-Rspamd-Queue-Id: C92462000E
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797547755-592774
X-HE-Meta: U2FsdGVkX1/8tmtkVUFJjZMUHsmf/Fb5d+FaN3MIL4HuY0wZEn8SO/uCry5K2tTYzjjWAvrZXrgr1abT3fNx9LuTxgxHyzfyUhQW9mFCwJ5Bzi6af7vhxfcnFBIhGxPF3UcL6+tQBYLGUqMokw6jneBf1oy+XNlaUkN7bVhELEV0ZGBK9vZDP8BM/WLsrBxLYl5MxZBy9DlPY2C4M1qnAQ9N4Wq//O8uJURNYdL6V0eZHuJPS6Hq1zZHkuyqOjaYl9ujvIvbDFNPEQf4TaD7Aq+EP9DD8Urs5N88wbSzTU88x25kzbw+x25W4NpievGYA6PjXoInXdRK2uovojcEC3o8rxPRsZAjnJA35QHJ3HZq1i0jOdpuOop4J0W1EzfEGd5GpIJm0/Jxt7LPs+4eBqIhJI1ClUR3F3u1GrrUAKhb8I0VazsTmTsfR1XG/WK0lA6QYEAzhgBYzN7/1DXE/BuBJc9IlYZ3qRI7lkC5kyCi0KejYzDwg3vsUlFkPrk9ADss/NRFv2X2684C4mumSJFcsgZ/3GZevXsvqXm/HsXDovDNgnNAyBPkrGPJ3ZV+mmDXRWQnopexegKTyCoHOfcp1AZ576Sy4qKl1FdPgOTxQ2VloUF5Kw3lfO0ENpd+vWXSyCa5+D0kpwGqkPkX9SO4oNJ49Hzas/cdznKCsclsFjUFEn6pOIybLtngcEFeXmLgAOcxP3JR2RGzs2M5bU3hOiIGc/lmLma7p3MnkfOf/+LHTkJINCRPrRqxnkAwMUcCb+MESvpqFOjzZDpNdv2ySJP8JfXnXp+B34lC45cem1rVOy4PrMTFDkBPNPk4Xa3Ty0XckGBVlNSp1RSOPZXU2IrL6RqcVt2fo7VwGy1iP6xggsOnn4mLFdeHh7Ey9PTkb2WaA/obxCjPo1UWKWkPp2iBiqNmgp4+LE0jQR5iTo4LlQaIOFr7wW1VQQFvIJCahPVInIGGaBVikXC
 5kWThgPe
 r1JXnjuj4pYGvY4LtRjy97Ehh1ZHeI6FtrPWtl/J4T0JmDqpbsbUXvdaQ2hbd4hQW5CQ5L9shwlVBLAlEXjU2VgWG46JiQDwBltHD83XPPe74LW7+8eVPOFRoRg3W4QuQCR2yWFasaKFcpqYnpM5ywi4k0ZMcEni9i5S8BD8AuAix5SqI9gVDIr38JE19oBBCXY60VPqMcHUmxSY9zlu5ojgAZSWnfWRcDXzArNzGAtqP6Va32yvHBceOJFOLRJBw/HI4CYPLfLReWJUT84SHzZ+dviI6ZhyNCFeikXbHQjZoM2avOY6z2/Wk6049qB+MB9KRf2QX/fcMTeNA5g4jHX4M/Hfr00u2McajEwGBZSJNOjiCQa91MfTHOt8tO/LAgmiqTcYgaPlpS2EaZCQrhVN2G6/y0PPIhdyZsyM7WRqJN+RWrY5jKG/HkfZ66I3VXw47F/DRaGW0O1iayJDoGC0E85BZhcKGXXXTybB6qMNOOnpvOi/bgY27NVcSIuHh6ch6mPzIw4IhTyueU96StmxnrLtvw5VlMgZ53BAxJhJE1+CfxNla2w5sgG6qli3MwoanmZRwND8V5Wk0/fhwDwWLD5PCHSEnEiNlwQWGk3WXhSdeLhhhehM6AAEt73NzLkj/LmsRaL1uynQql29LRdjDF6JzR7m943T56pF4+Cis39IhL8VFA/+Zse9zhZDbG3Ou+fGUOP2gGj0BG6nqx5tKCGrMhr6LuzmmF7CcgeV2oEg/1Fm6DRiQEagEbvTeigXhU3vqF/RnuyM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: kswapd_try_clear_hopeless() ignores priority 0 and
  force_deactivate
--

commit 8b673a79d4af27fdc5eab6702a0bca51db211b7b
Author: David Stevens <stevensd@google.com>

mm/vmscan: reset kswapd hopeless in root reclaim

This commit relaxes kswapd_try_clear_hopeless() to reset
pgdat->kswapd_failures on unbalanced nodes whenever root reclaim makes
progress without breaching memory.low or running proactively.

> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index b3c2c9203793e..23621f8bd14a8 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c

[ ... ]

> @@ -8155,7 +8156,8 @@ static void kswapd_try_clear_hopeless(struct pglist=
_data *pgdat,
>  	if (likely(!atomic_read(&pgdat->kswapd_failures)))
>  		return;
> =20
> -	if (pgdat_balanced(pgdat, sc->order, sc->reclaim_idx))
> +	if ((root_reclaim(sc) && !sc->memcg_low_reclaim && !sc->proactive) ||
> +	    pgdat_balanced(pgdat, sc->order, sc->reclaim_idx))
>  		kswapd_clear_hopeless(pgdat, current_is_kswapd() ?
>  			KSWAPD_CLEAR_HOPELESS_KSWAPD : KSWAPD_CLEAR_HOPELESS_DIRECT);
>  }

[Severity: Medium]
Can global direct reclaim still reset pgdat->kswapd_failures on an
unbalanced node when it only made progress via escalations that kswapd
never performs, namely sc->priority =3D=3D 0 or sc->force_deactivate?

balance_pgdat() stops at sc.priority >=3D 1, whereas do_try_to_free_pages()
reaches sc->priority =3D=3D 0 with root_reclaim(sc), !sc->memcg_low_reclaim,
and !sc->proactive still true.  At priority 0, get_scan_count() overrides
sc->file_is_tiny:

mm/vmscan.c:get_scan_count() {
    ...
	if (!sc->priority && swappiness) {
		scan_balance =3D SCAN_EQUAL;
		goto out;
	}

	/*
	 * If the system is almost out of file pages, force-scan anon.
	 */
	if (sc->file_is_tiny) {
		scan_balance =3D SCAN_ANON;
		goto out;
	}
    ...
}

On a classic-LRU node with swap enabled, if protected cgroups hold
inactive anon pages while unprotected cgroups hold only file cache,
prepare_scan_control() sets sc->file_is_tiny when file + free <=3D
total_high_wmark.  kswapd then scans only anon and goes hopeless.

Direct reclaim then reaches priority 0, reclaims unprotected file pages,
and resets pgdat->kswapd_failures while sc->file_is_tiny remains set and
the node stays unbalanced.  The next allocation wakes kswapd again for
another 16 futile balance_pgdat() cycles.

Similarly, do_try_to_free_pages() retries with sc->force_deactivate set
before setting sc->memcg_low_reclaim, which balance_pgdat() never does,
so a force-deactivation pass that leaves no reclaimable inactive pages
can also wake kswapd into futile scans.

Gating the root_reclaim(sc) reset on sc->priority > 0 and
!sc->force_deactivate would match what balance_pgdat() can actually
reclaim.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-fix-kswapd=
-v2-0-0e72f8810727@google.com?part=3D3

