Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 94704606A323
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 13:44:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=PpuQ1jIt
Received: by kanga.kvack.org (Postfix)
	id B77066B060A; Wed,  2 Dec 2026 08:44:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B4F176B060B; Wed,  2 Dec 2026 08:44:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A3D3F6B060C; Wed,  2 Dec 2026 08:44:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 282746B060A
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:44:24 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id BBA88140321
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:44:23 +0000 (UTC)
X-FDA: 85499162406.29.4491EC1
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	by imf24.hostedemail.com (Postfix) with ESMTP id A5068180007
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:44:21 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=docker.com header.s=google header.b=PpuQ1jIt;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=quarantine) header.from=docker.com;
	spf=pass (imf24.hostedemail.com: domain of eric.curtin@docker.com designates 209.85.222.180 as permitted sender) smtp.mailfrom=eric.curtin@docker.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796219061;
	b=nXrMrB+rzCvM5nI2B39gnrlQs/0Bmf8b/zceWqkZN0RBE4Rm2miYDmRAbq6W0ZL4PxZsSA
	AIiU3dJKkiodxwOBxkg7056Exvyh73OOeBgtjjrxU/j/ySb8QkAZlksZyAXR+JC2neNt05
	2GwHewPkYcJBt1nWEr3gRLmV1tsb7K0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796219061;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jnSrDgCRV3lYubmrhYN3FV6KS98GfF/SCo3oBE7GHLI=;
	b=CKqwlsjAcxUhE7MFGOZhwMIGzPn1Ev7qt3NZKRfU6CLxT1E41SdysDZCDMalzyA3y6tP8i
	OSZryYwSyZnUlIIiItQf+ZvXjvAxPDbQ/QHYhFX+UrIkp3hRDL2hpCvI/CgHKt83AwCAvU
	/EwVy/UooxjlhVwboG+kzfkRuPQE+v0=
ARC-Authentication-Results: i=2;
	imf24.hostedemail.com;
	dkim=pass header.d=docker.com header.s=google header.b=PpuQ1jIt;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=quarantine) header.from=docker.com;
	spf=pass (imf24.hostedemail.com: domain of eric.curtin@docker.com designates 209.85.222.180 as permitted sender) smtp.mailfrom=eric.curtin@docker.com
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-9496473b511so1541268585a.0
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 05:44:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796219060; cv=none;
        d=google.com; s=arc-20260327;
        b=sLejI5x1by35Wc88i1XyexDmO6cUTQH4DBbUzTxcUMOhzV8WpW8GkCTrrvsCDT2CNK
         4YolXZhW5E/SaRR1sdWcekwItkbRMC5sGPR2nDWAkCR9mV1qhlL1kUD8ahlpR3tkBoLv
         WnwAtZ52gM7ghur7+SgJ0+sy7KJEPb60dBN+1iJrawKn7O+bCdcK1z++62XMJDmNpVGp
         LmJLnO63tNG1yKoHfYq51DnAodc/KZiVF2wLPWzEgn9KfOYo89Z7GztP4wSBKCyiuJCZ
         GcWIYBdNdgNhY/Z5eluE98Jcfq5sX1OJGaERZraMxE3vi5n2wTLVNQbI+FtDsQqnvE50
         RTEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jnSrDgCRV3lYubmrhYN3FV6KS98GfF/SCo3oBE7GHLI=;
        fh=PnFZOvodO/EpP8g8LCMSMTVeo0ZpJWR0qZ8/IekXu1M=;
        b=Q8oUf/NgrzWLxrYmk0/Bio+TTEEZwLEOwUC/+R5UaEnz61TQVOkK7F6/gGFPC0/6Vw
         1W6Hc7acb6+Gf93tJbTKksOI/d1mSglx5uNcoQDlVvh9C41PYz6c9I51MX11ePmTw9Xq
         6gyMmykPZzgQhfsgPNCMwEta0spUff9dbwp8HUioqrs6zZQYQhwC3wyD9XKIEzjtdxi+
         mfwyskK5rMBYVgR7wFVyZFNcbdejiqbaYqgyBM/K3McE9/o8SiF3GQjPOvLzAinWLugX
         oDYxaV1LjE6mrty8bsPPQyS3T97+2kef1xNnW87url9ad02qpyOCIqNiVOoopmXVMtGP
         5Otg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=docker.com; s=google; t=1796219060; x=1796823860; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jnSrDgCRV3lYubmrhYN3FV6KS98GfF/SCo3oBE7GHLI=;
        b=PpuQ1jItqUcWcRi2M0cxb56dMIfwzRCsf08hQVRNsQ29nqcaGyYYUXNkhxl0WUTIpd
         fQtq2fFexIwI/gV4lz88mKv5SfiT8EipC2rdQmx4GibOMY/CkWCoBSlSPoQnWYwaFayr
         gF5w9kGi4FhlSKueDS3xfWvKFxp0tcHtlAHEGm5Dv9Agza6zaT7EXEv9DVwD7mLvmke6
         u4zj/BKJ94KTZcNpFgiX87Z0bYupBsfUQgvItMN+qRaEPfkLw3Eq/e0K9oG04uFRwaC1
         D+KkIGTrjdUm+ro9weCgkwN/QnQingM+4VhEh/K/1hF1xX5VYxLVMNE60oVnqe1x2tTh
         5kGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796219060; x=1796823860;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jnSrDgCRV3lYubmrhYN3FV6KS98GfF/SCo3oBE7GHLI=;
        b=OdcXxahu29HvyxkTXEwFcse3eG/hLUdI6ZcfSFQn2d2R0ikcnU3yB9iYA7GAnhs+0Z
         rKAm8EoprVA8IHvWp8KPxHDyoJ599GFwId4LrjIlIsvKKp5cEA0co8pUCXZgle1XvT3e
         Lp6MEAtChu2FsO+FHduAa+aQ8BPDQCVDkW3D6tVzLFqj6BP2JJEH1V4aOZxpvChPhE45
         uBzwxTFCZAc6QXRkznh/w25oKkuODUYi35dDgpGk5Sk+sVOJKUuhhDRvZSpkMh87P3M+
         cG4Jb33jQwkxSoUPBTDJGKq2j+TNd0ntQdOkqbLmGalKzqa8r/15LqcQ3A2zOBiZaHVd
         IAmg==
X-Forwarded-Encrypted: i=1; AL+hErHhw9ml+qjOxvYNiniFDowCyVtjl2xtMmZKRZK8ds8FVFrJSLOzGF/1e9Pj56rOwRIdxHzSgN4fxw==@kvack.org
X-Gm-Message-State: APuU4Z91PjSzZYU2Rf85HykPLceSCZ0WaW21YY/Ibk0sk8tpxL+w4unV
	5iu+DZ1eRDt/wkWkODO3q77vFY8FHxm1erxGNmUmnRUJePCdy0OhM1UQ5/FLaWVe+wb2lw0AgWV
	oWpCvE8X/Z/CNUhvFzMHrpVm7a3WbDsPME+EoJOHCJQ==
X-Gm-Gg: AZFdTZfOc8ebjdge1e2ahSwVF6SP06M43dhkG8PlSnEAd8PH+TjqZB5Z18CHsUqeMop
	NiO+wsJcKsRLXrlnCs5XGVgq6HoiKNqFa5TXYm6osvAVKyVfN4gEEtRZtHoEh2IKYyJWwP8eExQ
	zd1fUOzVJhmse6p5Q4wZXq5/2dHK+q7PPHBpFB1cUzU1I452KjoWbi6wRpshhmeKVKH9DpXNgcA
	YDufDf9mywpHuSUtbVWpIyWy1WLYMpr7DBIreyW9RA5+m4VHnuAW9DWSWxVeOpIeu+CoySmm7vx
	Elz0xilkISMrZKzianIcGZ0Omx6UqEOkAQghCFuZdpXMa0JPg9gC5DNYTs+NNlUt9Ru5tbQzXok
	lDZpsxP0M0XhzpmTM2kBerk7Sal8uA5gGU3+joORNzYuEbmhKUF4Q3cDPXtR5Ybr4f7PhHQ==
X-Received: by 2002:a05:620a:1a09:b0:93f:22af:ccdc with SMTP id
 af79cd13be357-949b340223bmr7157805485a.4.1796219060398; Wed, 02 Dec 2026
 05:44:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202032044.1705331-1-ericcurtin17@gmail.com> <aw_jWZ_swp33wzh7@gremlin>
In-Reply-To: <aw_jWZ_swp33wzh7@gremlin>
From: Eric Curtin <eric.curtin@docker.com>
Date: Wed, 2 Dec 2026 13:44:09 +0000
X-Gm-Features: Aa3M54oSStCtf0fr_ZCIJRFm-L9c-4-7fpSwYr_5KTl-ubkqjftmQXy5q7qEtfU
Message-ID: <CAPGL-ufCmU_qk=NQqU9irGg1oLvLbexCKcQt5ME1cXihxKCEhQ@mail.gmail.com>
Subject: Re: [RFC PATCH v2 0/5] RDMA: Prepare for boot-time page size
 selection on arm64
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Eric Curtin <ericcurtin17@gmail.com>, linux-kernel@vger.kernel.org, 
	Ryan Roberts <ryan.roberts@arm.com>, linux-arm-kernel@lists.infradead.org, 
	=?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	Alexander Lobakin <aleksander.lobakin@intel.com>, Muchun Song <muchun.song@linux.dev>, 
	Mike Rapoport <rppt@kernel.org>, David Hildenbrand <david@kernel.org>, 
	Vladimir Oltean <vladimir.oltean@nxp.com>, Sabrina Dubroca <sd@queasysnail.net>, 
	Christian Brauner <brauner@kernel.org>, Kees Cook <kees@kernel.org>, Tony Luck <tony.luck@intel.com>, 
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>, Richard Cochran <richardcochran@gmail.com>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Yixun Lan <dlan@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Russell King <linux@armlinux.org.uk>, Samuel Holland <samuel.holland@sifive.com>, 
	Chen Wang <chen.wang@linux.dev>, Inochi Amaoto <inochiama@gmail.com>, 
	Gary Yang <gary.yang@cixtech.com>, Fugang Duan <fugang.duan@cixtech.com>, 
	CIX Linux Kernel Upstream Group <cix-kernel-upstream@cixtech.com>, Kiryl Shutsemau <kas@kernel.org>, 
	Rick Edgecombe <rick.p.edgecombe@intel.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>, 
	Stanislav Fomichev <sdf@fomichev.me>, Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Magnus Damm <magnus.damm@gmail.com>, 
	Heiko Stuebner <heiko@sntech.de>, Guo Ren <guoren@kernel.org>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Sumit Semwal <sumit.semwal@linaro.org>, =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Philipp Stanner <phasta@kernel.org>, linux-security-module@vger.kernel.org, 
	netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org, linux-mm@kvack.org, 
	linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, 
	rust-for-linux@vger.kernel.org, sophgo@lists.linux.dev, x86@kernel.org, 
	linux-coco@lists.linux.dev, kvm@vger.kernel.org, bpf@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, linux-renesas-soc@vger.kernel.org, 
	linux-rockchip@lists.infradead.org, linux-csky@vger.kernel.org, 
	llvm@lists.linux.dev, linux-media@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, linaro-mm-sig@lists.linaro.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: if9mqqyhze9uc4ebuhp8d4uhjfuexh1a
X-Rspam-User:
X-Rspamd-Queue-Id: A5068180007
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796219061-909852
X-HE-Meta: U2FsdGVkX1939ygsnq9NCeNG9OdkLWuVahG3gpW7fhkDEu4t/9xyqBYwiFibMoJG0VBHfVB8xaqb6mgU5+nC9toC+/jP5E+UTmUk2cmloURavmREo/Q0LZg+wlmU7EVggLZM91akKdiEe9CivsUKSH6ZUJjf2x6ynlsL12lwRoLvLqoPhBQi7gcjD9Lnri8hxD1Mm6PDBsEepTnIi6v6U8/PRHhz/G7qXqDMl5KF7+TVXBqnJz9biOHJlCx76qapb4N9VkYUQfVMM4a0wgN4T5pcuCBnrPZ2Mjx8bX9VlS06yv0GLUj1lM+hwHd7KL9ZByQoWmZ2xCa3qzmMrw356Y1mswRbTvUIJhim8D3IuxkKqokIwR41bK6V6VHmkn0VIlY6OSGrJw10e/Eb5pq/YAcVQuD1xQowKYNLIFt49zBphkliAHPuSO7lDrmc3ab8kFbiTmYr65w5NXZ7oGjajg5d+syl5//cWHudiawTCP7IarBp4pLNVjvp7jo9PQE+448bXLlsxYt27OSGJyshyYv3aIS9rHE6CAWi0mEIJiwczhSCJudfeEIRov2KjWRrXX87z9g5KcbAzb3IbdZ/buXAoUmqRjC4tcU0bCxxrGRb1y4vty+EJJEzw1EAR5d0ffApU7u9n6CzBLMBV6dPwa1styCQIL8eixSRQtf8Eg2xUN0nT+nMFakKHhA7xMGjPsPrbLIu1QER3xZO59+VbEoznZHWhGVv4IfpR6UG/q1uQN091Ug9/vXkG3Mq9mvQI2sp4X+GJkMA4BSA+TCRwFkCsuM1iI8J62H8EHSmp6d2hPkqsQ9qLDkaVA+TrZuj9GhhwTLgpZm6fq8RP1u+l18XT0pnFANHZoUyFMgFxYDsyx0YbqKBYzGYV9zqM7cyR7Da58JFRUcXkCG0SX5V+i0LbW3w9nfHiRjoNWarSLAO2brZuhuLbrHaYcry3mdTa8IXj0VTl9Y5C0LbbS6
 PY81Dv49
 Bc6ZghVO5BYGdt3baGFY3B8/o1Ikmcnu8tdvBB5iSNRnCwD6jneCB8Tw+Vz1PWaiqCEYo9Zka/zvz/4FlC/sDfcfZem1lBs3D+wrQEHFZjO8nrwNpRVPTtY3Vp9+gpd4WhHosDYIOrAs6avIE55xJ7Na7Ki/CvWv38+Ypdwat6DQteG+pm1FJUlU7NtPfWfYIe92uBCWZ5STD8WYNf0DFiOpaoDviQEMOuI5f5FO+zHbTli6ULHtPyI9O+RPgF7EWYI2Jd4GLX+hJSNtEP8BI9WzMZBjk0vopPzxVuZLYa6OLNL3SZwTWqgMvUR+EFMSHyhd/Ny550uhJrzggmUX6YS05YVa554qPGcgUBjwqbJFNDd7I/bNCcsiRQlKdJ63K/leVrJKnM+7bmgkIxHzlekE+PD2n1SKPXxhIe1gk0bY2Yf0wX6xZkaWfS8cTdJP+IKKyxoz+SYA9kBD2f68h3XVX0tddeOt+jPqlsE8nAiGLjoz/ne3XRT20vRTJQQCgIKDIOENCj/MxyeLCREOZ8g8A1vnBZFRwZuCkb8hQwLnhdlrhKbzWE/hWWZaPNUiGUKEOhWZGk9vASsXwZan4LMKWyOhJVV2s99qI7LPyAMo+3jXMXdc21RrjdMgJ9FFv4NJp1cGdtpdB9H4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 9:36=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.or=
g> wrote:
>
> Obviously NAK to this, and everything you're doing. Stop.
>
> On Wed, Dec 02, 2026 at 03:17:36AM +0000, Eric Curtin wrote:
> > From: Eric Curtin <eric.curtin@docker.com>
> > The patches here convert RDMA drivers. They apply on top of the core se=
ries
> > [1], whose patch 1 adds PAGE_SIZE_MIN/MAX, and are otherwise independen=
t
>
> The 'core series' is you taking somebody's previously submitted work, fee=
ding it
> into an LLM and putting your name on it.

Could we avoid telling fibs please? The previous work is attributed
for, one of the
places is literally one line under where you left this comment? The
previous work, is
also 2 years old. At some point it should be ok for someone to pick up
and continue
working on a feature. We can safely assume I think, the intent for the
original work
was to iterate on it and get it into a mergeable state.

I'm hoping to first iterate on the original patchset from yesterday,
pausing this one.

>
> > of each other. Patches authored by Ryan Roberts come from his v1 [2],
> > updated for v7.4-rc5. The full tree is at:
> >   https://github.com/ericcurtin/linux/tree/boot-time-page-size-v2
> >
> > Testing: allmodconfig with the option enabled builds cleanly on arm64
> > with all of these applied, and the defconfig kernel boots to userspace
> > with 4K, 16K and 64K pages under QEMU/KVM (details in [1]). The code in
> > this series is not otherwise exercised on hardware.
> >
> > Tool use: these conversions were prepared with an LLM coding assistant
> > (opencode with Claude Sonnet), driven by build errors and followed by a=
n
>
> Sonnet... *shakes head*.
>
> > automated review pass. I have not hand-audited every patch, so please
> > review with that in mind and tell me where you would prefer a different
> > approach for your subsystem.
>
> "Please donate your actual human time to stuff I got an LLM to do and do =
not
> understand."
>
> >
> >  .clang-format                                 |    807 +
>
> <... 12 MiB of text ...>
>
> Sigh.
>
> Please stop with this, you clearly haven't a clue what you're doing and w=
e're
> not interested in your faulty AI slop, thanks.
>
> --
> Cheers, Lorenzo

