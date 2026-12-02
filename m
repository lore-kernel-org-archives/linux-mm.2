Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BAFB4606A32A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 14:20:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L749KHoS
Received: by kanga.kvack.org (Postfix)
	id E3ABD6B05C0; Wed,  2 Dec 2026 09:20:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E11EE6B05CC; Wed,  2 Dec 2026 09:20:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D4F7A6B05E1; Wed,  2 Dec 2026 09:20:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B787B6B05C0
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:20:45 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id C08D380328
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:20:44 +0000 (UTC)
X-FDA: 85499254008.25.4103946
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id 1B92C1C000C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:20:42 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=L749KHoS;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796221243;
	b=dsnsdAmyMLv8owobSdZJC+sXojvE3665UzfW7W5523aB7mRb+5St1fnuNzdW7Qyp8Emasd
	xMrqeIt+5+kxT/l8FMckXdipOxmaYRkt23Y2y//e+cMPFX57OYtBLwGgnnnh3c+bwRbLMp
	xfRRWJKo8jyU9N4tD9MnKzxwuJXcjjA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796221243;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=K8gWjOHAJgKmos0r3nUQYaw7/zsEMthr5GdvdDiGaEg=;
	b=M1mrCOIPkJuiNHi9PgZS37LpPSyW5SwaJRri5AxzHHqzAf3oAkEVJolJVGm8F8HzijZrwA
	kAwSnz+5qSLN/P5wY+Z4GoR3lRs31iv6iCst7JI7LfZhskb0w32OT1Dao/cXBoV0gG9C7t
	ayjdqLeWSzfC8HRefO6kPVNUwCTwuDE=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=L749KHoS;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5662244118;
	Wed,  2 Dec 2026 14:20:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EA821F0089F;
	Wed,  2 Dec 2026 14:20:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796221242;
	bh=K8gWjOHAJgKmos0r3nUQYaw7/zsEMthr5GdvdDiGaEg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=L749KHoSNefoHp3zNzAIRUxUkKQIHDYMfWz+BQREqNkyUuAIvLM+VAJX0zzpXAaOF
	 pK8YoP+jHBmwcQeaXPAeI0sFSHefEYjgToS8BrHHPMJEoSwpX38CgPCBmsTaEJ4J0k
	 qfW7XOrI7jV4mB5hlLnGNJ/K+P9A7txFD+HD6hX+34hSRi4FDRpgKXKSp+aTcOUHwA
	 j6GT6T/7o5plAZ/6Vp0htBLKbHPsygrsn9wNwvdZw2/roMM6+oEABk+eRALlo/seFH
	 sK0jCYDR3onXcAUEFl84g9FKCDhTki3KR0M2q0XpPQSWpIO/2CZTh770ppngji2wmM
	 s4JuVcyM9TUnw==
Date: Wed, 2 Dec 2026 14:20:20 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Eric Curtin <eric.curtin@docker.com>
Cc: Eric Curtin <ericcurtin17@gmail.com>, linux-kernel@vger.kernel.org, 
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
Message-ID: <axAo7QTXweUmrJry@gremlin>
References: <20261202032044.1705331-1-ericcurtin17@gmail.com>
 <aw_jWZ_swp33wzh7@gremlin>
 <CAPGL-ufCmU_qk=NQqU9irGg1oLvLbexCKcQt5ME1cXihxKCEhQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAPGL-ufCmU_qk=NQqU9irGg1oLvLbexCKcQt5ME1cXihxKCEhQ@mail.gmail.com>
X-Stat-Signature: 165c8ttawzpz684n1jmcyqqsgyxrubmy
X-Rspam-User:
X-Rspamd-Queue-Id: 1B92C1C000C
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1796221242-71760
X-HE-Meta: U2FsdGVkX1+4uCsQr4kVIeY393yW2mebltja341zLPTwbJBqKW9ihCxSuRhrgWvgDAZ80cTuoZkmHooUg8ZmOA8ZjLuOly0oph7Lj9Vp2oND437Ttk+PXG6QgWc5EZAE31MU9N8nzDqjCJ28E5UJ8J0nr097lhmehiuX27u25ImHI2l3ZkB6Lmj48S83o/E0e/DeIOY9+0r++EGRPId1Gs+OExGm1loK4MrpjHTmcChJQuI1zFQZAeomHGZ/wS5Q3Sg6EWygJKrjB6isC629NVknqFIkupTX0YwrF5HP2D8MhZxAAVYg+2bEu+MF37qLUbTvtECKt5Xf8yy1u5MH5/rTEACLe3Ukar7J5ZcIReuxBzsUEDpEPJhjuoGcr9X0X4CL2F3uhPNPhpNhGES4xb94rNEdyRu1goCNl+eb0vJ6RGqB7gBHgxlP+6Nkh1+CPyHYqPBoHFprAM3NAypb/Kt39oYyytX9zsjPFlBBS4QGqW86JRXNC0slOiHLS4s2IcHGC4DtOWppNxm55Fw3Z0lpDZUFHGdzfLiO6uj03/pdgDWht2EQfngbjmoF6nhE5LMSwnmcyfT4vICvxHeblSWVgwbUcqmtPS1IQFBFDErHYdMWfnpT+k9QNuZyqEHY6lsqlok56Oo5C5FJWxeMmbbdyrsqCu52im72lWpXNrLDI+y2dAfGsgejr8cs5fi13S3eAK/howQoVXwp9562eSSreN6O2XAzRSdNp+6em6p1CdEdAxIbpK2OENStTw80WkmBgjHvf3MzsccWQ0KYejsWydjoayXglAgGOa9E9LtnNYSvPQjodnBSiYFVzF8HEaMfXXmCCrAayaN8m87zMsNWZWUGHNDfUt1C2O1Hk7w2PatPqbNgJgWIca6deIcs2zKEv6sQNpw7aMH4mZ+aYgwAN0vjyHGj5q0FAYWAKHc/YxrjNU29CGSKO2778AA5sY5QNBkSZR5xnyHLqfv
 8RAULJoR
 bDmPIYreiB3ojdAFQNEXgPZ/FNNIdOXImQTqXQKvh9C2Dx+r8mLNIU7dEqD8Kb73dfVr2BW6rgXWqnjWqeqGnaQyOb/hN1Gu0VhqUbQIz/PMfFIxvuOD/nHkEgefXmhglwurBHA8JWNW93++IUKHof4IU7BSSryWklVFmytka6rOjNPJ4QADV+/z+JI+fjbdyOkB86Gc/pDyXja2hY8ZfIozW9wwrn+J3IkxqcZ0ISc9oFr+PuTAjq4/15WGTMSDQuqpEd+K87QPY1fngejazuz7a7CvgkkGn53kUj/NauPgtqna2Of95RPbafF1RnM1KaIqKwZfP1j1hd5unQkO4lIWjWgj9PfEy5g6HxbVPJX1vMRkJk1TF7issAVra/COkA9q2890Oz7yATffGUARfilv1E/nq5CtIAoDlYfH/LZJsotPqr6T19sUYhjUEF9T9h3H9vnASrsXBmGDxNKP4940LX4JZOyStisK81UwnCZYbKtYOzFTF6kAfhwg8TI3k18ADQfdPwJ7cr3VvMcjyi/NFD79+qnxB97eLrqG0UODa8MAkxdji55hoKn2LpTe+o0AE5LjHHyjSnjLADFfGOHLOAyktKt94iAv5EVwZqDuFE5TuEQpIKalF6K9XJ0QNKdktcWHrXbkp1B8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Nacked-by: Lorenzo Stoakes <ljs@kernel.org>

--
Cheers, Lorenzo

