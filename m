Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5B6D6606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 10:14:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D/vtkyn5
Received: by kanga.kvack.org (Postfix)
	id 7A4B96B00EF; Fri,  4 Dec 2026 05:14:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7560A6B05B1; Fri,  4 Dec 2026 05:14:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 66A856B05B6; Fri,  4 Dec 2026 05:14:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 432136B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 05:14:41 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id D4D5040317
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:14:40 +0000 (UTC)
X-FDA: 85505891520.29.075E3C0
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id 3721340006
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:14:39 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="D/vtkyn5";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796379279;
	b=dMrfyQ7AtWvhBIGLFF/TthOeVTEyLKRQ6zz9rruS4wdGoB9nwshiiclwOJGbrD5AopR7b6
	bIUsBJ76n7IWbODEyZTuNiaZZmropy/9cNjF2x6TtMyQA8GKNOmnI+kE0HqTAfSDJM+MHw
	XZQSM+S5wvq1NGcI1sD9adn56CBYRt4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796379279;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UUllQ8TOyKDxKKonFqJib62TBybxO6dz3iJwMPNi9+o=;
	b=ZOAxDRBFOHWHeZ+SfwShgdx7O/K4DGsinyOJeBtCytavDSrxkYSp4A6ooR16rbK1f35ArM
	s2fBGryIrVGLq2i1HgwuX1BMZNw9LiklbWVzdnAo7wA20pIO0wcWSifsbhfcTjKs9IfF0O
	7vroDbCoo7wEDWk0oRGAYNR0BqFJ5Hw=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="D/vtkyn5";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AFBB540346;
	Fri,  4 Dec 2026 10:14:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 017281F00933;
	Fri,  4 Dec 2026 10:14:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796379277;
	bh=UUllQ8TOyKDxKKonFqJib62TBybxO6dz3iJwMPNi9+o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=D/vtkyn5GAXzRrFKo/WhlwDtehitXWyOsPcjiOfMtIlzBB/u6BX8QlHW53sZZHmXx
	 Mc0JGNFSo/jTdn5n/MezI2KA0KJEASCoQEo0M3V5WGpX0uUeUsGEQqPPwo+xfj3BHy
	 3gBVs0Gk8Kyr86QmU3zT1yjvhi+Ftge6VwLU92mkkhafwUt/yOBaPeQvDeuGlsJ7/L
	 ky8yU+Ue4cYVzyfpFFTXFa7vqeyOImLh3Tg4l+ZdDTFpFSYoKQPoLGHk4MnZBbrp9b
	 Bg4Fp9/as6irdOAaOch2JF7PQ95NPZfCxIk3CiCwXqTOYwvqyEUrfvJ7lUS1KMKCuh
	 9XK6m8+c35EFQ==
Message-ID: <sashiko-outbox-249579@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 1/4] mm/zsmalloc: remove shrinker
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sergey Senozhatsky" <senozhatsky@chromium.org>, "Andrew Morton" <akpm@linux-foundation.org>, "Yosry
 Ahmed" <yosry@kernel.org>, "Nhat Pham" <nphamcs@gmail.com>, "Barry Song" <baohua@kernel.org>
Cc: "Brian Geffon" <bgeffon@google.com>, "Minchan Kim" <minchan@kernel.org>, "Richard
 Chang" <richardycc@google.com>, "Johannes Weiner" <hannes@cmpxchg.org>, "Chengming
 Zhou" <chengming.zhou@linux.dev>, "Xueyuan Chen" <xueyuan.chen21@gmail.com>, "Xueyuan
 Chen" <xueyuan.chen@vivo.com>, "Nanzhe Zhao" <nzzhao@126.com>, linux-mm@kvack.org, "Chris
 Wiseman" <chriswiseman@google.com>
In-Reply-To: <20261203101411.3609533-2-senozhatsky@chromium.org>
References: <20261203101411.3609533-1-senozhatsky@chromium.org>
 <20261203101411.3609533-2-senozhatsky@chromium.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 10:14:36 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: cmkn853e5kwk4gc8euoyqotxe5dxs8wa
X-Rspamd-Queue-Id: 3721340006
X-HE-Tag: 1796379279-277896
X-HE-Meta: U2FsdGVkX18tNiHoSQaNWWF3DapTloZq4mEek7EhhgbDyJhYU+/C4m7C/X55f+dYQa6OzpPNM5wrLxtKsHOHKSA9Jt6lPNh5lI1B2FhC+3noygUVebXgaLGHNMfJgsgB85MnoU+RWJ5kFZ+sd+Uo0GWFve+kgz86LLDCU/ekVNztuD1/n8gnQxLQfUEP+xqBVwuw+XidENff/xPJVulgexchDfBUDfPb9FzdQrejTlhMHTyVUqF+dF0iuFTcTJZkEEHV7BUPIXdhMCUte8+tVLKMmX6A102yhP0HfiHm3h3/3pjJxj0nl9Jj+59/I7T4+Ut2Yufby29riTBtL0utYpYmGoAa2aUXPm2JbRsVuilh9uyKQ63sVjq/hTuGX9LDyq/3uM+fgrDrNc/e8HzF0F2RpN9w3qwE7sYwkizZzRCigo9SGAK4DEFmv8GTclVq1OHVJUUarb8fgIHNjdvL9efqrhHkR0RKv50OhVtlbHE7oIewGcVa7sH3WZRDpUNXLDFJwm9YZ8xpbKKWqRbUNU8i5VdvgTLqbPYhI8/SPjA6vBs/G/L7pfjPoCzsyQMO6ygBPOUnFfMT23X1x/9eARk0L2g2r2qh6pXzUCqJv189zAxjf+VXkMp/SNF+fyygMSZdMhiwZeHlJnOkELDrK64Y87rZ8VyUuinjTEbgukgyddLAe+EDLNcOx8nflm8paBwoC7bCNRByjGlJINLidWnnB2z/kVPYbSQgsJKPSOXbVNfrYOMq2ehCS7VE1HwwYXcuV1y7PPnjMXzxcURhKUhV1TFKZ+RrovwT6L/X33XyFFa8GkiSujs4xO57bLjvPHhXaWfCD/5tNZgzuIU8iTN8y4uCOZoF+6LRfeJxnsdeB2J2jDTcB5mwuGT1DEV29ppY8dyhhg5qhjUVFzZ0GJs/R1tauM844T1wqgwlAi8hn2MmYR9J6F7tv6eJF+6xRvzFWrybYQGs8RUx8eJ
 O7WEZo5z
 b9vtqlAmTuvgFW8W+15XrL9ObU6toAM2GH9TEMnS+475qFUzbzCyiE5B6dNlgPqpzzkh2Nu0vM0St/s517/2xgemBFzJWEC/Vfn5zACFJP5c2ggUR+32Zh4ZMvzlgHphS+Z6SxEs4Db7E1Nz0RqOkyMa6YIX2R3rEkZNJNdtcOCFWfxPyc6cbxyfOIpmC4OFjHobNvDS9jJv3mwHkmUVBZNSkvP/X4mbXzndkRdQKfdyemU8LB2LIvpCogyfxNTrwRySf6cyA5zDhAgQcdzJ+5vh4OQh9rxTz5W3zoUo1h2vcA+/kyZr06lyMoDnytSYQWWBXeXkROQXxIJN8U5kSRbPwQSdp8Ic7tZDdHRLGeLfZTIr2JYR2CWGY40ixY8b+7qrsL2BE81M5NJ5cd66d9D6AFEz83fZm87HZDpEomfOD3H/gknXO8QYweJYlBz3BER9mIT4k2PtdY4bd/fAoWAmdukCs9j9wwbrsmIFALKk82hOqZH9KCZzskbS7joqqa0jAutv3hQhKKd22LmFhUFEkO1CJZV7irqtnPYeZkzZe5qV36tp8ck9EJpJyhv491eJEyPXYcqmuQrB1LsdKC+WXJ+jiL0u8ICF0DYpW/VRgz7bKiXQQNjxPWp58512N8UUuqrXVigZ/nkPStYWCEqvPqfgvdcUIoD+IGx4Ab1F2Rmdvm6IgcocLJHugkiCxkVtew/95Mt4GPVwvUbNy2YPVrQO+4OsX9ZVOtrd4R+oiWGXUrB0Qbzvmme4HVrZSu5cxEJxBxZ+3uCuxDVidnI8de9i4WL2I/Fm4me9QtdBj2I6Rb+0tfDAij/J8W8kJwrWdURhhme4Lp4MupKqBr7/Syizl/FnJJVSEH0hza1cdxX9V7ujlByfTyDRhvX13vfIVDIiUZj4yds8MLbg6PuDeT+gfvE87k9oH0BsdFlR1vTMsC3TfOuraWoCRx5ySJs+qLgrC9pRyNGo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/zsmalloc: removing name causes cacheline false sharing in
  struct zs_pool
--

commit 2d6bd115e9473ab90f0a6f836b8d71968644c949
Author: Chris Wiseman <chriswiseman@google.com>

mm/zsmalloc: remove shrinker

This commit removes zsmalloc's automatic compaction shrinker along with
its callbacks, registration, and the now-unused pool->name field.

Link: https://lore.kernel.org/cover.1786003779.git.xueyuan.chen@vivo.com

> diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
> index f263bd2b8d468..17ef924f748bd 100644
> --- a/mm/zsmalloc.c
> +++ b/mm/zsmalloc.c

[ ... ]

> @@ -270,17 +269,12 @@ struct link_free {
>  static struct kmem_cache *zspage_cachep;
> =20
>  struct zs_pool {
> -	const char *name;
> -
>  	struct size_class *size_class[ZS_SIZE_CLASSES];
> =20
>  	atomic_long_t pages_allocated;

[Severity: Medium]
Does removing name introduce cacheline false sharing between size_class[]
and pages_allocated?

On 4K-page 64-bit kernels, size_class[255] is 2040 bytes, so the 8-byte
name pointer previously aligned it to offset 2048.  Without name,
pages_allocated shifts to offset 2040 and shares cacheline 31 with
read-only size_class[248..254], including the huge class at index 254.

Every zspage allocation in zs_store() and free in zs_free() updates
pages_allocated atomically, bouncing that cacheline against concurrent
hot-path reads of size_class[248..254] (such as huge-object lookups in
zs_store(), zs_free(), and zs_obj_read_sg_begin()).

Since struct zs_pool allocates from kmalloc-4k at both 2128 and 2112
bytes, this saves no slab memory.  Marking pages_allocated with
____cacheline_aligned_in_smp avoids the false sharing without changing
the kmalloc bucket.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203101411.3609=
533-1-senozhatsky@chromium.org?part=3D1

