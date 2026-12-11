Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 73611606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 16:47:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ijA/geTc
Received: by kanga.kvack.org (Postfix)
	id 7D1A26B05B2; Fri, 11 Dec 2026 11:47:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7A9536B05B3; Fri, 11 Dec 2026 11:47:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6BEC86B05B4; Fri, 11 Dec 2026 11:47:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id D3D8A6B05B2
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:47:37 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 4CA7FC0AC5
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:47:37 +0000 (UTC)
X-FDA: 85532283354.19.AC6881F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id 656AE1C0004
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:47:35 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="ijA/geTc";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797007655;
	b=hDmoYpF+CyzZED5O4iGGa2hazoOB7xVjo7Tu3+20nv6ZHHwKAkCX28EiSMHfPkR2BOTJRp
	43JHREhHgNGDKyoloq0wyd5pG/1+NtQPAClvcXZydnA+cEBagzeuAfeoFThKIgIr9THhUK
	ySOAm0BNnmsaOaXKrXpyxqHSjzhDNeQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797007655;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6GqKqrLZD1q2e2k1veNkylEaV5likxPF4Bwj9k5v4Wg=;
	b=XfMQGDPUD2uvIFaTOJM3eMEyuPtrr97Y95cG9Oz/B1uwxtmFnIl+Y4nuY12Sv6xiB4EOU1
	UjTf78cLZA8lnhC72/ow9JAwGcLMJc65/G453g5t6jeG3WHZ91QDS91D6qtjZ6y02naO9p
	40OKnq0Jliq0Vx+EZmU9N8BuNjvsL3k=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="ijA/geTc";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id ABC6843AE3
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:47:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CC231F01573
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:47:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007654;
	bh=6GqKqrLZD1q2e2k1veNkylEaV5likxPF4Bwj9k5v4Wg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ijA/geTcSkAz+PmNGl4h2LXLdtlaHZpR+seCM2alNT6kbzXDxxAb4hRePg+Bc/IYU
	 ZC/dmZnjk97s/8vqqCjH+jkuwo3IU5pIPPCeKByc9uHc7F0vL7CIWU5qVlGwyDYfrf
	 DQQHg+ljMmlg8eJw1kf42xqaf22JX+oyXXuxl1Y9OEGIr1USUVREgpMVjsKKzSbwBL
	 4dL32/rjTlDKXlAQr5Ni2hlnONWs9oAlfaVEPfM8oB7GVsRCioY1MrE8VgQo82qjqD
	 6+CK8o+uSqwuqBdc2bGrxLXz1Cjw12wgMyBfbmB+pT4MwX9aLlWaKUgP+CLJBpiCRR
	 3FuXQ9UI71LWA==
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c55ae474103so184811066b.3
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 08:47:34 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF9IWMJQBte0nsJag0xaIDMQ7LPfjtZA0Lu+qkiYJ8VgYZ9SnFeDmYKsCwQTwnNOg14XKG8GJP8tA==@kvack.org
X-Gm-Message-State: AB4q+uGpqTYG7X8F7hsoJjN3G2T9/+uLfbXoLLLNKNNCN9EtSOziUYHd
	wTwKEAVTrbyBWEJoodd94mjO/kUpsuRQUQ5eBI4lN2y0wY8t7gqzuPy8Y2vTxvxpk/lmQS6piYw
	SWDF6alF1K2GxAdiMtY08u3vf9FxA+K4=
X-Received: by 2002:a17:907:2d93:b0:c54:9fc0:dfdc with SMTP id
 a640c23a62f3a-c55d10de1a8mr235331966b.16.1797007653387; Fri, 11 Dec 2026
 08:47:33 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211072047.1868714-1-chenhongfeng0212@gmail.com> <CAO9r8zPKUAJWBE5QuaEx6RgxfPVLjSxOgF=uWigNBXFETp6M3g@mail.gmail.com>
In-Reply-To: <CAO9r8zPKUAJWBE5QuaEx6RgxfPVLjSxOgF=uWigNBXFETp6M3g@mail.gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Fri, 11 Dec 2026 08:47:21 -0800
X-Gmail-Original-Message-ID: <CAO9r8zPWVb9QGyca46mTyrUa7CgDR56cQup+WxX=hcQaM_e=aQ@mail.gmail.com>
X-Gm-Features: Aa3M54qw3yzgfjPRru0y40aUNnmpM38LZjWlPzNaLKoyoheicVHkpHZyHccgxT8
Message-ID: <CAO9r8zPWVb9QGyca46mTyrUa7CgDR56cQup+WxX=hcQaM_e=aQ@mail.gmail.com>
Subject: Re: [RFC PATCH 0/4] mm/zsmalloc, zram: free swapped-out slots in batches
To: Hongfeng Chen <chenhongfeng0212@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Barry Song <baohua@kernel.org>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Jens Axboe <axboe@kernel.dk>, 
	Johannes Weiner <hannes@cmpxchg.org>, Minchan Kim <minchan@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>, Wenchao Hao <haowenchao@xiaomi.com>, 
	Wenchao Hao <haowenchao22@gmail.com>, Hongfeng Chen <hongfengchen@xiaomi.com>, 
	Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Baoquan He <baoquan.he@linux.dev>, 
	Youngjun Park <youngjun.park@lge.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-block@vger.kernel.org, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: 6wuneynmw68hz55rih4cz334zjryrgbu
X-Rspamd-Queue-Id: 656AE1C0004
X-HE-Tag: 1797007655-271991
X-HE-Meta: U2FsdGVkX1+sNk4xdz39tAQmJYbSOF+6o1wXnJz1xPSvJ7Uht8g6L1/FjWVyHSHCcjSZWb6bI6m+wJ4azxPjx3Z1QTck8gd0qEf2DBNQR708HcpwWGW6DaeJM0pZrg2tnC//zML3ZF85L4wAsOdAzgCiBIBjk5+wMYkfP9ELg4ku6xMr1lC82sj+uJiEBeRDfoIZCCC4IDlK9ewhjWuO/YsZk0sMeQDGZwBpd0IG/i7tiOMM5TLApThTXYmfRPdtHOuJuVN3dIXkNyzL+2ex/qfJDr1F9O2bJmkwT0jEaYgppJ1gF/EVe7mZDu5LfcgBcLwdVC2gjsSsa3zgaDQihS/s/+okhhVKSc1EsWfZ3VAaTsN9T+6rfKZdByVybfR4G2/TXBeq2CM1zecjgLtWWhuu9/GvUne2KnGOp01oQ294d9c/3JwJILhvgIuzLQ+cyxuYPXdR/g39BPyfREKK4a4GUu4Ii5yU5uuvma6BIdbYq7WJGBVRzySwSzHkGgMSJA4zr2pcZigzfw7qJbA8tATteE0LTCXTSS3jhm63XVYwOThNLY5OHW6kriS+Upm1MgbOfgvQxg60o9mvvt/8z3w+rvGEOXrNc0HzkGwBTnpPiP1fjcrhTh1aEPXZS/MDJhdPbWkL/uh6PBzFMt2Sg+f/NifUaW4aH5HhZZHduFroC507jLZWtTiHoHLyhyuTDXfYO+bMPXwb696rXLLdV7afexPcccnAkEQUfGqv9ksnDLyblyhLz6DmpdWEdmrgrFs2YofF+9cyBDdpQsSPO+l9aedoDIuilLVVnHTXrNZCqUSB9PE8LkRJCzF26qLiNXaDM6iNDe6N/3573eHV+CGaykyakVj5QwTKClanKYkIFOmxUqYwPlzl8DiGamPMPSVyvxuDQcmPxdfH2DDK8uSmxzn5XcAKlV7nAvrdfxW3Hd1fBJXI111zBmYLpUnwBkUOLPmoK17oG3V5835
 sW6yyTjq
 wAkxAhbWTmwAXCf3MIo7roU/epd6aRaW7TKbe39nj6iV+u1aNBjXFf+01hViWISxvHTzt3kn/vfxmfvHvRA42hY/5Kxxrs+P1E10TbDIHtcfosjHCsvC0BIThTHXHd/adDPNMmtSCUqyZhZTcCxd7m5RvKZR+qECEoa8dc6Ck8vQynYCMpZgAtm6frnT5r7L6xL+ZQBKNU7yjJ9nWglfQNvcffwj7xRGOBZDoYVxfC3K9fyyrmCZqvvDSmArLvYFa/KMGuBkGcDovycIcxnHo1hoIbSItbRp0807WKx8xaGLRELT/Xq4R2Zo3/X1FWheZ5w4tmhSH+gp/gXk0ESWtNLGgCjIYtM9vMet2L4mSHW1jm2Aa0P5tqPDEqtHKgLXF7NwJOjPTciGNw8llLiKhJyZwvdpTe7VwqZcMNhftwyBFlAMbFtNkmjM4E5FAty+VX5pu2RK5o1rVPuv2LixvRMXf0pBCaSn70sRcvVLKloS3fPMxW7LUBM8inCls/0SNPkpTEDFj4SXtB4I3jRyuDWvPDCby7+E0zY/alMoG9jfGCS3OwTOr6lBUpXT9k+XLHsWzk235zgfO/Xc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 7:55=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wrot=
e:
>
> On Thu, Dec 10, 2026 at 11:21=E2=80=AFPM Hongfeng Chen
> <chenhongfeng0212@gmail.com> wrote:
> >
> > From: Hongfeng Chen <hongfengchen@xiaomi.com>
> >
> > Freeing swap entries is expensive when unmapping a VMA that holds many =
of
> > them. swap_range_free() already has the freed slots as one contiguous
> > range, but it notifies zram one slot at a time, and zram calls zs_free(=
)
> > for each slot. Every zs_free() takes the class lock, frees an emptied
> > zspage on its own, and updates pool->pages_allocated, and zram updates
> > its statistics per slot as well.
> >
> > This series frees a range of slots together, so the unmapping path does
> > less work.
> >
> > Patch1 adds zs_free_batch(), which frees up to ZS_FREE_BATCH_MAX (64)
> > handles in one call, frees the emptied zspages after the last class
> > lock is dropped, and updates pool->pages_allocated once.
>
> Hi Hongfeng, I have an RFC series that optimizes zswap invalidations
> that I am getting ready to send out. It does a few optimizations (also
> batching) on the zswap side, followed by something very similar to
> zs_free_batch() on the zsmalloc side. I also try to batch class lock
> holding on top. I was hoping to send it out earlier this week, but
> life happens, I will try to send it out today or early next week.
>
> I think our series can be combined. Your patches 2-4 (and any
> remaining part of 1) on top of my series would basically give you the
> zsmalloc batching as well class lock batching.
>
> If you're interested, I can send the RFC and we can go from there,
> either land them on top of one another or combine into one large
> series. WDYT?

I sent it out, it's a bit rough around the edges but should give you a
good idea of what I had in mind:
https://lore.kernel.org/linux-mm/20261211163954.2782889-1-yosry@kernel.org/=
.

It probably makes sense for the first 3 zswap patches to go in
separately, and we can figure out what to do about the rest of the
patches and your series. Let me know what you think.

