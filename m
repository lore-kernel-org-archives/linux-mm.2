Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 24468606A336
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 19:45:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O//RhmzB
Received: by kanga.kvack.org (Postfix)
	id F17096B05B6; Thu,  3 Dec 2026 14:44:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EED556B05B7; Thu,  3 Dec 2026 14:44:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E2B7D6B05B8; Thu,  3 Dec 2026 14:44:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id BFAD16B05B6
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:44:51 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 5531A1A0007
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 19:44:46 +0000 (UTC)
X-FDA: 85503699372.07.1C981FA
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf09.hostedemail.com (Postfix) with ESMTP id B0E5F14000E
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 19:44:44 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="O//RhmzB";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796327084;
	b=KlwAAHeyCZZzPVAFff/dNVwJ9BywhjmZzgw6HU5k0J10qGpgUbYj50ERPQbV6ZoU+IU2Nv
	zNaoDi5UbSiXTxvF7+nB35cyqC+zflpK2gCidDSfgEW16WAKhkdW7VbsX4bSb9XmAqgQZi
	qz+LhOL0nVv7HvueLGWG9OSrIGL6uGg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796327084;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KSx6jPcmyIBNK12vEC8iDi0jy1jv+x+ZnLuKfdNOpCU=;
	b=EI21wt+lNNj+mk5F71c6uJvs0//y83IHjDGFX5fsluwzK1E/h7M8GhxSfHY/NFk3ohR9xw
	WoTwAxQK9IxbAtp6FOs1p2s4GRVjOoyj52jUrhTldlA3bgUK1Inx1sO2ZmSUJ1K3EYwMeU
	3g2JgdB7z3NE70plsYMQrBT9+64Cd7I=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="O//RhmzB";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4BD1C600FA;
	Thu,  3 Dec 2026 19:44:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29B491F000C2;
	Thu,  3 Dec 2026 19:44:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796327084;
	bh=KSx6jPcmyIBNK12vEC8iDi0jy1jv+x+ZnLuKfdNOpCU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O//RhmzBvl9S4Q6oepBwDUU7xTlpq6EO8doIIV1DswNOnrFnfVIkBpDyfEi8SP47f
	 3nOM/2hgbfiexMxiKz+t/kMD+eB6cVflecAE8OuyKkcsg0cppsgCy3hLRoMP/TosOS
	 I7wr4GZmvKD7PMGJr/pxkHd0IFi9prYDlg8/Os9szCIno5iyIR4u+OCky9SQ0TZ/04
	 vu0Tiju0ZdodcbbkAyanAhQ9rHxnBdRdTmMdtMCm2RxvPndgsZRUrMeyAHoyb2eY6G
	 AEHFszM7rUC5EFRmIvIzMj6dB8NJKT+MFVx6LBzCOaMQKBh4O1duuu2VHvUzXfJh8r
	 KmaAme4Sq0S4Q==
Message-ID: <sashiko-outbox-248540@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 03/10] mm/vmalloc: fix a typo in the
 __vunmap_range_noflush() comment
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hao Ge" <hao.ge@linux.dev>, "Suren Baghdasaryan" <surenb@google.com>, "Uladzislau
 Rezki" <urezki@gmail.com>, "Dev Jain" <dev.jain@arm.com>, "Andrew Morton" <akpm@linux-foundation.org>,
 =?utf-8?b?RGF2aWQgSGlsZGVuYnJhbmQgKEFybSk=?= <david@kernel.org>, "Madhavan
 Srinivasan" <maddy@linux.ibm.com>, "Michael Ellerman" <mpe@ellerman.id.au>, "Nicholas
 Piggin" <npiggin@gmail.com>, =?utf-8?b?Q2hyaXN0b3BoZSBMZXJveSAoQ1MgR1JP?=
 =?utf-8?b?VVAp?= <chleroy@kernel.org>, =?utf-8?b?Uml0ZXNoIEhhcmphbmkg?=
 =?utf-8?b?KElCTSk=?= <ritesh.list@gmail.com>, "Shrikanth Hegde" <sshegde@linux.ibm.com>, "Alexander
 Potapenko" <glider@google.com>, "Marco Elver" <elver@google.com>, "Dmitry
 Vyukov" <dvyukov@google.com>, "Dennis Zhou" <dennis@kernel.org>, "Tejun Heo" <tj@kernel.org>, "Christoph
 Lameter" <cl@gentwo.org>
Cc: kasan-dev@googlegroups.com, linux-mm@kvack.org
In-Reply-To: <20261203092728.157806-4-hao.ge@linux.dev>
References: <20261203092728.157806-1-hao.ge@linux.dev>
 <20261203092728.157806-4-hao.ge@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 19:44:42 +0000
X-Rspam-User:
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: B0E5F14000E
X-Stat-Signature: kr6zktj6mqh9b16ocu55aam4e89uytqt
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796327084-155379
X-HE-Meta: U2FsdGVkX19F+05pnJusj5aSaW20H3+8og6zC7rgd64Z8gR6x8HzO/Ib7HQeZwRe4sBZVPStubKL0tAIqOgFAhFAjApkk0Kb8SGo/fD0SjfdmIllJ1apOsNARUifRdkDfvjxSBmx/vL9ToStvZ7Jz6tZJ7wmkHobC2c6srynYLhRfJyEoFtNU7Tc+KRJi6FosGeI9+FNMXopMG2nntr11uvCMnCsOs400UQ9u8RuyHcwm+606MbQPCyVt217wmg2CfDkb/RdAnN35IXyr8TmIgeS/AwZ53UZvKgmRPrVc861stgmzdlesJ6wgZB2QIuk9NcNv1XH9YUHiH0IJpI7htE43u6jZTNslloemCbulrTgCiCSJNPQO4DoDFmRWtIawMNAxehnMiS1LeH2j9cKzu3pgb42bU/GK/7RMUqdp+emCxF38Fzfx3jJ+lfOP4l0QDdIeCeUwb4db6JYEZfdHhZGaKivQP9w4FOsVU7lVSjdYmRozv0/ICq/Iw3566F6h1w/uMsbJ5wXHz9e++EPZ2Q/Mt0L+uhZEasCk7a1KV/60VygqBtmMZwAVfwJRZ3bQZLUuT4E1iF2iu/CVtJh/HzUmb2ZVdGlzj3AHu9TvxlLSIPOpv8fwjhbhBM8KGm6wjl5iTqJHMjmzq3uWZSuvqgNM92wIu/+N0l4ca1antHIsTcOUHKLT2rSjVisDUcM7yqnhgM/nVTqmpsIDc7wALnW35sYxNJuW3p6+Mg8UtbtpPRbtmzflFGpt79B41n07wX+S4Nk+n0646OtDXWZP0CEi+Dkg85Cq8vItjo8aHc269Zs+D1vc2xeMtTJPWUL7wpzd72NHuFYLO6EXXU1gj/l0vt7DMUUOzRKLWs+Surw5E2BRpIkxo0au8xmIuVj9smJ5pXIqtNMj/NlwJxlrWj3A2xtHLQCibKJXBq4t/iHGSph+Tjm/Y0eX1sve0RLUAi1vgjlZqsVS76ScNO
 0qMtjEAK
 k9g1ZZXKUtjDcxy7XlgiKuMao4A/K7rVOZ2K11jAi8RvALpAaPbiSphgOAJ9reaHGqXLTIDS67lmSWFejfSy1oCwfUAR7YINd0dvj7Eb2/K/5KeY5Rx/ZIjsp5qG9wxoL4baF++ILi7ZEUsrkzac94ZxzySjDd7HKh/Ah0Uhm+uQ6cLZTAYV707b25WQcf3l7b0sdLQVJIw11/XVAPGWIMX9+4Q81nD+3OuzlxPJwwe+ufzHyLMm/AFPlVRsNFTuc8mK22zsmRn+fZ5XddaUDc6ku5W7Ea9DhH6YbdLmSLS7mtv6p1Jmx69BhT1XODdibSc3Gy0GTELmYud8ShmCZtIF1IKboKIfKDe9xSvtSJMbROnzG1+USO4NYuyX1/JbiMnu4E6cUDY/JHuuvip9YFxPxVflsuzfK7oEh0ZNTWx5o+S/NiWs9KYVFRN9IwyC61dnjjJUFArytYQ4/ClHZVAjIHxqePx7lnGtiro6yyTnnTvNdFfqVrN9KP7vYjnxAw6++IFydt98FRv1G50A1+cryolE1YzGyfG4fZMOYYTn4qRHC6lH27sdDb5DZbw43zf2lwf4yFBxzVPrYq59wMaluPxUeGZu7wSfF2Fzujd9+vQuB/GzbA38RjKJxWcmjO/UdiKQfKvo/4zIkf13fulI4oDdtTdbYf6Lyo15JEmq4wOEs3LQkcimnWcaE22Si2PCaLHYgIuOeW9prWvj84O4mGupsHMN1vwm5wYhaYCSOGNlYed0AP/udyiCE3gx0DaEpVcxDLP5gMK4cgNLaqPOIIu85fIlQJtZN0ur2jyYXX4U8evIOCeVB0HfUWbfC3ogrQGeXETZbDxgoCcMJbWGQ2lRf3aypWtMmXafhoKIm9oLgQvfx7rRftKkbVWq86QzMsQrkFQc8KS86GUeEl//AeS428GAmgf9YfpKCzg+6dcrpOx1u8f3lNc6QW8UAvCL4fvzfcMMrqszGRbrAWQyC8syk
 VEqrSAko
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
- [Low] mm/vmalloc: drop Cc: stable tag from comment-only typo fix
--

commit 7d18d3e5f3f5716159820cfe868691463b593fe8
Author: Hao Ge <hao.ge@linux.dev>

> mm/vmalloc: fix a typo in the __vunmap_range_noflush() comment
>
> The comment asks the caller to call flush_cache_vmap() before calling
> this function. flush_cache_vunmap() is meant here, the old comment that
> commit 4ad0ae8c64ac ("mm/vmalloc: remove unmap_kernel_range") replaced
> said flush_cache_vunmap(), and Documentation/core-api/cachetlb.rst and
> vunmap_range() both use flush_cache_vunmap() before the page tables are
> torn down.
>
> Fixes: 4ad0ae8c64ac ("mm/vmalloc: remove unmap_kernel_range")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hao Ge <hao.ge@linux.dev>

[Severity: Low]
Should the Cc: stable@vger.kernel.org tag be dropped?  This commit only
fixes a typo in a comment above __vunmap_range_noflush() with no
functional change, and Documentation/process/stable-kernel-rules.rst
excludes trivial spelling and comment fixes from stable trees.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203092728.1578=
06-1-hao.ge@linux.dev?part=3D3

