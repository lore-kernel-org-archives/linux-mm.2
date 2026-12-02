Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 912F5606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:36:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JoERje+y
Received: by kanga.kvack.org (Postfix)
	id AF6906B0609; Wed,  2 Dec 2026 04:36:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AA6C96B062E; Wed,  2 Dec 2026 04:36:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 996376B060A; Wed,  2 Dec 2026 04:36:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 606DE6B05B6
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:36:41 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id B0DAC1A021D
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:36:39 +0000 (UTC)
X-FDA: 85498538118.05.11F19D1
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id 10E1B40006
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:36:37 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JoERje+y;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796204198;
	b=nDJHAwWvy5D+BN5s5VlxBwHw0bnYk8vPcmYo2VTXIB67gbye/bvp3Z0HVgXtxui/euwYLp
	j656nnFX8g33zpzpmKeeY5wKbO0kEYIxQBBPJc6dmvCbT2aafxZJPPMRWytjydpxrT5a8X
	FeYLnDSTHC6U4lOztDtRnhsOkDDGJ+s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796204198;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LhNJFpWwAdXm/errFeDgg9cOrjom3dxTrp+F4Gj82Jg=;
	b=EFgcLCdw7wcQE716gdBRTn457gWaBrEFDuRa0awk0OCL0P5/XiVOiMWIbRU38AQcGshbhX
	QjuGv42HfBa0AGZntgS0VPOEbTmI2l6bdR5Q7kPXWHEUsBodixuN2Z9dO2uzUkOdSY6YK3
	f+M/W+mkHSQ6o4nYHG7xO++J9HEqAeQ=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JoERje+y;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 46D7B402FD;
	Wed,  2 Dec 2026 09:36:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 883151F0089C;
	Wed,  2 Dec 2026 09:36:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796204196;
	bh=LhNJFpWwAdXm/errFeDgg9cOrjom3dxTrp+F4Gj82Jg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JoERje+yJEVAP7daT6AJUw3y4IFcWZwYpvm5V6ajCYbgnMfNqsr9SdaWMCoF2cJTC
	 6aQsu0V22p9q8gwJOGXDSOFCEWzzBiZHrdd/l5eI0+hDML4WcHmuCZeCKedXaUzy8K
	 RQA625Gujj1PSTEo0ypZHy04T1z4RCIFIu70W5IhDSRW3AHtlDSbbjYPoVCQUtz6OS
	 pNwj77C0179xHrPKve6asVHkivqpPK/l+hHirM0j6/Q2VD+LuT1Cgq43ml7flBbJLd
	 kbQgESzoabUIR7GVPg/9RXLY43NleZe+JkyzfSe8Dejkdv4DBFd+Vvf8DWi8VcZz/I
	 6d/rJhburgGMw==
Date: Wed, 2 Dec 2026 09:36:19 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Eric Curtin <ericcurtin17@gmail.com>
Cc: linux-kernel@vger.kernel.org, Eric Curtin <eric.curtin@docker.com>, 
	Ryan Roberts <ryan.roberts@arm.com>, linux-arm-kernel@lists.infradead.org, 
	=?utf-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, =?utf-8?Q?G=C3=BCnther?= Noack <gnoack@google.com>, 
	Alexander Lobakin <aleksander.lobakin@intel.com>, Muchun Song <muchun.song@linux.dev>, 
	Mike Rapoport <rppt@kernel.org>, David Hildenbrand <david@kernel.org>, 
	Vladimir Oltean <vladimir.oltean@nxp.com>, Sabrina Dubroca <sd@queasysnail.net>, 
	Christian Brauner <brauner@kernel.org>, Kees Cook <kees@kernel.org>, Tony Luck <tony.luck@intel.com>, 
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>, Richard Cochran <richardcochran@gmail.com>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, Yixun Lan <dlan@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?utf-8?B?QmrDtnJu?= Roy Baron <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	Onur =?utf-8?B?w5Z6a2Fu?= <work@onurozkan.dev>, Russell King <linux@armlinux.org.uk>, 
	Samuel Holland <samuel.holland@sifive.com>, Chen Wang <chen.wang@linux.dev>, 
	Inochi Amaoto <inochiama@gmail.com>, Gary Yang <gary.yang@cixtech.com>, 
	Fugang Duan <fugang.duan@cixtech.com>, 
	CIX Linux Kernel Upstream Group <cix-kernel-upstream@cixtech.com>, Kiryl Shutsemau <kas@kernel.org>, 
	Rick Edgecombe <rick.p.edgecombe@intel.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>, 
	Stanislav Fomichev <sdf@fomichev.me>, Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Jacky Huang <ychuang3@nuvoton.com>, 
	Shan-Chun Hung <schung@nuvoton.com>, Geert Uytterhoeven <geert+renesas@glider.be>, 
	Magnus Damm <magnus.damm@gmail.com>, Heiko Stuebner <heiko@sntech.de>, Guo Ren <guoren@kernel.org>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Sumit Semwal <sumit.semwal@linaro.org>, Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>, 
	Philipp Stanner <phasta@kernel.org>, linux-security-module@vger.kernel.org, netdev@vger.kernel.org, 
	intel-wired-lan@lists.osuosl.org, linux-mm@kvack.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, rust-for-linux@vger.kernel.org, sophgo@lists.linux.dev, 
	x86@kernel.org, linux-coco@lists.linux.dev, kvm@vger.kernel.org, 
	bpf@vger.kernel.org, linux-mediatek@lists.infradead.org, 
	linux-renesas-soc@vger.kernel.org, linux-rockchip@lists.infradead.org, linux-csky@vger.kernel.org, 
	llvm@lists.linux.dev, linux-media@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	linaro-mm-sig@lists.linaro.org
Subject: Re: [RFC PATCH v2 0/5] RDMA: Prepare for boot-time page size
 selection on arm64
Message-ID: <aw_jWZ_swp33wzh7@gremlin>
References: <20261202032044.1705331-1-ericcurtin17@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202032044.1705331-1-ericcurtin17@gmail.com>
X-Rspam-User:
X-Rspamd-Queue-Id: 10E1B40006
X-Stat-Signature: ge5xig9mix8rrehh9nqr41p7eafznu8p
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796204197-170538
X-HE-Meta: U2FsdGVkX18PBwi4rbW9tkPSeqxK+3nGvmQJDzGUJTBPkK1LfsOj5d2IBjUyfHpJAyOM2YWzGsu9z6NRDWbVIw9qrTfiU/c6DhbcQkge9lW0Yt3aiu6/rgXvFZNpcLepZF21mx8L0ls7dPrvqEMl87BPcA69PaRFMEu5wyTEkqkrmUJ/jxVxHeQtYHs8ko4oNCDysGemhThlQpsqgCya9XGAfpSKcjsCWFEUMug2FwqWNoZpt/14Nh23stCFIHQNIhvRbEi9/PkkzQbaGY6daiqE4RzxUZMKPmCgBTvHDlpDGLMEQE0Na2aumWt2+R1JnVn524u7+YKwPxNonf0G9rIvcfs5aXS/bRA9WdWV/G7YLrdtTum4xuAse5bCq67NBlH63McwI1ez4QITs0HF0AvAipt0hy+VuJEP4Dv/b93yeGy7UL7s5+Mn5uKGGIH8I/Z5JrEbLr6szGi1g2MQHwqe7wUHHprJ8Pd6/fHe4ETzQePTh9NFrgO5HVZerxBLO2Sb9DQvGSM9D2zmy+kRCyu/rWiN5MeY+46uxbsTuMasVCt4Er8i7sDI5mCOMDJJOOTiUr9S3oWS8ySWwE9PXeShitAl0zJH2XpXnkGYfLZNlmoTdkgJxIUVbQKvoFRC5YqmJ6kqANGWE7/oo0OUcPQzsA/M+2LMspEf12p1F6sojBhuDAlsMgnYTYeYoK/GhhquSSqA0mBhH9/EhHGlGIS8sS94LGOSN9/WwL5vdYAw5pVgSgVXinMM69/AJGAam80FBgvDbftUiW3CkjMUjbYsvXn2cZzFnoGzeORpdrGYz/H2PL2H7zImDKri4uNrSUhKi7GUmW5aUDR/1p2kIriB488Q5+/8CGzC3hARM+PRqhi5et3eohSOujj/uEm5EpssWN4wkzT8ja79mKkQmBqFfx7HNollgxilWJqWTqQvSQqm1RMEo2aRw+/tHf8ZDysxrpVDxBnGu2j4k+g
 +rwYnrQw
 j/tL9y1DjRTcVJ5V2nXp0NVYaBUwXGxanMloEOuKRsUOzqAhbwJ9h7y3fuwjdE2gpTkuUXROj+RkyQYteCzI2b2KowPNJzHNLzls22XPKa3GZrzva7i2Nm84AvOZuGcTN72324VAwiDYI/Qpb1t+zjJ4DcYDwTAUkJAEWuRA2pExo/kwOK4M7i9QM4bBVhkwICECxYjFL2BnuD58kIeOPGL8DH34Zp33S9rrO1y1vLZE6BjUUJNAehYohCw36xZJ5sq1OToZpSxYoGgqdR1CEkbuO51yhmIdsWfiNz6sfDmJyUIL19rjuO1RDiQadNITZiz1YmanrP9vWAx/fmodHxyvwprmMwtnnSstDKLkt0VVIiNpjZpigq+ogN67uhNp6AA38ppAsYFLCNvOGYpiLwEWzvhNuWmW/QVHHQWTWb2w3wuncKcshsfVpUgM6ji54lH97pMJrhK61ydvUkir5SX268hnb716J4InR92cUhCKJmOSUi5e8JTRYpVWOXj5sOw0FxZxhorZ9TEO0C4QoSkTpQHD4cphwqjSIQEwwWedruvcZzV2AdAjLc0suCdObMG/CrsYTAxElji0AFXECaeo3UPFz7+s5wx+cHHMYYLF8cCh7+nWk2dQrsc/6tpHVlY/A8xoPU6jdfJg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Obviously NAK to this, and everything you're doing. Stop.

On Wed, Dec 02, 2026 at 03:17:36AM +0000, Eric Curtin wrote:
> From: Eric Curtin <eric.curtin@docker.com>
> The patches here convert RDMA drivers. They apply on top of the core series
> [1], whose patch 1 adds PAGE_SIZE_MIN/MAX, and are otherwise independent

The 'core series' is you taking somebody's previously submitted work, feeding it
into an LLM and putting your name on it.

> of each other. Patches authored by Ryan Roberts come from his v1 [2],
> updated for v7.4-rc5. The full tree is at:
>   https://github.com/ericcurtin/linux/tree/boot-time-page-size-v2
>
> Testing: allmodconfig with the option enabled builds cleanly on arm64
> with all of these applied, and the defconfig kernel boots to userspace
> with 4K, 16K and 64K pages under QEMU/KVM (details in [1]). The code in
> this series is not otherwise exercised on hardware.
>
> Tool use: these conversions were prepared with an LLM coding assistant
> (opencode with Claude Sonnet), driven by build errors and followed by an

Sonnet... *shakes head*.

> automated review pass. I have not hand-audited every patch, so please
> review with that in mind and tell me where you would prefer a different
> approach for your subsystem.

"Please donate your actual human time to stuff I got an LLM to do and do not
understand."

>
>  .clang-format                                 |    807 +

<... 12 MiB of text ...>

Sigh.

Please stop with this, you clearly haven't a clue what you're doing and we're
not interested in your faulty AI slop, thanks.

--
Cheers, Lorenzo

