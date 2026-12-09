Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 675C6606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 17:12:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZPdzNZyU
Received: by kanga.kvack.org (Postfix)
	id 23C206B05B8; Wed,  9 Dec 2026 12:11:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2133E6B05BA; Wed,  9 Dec 2026 12:11:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 12A006B05BB; Wed,  9 Dec 2026 12:11:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E9FCA6B05B8
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 12:11:58 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 84A781C3C5D
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 17:11:58 +0000 (UTC)
X-FDA: 85525087116.15.D06B831
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf11.hostedemail.com (Postfix) with ESMTP id DFC3A4000A
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 17:11:56 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZPdzNZyU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796836317;
	b=U07uWKFlbnplpE9tzWavKv5BVJh8wsBDbIN+Dg7MS+UQk2vHZonh3Oe+cAB1hv78FQBcn9
	w+39tLjRiULL9ROqFMt/cT1MW4EMGsh8hTrgmEdGZ3uXOXsl27wG50huu9hdEi2sIsMY+I
	haGZNTZ7KUNxwYRCHjY/rtYthgZ3b30=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796836317;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=F2tWpQBoXadJF57zW1eXzPliHym+Wnlh4SY9kDB5dWw=;
	b=oIOZwRDA9QQ21rFx3QsgAAevlU5pqcKrJFDyALmNf/QeX02/I3CRdtkcf2NKOV/GbL34XI
	thht6PW5M5U2Fn7pXa+88tuC7kziDjZWqve1PZHvtygDdFj3BFABy9SSemG3lMIeoF6yJd
	Vb/6Q6wwIjpgS46zIvNaaZ4ZdCluxaU=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZPdzNZyU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5D763601F6;
	Wed,  9 Dec 2026 17:11:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D0651F00A14;
	Wed,  9 Dec 2026 17:11:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796836316;
	bh=F2tWpQBoXadJF57zW1eXzPliHym+Wnlh4SY9kDB5dWw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZPdzNZyU/Q78eaTlh3VWgNEL7fB1UWt2JCRpxCj3UMwuj6Ot8tPZnRux6s7qimGkt
	 gd+Pyq6ktcVc1E2bcekSAbZEglSXll11RTzJ32gm+Pk5CZfR6zlb4VVG9CcJNHi0ur
	 s4VS7mQytD8B5x1RCzHYBhN57CTMybgHLeCgr0cT7sptNLf9i78b560OAYfOeLjDhg
	 KGOhpFYgZ09rhRxgttwmRmP2SSaMcDrMuCrx5cAQW/8OfwhsUzRqHwVaMXZTXqWsZ/
	 DpgG4LSvpF0tetkYIDrdNF8cR7VvuRNXTVKu2RIcHtOaVDWZyho19y1UVQo1/oAyBn
	 u9FKothdOESRQ==
Date: Wed, 9 Dec 2026 18:11:51 +0100
From: Christian Brauner <brauner@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Jann Horn <jannh@google.com>, 
	Linus Torvalds <torvalds@linux-foundation.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, selinux@vger.kernel.org, 
	Kees Cook <kees@kernel.org>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, 
	apparmor@lists.ubuntu.com, David Hildenbrand <david@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>
Subject: Re: [PATCH RFC v3 05/26] perf: copy ioctl arguments without
 ctx->mutex held
Message-ID: <20261209-gegeben-vierkantholz-abfuhr-0de5f27fd6bf@brauner>
References: <20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org>
 <20261209-work-exec-update_lock-v3-5-c581732d7247@kernel.org>
 <sashiko-outbox-259004@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-259004@kernel.org>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: 4cyacipink8hykafrzyz8au5bmhgceuq
X-Rspamd-Queue-Id: DFC3A4000A
X-HE-Tag: 1796836316-423526
X-HE-Meta: U2FsdGVkX19F1VDF/CC8E5QwGAbYt/2g+r/gpdN8j132Oa/creNHNA0JI6wamTbBmGJjyw6s6NKy4qY8ebC+aA91mQkBi0WCJ4HPVtZkKQ91x2DatKEYGVTBE2wvVAcnMozvKSJROflkO0A7i7XkT/umLJqUVAy8e/n3eiHnmkx5l58LScwZzPOB/thW4q6cdsyJsyVRjjggJqJz7KAnQDCmTZf8LUJ2179CzCz5b5D+70of01jX36dzKP80HVSVG0EfOKEGyVR87gMWfnAhKNKzgrPSH3TovT7kFCsCWrv2KcrHapKPsgHuH1cYmG/WTsFW0QImYly+8bBpbSYhqbmptBdyV7kncAge4Z6DJ8iBGFY6ggNYovnMag2q7tTdbKWKF6Vg6eJRVZEY9vtVFri25AkJLmOriOtKJD9lZXf6D1hxePiiHybmZKi6PB1bfqtopCf/wXzyxLZ+sBgCWpFOJhdRM9yuofRPKwHdm9wpgURxae/X7EOtaPF2zLA4S9w6015Ze5qEuCEJXWLdiJvl8Wr0Cg6WkTsLs3BkqqCTHTj0MvcboHU6XAUCTxuEfJWmQOq4wZTBFEkrStveznpj7L8ffPOCESIVoNA7exQWLNub2nFWhTnF+zaxoxC2umzRTqqQ36BsLqSpm+HpEbeID2njsvvDaIXDHFVG72m8xu+pTtvd4scT1uatmuy9O++HQR81dTs/wRgZ9V/6iMg+qomVzcTCsXQGAu5gsOx4VsHMCyGJQRMwXYwRUgGm7a9Jvygab1HnhaFUbKoBK1JUFXMtN5EST6/lSzPv7yiM7dsxvslP3AeOGos7aagD5Cz8bRjVH1nNrVR1HR4PvUWsvuk3ezJse/JaMZhQ/kfRj/Jk4OTYEdqrOHTI1p/l4Fu3ek5yY3umwCDprMUbyBEXHzOyCA9qRpf0Ca5SH9klC+kwmiaNa9pHPV4DWnGHYDdRQ4GN8O8BYZcWgO0
 UIJBirN2
 kaCmr4P3c755k/scFgbz2SpGgvqLGDFLaVLCQRCPky7cZPk01CkFX/E8JuJtOAXnaX983jdtIDlfw+T/UdOexxNYBr1ohQZRp2blXDH+I2OsiFZ/SfRLQG2STdSf4fY7mADsIDPcTT9iniH2eDzxyxSmE0bg1o2QY2bZVAbg0xNUiNzf2ZGEucmYzdiKHGMvKFonPdSaglVGsGcdW5cgP1y0elEwh4IxO/wSO7N0xqHjrdrUVzOx/0b6/K80UTBmf/SsoZE2K0ca/ZREXzIx2m4H25uJLnTi5d0SeG5xZGg7c9PuKjInLHURvrLXNMshLfXf5Nqh0xDhw/F/jsCgMuXqr+/O2regPJRq8G4hciAs6OYvLvjc7UkZnJUu7MytcbmRXUaJhEHxU+K4v+k6jULJYXU254GA85RCLHBe+744EKkWetvVisJFAiGeVtatKldjLhrZEWpi+n3LU5xvDtmUYXbzMFLMDTB9rvlvSl0wcbQuP62O6ksChB2hWMsnC4KdHbSXUvoX7xMrRvx8h6kNYSiUdLKeN6Jlt7VVVZJGdgPQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 03:11:42PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Does embedding struct perf_event_attr in struct perf_ioctl_ctx add
> unnecessary stack usage and zeroing to every perf_ioctl() call?

It's 176 bytes in an ioctl. Not worth a union.

> [Severity: Low]
> Is there an unmarked data race on event->pmu between perf_ioctl() and
> __pmu_detach_event()?

Same as for the previous patch. The pointer is only compared.

