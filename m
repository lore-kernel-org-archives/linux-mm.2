Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 715D5606AC28
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 12:14:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oGSG9w7D
Received: by kanga.kvack.org (Postfix)
	id DBD8A6B05B6; Thu,  3 Dec 2026 07:14:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D6D4E6B05B7; Thu,  3 Dec 2026 07:14:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C36236B05B8; Thu,  3 Dec 2026 07:14:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4F6CA6B05B6
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 07:14:53 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id CB49EA81D3
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:14:52 +0000 (UTC)
X-FDA: 85502565624.13.48CF735
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id 3C3C74000B
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:14:51 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oGSG9w7D;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of leon@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=leon@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796300091;
	b=3pZoqja7iRZug77/9PrhKJbeOYUQY5Eay7KKInqylV9hTjGOY3e5NRgBKzWhUTiaBfop15
	gluA3tnzWBQt0yYdcbIlBgIz7rHQvECS+IJcYNLMUqnvb7Y+xyyzvtEpZ52+Xxw+4xJz0f
	+F8/cxuY2MhpGsMfj/p8xD0ikJzXdFE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796300091;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SKJQ25KgDLBcAyryyEWKt4HPXvdRs4rPO2oql4xB6pU=;
	b=4JQ2coCb9AIX0XCwoKwrUqIZqyla8On5sQtuJxuk3qayYJf77XvNwdBb9Hp6fbJqKek+Fi
	taMgMOxjVJofz50+/jNdG82bPq/NaB9OAxlz8s8dnz068b0Hh8ACKrXKD+AvXhPfVnC6zI
	9exmOGqWdbz8aLd8esLTNBPQzyIja8U=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oGSG9w7D;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of leon@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=leon@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 93243626A0;
	Thu,  3 Dec 2026 12:14:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C867C1F00899;
	Thu,  3 Dec 2026 12:14:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796300090;
	bh=SKJQ25KgDLBcAyryyEWKt4HPXvdRs4rPO2oql4xB6pU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oGSG9w7D+iHWFb62p4+tsbB7+//alskas6yMUxYhO9yNwB1518jN0Ip80rstTs01L
	 YppfoHT4s8dNT9aJ4jzw2Ilyc6Z60mXHTnhs8KxzaIfJc9C8qY0c9f1IuojkA/r8Rm
	 9IfXrmXposY6Xc1CWVCoQkqxeWQfnhmyxVwS1Sb0/TExXe40BQxpt8Uqn799+c//C/
	 mGEYliORk1wWLkDCDtjKIuuPfAabkScJK8mA9ErAryXiwidhgQYnFek6V08l5l38Zl
	 rEfVFCe2uh2JuY+0duQKjwIkXQ5nb2tf6CuIVyn1n8wNpDfzr0c5At290bWvMwQ+i1
	 O+ezW6p9n3vFg==
Date: Thu, 3 Dec 2026 14:14:45 +0200
From: Leon Romanovsky <leon@kernel.org>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Eric Curtin <eric.curtin@docker.com>,
	Eric Curtin <ericcurtin17@gmail.com>, linux-kernel@vger.kernel.org,
	Ryan Roberts <ryan.roberts@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	=?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>,
	=?iso-8859-1?Q?G=FCnther?= Noack <gnoack@google.com>,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	Muchun Song <muchun.song@linux.dev>,
	Mike Rapoport <rppt@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	Sabrina Dubroca <sd@queasysnail.net>,
	Christian Brauner <brauner@kernel.org>, Kees Cook <kees@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>,
	Richard Cochran <richardcochran@gmail.com>,
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Yixun Lan <dlan@kernel.org>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
	Russell King <linux@armlinux.org.uk>,
	Samuel Holland <samuel.holland@sifive.com>,
	Chen Wang <chen.wang@linux.dev>,
	Inochi Amaoto <inochiama@gmail.com>,
	Gary Yang <gary.yang@cixtech.com>,
	Fugang Duan <fugang.duan@cixtech.com>,
	CIX Linux Kernel Upstream Group <cix-kernel-upstream@cixtech.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	Heiko Stuebner <heiko@sntech.de>, Guo Ren <guoren@kernel.org>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	linux-security-module@vger.kernel.org, netdev@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org, linux-mm@kvack.org,
	linux-riscv@lists.infradead.org, spacemit@lists.linux.dev,
	rust-for-linux@vger.kernel.org, sophgo@lists.linux.dev,
	x86@kernel.org, linux-coco@lists.linux.dev, kvm@vger.kernel.org,
	bpf@vger.kernel.org, linux-mediatek@lists.infradead.org,
	linux-renesas-soc@vger.kernel.org,
	linux-rockchip@lists.infradead.org, linux-csky@vger.kernel.org,
	llvm@lists.linux.dev, linux-media@vger.kernel.org,
	dri-devel@lists.freedesktop.org, linaro-mm-sig@lists.linaro.org
Subject: Re: [RFC PATCH v2 0/5] RDMA: Prepare for boot-time page size
 selection on arm64
Message-ID: <20261203121445.GQ31440@unreal>
References: <20261202032044.1705331-1-ericcurtin17@gmail.com>
 <aw_jWZ_swp33wzh7@gremlin>
 <CAPGL-ufCmU_qk=NQqU9irGg1oLvLbexCKcQt5ME1cXihxKCEhQ@mail.gmail.com>
 <axAo7QTXweUmrJry@gremlin>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axAo7QTXweUmrJry@gremlin>
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 3C3C74000B
X-Rspam-User:
X-Stat-Signature: p6eh87enqhkej8fonn7mt9b1mgmem81w
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1796300091-167506
X-HE-Meta: U2FsdGVkX1/ybrutclf6I/hFntClCg/rIJWCsk8UdG9hDP1bKATcLPPbQp0HrI726jbsJO8rxKNmt6HhoyH2ZQXaEVfGIV1E9/30yyZeJ/0mocxidYOT9WWcE4IvBJ763rdJj77hIoUBAuVQ0TbIUk2jKlSGSBecvvNpn3hm3h4+xfiiSICLk8SeHi/k74WyPkToLi9VvXizVRTR4w6cj/1PkRaY5WUV9FX3zPQZNTIrJLVZTBiBzL78Sifdl/hK6qQhjA1hAZFw11I9DPKeUzgmopmY9pwA4GMUBcwt18onZCf8w4iJJkn7w0W5j6mY0C5LXIoTyld8+g84DaGOxaBB3E2Ibxova1HFQorYbxf+fVsu0xYJqKP8jaMegetklmUbZUnPJtpHOAyacJfRJrWZQO5IuJD/HVPyMiZaLuYU4ustYPlrc/z3WkgmYa1gxT5nvI1BA7+wC/+vqGIuHsgSZ/LnOzQ5TSmLTimw1f7ZIk0gJdr1VpRcQok7XTJ8oYqqnrV0Kuzc8gflk9IT61xFrwV3HeL5BTshSlWNthnIReW9SePuiSh+ZrY0aQx8FWxs4DR/tSKemjtYSs/vbx5yNKVAUhl+BTVxU4w6gDdt0jTCVLwSZ6B8ReGil+CKOUZIdQYT/QVo1BkLdCyX4uEKg79d2PjXhipfoJ3vANmCyvSiwmcS61A3gelwVCtXQHKlD91TOgnuapDHp895h9tkRKZ/2pBtFEyzeK21U3g9MsqcuWF5PDXdMqDMpoJuszxTzZTLH+UG/ycqUoHvH9ca76OwAxcRxn30hlRx5w/KYSxxo+liZfiQjASZqvMi+D7qpx9pgRRdS6YhYceQSB3UxFV0SLSNAcuzFmiA9Kw28vo5nmYmegE2NJ3FLXE4LHkKNTt7YmtTTBqj2OIq5eJ8T/+IusY2tw39igxAmQ6WKBjyW9+A4+fx9ciFreLuJ/Vg64c4+Qmt0kzGvmz
 YRL1fmin
 xWTN3s7ttP9SZEAitwB/t2FPqNNz/SS/irBwc1JQDgVDXEIRWCd4YfgGO7+Qctm0usB0cmMHA1JhR5DMxZGkexv7fDcLAqM4d/+BgzM+F4FeC1LCABTo4KlZiV/igZbGnBy+Gce0t1ILxEO88U7LHRDKr2+2ziwpRax9RvMzlPIEjBaFL1eEGrKsyc9HsdepA3jOn8Z3tkPmdyIQCR7GUjxswOBy2qYUHcbadOpV1FRuyP8HTCbdklnK7zdF7WLNqXpcIZoMvXPiO4Yeq2mveE4lN+jwOfwjbBsqShuNr+p+GH+ILzWUOBs7CEFIdGZuL9ZAXD8A54s002FQN1iu9Xxyak7NFKeMRCXTi273nk83XQXpNQ8dlzipMY2dfX5s10sTANiLpCCeMa+4CXTUhI/iOw0sqTNEeoXL3C6t6B5TvC4uZdU6onq9EUsSvjFD+hDdP/MBT3rQDlZHgH7srobh9ZWAfmrlv2SO7rwulGPHAopGvPzkRwO4vt6gGzCQVXOvfcTnDwX+/LZxZHU2cffyvrE23jsiaH1flEiCdvnAner2b4hI8k1ixWn+ejET+ckDSIBcxDB/l6Ddu1Iw6rHSc0Ir0WgNhj8wqdyxnuLlbRW7VWb418Ia0lR5S9aScDRYY
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 02:20:20PM +0000, Lorenzo Stoakes (ARM) wrote:
> Nacked-by: Lorenzo Stoakes <ljs@kernel.org>

I didn't expect anything else after that "<... 12 MiB of text ...>" line.

Thanks

> 
> --
> Cheers, Lorenzo
> 

