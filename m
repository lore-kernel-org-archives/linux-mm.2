Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B5E91606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 13:24:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cUYix0yX
Received: by kanga.kvack.org (Postfix)
	id B70656B0628; Wed,  2 Dec 2026 08:24:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B48096B0629; Wed,  2 Dec 2026 08:24:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A382E6B062A; Wed,  2 Dec 2026 08:24:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 753A66B0628
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:24:24 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 06282C031B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:16:20 +0000 (UTC)
X-FDA: 85499091720.24.33E39C2
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf12.hostedemail.com (Postfix) with ESMTP id 4084E40009
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:16:18 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cUYix0yX;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796217378;
	b=gY9D20IDaHIZ/6UHyQEfs9r2ev7vR+eMcM6jrgcdjuL7Gf3GGckUmKHjLkA3x7NOBuLXwt
	vKRE1r0hh+qNzZsF+5kvco09lKew+yC4mMnkE+534cfftCAbmm/upv75qyIPXtM8npo8fL
	ySp87kEi9lrY/vbvGl/nncj3nMrf5dY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796217378;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=smRY6MVoPA2RhAjVTFWkfcBxGLjdRhWB8qQo+32mLXg=;
	b=6tYB3/vRqmTY7MRPjjpotMV6oF5fR14qXrC5RRAy8UtGkiK/WZlg9fQ0cIfIBPqQrv+6nM
	zEmZmW7whpWJty2meusrbHkAiXPr1b2VD7T+k3B6J3myn6Wz7sJwdzJ5fn1xxITv5A6Rdu
	pwuF2OmSlekHDOEX5DzMkMgU17iYSF4=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cUYix0yX;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E267B61F8B;
	Wed,  2 Dec 2026 13:16:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E195C1F00893;
	Wed,  2 Dec 2026 13:15:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796217376;
	bh=smRY6MVoPA2RhAjVTFWkfcBxGLjdRhWB8qQo+32mLXg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=cUYix0yXptxyM/8sw9L5dQDygPwqjEopw8EgPhCwdLGb8NQ42XwcbXugSVnw2K3sl
	 IAARNvYBd39PLoTH2id3bAjHLzjMZOVAIBuG6icf1zgJWg+f3Aw2o7rUcA5EEoq0Ho
	 lU59jxlnXikeR0rXcMxKHIAtdgbxWdaniFBIGOkW3PGB+cHUGnNUtrZ6In1lxBy3EY
	 /3p3OOKjALu2GaXd5HnhcWjaAluhUpHgMwifcr21uWIjfM/t9Rro+3qOHwSkPTr0+G
	 vpK84d5VAjzBrZZ9s1J+Xmrj+yYvflbohj4aTHYokfZNqzMDRW0zYbmOxbzuqdKTYs
	 LP5K9lla5uCAg==
Message-ID: <e9bd2bc9-19ef-4618-b23b-801e738b1f55@kernel.org>
Date: Wed, 2 Dec 2026 14:15:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v2 0/5] RDMA: Prepare for boot-time page size
 selection on arm64
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
 Eric Curtin <ericcurtin17@gmail.com>
Cc: linux-kernel@vger.kernel.org, Eric Curtin <eric.curtin@docker.com>,
 Ryan Roberts <ryan.roberts@arm.com>, linux-arm-kernel@lists.infradead.org,
 =?UTF-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>,
 =?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Muchun Song <muchun.song@linux.dev>, Mike Rapoport <rppt@kernel.org>,
 Vladimir Oltean <vladimir.oltean@nxp.com>,
 Sabrina Dubroca <sd@queasysnail.net>, Christian Brauner
 <brauner@kernel.org>, Kees Cook <kees@kernel.org>,
 Tony Luck <tony.luck@intel.com>, "Guilherme G. Piccoli"
 <gpiccoli@igalia.com>, Richard Cochran <richardcochran@gmail.com>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Yixun Lan <dlan@kernel.org>, Troy Mitchell
 <troy.mitchell@linux.spacemit.com>, Miguel Ojeda <ojeda@kernel.org>,
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
 =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>,
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
 Danilo Krummrich <dakr@kernel.org>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot
 <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 Russell King <linux@armlinux.org.uk>,
 Samuel Holland <samuel.holland@sifive.com>, Chen Wang <chen.wang@linux.dev>,
 Inochi Amaoto <inochiama@gmail.com>, Gary Yang <gary.yang@cixtech.com>,
 Fugang Duan <fugang.duan@cixtech.com>,
 CIX Linux Kernel Upstream Group <cix-kernel-upstream@cixtech.com>,
 Kiryl Shutsemau <kas@kernel.org>, Rick Edgecombe
 <rick.p.edgecombe@intel.com>, Dave Hansen <dave.hansen@linux.intel.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>, Nick Terrell <terrelln@fb.com>,
 David Sterba <dsterba@suse.com>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>,
 Geert Uytterhoeven <geert+renesas@glider.be>,
 Magnus Damm <magnus.damm@gmail.com>, Heiko Stuebner <heiko@sntech.de>,
 Guo Ren <guoren@kernel.org>, Nathan Chancellor <nathan@kernel.org>,
 Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling
 <morbo@google.com>, Justin Stitt <justinstitt@google.com>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>, linux-security-module@vger.kernel.org,
 netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org,
 linux-mm@kvack.org, linux-riscv@lists.infradead.org,
 spacemit@lists.linux.dev, rust-for-linux@vger.kernel.org,
 sophgo@lists.linux.dev, x86@kernel.org, linux-coco@lists.linux.dev,
 kvm@vger.kernel.org, bpf@vger.kernel.org,
 linux-mediatek@lists.infradead.org, linux-renesas-soc@vger.kernel.org,
 linux-rockchip@lists.infradead.org, linux-csky@vger.kernel.org,
 llvm@lists.linux.dev, linux-media@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linaro-mm-sig@lists.linaro.org
References: <20261202032044.1705331-1-ericcurtin17@gmail.com>
 <aw_jWZ_swp33wzh7@gremlin>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <aw_jWZ_swp33wzh7@gremlin>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 5wnd8atnja447pbwmrfasz1a9um345y1
X-Rspam-User:
X-Rspamd-Queue-Id: 4084E40009
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796217378-32380
X-HE-Meta: U2FsdGVkX1+dL7xRoVrnQ5iJwBl1dBiBSXvdExGtMntzCiMe5oxwCijUhvsOiJ5FX56wXXjqKrrDU6d8qcDtRlwGRrG+r3YUNKz5wrZUWepiVNSf0riy8QIHDCctZLzXBpc8NlEVS9g3moB225cw58RITpNGsUBnc3loH/JJ+TGRc+1b3xB5slCKB7zw9z7YZzaVu05bVC7AAND8XRnAOPkMqNgYA4TPOf9ucvQWgebbMPbwtMNwDjKirCoubiCeVSM5n0op2xQKqYtd/Nw7J1aq4nRv4m4Tkt4Yg9h+0ds1A7biZ+QChMIeoBso0ACFRDd78M4twwQqrh+cYJBYjEpnRuKIuKiHgKqoffXsyHPdYbKxaFvb+isL7LlF8Kb1KfhQwcFkCAgZ+D5Jw02ZzsbN2ThpNGa1rjjtx4uhxGdsMPu5Br+5uJyx0Ax0d9SqDu2VFM2fo/r99IOtusen+PsWBbPOlwW8M9+pmK/HpRBQQvMHOniafLG0IydWrsr7oRLreqk01U9/IBdVCouy3S9BTQznptSG4Xr2KJiYV0txMnCEOePdEHvCQQG9nRwH2IbaPGUrDfQxNoZFHW/HXTwR2N5WY93jCfkt4FSYpbtKQI29vwBiczl3jQwjldZlDgEUr70BWYk7nXHyId2YRdXezx8MoO2E1cjQ4LMg9HlNIrxTGXgV5l9ckXLzLsz0QbUcsEbyPq6/35L/s5avdGcEQhOmhc8q3XaeM3judyY/JJOogdY0tYqPoSGYd0MATUpnRDCF3KRn33zoqWvViipnStn+F9MjGFOqlkr0lSCr2Sw4CiSm8qS/00I8LgQvO3fsqt8Xvk+bFyfvAG9Z83WZDUjUzsxrFf78fNCW8BJHC8fjNkpuLG1dMjdNxAuLd3SaNq7/qC9rX+bPs+Z4ZrOJOBzdSKcX7Clvw9jha/i2wLMzcNiXMAZpkr8p6vxK4en+yx1+15MWRQg2KdQ
 kZ3l71pA
 fmZmgXw55570Fp9cQbf3FA6eVfsltiy0YA6uEspn52bL/8KVDFFM5zA8qLmcqxkmijjPc3NLW3Maf3WsbNsw7cxB47nZ8r+2jFqr7TwcUMGk5A3MOp1LORDFCu2iFwhpDeQYbwb6flmfpZr4sp/9eiCBYjItLKK1ghCBElfYajdZjawpk+AWq4eHBOD7y4FfXRIBDiRkfih4JI8hBEP8Rdgi9UufYshj9S8Db1XHIuDBosW6kQzo8sjhxAWYiYvl0Oc3y1rClX46uGSTRFBYcESk7a2Ukecb4ZjkrtCA//PX8/dsU8kX2oqQdQyME9YIZzKYC3QAhlFf0Rz6SftjYFy++AVvZaGuQNrQWUJeENxlCJY0ibJhq8243EntnHLRUSX0T+g8l/xcNqBPEk+4ySYjGljj2dZOYoK/18IU19wLUZbxoEXCuw8yCR8gIh2kjTHc08F+yNGdYQBYyV+GXeiTPxK2f1PRG5FaqgHMu0KmR2gDat8o8UIc8BEPZZZMhnbBMW7nEXD5hKXfz1/A980ovy/0+u8wRbC76JluPdR9ocd7vmQRXX+mFczk34+Rbl4PmqkD+1hawnnkb5kC6tjtRJoCXxfWt8Wra
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> >>
>>  .clang-format                                 |    807 +
> 
> <... 12 MiB of text ...>
> 

Lol, Thundbird froze trying to reply to the original message. Not sure what went
wrong here.

Congrats Eric, you are the first person (agent?) to crash my mail client with AI
schlop.

-- 
Cheers,

David

