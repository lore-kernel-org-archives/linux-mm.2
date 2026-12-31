Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0AC70606A31F
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 03:03:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iJdid8n9
Received: by kanga.kvack.org (Postfix)
	id 0E2F16B05B0; Wed, 30 Dec 2026 22:03:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0934C6B05B3; Wed, 30 Dec 2026 22:03:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EEB256B05B4; Wed, 30 Dec 2026 22:03:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id CC41C6B05B0
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 22:03:36 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 4EFCCA89FA
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 03:03:36 +0000 (UTC)
X-FDA: 85602782832.23.344F858
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id A13522000C
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 03:03:34 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iJdid8n9;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798686214;
	b=yTrurW34Zjum2ZWbWBC+kiY0xVNCwfSpIV2c8cS2tpZNT2sRwA+OwZzVpNL6QcXVxNErAq
	czm7OeeU6gnY8DrcHCl+wygv9l1ugajmJOiXRVb2xvRGQ8HV+aw4BGRSyN/JBdvpOAKD8B
	0EV1+koEp1Tr8DFKlRaZFLPO+jKQLuc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798686214;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jGxarw6etebCJWl0l4H6amJ4vkyJFKzIRR4MatnPyQQ=;
	b=0URiIZSFI9QZPDoZm5Z1NwQHMOzMmCiHREO4lG8NdPJOouyzdHgpNsk9KNRqp7gCAYCJG8
	768JO2QoukAiWektOY5XJUW29OHnIn9pShW+IYmKAK+EfYnDAH8IpJPuGGPc3CAVpWZx0M
	kCQoaRxeru7jkSmnwSNVw1qvZTYvZQg=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iJdid8n9;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DDF8D4436D;
	Thu, 31 Dec 2026 03:03:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B39D1F000DA;
	Thu, 31 Dec 2026 03:03:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798686213;
	bh=jGxarw6etebCJWl0l4H6amJ4vkyJFKzIRR4MatnPyQQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iJdid8n9W5+Tcms+j+Lci1LtQt0Bc9+SWiMCxSrgR+Gcf/a2jA7UV8XByJJg16ou0
	 P9cIIITpf6lfIer1lYgES1clVDiFzfoSI0FzQKNkVB1OM3dPb1q98N4ezCeiH6Dy2X
	 7VwJrRl1GzSL7Ar0FlR8RuPX9SEt+2lcEW/7JsZMY9vu66scuyZuRG76jVPZwx4U5u
	 v5DuMEed+Uu0/XK7xvUIjnnMAZEE1elYuLVCUlkhgNgc0CKp5pbNCjyhPnOigryNSE
	 isbyup06UYfe2diEvJXQnO+Xx7y9huqmAfXYoJO3FR/xSXLNuO+xWGEzV7jLotq94R
	 BO2OocLqwhEaw==
Message-ID: <sashiko-outbox-293513@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH] mm/zsmalloc: show objs_per_zspage in class stats
Reply-To: sashiko-reviews@lists.linux.dev
To: "Liew Rui Yan" <aethernet65535@gmail.com>, "Minchan Kim" <minchan@kernel.org>, "Sergey
 Senozhatsky" <senozhatsky@chromium.org>, "Andrew Morton" <akpm@linux-foundation.org>, "David
 Hildenbrand" <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>
Cc: linux-mm@kvack.org
In-Reply-To: <20261230030253.658145-1-aethernet65535@gmail.com>
References: <20261230030253.658145-1-aethernet65535@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 03:03:32 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: A13522000C
X-Rspamd-Server: rspam03
X-Stat-Signature: sdhrihfbct83sgj5yt7kj4f4qqeqwhbr
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798686214-126136
X-HE-Meta: U2FsdGVkX18lyakS1IzHbPZDw9ceUtfYfKi9ytrds2+ACiIZczp79tCZ7SI33bfkaw6bxu+wsBDYoOcat3xoQvDwo+nwkV5h7YUdB6WOAJFgDdpYLmEgGsQFO2EFrt6D+oxnzPQm6/jc4fOFSWtwKf73pt14zcM3COJRXfbAHpNqPtlrhrayXlrF9YL3dAOKdmpulnVPBr1ghneCgclDq8OKNngvRMoi/HBkc5bzqjr/ijQJg0Bv5x1WmJF82c7xyg+8E7MLt8DlrtS32Jbe2kXGGNyciVcv6ACFhM8UkAilC4UeAw6MW1RvXmnEw/hcx9hu9u4OfY7W6uzNA0hiCzBZEYCMsxFM6G7ui6G8gWMSxYGD4I1/+qX8mA29v3PKl6iSjCwG/ENamtz5Mb8iYDsKt9nFICZ3obB4ydQUTn3bJEEAm+NjNqIJ4nBJtsiU993pKOqVeBik1/FueIu3e1b/kmZL5yRp3ta9/1Zmx7DPQjhxH3EkUnYrrZCaXwAUcmedZF4cGxu/86zMuv/g7V96Nluh5pjZtjEk1Nd2WVIyCg8dEPnR7YUN0iEL9oGyj5WaUJNy+o1gqcOxuOE8YWJdeNr3RTjm6PcTRX+po0cDWVnbb3YMS13Zj6ou/UqFYp2/GZ36M7bGxNMOGJB3cGxQu0/ApMMsyIZGF9vIgVcMQEYAbh9cFRdtBgrlApN9XdvmlpXOu1nRbQhEOKmXnJBuuTIUTo7N5pj7GsnjEgyN8+NB1jLfJ1XEUjBaPLNaB8JmiV+DYV7BQ3q8iblUIYhBZ2BsMdPw+GcilDmmcCB28qIcpKvWJMC9oFUwBKW7LjYz2ZqXuhRkhYMvUbuFZ5nEzvaIx5SevF9qYqyh5tPnfCNm1r4yJo7joTXwWe/tkxKJYwkZcfNfmMN0LFB8+KyFa0ha4Wpt1x9FmmUN3cHg/LtHzCcPdvajGiWdW44u5aEuC1MkbNGuRmwtpDz
 Ddr1jGDR
 XO8f+MgQGgCXWJfdDRWkUl/HdW1Qs7DNTWflKSpoS+1wZ/t28rKlO63nrZvwitWkIXtN+u3AqOAjyTnaqSjvCsGphRBPkupgWg0Fdq0VIQPt6tKpwrDauKn0Ui/5iSuK0mnT7bC7rUYiwou4fuZhcu+iA4l5u0rh31gx89GTe3Hx1CQEHRqHA0GVdO1UEh9NLwZjz3MgBSXjxx+WC7msL+u7t8neIUyXttCUAhTIqwHfzp24UDBJn25KEIvnQV0Mf+RheZG/YjaUXasQKkDnhbLHjtNuHpuXxm559wmvN2bJeNCqqvrV3aOcdV6/irLDK91JHJh3r8sj7yY3MkOtvr620rqb/x8piouRI/nsvXUKY0YKYV+tcfKslrklWlL6hHgYC1x4dswMPn4XjbFur8q5AtdJ0P35D6BT5dYZPBGRvkCLpYg5F6R9+1fjOYaoL69mD2e2npShzhGFDasrysrOVs+5CRWbhjSrPx0ywMMBahE9A9On5xw6SZ+CefaTGz6YakxPPGU4MbwtlF9hR+gR6vZ8rIVXxH5pe9uOwzqZ3t5lHzREEuPnmee9VDlv2TpFTEayuajradwWlIic64v6PokVJ0zBKUJP8ph8PaAeZhX9SI4gkaMipdZGQuuNRhnGmmG2GGOmrAIRXUm/TPKB1FO0Do4xREzThdAdTDeq2pvqcDHISZ9JjqCwvBScUnadpp5jxvYrbtmb+uoRooG7buxKpEKI1fDdoLEpJ79bhVxklG9YVYJfTSZ0yX/hGsoiHEoojVe8Sp299VJYOoodLLyoz1q7/9+ah3bTv8Lyp0t//pRjL2ADO983hpQGmwd3k
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm/zsmalloc: Total row in zs_stats_size_show() missing
  objs_per_zspage column
- [Low] Documentation/mm/zsmalloc.rst: remaining sample tables omit
  objs_per_zspage
--

commit f10de636917372c7a274c8246312727208bc0be3
Author: Liew Rui Yan <aethernet65535@gmail.com>

mm/zsmalloc: show objs_per_zspage in class stats

This commit adds the objs_per_zspage column to the zsmalloc debugfs
classes output and updates the sample output and field list in
Documentation/mm/zsmalloc.rst.

> diff --git a/Documentation/mm/zsmalloc.rst b/Documentation/mm/zsmalloc.rst
> index 8132cd70a61f2..178cd8b74c02f 100644
> --- a/Documentation/mm/zsmalloc.rst
> +++ b/Documentation/mm/zsmalloc.rst
> @@ -42,12 +42,12 @@ With CONFIG_DEBUG_FS, we could see zsmalloc internal =
information via
> =20
>   # cat /sys/kernel/debug/zsmalloc/zram0/classes
> =20
> - class  size       10%       20%       30%       40%       50%       60%=
       70%       80%       90%       99%      100% obj_allocated   obj_used=
 pages_used pages_per_zspage freeable
> + class  size       10%       20%       30%       40%       50%       60%=
       70%       80%       90%       99%      100% obj_allocated   obj_used=
  objs_per_zspage pages_used pages_per_zspage freeable
>      ...
>      ...
> -    30   512         0        12         4         1         0         1=
         0         0         1         0       414          3464       3346=
        433                1       14
> -    31   528         2         7         2         2         1         0=
         1         0         0         2       117          4154       3793=
        536                4       44
> -    32   544         6         3         4         1         2         1=
         0         0         0         1       260          4170       3965=
        556                2       26
> +    30   512         0         0         0         0         0         0=
         0         0         0         0         0             0          0=
                8          0                1        0
> +    31   528         0         0         0         0         0         0=
         0         0         0         0         0             0          0=
               31          0                4        0
> +    32   544         0         0         0         0         0         0=
         0         0         0         0         0             0          0=
               15          0                2        0
>      ...
>      ...

[Severity: Low]
Should the remaining six sample classes tables later in
Documentation/mm/zsmalloc.rst also include the new objs_per_zspage
column?  The Internals and A synthetic test sections still show the old
column layout without it.

[ ... ]

> diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
> index a1b6161fd2378..10da186cecc13 100644
> --- a/mm/zsmalloc.c
> +++ b/mm/zsmalloc.c
> @@ -581,11 +581,11 @@ static int zs_stats_size_show(struct seq_file *s, v=
oid *v)
>  	unsigned long total_freeable =3D 0;
>  	unsigned long inuse_totals[NR_FULLNESS_GROUPS] =3D {0, };
> =20
> -	seq_printf(s, " %5s %5s %9s %9s %9s %9s %9s %9s %9s %9s %9s %9s %9s %13=
s %10s %10s %16s %8s\n",
> +	seq_printf(s, " %5s %5s %9s %9s %9s %9s %9s %9s %9s %9s %9s %9s %9s %13=
s %10s %16s %10s %16s %8s\n",
>  			"class", "size", "10%", "20%", "30%", "40%",
>  			"50%", "60%", "70%", "80%", "90%", "99%", "100%",
> -			"obj_allocated", "obj_used", "pages_used",
> -			"pages_per_zspage", "freeable");
> +			"obj_allocated", "obj_used", "objs_per_zspage",
> +			"pages_used", "pages_per_zspage", "freeable");
> =20
>  	for (i =3D 0; i < ZS_SIZE_CLASSES; i++) {
> =20
> @@ -611,9 +611,9 @@ static int zs_stats_size_show(struct seq_file *s, voi=
d *v)
>  		pages_used =3D obj_allocated / objs_per_zspage *
>  				class->pages_per_zspage;
> =20
> -		seq_printf(s, "%13lu %10lu %10lu %16d %8lu\n",
> -			   obj_allocated, obj_used, pages_used,
> -			   class->pages_per_zspage, freeable);
> +		seq_printf(s, "%13lu %10lu %16d %10lu %16d %8lu\n",
> +			   obj_allocated, obj_used, class->objs_per_zspage,
> +			   pages_used, class->pages_per_zspage, freeable);
> =20
>  		total_objs +=3D obj_allocated;
>  		total_used_objs +=3D obj_used;

[Severity: Medium]
Does the Total summary row at the end of zs_stats_size_show() also need
an empty %16s placeholder for the new objs_per_zspage column?

Right now it still prints only five trailing fields:

mm/zsmalloc.c:zs_stats_size_show() {
	...
	seq_printf(s, "%13lu %10lu %10lu %16s %8lu\n",
		   total_objs, total_used_objs, total_pages, "",
		   total_freeable);
}

Without the extra %16s blank between total_used_objs and total_pages,
total_pages lands under objs_per_zspage and total_freeable shifts left
under pages_per_zspage.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230030253.6581=
45-1-aethernet65535@gmail.com?part=3D1

