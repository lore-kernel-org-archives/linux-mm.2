Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E6D32606A321
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 20:15:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=edbtZiPF
Received: by kanga.kvack.org (Postfix)
	id 6DD766B05B1; Sat, 28 Nov 2026 15:15:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 688DA6B05B3; Sat, 28 Nov 2026 15:15:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5CBF36B05B1; Sat, 28 Nov 2026 15:15:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D3BA76B05B1
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 15:15:08 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 1FC271A066E
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 20:15:08 +0000 (UTC)
X-FDA: 85485631896.02.A5A32C6
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf05.hostedemail.com (Postfix) with ESMTP id 80906100007
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 20:15:06 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=edbtZiPF;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795896906;
	b=3LNdFvSu3l6oxNt66kjCQgtorwI/3c47u5AVadZgMg2UN6y47bgtVNrB2A/i3Bi3CIZaZm
	nC1KzHQFQSB8WNqRmk7pcduodm7oe7l+VNsV4PptFD/qyTgE0Uy+r5qiFPowSiZgN5inWM
	qnCPDzAzhi1k5hyrq1qI8l2EcZbUbFY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795896906;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wNQEf30XkX95mnZC2bS+ftmCL2C7OKkgQa5K7zgD7BU=;
	b=guE/63g7Awgw3Odp/JlAtoDq9K+TkTjrI+MVhzl1R46RgyECKm6N9nKJO5qbMlk1ISoyrs
	nQMRiUAHz7xxA2+FJ6eENktqE14rjgJpXPZjxL7ZcMko7O5L5v1JYBvYH4RWbB5RR4XH5a
	ohbIo6hcsfuDmZjHbgJ6KMpHB5acucg=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=edbtZiPF;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9151D60F6B;
	Sat, 28 Nov 2026 20:15:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 589AD1F00898;
	Sat, 28 Nov 2026 20:15:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795896905;
	bh=wNQEf30XkX95mnZC2bS+ftmCL2C7OKkgQa5K7zgD7BU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=edbtZiPF4FPr2H4/2wQapJ3L6HxQU+7Ci1fvYjVZJypSBIM+oCwzGZQZbOOjs9/tQ
	 KIJ8rXxvyjv+GBsRN66iK5crCUDsfd9tT7i23dUlCwvDQJRBdsSZZTKLINYxHSTSx6
	 tE3xetf3BsqIv1079bhkHhVaDeHkHG3fcp+MVn88qm9TvhpC+hCr6YVHHTevXvekwz
	 7NsupjuD2LYCFw354QwMgVYIofwIxXN1RylLOqlYHx0f/5vXRRaUvBaSem6NZEsI+s
	 lztTbDxQ16AZv1IzmD2iP5cCS0GFYYzi1KRWGhbGMQ2H+WtzpHItSUajmKypJrvUnt
	 JvMV959wJRiVw==
Message-ID: <sashiko-outbox-239008@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 03/10] objtool: Always pass a section to
 validate_unwind_hints()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Valentin Schneider" <vschneid@redhat.com>, linux-mm@kvack.org, x86@kernel.org
Cc: "Thomas Gleixner" <tglx@linutronix.de>, "Ingo Molnar" <mingo@redhat.com>, "Borislav
 Petkov" <bp@alien8.de>, "Dave Hansen" <dave.hansen@linux.intel.com>, "H.
 Peter Anvin" <hpa@zytor.com>, "Andy Lutomirski" <luto@kernel.org>, "Peter
 Zijlstra" <peterz@infradead.org>, "Arnaldo Carvalho de Melo" <acme@kernel.org>, "Josh
 Poimboeuf" <jpoimboe@kernel.org>, "Paolo Bonzini" <pbonzini@redhat.com>, "Arnd
 Bergmann" <arnd@arndb.de>, "Frederic Weisbecker" <frederic@kernel.org>, "Paul
 E. McKenney" <paulmck@kernel.org>, "Jason Baron" <jbaron@akamai.com>, "Steven
 Rostedt" <rostedt@goodmis.org>, "Ard Biesheuvel" <ardb@kernel.org>, "Sami
 Tolvanen" <samitolvanen@google.com>, "David S. Miller" <davem@davemloft.net>, "Neeraj
 Upadhyay" <neeraj.upadhyay@kernel.org>, "Joel Fernandes" <joelagnelf@nvidia.com>, "Josh
 Triplett" <josh@joshtriplett.org>, "Boqun Feng" <boqun.feng@gmail.com>, "Uladzislau
 Rezki" <urezki@gmail.com>, "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>, "Mel
 Gorman" <mgorman@suse.de>, "Andrew Morton" <akpm@linux-foundation.org>, "Masahiro
 Yamada" <masahiroy@kernel.org>, "Han Shen" <shenhan@google.com>, "Rik van
 Riel" <riel@surriel.com>, "Jann Horn" <jannh@google.com>, "Dan Carpenter" <dan.carpenter@linaro.org>, "Oleg
 Nesterov" <oleg@redhat.com>, "Juri Lelli" <juri.lelli@redhat.com>, "Clark
 Williams" <williams@redhat.com>, "Tomas Glozar" <tglozar@redhat.com>, "Yair
 Podemsky" <ypodemsk@redhat.com>, "Marcelo Tosatti" <mtosatti@redhat.com>, "Daniel
 Wagner" <dwagner@suse.de>, "Petr Tesarik" <ptesarik@suse.com>, "Shrikanth
 Hegde" <sshegde@linux.ibm.com>, "Dan Beimborn" <Dan.Beimborn@qube-rt.com>, "Pak
 Hung Vincent Chiu" <pak-hung.chiu@qube-rt.com>
In-Reply-To: <20261127201221.434876-4-vschneid@redhat.com>
References: <20261127201221.434876-1-vschneid@redhat.com>
 <20261127201221.434876-4-vschneid@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 28 Nov 2026 20:15:02 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 80906100007
X-Rspam-User:
X-Stat-Signature: 1qtmqz8fqq4bttq8ijetk7w3bq7oghu5
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795896906-209124
X-HE-Meta: U2FsdGVkX1+ATOMoP+PMWm0wMrUWkSI4mRYddGIi4i6Jk539eFBhMZyCeolKvRy3X7MdZYDC7wgvNsiin6T1F6PAl22nQF9ptE9QCq7Iyoq9AhnE8tsRAKyQL7faE4G5sCSzIXhtK67quwsPXau0PK7koLkRONFnbcQIr1BgjKHlMWJmguTCbpPrv2fgGca++/xDPO9vT0ieJ00D2KYQgavcdaDvlsAm0xygsD6Fz8ur4t62H6ttMbUHtH8gFp9+wRip5hAXYDj10xC30opFuVs4CD+46QFoiHhmmlIU9Ii13qyLvJvJLt2QxQl9DxWIqyxK3tpkPJWnxip/9s/WyonvOTPKwtWzUwo1wNtVP2V6YshZBrtD3IXQYLHUVdunQXd6SWBlggfBBFRPxx1sz7VEO0laN1OEtyyayKzZJwTc5WtpQFAxaQW7I1PcphDxcuJ4qdePetDW7csGSpljysrxPerMCXouf1KQ97zIvTFTd8j0TqwTSBr1/GNZneNWMxLxgudUhVkfvYARTLhcMMJcVqpaC3KPgmG7LSLSZbvQ6HglGtL8AKJ0qM9kTy5eogRLQLKMdoV94dylAAl9xUHBvotp+3sC/8dq1ZqmFestK/Qp69MYDSlNVFmVFb7DFZ98JOqORA6Lt7sq9zrVsFMGeqSAB203POq5o1CfS/skwRgtQv+W17uFHQtLjJCqW7MlIuBpuO7Z1BAvnsHKdnqp5G3NKrviptipChbZNcA5/rv9lrgeJQCY7M+/OXUd0Zl3q18yDKOqzdDVSg4LBD/G1CVhJ0B3pVAn53buLGKpyf/WLDE5UEOiHjhOLrNHDP1n+waGxazAlhJtfvKRjmzeGBSts9gcbbNRvMpxc0/L3u3MXWR6Krw0iytNrdyXTzgb7P/bOrjOPoR6+sRgRjO0C0Cdn/l6B7quoemMtA/x7uaEe+KSKQOiCk3FYmAW8H1C1E9zpyjKHVegPin
 UdRdWYBf
 foAraaYrB/n+LdH8zz4q0R6uQZUPGgzIPDlf68X9M5BRrvv023kVoJJrQJ6oJqgEItD3eRzToiku2C5TseRruj2DsCnyVL50cIoM1XLIU1sbtVglEeKjvaxZ8cADPxIY/ICqm7FUTmZMDvIvS2AItYuHYLYR+MT9u4moHULk52tixHQY5EM+qEGnHk70hK1VsZgZ30ahEeLd1so/FUpRNgxdKITRFpi6+9GDg+z0rkUyFfiuCFVeKnErVCYUxXCOBcQNeCuE0mmLaFwg6e3zte+EiGNpDmSkIBInX+kk71/b6n50YvzOY8hH6e2ZHuYbqzgIxZmAEKVt0cvASHv/MZWEdwUV1ROGecdfn3c/RmWh05/6HZdsruI7J/urPnzWMyPkWeU1w9LhhDtQlsCIpDTfaQomWuKNDRcgjShQLAnX31l9S4e4ZYDCiO35Je4pZiRMYUMYky3JFwXMCfamsfna/eBvlmucE1soNmSu1HcG0p/GM9jSiwDht0FJbDaATt0juMWM6F/MrG6rb3CoELZZPRvyGofAI60Vdm0LsNWbFWAX9SsyU5OAAq3vkgpPYb+/86GVHy0VFHnXavBJCymGixF9AWZY1CN77wLVj3fqABBwq8PpO8VzkMfpKik6Nw1YKij4IwfbY2ySbB6bCk14zra0L9z3YCYdZ79A54ftC23YZ5STH420vJj79pBXBCg+pFNaMrNsYx5X/EPsNP7mgL0k4RHEVMmyH59RiOqcmUC365ZLY2UdCZJ6uGHBZ3YLuPost5HlBuUCfG3zZNiaKnx+P7CN/ZQiiJVDdFZYH4aup5bSjT7oi6chCBZk3Xveo2gW1PizWJy85NYhWXRZWKtLMIxzR6jNlKQEykerKqwp/8Eo9r6vqxR47eUpFqK9z5+CYYh6/pJFDIKICMkk3TN8XDIgHmi0BC4KRLE7oX1ClodlgA/WubQ==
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
- [Low] objtool: missing Fixes trailer for validate_unwind_hints()
  noinstr fix
--

commit 803aa4215447278a6ce511cb2e06657b8c499ad4
Author: Valentin Schneider <vschneid@redhat.com>

> objtool: Always pass a section to validate_unwind_hints()
>
> When passing a NULL @sec to validate_unwind_hints(), it is unable to
> properly initialize the insn_state->noinstr passed down during
> validation. This means we lose noinstr validation of the hints.
>
> That validation currently happens when 'opts.noinstr' is true but
> 'validate_branch_enabled()' isn't.
> In other words, this will run noinstr validation of hints:
>   $ objtool --noinstr --link [...]
> but this won't:
>   $ objtool --noinstr --link --uaccess [...]
>
> Always pass a valid section to validate_unwind_hints(), so that noinstr
> validation of hints happens regardless of the value of
> validate_branch_enabled().
>
> Signed-off-by: Valentin Schneider <vschneid@redhat.com>

[Severity: Low]
Passing NULL for sec from check() to validate_unwind_hints() was introduced
in 932f8e987bfd ("objtool: Add STT_NOTYPE noinstr validation").  Should this
include:

  Fixes: 932f8e987bfd ("objtool: Add STT_NOTYPE noinstr validation")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261127201221.4348=
76-1-vschneid@redhat.com?part=3D3

