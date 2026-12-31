Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9CB74606A31F
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 17:38:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iJuroaQZ
Received: by kanga.kvack.org (Postfix)
	id 4DF976B05B3; Thu, 31 Dec 2026 12:38:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4B6EC6B05B4; Thu, 31 Dec 2026 12:38:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3CCA86B05B5; Thu, 31 Dec 2026 12:38:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 0800C6B05B3
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 12:38:18 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 446F91601F4
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 17:38:18 +0000 (UTC)
X-FDA: 85604987076.08.B4405CC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id 8DBD8180005
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 17:38:16 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iJuroaQZ;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798738696;
	b=6dHVa6wrtkx6hHhjKqGM/gbi4jXljeQlTOstRisoge49M5af7L2nvMOqRjzDmtPs7F6Puf
	ZpYxduy/XOQ2jHI+h/bGXrKVbiaMZrcLmaaSiuRKoVA53BTGjBqiM7ltGmOlDDFa0BhUq8
	HdyKGdxLlbSDnDIlQM0ytRqIxppKV5Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798738696;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ys0mUj87eKgkkZxo/11sP+em0icu4jXQJ+YicOwHedQ=;
	b=4vsiGdswvtLPHWPsp5WHe8U6WqBKKGQ5NV/xAYbBbnq2zlgrp8QSHB0tW8QOB4lAF/m/Mj
	0U7LmwH5U6Rht+XgCjPiUhtTHnKIyapOVTTNi7m2jcFTD73Ng+rrMk9yeyANBwwmEEapdZ
	CmzCph9hpRWhcVH0/u3aOfhe5p5tR+k=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iJuroaQZ;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A633142ED7;
	Thu, 31 Dec 2026 17:38:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E91BA1F000CA;
	Thu, 31 Dec 2026 17:38:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798738695;
	bh=Ys0mUj87eKgkkZxo/11sP+em0icu4jXQJ+YicOwHedQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iJuroaQZWwbOKkO5Hh4cy4itX5XSgBJDMKhDQZksImDEIogKQvCNYzhDMe55Zrm3X
	 hdUhGwIqddPc9rmKrTSbTP8bncq3sANicdXCHhm4iFCj84ymBLxJ3vp8RIFjCBhRQ/
	 KzN/0oBL/J+VxKhpKXI6kcz7f5jnQSUPZFKeZEyRn8bUEavdt1o5LMyCF6wr22STS5
	 8e8Pe1nqX9upQ/zJnQoNtfPB+2hCbJ6U5vLiucBel4k+6/EAyhuo1uG29lH4DFpu8g
	 Vh3F2tqrSzDjsyk8Il3dEEhO9nRzxy3P/0TNYmetSZQRkp5CHqGOAb0MTTt/Azlk9u
	 gpEtYx0mUk4Ww==
Message-ID: <sashiko-outbox-294138@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/4] x86/boot: validate kho bootmem before choosing a
 KASLR slot
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pasha Tatashin" <tatashin@kernel.org>, arnd@arndb.de, bp@alien8.de, dave.hansen@linux.intel.com, mingo@redhat.com, pratyush@kernel.org, rppt@kernel.org, tglx@kernel.org, x86@kernel.org
Cc: akpm@linux-foundation.org, graf@amazon.com, hpa@zytor.com, linux-mm@kvack.org, liveupdate@lists.linux.dev
In-Reply-To: <20261230173756.3150552-5-tatashin@kernel.org>
References: <20261230173756.3150552-1-tatashin@kernel.org>
 <20261230173756.3150552-5-tatashin@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 17:38:14 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 8DBD8180005
X-Rspam-User:
X-Stat-Signature: dfzrfnpfg9ci9gzciydeabe5jitwy1uj
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798738696-933569
X-HE-Meta: U2FsdGVkX19UBRDrSGEiE1/T2YElgXakJasp/skqPUtsuiHWu7+Y2sapbU++bB6eSW+VtD6YfCu/1khDH7nNCuCvSCihhHUwjAS1Zv1lYtbNZQbGpkA2+fMRTBR927jh8hdvZIYNJLCU3h9cFwxffL/fnLVn6CvyyZZxosp1gVhlQnM3vuYOxR98rMIJUAah9ZOf0h3Tw5LoYvgecUP4epZi45VXueUTa3wx67rOqtcxpXH+U59cH0mKt2a7Cl4r0v8GWyklXRXVbyTlfau9zd68EQoeylCMto6STS8ghUVhRL1ecZm1DvImQYaoncLQJuDF1mTYjkf6vWGv83X/U42E3M7FK4ere5j43JUjOYcQWifhWYN81eJVesp4w7AMElwjB/8CHJzWqLEuxy0dfPtUNoU2eC7TLNR7JhIIv2PTZCxGUpNyAHyyrhPvWZ46MLmYk9IuQKZcIVc9B/D7DKx8xcFOQwojErSKfOAENmgjTJ38KLH+a7X1jwAh4j8uCM2K9SM71kaU9IAKKPJqRUdCKLnBQ3VnliSqEGOu/wfxWvKfn/YSKV0bG5J3g93QfEcUWZus3i55KV8wsG3oDe9U0CFd7LihiE2PaL/noMoZNAGa3fBIxF/Vgys2KuiMI/y9AY/BR28k04ETT18V6eHyY7ui6V9H07RQ1byHpsjgFBOGovdRDfgamc3iNPRsSgTaSt5rqo5e1HZyT3envIHbLu2sm+3qWeQZPy1HG6AJRm3vK76nWRtIH9AR74J+Y/umXq7knNFjUocMcJXIQ/zbKK4xyCs+o22zRoHA6pHsiycYecIz79wF/CtfXj7EUci16pm5VeTHBO2ajCY8MODiwWqdE59GQe615on+PrD4c+PULVxnTubwzgoO5zSKFmPvbsbfGKzrzZzUZ0QqZADjfhN9Sor+9a47vFVhSE+nEKbIwZdjT+QgQvcUGz8fle+0Om3hAUbJ60+M2pe
 KYM/V/0L
 pyX5REKFR3v2SqeKaTZoqgw1G/JVoKlK/Ij1u2HoVSjrNbYp91lmRoEe124YEMqejhh+NBhQUVsDwYoAMyWEOtDq928iRMeqVw+vsOsa07WtrXIfijosY9MWfQ2trX7HQuOYP8JZq8ojTUI4t1CcSV2Kg149hMx0GN01AVmAELs9A7W8BEhcqIQvYqTIeX9u5X2xY2h2YFvhOjgXyE31RONnzovvyYLkeGGzYNunAojtWMDQiAEeZIuT25HadQjeN9U8bF0+TtHozu5U+fsZ4KqfCIOGeCfYiuNsgqj7erIYH21Lwt3ZDEpIExNvkYC3TJgnaSqogG+mT+qkclXj3eVawgrHgVjPYrVYpMzinwEGHxEjITLseK2sc6NbCa8LTKIDOeBCjHp31jzGz6NKog+WzRJ052ZDjqYwGkAQbbuVFBCBothNGImB2BQ4MxmsH3UWCwq2X9BqNib6vYVT3FlP8Ao1cXr+J5sruS/5SzCHfGsfMQgDzmGFw3oelhggs3gDyrn+H7qlau2gi0l6I2cfhePQ+V2WxsRuAhB9JQEpdSlrfeTXemOP38ZTUhSd2bbYr6Zm9Jw4Sg3149VbQSxA0d++h0hHi8/3wi3unAYDbNKw8WXzf/oSRlvw3PK85F69SHF7Iui/ucVQpubbrkrnsICgm0GkqlFjrxS5yvverGcGQwBhFdh0ZWb4tCmPWHN7Q6EW6Us9GkuzToyZEyY4POhRnEPeT1ZBxa+iLcDHO+pAeBC89994eHdNTSchrpc91iXMpe0gdMcjJTB22rzTfcA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] x86/boot: missing Fixes trailer for process_kho_entries() fix
--

commit 947868ef55242fc2d833733933d1f153c4b1ecd4
Author: Pasha Tatashin <tatashin@kernel.org>

> x86/boot: validate kho bootmem before choosing a KASLR slot
>
> If a kho setup record is present but its bootmem length yields no
> entries, process_kho_entries() treats the handover as absent. Physical
> KASLR then falls back to the EFI or E820 memory map.
>
> Neither map distinguishes kho-preserved pages from ordinary RAM. The
> decompressor could therefore overwrite preserved pages with the kernel
> image before the receiving kernel validates the handover.
>
> This is defensive hardening against silent memory corruption. The
> in-tree kho loader needs usable bootmem to load the kernel, so a
> successful load should never produce an empty bootmem array.
>
> The decompressor reads the array directly from SETUP_KEXEC_KHO,
> before the kernel checks the kho FDT version. Check the setup record
> size and the bootmem array address and length before reading any
> entries. Keep the loaded address if either check fails.
>
> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Tested-by: Chris Down <chris@chrisdown.name>

[Severity: Low]
This fixes missing validation and an unsafe EFI/E820 fallback in
process_kho_entries().  Should this include:

  Fixes: a8ebb70447f8 ("x86/boot: make sure KASLR does not step over KHO pr=
eserved memory")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230173756.3150=
552-1-tatashin@kernel.org?part=3D4

