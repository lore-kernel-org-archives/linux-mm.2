Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D1FC4606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 03:22:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BRlTs8gN
Received: by kanga.kvack.org (Postfix)
	id 9588A6B05B7; Tue, 22 Dec 2026 22:22:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 930A96B05B8; Tue, 22 Dec 2026 22:22:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 86D436B05B9; Tue, 22 Dec 2026 22:22:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 10AB56B05B7
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 22:22:01 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 4FE2A1C48A7
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:22:00 +0000 (UTC)
X-FDA: 85573798800.02.24B9723
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf29.hostedemail.com (Postfix) with ESMTP id AC584120006
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:21:58 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BRlTs8gN;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797996118;
	b=ZN27E6wXd7ezHuic0PEeSk0bbj1dbwTY29GSqZ6LSfKIaO70nR4xOUkSytkIupBgx+8zmU
	UzhBsfxERPoLO12Wa49K8oMwidnxMqBNYBsfH7vBqsPmrXDh2X8xdzpGuKKX7SLH9J4C4q
	stKJyHvogMDQWN8pdN0CRatpOau8Ltw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797996118;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=O1IkjpWleKITri8XDSvT/mzgS41ySD9MpiqvkRnxnUE=;
	b=8Ff9mK7c+tuugAntNhEl05kYXC+B1XSffEeU94ayN3qY/Di0L3oIYZIrr2vCBDUWK51Nwc
	Zs6wKAxbZOu/m7DU+MJYoGEfLkhMw21qGI5Hr5BGN7pzSTj1wed7MuPwXZeA+rFUPZiTDC
	8yNJBZLJCan4orTk/sZxMh91qjqfhH8=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BRlTs8gN;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3E5D060098;
	Wed, 23 Dec 2026 03:21:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9F261F000D9;
	Wed, 23 Dec 2026 03:21:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797996117;
	bh=O1IkjpWleKITri8XDSvT/mzgS41ySD9MpiqvkRnxnUE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BRlTs8gNuRXxulc5fkqBWdTYpnC/PadpMfHla6F52+lzvGHFmqiNmlbSiJjkyeC3p
	 u46oHwbTdyEOL+YcMmxBpYMPnmaLCfJKK08uHa3xGRX5hjfgwSFXYM7yO5Nyszi8KZ
	 FYmNxHZjLMPgusY+FCwwAlQfJkbeJeZy7WHHbx9ou1gTZBzcbO/HMTRe9ezECzerHb
	 YmXUu28OUdvOPuKJ56UNEhRUA0Ai3nWN8ka7yscupyo3lHIKfLEHjo+eEMMkS0xpFW
	 mpqr3Jd9U4VU54j03hBq7ZX19+ZgIfJ4TUVeM4MwW1jfIul4z9mAZz5vHqFompX0dT
	 /UwaD4CVmvHjQ==
Message-ID: <sashiko-outbox-285350@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 12/45] maple_tree: Avoid 64B specific test on 32B
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TGlhbSBSLiBIb3dsZXR0IChHb29nbGUp?= <liam@infradead.org>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, "Alice Ryhl" <aliceryhl@google.com>, "Andrew
 Ballance" <andrewjballance@gmail.com>, "Matthew Wilcox" <willy@infradead.org>
In-Reply-To: <20261222031645.121343-13-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
 <20261222031645.121343-13-liam@infradead.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 03:21:56 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: AC584120006
X-Stat-Signature: ci7wf6pp5qhp7ceys89xchxiry8jifwg
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797996118-282058
X-HE-Meta: U2FsdGVkX1/OXkLF1/nooAR+L/qFEluutUi0bQM2Fg36Uz9lvxfgT0SBL4ZB33iLFnupJbRau6A8XxdLJHPyr7QaDGKJpFAi4TvgmpKsqtK3hi0zMJCl5IyI7cixbQuyYlXo3Qox1OVI1sfiWraCPDmoryWJffIoq6exzbpE3EVvi/a9gZOOzjjGhLjVUrnbZ8ra52yjxgxim3+G5NzWxcluHpNiO7VHenSt6byJR8gVsEhl1B6N8vKmeJnPBygkdez0FN3xohmnLNJhwIXlpP1KF+ukwL14uHy9vfkqbq+LpHIrMaW2d5TO4uc90e1deCgklwmJFTcTy355izc0VvYE2Z41IEdvEVuBzYsysvcuTDgTf/1+8cIcDZPt0T2+KD4YPwwD04ZIgM+a337MCqLknwKGZOmtVlD30A3skMfeEpmV8qVZ//2X7n3UeMATkLoej1me+N+ZvoMErSqBJ1EVlRPoap23Tttu0ZuactwWgSpCCVXpMtkOqB62U77+kKZL2Hzz9t053ewE9UPgi0e1n55zhkdCqQ9TW7c2by5HKRpSCsEyqKnDOokSwLuDNDCMYm7Se+ffgf9G7DTjx+KM3F0m+wa3yUPwk4kOCw+DjXZ74RJskL3VEbSmGfndgk6c1bS2/4kXIe4WGHNytncTWH9ngkt9hkoCwQhMoTqWVa9wUVlv0ZwNcsbt0dtM++Y76KlNvRQs4vKmZxYk1H1z4SXkkmSD1zLqazyTrRxvNXfwdZr8l/q+QBLGMtXPk1Vn0JscB9Q6mtDcUac9x5RP6Q2O1X7QXiQjA7S2pdkT3cy5nGkuiqWB/AwI/yOOFCVB3YKbXAr9r4RJgCy84QcuJh1e+Dhga4A6W5SZbMOOulp4VOsntrDLGtmjSeKrgttbjwENmiIU8RlMnBkZkhluzlGzhXYj3PtcsxWJMc7zC2IiSvRR7oQWy4lSBlkJaZyBmTJC7TUBkkGILFt
 F/7pCgzj
 DAbRJTHSg7HhgHngaGStXE15vj9rGccOuYwsz+4vtOQt09y2CABDeKdB1Sfnllh1yS1HWJlpA01qBBJgBphVYwD6BnOVOz5AD7MwLjcKvJV+m7BGU3X8YduDf0wqrgBrjPNsHYxRF7YHIDcRWpMTe/HrnJkK8Vi7qOu7EZsffBMwP0kDlvVOyB6yIHFZy6x+dtBXY+0rZgdpziY6EkBjZ3aACnu9+1fjnpwsNOHWMVJOECPN7AhgJHEwgjSY1GoO3P4otr14BsvDNLNRb3+HJx/fqkfttlsX06K/gNU37zMbQrb6CTmPdBzxOg6o08EzmDXmpf18e7dZq+6bqHMzz2jjdNyCpePRiPsoBQyHTnd08a18GTk7oEYI5hb3jjmYCrOt+xLcsFl4MM+1QEeNUtRlCwXqyEGICYJW8elm+5NrR/SHuF1HlFhkd9WR+CdhCEW++yKJErydIa0xiIbLyzviUiwm5K92uHPaXjR1AdWpDvtcCQXg20KFLSR4zezby038Ps9uHl9BHPCMIW/SMG/qVFYbe2qS41aZfs/1VD3jHNxzBYX3joFS43ljrPe3h2CjYcS0Zlboe6B4cc0s9B3Bqfu2HPAQ8ThzZX7aokb+bNaWXVz1M0+VsqXAdaCDVbv1/Qm4OQDIICPvKUcSyxWC1SDGMlTPjfqy4YgLsuPcg9ock2lRNGF8L1YLAZ951iu8oIPRaFRDMx0yW1zr/lkK3XwsdOgfhDMxVi1+/sHvjCuqYLIZIDO1DxS0s+9Bw0ZzM+d1DdjOLO0M6LSHmXbX0RirUWH1YBcvFuxCjfr2EyIOVlwJCcG4kySX7od19SdLWBrBS+I8vrBkXeJstPzRroVM3ezunwDy4BS4AYCmAfUJjvcBWTIUzgn8fE2gAAiLVfGj6kGvITMMfWtGxf5dM+qFMV+jOBrAU
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] maple_tree: missing Fixes trailer for commit ebfee00c0bc8
--

commit fa91a829832346c7a04bfec1bd98ef1b0bdcc6e8
Author: Liam R. Howlett (Google) <liam@infradead.org>

> maple_tree: Avoid 64B specific test on 32B
>
> When running in 32B testing, avoid running a 64B test as it will fail
> validation.
>
> Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>

[Severity: Low]
This fixes a 32-bit test validation failure in check_erase_rebalance().
Should this include:

  Fixes: ebfee00c0bc8 ("maple_tree: add test for rebalance calculation off-=
by-one")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222031645.1213=
43-1-liam@infradead.org?part=3D12

