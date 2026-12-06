Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3CD89606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 03:44:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=knJy4j/d
Received: by kanga.kvack.org (Postfix)
	id D9CAD6B00EF; Sat,  5 Dec 2026 22:44:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D743B6B05B1; Sat,  5 Dec 2026 22:44:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C8B416B05B2; Sat,  5 Dec 2026 22:44:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 8E68A6B00EF
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 22:44:20 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 62368C0751
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 03:44:18 +0000 (UTC)
X-FDA: 85512165396.04.04CB998
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	by imf20.hostedemail.com (Postfix) with ESMTP id 75F871C0003
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 03:44:16 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b="knJy4j/d";
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf20.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.177 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796528656;
	b=dOve/lzllId1RA+o/ysVxlMY5Tm2mgr3iAv9Awp8IUyXiSSpIUrajGU46YhyHHYnEITVwm
	UfxolZGIfmQm5to+TyLDhBJGvXdM7rpoR/6l7QdiYOIb5n0WSEi98GhYje1r+PcvE25meT
	mOEcVoBrm77QSZ33VWj/Gje9BrT2DPs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796528656;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EzwrS0Hc+CT4TX9bttaGPkp4E4SQGAa0pPt5Pvse2AI=;
	b=EoUVSDg1/fdfMIgcwcK2xuCPoGdWc/y8Q85OK4H5h00J0MbWxVbuXDDyk3Fe4AAfqntEhW
	CCX3tbd/43ZV3DIMYrGtMcfwgM6MMbKmt/2cv2KUoAXjrRjA3087UZysq1dGMcE9vks4Pd
	V3uv0z7LL6AyuKziI0fA5MYeoJZBrBY=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b="knJy4j/d";
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf20.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.177 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-387609bc451so967561eec.1
        for <linux-mm@kvack.org>; Sat, 05 Dec 2026 19:44:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796528655; x=1797133455; darn=kvack.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EzwrS0Hc+CT4TX9bttaGPkp4E4SQGAa0pPt5Pvse2AI=;
        b=knJy4j/dYWydtAmbfotKEljgDJPKPe+UFgkXSksE6MOO0oMSjCZ/Jgyd+i9BCl1ShP
         gyPdUb+qrUFKPMCqo+B7VnphmzMLpItmNrB0dBxIWRK0T1H2MgmckDjR+5Xpr8leHzBX
         FrkZ0WsPpCbXry19YvRIoqzvaBSdiYvEkvwKs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796528655; x=1797133455;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=EzwrS0Hc+CT4TX9bttaGPkp4E4SQGAa0pPt5Pvse2AI=;
        b=RMORK7yvC5MU+hf8SdIxtX4yGA0ep2P6GvQBBak5307bvgskW2fIgoZsHaZO1ZzjYj
         01E9W39KWZogSc54QJTnJT3jTptf4k/4JmlhpcCFbquHtDrTxfx4g8vdkNkVt5uAD7IV
         awngmzLWKlnEp7W+4V3NmEvKlOJfIQp1FF//cFYjmxl5t0II84pxsYhkqoTmqs2/HcRC
         CookYL9yuMjQrqM59tkKG7CrsYMVGMFj6gFBNt9JJUSpiEaWXy5fQYu8epn4roqJia9f
         YURvgzBz6D2Cv5Ruki9RnrLfgvvnloMh4VmOutbD1SpycgkdiAxI8XmD6GjReEorVHAD
         szIQ==
X-Forwarded-Encrypted: i=1; AL+hErFO8Njf2eeJ73wRvWH4LQGwkIV0PZih5hk7QcemPeYGlfH9lWbqU6jocEywANUCo90s664kGeCFdw==@kvack.org
X-Gm-Message-State: AB4q+uE4q3D0TfLE358MlBWOxRdWK2CFj1pHtdFR1UPhZwcCrvEK3Qao
	xkmOjF2Q7q4wS8yg2JVNTcGE3wlQQ1yigRgTFm/KLJkdNUAncpB+66sYeSrMKjk+9Q==
X-Gm-Gg: AZFdTZdFYjRryTfsej0AlLsowaCUgKcR7omIcOUVr3QWRf7RmKtEc19k/ApOq/P2YhJ
	VjWxFXeEgmJ6g8c8pCgR2bD1mOQop7jRoH7UfUceq6cEWuQTM+V0AWnT1A0SSCWkRW7dLeG8GMf
	QmJXSg0/GFA4MAFcdJ7RWPcgSolM+qlrVvjiuIdW/5E15/I7eIgJNbf/gRVyj0TcHKQ1I7xddLi
	3o6QOvwQKxCW6DDt6i9SNmgA0JX5J4kD04j0htlOvI08dNwxgPxmhOw9gn2EbWASR1pKV6r9sth
	ncnjr6i5FQ7y/ELabUpXoDExEi7It7oC/LpbN0SabWoMTPlqQ0So60S5UbjlTOBpoVsSQwHQBul
	VRQfMS63DZroJhKHZUzAxuverFI8ye10RQmbY68ViR4yf2FaDVKcsuu36z40Hcw0YHp1RnBTdlD
	R9QWKxp8cSz/CAMGhgKW2LnxqjT0jQH7EyfEHVcnSAnN43cfn5Q4nOCvy4Df1v55EZXI/DO9BHP
	CYoDQIyoo8gqvtzeKtxY5k5D6O7MYLCS3HhRLQV/fNBsaqCu4VD+asPj79aAvjnmGHrWdI0vsy6
	C9roKtLkC94o8zZ0iR/BFVcCGGaLYNVDeuqzKn3pzXHc0MbWUJRnHZn4d1++Ot/Mv9k8
X-Received: by 2002:a05:693c:63c4:b0:36d:be15:2dd6 with SMTP id 5a478bee46e88-38752142073mr6377339eec.11.1796528654376;
        Sat, 05 Dec 2026 19:44:14 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:b038:d139:bc86:b03e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm25622985eec.12.2026.12.05.19.44.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 19:44:13 -0800 (PST)
Date: Sun, 6 Dec 2026 12:44:10 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Barry Song <baohua@kernel.org>
Cc: Hongfeng Chen <chenhongfeng0212@gmail.com>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>, Hongfeng Chen <hongfengchen@xiaomi.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Minchan Kim <minchan@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Yosry Ahmed <yosry@kernel.org>, Brian Geffon <bgeffon@google.com>, Jens Axboe <axboe@kernel.dk>, 
	linux-mm@kvack.org, linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] zram: keep the hot statistics per CPU
Message-ID: <axTZov3HJ7RKrVgv@google.com>
References: <20261123054746.2579253-3-senozhatsky@chromium.org>
 <20261204035642.582133-1-chenhongfeng0212@gmail.com>
 <CAGsJ_4yDdXCprwLa9gv=wWbjUhCnMy1tjYH3mOBx0oHmenjQ-g@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAGsJ_4yDdXCprwLa9gv=wWbjUhCnMy1tjYH3mOBx0oHmenjQ-g@mail.gmail.com>
X-Rspamd-Queue-Id: 75F871C0003
X-Stat-Signature: emorud9x1yx9emajm9k86dfsfw6p47rh
X-Rspam-User:
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796528656-782477
X-HE-Meta: U2FsdGVkX1+2UQSz84K2wJBJG+946kbKyWyEioc/wGdIsltOfLMHGhvg3V/5XyCIV8CI/zd5QB1L39oTQNDOhFC8N905FdVJmHPhEJtrrU+TtvU4ObVDZUrFmM/UthzuX5qZ6+2Gm2BzfJadbl5kfJoDDxXLiN7k0To366Nn2N4QxjmUc8dBPPGkSiMLQr/mta1JWPrCXxtpgCu7xKqRWGnPDd6KYtZuQfq619bpFncZv+Lg4kC2ys/tea/UUM5KB1XIDc7Vr04iqoVyVS3W7ymob6308RbjirMSqe9KGAdZRg0DHc3k4QogKY5QucnZATGIgjLdTghGypqiDUjfk4d4/khvG6A9Y4gRMhtJRrlLrY8Y+juHs8gh1r8Gisu+XvoLF49W3AXkP5x3L9pLMKWehGXhHeZA78PwIYJroYIqEPKE6OpQNPVgP2Y1lspHQ4FlVgFeyhPkb9B1edyaeyk7hfllxOw9ZhV9sx5qTh55e49CZnT8fg59Fgn6KUIyRKdBpddEfiwNHBcZYd0tlAklGchA6lqbFv2r3WCwcL8GxsAARfHwOkRwvEknsaJGOK7fgrSOgn9oDYP967Pl6Q/CSQcae7lustcRZPo0+4/I40379n89Qi0qS4uXXLdzFSX/R1tZafZI5prd9nD12Bb5qxMj28mjsK8+nI+HCWrrYl3vY1DbyjiXMNCyiXxdoZul0O3M7lAFW6U6gYjun5tq1iaqg2zXcgvu5iK55pVXjEeFovcMWLpZ7pmaFRDxm9rZhFz3p4qq5R1ffU/Z/xMKPKuaeDGLRr09tz0qr5dWPxPnMC604za89oR6ADT3ClW0hUrGSKl8n5vLfXiItCEtqv2Vb4dksRuWIPENg5Ye7IqnkVH7+oszXx5fQxGK/1Bq02LJ30HwFFNResh9oPO33uKIhAqL7anTW7lEhguNDHLbiNFE1s4bylGFO3iYhhK/9z2Pi7ew6GwVNII
 OlQSf94I
 DFdZyKg8OutwTzZhsvMjmeMzn7gxJIlcx0MMm8FfI6T8/gTf906Bao9lGZi5NZ9z/jgr3D45IyfeNkD3x7ZhhczPrB6cNP0XqQkFKAM1b/H0lQWPNoVrlOshToHKFeRI1+owI3aqZjsVL3zgrYMC0QP/9CTpYdkPEFYX1q+xM/xgZeuYG2pOGjcEDKiV0YrBENS6FwOEK5T+iByCn5XolXMTS4aAuoF+3LUGNJNTVlHaDirqvOi+ZJKXjZ2ulyNrQUX9IfmVtMT4a3iQJXBdWuMxkVxkdWwiHkkNAQDa+bEixCm0S03CZq7lev/L4KXGNYZUuLDRGR+SyR641il0XHapHy/2GwatO28cLo1Zc9yIeWVilx4SR375m46i1pTaBpBFsL7qqjNWChV1rHjLFrnC2GRSLQi/zp5/shrcBdOo6HH2H7KcgtdZsnPAHJjnhYCiWSbCgM3rEvmYpYT0TJyqN2MKpnde3lZd9UDiXWudnXBjmwwFoh70AnApm5PvVRQuzqe/4HHehMW9ov9BaoOyUWxLioIwJ/31DEdXnoKB485TXd1lYkuXxXD6Ogr/0LcKT2vncgEauemTsn6LfCd0djm8vSmgEucUdwFmlmYTJeUBie6WWWaz4JUV1GL7gUzLL7Wh50ah86zY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On (26/12/04 12:15), Barry Song wrote:
> On Fri, Dec 4, 2026 at 11:56 AM Hongfeng Chen
> <chenhongfeng0212@gmail.com> wrote:
> >
> > From: Hongfeng Chen <hongfengchen@xiaomi.com>
> >
> > On Mon, Nov 23, 2026 at 02:47:37PM +0900, Sergey Senozhatsky wrote:
> > [..]
> > > +static void zram_stat_add(struct zram *zram, enum zram_pcpu_stat item,
> > > +                       s64 amount)
> > > +{
> > > +     struct zram_pcpu_stats *stats = get_cpu_ptr(zram->pcpu_stats);
> > > +
> > > +     local64_add(amount, &stats->stat[item]);
> > > +     put_cpu_ptr(zram->pcpu_stats);
> > > +}
> >
> > On x86 local64_add() is an add without the LOCK prefix, but on arm64,
> > which has no asm/local.h, it is a full atomic64_add(), and this patch
> > makes munmap() slower there.
> 
> Right. On x86, an RMW operation can be performed in a single
> instruction, which is atomic with respect to the local CPU.
> A LOCK prefix is needed to guarantee atomicity across CPUs
> for ordinary RMW instructions.
> 
> On arm64, we have to rely on atomic instructions or disable
> preemption for CPU-local RMW operations.
> 
> In your case, get_cpu_ptr() already disables preemption, so I
> think it's safe to switch to non-atomic operations on both x86
> and arm64, assuming there are no concurrent accesses from
> interrupt contexts.
> 
> Hi Sergey,
> Could we squash Hongfeng's change into your original patch?

Hi Hongfeng, Barry,
Sure, let me work on this.  Thank you!

