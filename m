Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 359EC606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 04:58:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=l3OfL51W
Received: by kanga.kvack.org (Postfix)
	id 479B66B05B3; Tue,  8 Dec 2026 23:58:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 42AFD6B05B7; Tue,  8 Dec 2026 23:58:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3196F6B05BE; Tue,  8 Dec 2026 23:58:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 059476B05B3
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 23:58:38 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 857961C3588
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:58:38 +0000 (UTC)
X-FDA: 85523239116.08.7275962
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	by imf26.hostedemail.com (Postfix) with ESMTP id 86575140003
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:58:36 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=l3OfL51W;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf26.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.216.48 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796792316;
	b=JqjbGqMArojqU43efW8KFkw764pgbgU3rvfw5QVoaoRYNK/+5csezyOkd4yNDyhqeGWjQk
	QRGcoynI5T3KcZiOmGrzuHGbw/ezX55EvPkVI9X2ik8gM8nCwKaB/AV9RaCyGTEA8mCYe3
	UHM/fN+TEt/cBM/FiDl/Pm5pfgEhjLc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796792316;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jf2Xm/snG2WxX2FQR4E+vzUUZDjvifXrNFL9WNRSXuE=;
	b=XadOoHClWFx8ME1PWqbzLK7e1blCmPBeckubTjlfC+7er5wNEnQuvI1qmch/N4kaUgVusv
	I3yihk4+44Sx+XkMiK46F7liFVwuYbuj15RM6IkisP0UoY1FJVHkNQGPiz0Y/2SLf83kHc
	ewDc8q9oi44SEaaCtz8EMtWxV8/Wtbk=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=l3OfL51W;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf26.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.216.48 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b413997581so368080a91.2
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 20:58:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796792315; x=1797397115; darn=kvack.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jf2Xm/snG2WxX2FQR4E+vzUUZDjvifXrNFL9WNRSXuE=;
        b=l3OfL51Wa3BzF517dLq8jRcD9SM/wvxRlDtABc7XbGWZFdyKr8pSVRwpanDTMLWL3J
         0hLviy/MfiIyBWY4DOxS4QgrfJgYTm3skbhkCK0pBswDYeX08AD147W6T6/e0jVzT13s
         W8l/UzmVpWhR8TyvUh08zQceLPlxSgfx/VkKk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796792315; x=1797397115;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jf2Xm/snG2WxX2FQR4E+vzUUZDjvifXrNFL9WNRSXuE=;
        b=ne1m/C9dmn2RhKGScL0xuZbMGctLcvDd8jOo4zUulvVUT6AuYaNsYKFkd+l6Ab+9Kx
         ECDrEqHBA6UQBnShVF96M0BQvAjVI1iH1JDTxV1efSVDRvbVUVPP70gI3Zl10NUmtOMf
         Sb335UOM80k7gdVg2/yglPPF1nCAn+UdacK+5prD4H+v9smntRv5Kxpcey3oE8/ECLF9
         AYlB/LcXRnmZBJUH+qaG4aIfjiB/dVYPRuUJAXP8fpoF2Dk63+N/4WjVz+h1FLXfR7Ku
         XgwFANIJxMGj3kySl3DCVcIBJ9D1xSgSJ7ITmHBQefytYnHAKXxnG0Dm0iH/foc3Yi/D
         0UIA==
X-Forwarded-Encrypted: i=1; AL+hErFdc9rMGJaAQ9BJCM83zdgcERF5qxSWj7P580qIVxXu8Dx3Jz84nu7pRdCOQp2/iYfb1felUw5DUg==@kvack.org
X-Gm-Message-State: AB4q+uGNk8oyBamSHFGOOsc5GnbruL9QYeDlZ4DD0UM0VEz6Hs1I/RZJ
	ei4u11l2v/NDClQ5GFFaBPzmAKf3zdFxNMGXD1YdzBjy9zJJk7bTlQpnkeyhiAhamg==
X-Gm-Gg: AZFdTZdVhk7FrPfAhVKrXCzZmX3qsijBTLvRJIxDsUCoZFBg2NMDZkRWUx2DJ+IfVkp
	ES9WwNjVZ8DX9fU8e/2UJqVadSGJgpftbpKhR74O795o0E1Hm4aELgN2TmtUTrwmYrowfEvbTaB
	3hrUO3cqTFltZIVpWpQnR4/yqoPPhwvZbCWJGJzqovD5gFDbp0UixRry5uBIUbUTiM4fsehHQlE
	9ZIVsvbpHuEfWYKBFncs+ZoyOT00frDUoBo6yWgVZ402kCguYKdRavJiF1Czz7A7iw79LgDoNe/
	jlF59IHlvMnkU9Bu3dCeThKy+06tO5Irn+eTE/2qGYbLgiJV6/iqFhhWQdz2zVGzOOrfg2sUaza
	DrijEiNjJGADND+gq0tzmLb3mHkiTFj2AkJTmJ9uqwMmjE1wJr2OPGm8BhTz1ruu/7MlP85vq7o
	y/SCj/T0bWIUNGszWmnO+xALMAQC6wIiJUnTWDa/Ip/A4yrEpRJpyJvJtH1BHU0zWoyNmAhZe+M
	1hoC+YsO0Sk0yB+KJtbPExoGckpGC0UXWQBN4LD64fWACtXBbboTiTIxCpICloDBoxlSlSkEybq
	PNDpQZOxvzGL2Vh9U8KfWxaEbF0O3ybY+XrGQIX100ZMnViItg5CdWwmp1Y+cGOchuRV
X-Received: by 2002:a17:90b:5886:b0:3b3:fe22:2739 with SMTP id 98e67ed59e1d1-3b86f52fd95mr1738730a91.54.1796792315359;
        Tue, 08 Dec 2026 20:58:35 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:12cc:5172:e86:7603])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b87162b3fbsm1056343a91.0.2026.12.08.20.58.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 20:58:34 -0800 (PST)
Date: Wed, 9 Dec 2026 13:58:30 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Nhat Pham <nphamcs@gmail.com>, Barry Song <baohua@kernel.org>, 
	Brian Geffon <bgeffon@google.com>, Minchan Kim <minchan@kernel.org>, 
	Richard Chang <richardycc@google.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Xueyuan Chen <xueyuan.chen21@gmail.com>, 
	Xueyuan Chen <xueyuan.chen@vivo.com>, Nanzhe Zhao <nzzhao@126.com>, linux-kernel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-mm@kvack.org
Subject: Re: [RFC PATCH v3 0/5] zsmalloc: replace shrinker with deferred
 compaction
Message-ID: <axjegZk9ga61L2n3@google.com>
References: <20261207115852.49249-1-senozhatsky@chromium.org>
 <axiIkDkzZaxRyK8-@google.com>
 <axi2jKUf0NQkPjeR@google.com>
 <CAO9r8zMfEDMMN+20KYOnP+bMq4=W0pQn_BPGMg_Kh6O=3ffgvw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAO9r8zMfEDMMN+20KYOnP+bMq4=W0pQn_BPGMg_Kh6O=3ffgvw@mail.gmail.com>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: m5dfskgdonirc5yctrdhrhs5z5t37k6d
X-Spam-Status: No, score=-3.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 86575140003
X-HE-Tag: 1796792316-468553
X-HE-Meta: U2FsdGVkX1+PUCO7O5tEB113vYOrt4xoqWOemjZl9ARy1ITV4yPTkdv3rCAmRz5vZ8RYyiw+6b+fUr5RP1xBOnpIOcd0I8Wo9rlkrLHpe03JHvfBlH5CycZ1qfEqBcSSRtYKCryWnhRuEMK/SjlpCc0511w7z+nJKehQ54SS/nJGO269oGBd9Q0UHEtK7r72FvL86dgZn2Qd7j3S1stMMmmH+CNGfUPNDNFZLiUTkx4wod75IWit1fwXcsfxZydvjuJP9psHtWsODvy/FgMBRn2gwfmAOQiq6CosyVT+evAUpGPKeDUSOnnuKdc/LBD/EE5kZKYWagoPRLPcRhV4tN2gktengTm8bcApz0RpqlP/0v/w/kYaVjCWrvPSYHjtNEzlf2/+0yyJBQQx4e19FwCJoZ/tPSq9jHK/3CmU/xQO4uTb8FKeFnQOKJr2NmuHkm8eTB3WbHfoMrYSeLj7L8V/uYOGJxT4BwujOSYaGa4HoU2wu2GZgr9ebr4bog6Cl+P1I0TQDWIBeBCPsqvB5b7eeb+QWNu1v3Uo7NXCjPCT6GKe2XFJbuHuToXpmliEAc1aCYy7Wqa0S3VPAxEvd0Y29Ez7arZhRFavk8AOCLUhRt2zxJ8iU0TZmC8rtCHHns70b9JseM7F8KXm0pbA4I4PTICNLsDZMjoHMqvL497PbcGnN2rkkkeXExnawKd/KahRENwJq7p001FjB4RZFuFypKQHeBMfhfT/tm9/y/wpVFonWf/K9eE2E+/FErYH+JzI6rbSvzutdHpU9l9l4Ylw/wo9EtxiYcOT/ccYPC0hmkNPMwuXA7i4GFo72e9k9alYZ6WfLF4vx+BAvtexqdfB3sbu8oi6Tn5K/HdW2YHjzrYYlAMDKy65HTjPpAz0YZp5P+sjLVGg7jc384KvTL//bxPonO6LPBu2876VgrLNAwfed+Ta6sxjz+v+irXwLtjTXV0RceLEnYasOqu
 Aq/qKVKj
 jhEM3KciSN7S7bYCp8bGxLmo3sni9pMrrc8Ujgy1v7tkhKVGv/gpH+5yVYWrFkazv9rCdqCZlPgIllzW2WTGOZZHoOmOeUchX3/VDz133vMWTjQ305yjtVcVwyba0dyyffQQdG8l0rx6p54T3m13K8BmBcCjk8zHKpRuqc30OyzOhvYSl9ud4LBHn35yHgldCBsAIHSzhxl2MhH2/2DbNynEC3Scdl+oZsBzh12E+RAAlrBqcw376555VrnV8os8utHGtfx1HHVSLnY1Ct+jIMk9qCDryOBfXLF/STjx4mza2JLuHMkisJiyZ7Wp8OLJBxUl1Z7qDdfYR0eWfSIM9jWrRVDas/3mzNvqEE6MJfp2XyNGbD4Hz0Vl1GgN29FHacbiBKQvDguChBeIfI5A1xmgr2OjAOz7VWiJWzP7Yg5GNBnMNKlGme602We6rT/nr+fcccd3nJBVHHac205Ul5etC28QDmTzaT2DzGIXhDaiA72NYdeOIoZC1U/C5ipExSgBbpym8eJO8CeV6F2GLy9cxow9YCIk7Qi+sCpTN9OrzRejEE+MapHSvgWdjshsUSN26GK6MDv6CXYcQdUsU2q16k1Ni9ixJCcwcbIllrAXhkCzEkun1rJLijE2Hd8k1B9Fgl/R15vs5dbskwrlcRdoTyI54cIx0xt0C
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On (26/12/08 20:30), Yosry Ahmed wrote:
> On Tue, Dec 8, 2026 at 6:03 PM Sergey Senozhatsky
> <senozhatsky@chromium.org> wrote:
> >
> > On (26/12/08 22:47), Yosry Ahmed wrote:
> > > On Mon, Dec 07, 2026 at 08:58:37PM +0900, Sergey Senozhatsky wrote:
> > > > This is a follow-up to Chris's shrinker removal patch [1] and Barry's
> > > > Pixel 6 fragmentation numbers [2].
> > > >
> > > > Removing the shrinker avoids mid-swap compaction stalls, but without
> > > > any automatic compaction we risk regressing memory footprint on systems
> > > > that do not run a userspace compaction daemon, and on systems that do
> > > > proactive swap-out without hitting memory pressure (no shrinker
> > > > triggers).
> > > >
> > > > Replace shrinker callbacks (now removed) with deferred threshold-based
> > > > compaction in zsmalloc (plus a runtime-tunable zram sysfs knob to
> > > > configure or disable it).
> > >
> > > It's unfortunate that we don't have sysfs knobs for zsmalloc to set this
> > > tunable there instead of doing it in zram/zswap.
> >
> > Yeah I also agree that zswap should have sysfs knobs, just like
> > zram does :)
> 
> Zswap already has sysfs knobs. I was talking about zsmalloc. If
> zsmalloc has a sysfs knob for the compaction threshold then we don't
> need to have sysfs knobs in zram (and potentially zswap), right?

Sure, I understood what you meant.  I need to think about it.
Primarily the concern is that maybe a completely different
sysfs path will require some SElinux, etc. policies changes,
but I know nothing about that.

I am not opposed to the idea.  We traditionally had everything as
zram knobs, but maybe we can fork out zsmalloc-specific ones.

