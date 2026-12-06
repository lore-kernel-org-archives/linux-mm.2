Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 070F4606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 06:22:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Mg38uA4L
Received: by kanga.kvack.org (Postfix)
	id 1E9486B05B4; Sun,  6 Dec 2026 01:22:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1C0D06B05B5; Sun,  6 Dec 2026 01:22:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0D68E6B05B6; Sun,  6 Dec 2026 01:22:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E00446B05B4
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 01:22:32 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 6512B80769
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 06:22:32 +0000 (UTC)
X-FDA: 85512564144.12.40D93A0
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	by imf04.hostedemail.com (Postfix) with ESMTP id 8AA6F40002
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 06:22:30 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=Mg38uA4L;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf04.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.52 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796538150;
	b=WJQBAeKv8KpJ1B7JPlsrgyxjqMRsAZ5mUNdVYzcrhybvgoR1m52CYMfSKC/dcHy0DTZ8CO
	93GutyVWvbCwSFonrdynFiYXxCdoYHuqNujG+qxO6sIx5hOTdvFIyiGLE6NnJZpIOEW4Wk
	3Le4NxN7j0UC20heaNZqbWi+HnE0J5w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796538150;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TzvzWKOdgXwzciM7bRlgmM/7KhVFCqY5QBtLQ6ctgVI=;
	b=SbAbwDOgn9zrofvQsyM0DPLtlUSWRk2jaibmQeeDMv35WjEdZVu0TSAp9jSSnPGrecQyVg
	Hi0l+oN6T1PocxRqGusUfybAUKaXw5Ov71QRkERHflGO1UWx4WJsyzuD6/Jjz+j4mSgdof
	8zrQxWn+6Y2aaao28uKOiqmad0WmPFo=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=Mg38uA4L;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf04.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.52 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1a2af4c8d00so1836157c88.0
        for <linux-mm@kvack.org>; Sat, 05 Dec 2026 22:22:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796538149; x=1797142949; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TzvzWKOdgXwzciM7bRlgmM/7KhVFCqY5QBtLQ6ctgVI=;
        b=Mg38uA4LWTFfbakNjoEleTjr8OigMDuXo0h97Ntb1qy3cmI1aurBT5aBSZcHPhpc0A
         Yit/jc7cLAnwsn+3kEh2sb9y3fVpm24/I/2289tyeYCHu0cyy5NSeNLL0CWoZdOYMDgS
         u6IpW85xWSdTT5SErzy2dKDDK3xNnT0TSYz2k=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796538149; x=1797142949;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TzvzWKOdgXwzciM7bRlgmM/7KhVFCqY5QBtLQ6ctgVI=;
        b=zwNrUV1otqCQ522aA8te2neQJ7qU9MfTxqYkMFykuaQ58+yX87J6DfsgaNeTs2M8hd
         583tWGizemFLO2MS7CkOtWkowlmF+u5jd0mQ/jmUebmX5APHgKCyn3YGwrivnnvoZE4I
         +OTtc/Oywq/EKSj+1NWPecfzIu07opvk5ZjgJzxw59ZNiv1ACB4poCFw9jt2BXUEsNof
         am5w/ZDCvyimaCMlM3iJqOVYhaew1sBwU6Ok2kjuq0jEAogTZeIFnWPrly4r52er1MPF
         luDV+g1vsqrs50psLNaFzU9LzmWfdhetZlOmPlgtOzswHp3S0uDlXSX+gbsdxfRthXIy
         8Vug==
X-Forwarded-Encrypted: i=1; AL+hErFclmENa/xpWYj5xTZiXAiVcfZ6jn1MbUwQSA18HxE512gnG+qeetjUBVcTS1k0T+pjqBFF64a3jw==@kvack.org
X-Gm-Message-State: APuU4Z8hXgJmtD+q3+B2XKs8UJiBzYAQHJobb3kLqo/wrikbuQUKbWSr
	KyTCJPnjjky9RfTr6YjWmNqkW4kGmDJvMaXi3tNyn0SEAMqukYUaqEZW6L1XM+Kd1A==
X-Gm-Gg: AZFdTZcDnM5WzX3KWuw+8IwN35sARi5rY7X5wH5dgO5w53BGqWaucU0v4BLJI0QxaLN
	sZ1sQDQf0PiJOU+v+iKpX4LEpW+OkBEQa1gT1fZ+px8QvX0d+dG8D7qYKJQlUHD+C022/WD7Aaa
	t9CzLA23hQdEZM520y45frUfDdjf1A23u74lc7yssirSj1J3ACHuLWV6IH0NXrOQHTM0yAhiWsw
	p3IAe1hmSSS8KyQFDztefcLF7QbRnkst8K09pMFp954A05VxC/4kv2fFioiyFf1wwfd9qhWhF1G
	yX0i+SFHoot15drnwbDpQoijZAiTHX5xKhctBllydI2GqclfymH6bJyDXR0CRiCcB7yKgE719H/
	wiMcx13tZGG4pEoqhxvjSfJdzjOOJmkU63680TjMfjzE7vS7HQE6iw2H/EmB5GTEHTmhPuV+Rkz
	qWX+HtZ8KmzJ0xYHkxqOROznNL04CRuzwfIof7m05AUW11sNGXsqctAZPhJZIoC/vfjAKX3xfzI
	gheLjZx+sDl798bom/gCMDBhjdk5pD7MPUfWw8R+JJKCm9GgqXjU8nbvDvswCHX31fsuHbuTuP0
	XyprCKJycV5FxCwvwuBrj07FRbRUfECqlk/ydemCRR8FolCLXvP26jXCVsWyAKkZiyz1
X-Received: by 2002:a05:7300:dd04:b0:386:a5d0:15d9 with SMTP id 5a478bee46e88-38752199c01mr6529310eec.37.1796538149331;
        Sat, 05 Dec 2026 22:22:29 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:b038:d139:bc86:b03e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c61esm28423206eec.4.2026.12.05.22.22.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 22:22:28 -0800 (PST)
Date: Sun, 6 Dec 2026 15:22:24 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Barry Song <baohua@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Hongfeng Chen <chenhongfeng0212@gmail.com>, Hongfeng Chen <hongfengchen@xiaomi.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Minchan Kim <minchan@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Yosry Ahmed <yosry@kernel.org>, Brian Geffon <bgeffon@google.com>, Jens Axboe <axboe@kernel.dk>, 
	linux-mm@kvack.org, linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] zram: keep the hot statistics per CPU
Message-ID: <axT_AeA9CDrvtmW-@google.com>
References: <20261123054746.2579253-3-senozhatsky@chromium.org>
 <20261204035642.582133-1-chenhongfeng0212@gmail.com>
 <axTcYGKlBli05jpe@google.com>
 <CAGsJ_4xHMgozbKKShorVBjeh2G+iTjOW1eQskkH2QuvsaCS6-g@mail.gmail.com>
 <20261206052928.1523132-1-chenhongfeng0212@gmail.com>
 <axTzkF6jZLzhC9aP@google.com>
 <CAGsJ_4y8c3+yvMGqFYGWvmRTzTxLm5HZQ5areqX+z36osgmwjA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAGsJ_4y8c3+yvMGqFYGWvmRTzTxLm5HZQ5areqX+z36osgmwjA@mail.gmail.com>
X-Rspamd-Queue-Id: 8AA6F40002
X-Stat-Signature: jkd8apeib9pw67msiagqyn57w8w3e9x7
X-Rspam-User:
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796538150-462606
X-HE-Meta: U2FsdGVkX1/TTdST7QzTfwHaZWP8OeWBVWhSW3ud8GFxSEbd6Xe9eobqh/l6zArD4lbItdRTF8g4ljJYLQzS16kByCGEG4QjJDS1/FMagfw2SZ8XC/odA1W4nzsiXKawzrng1evIb8GMig7mD6cyCwXOCjGGn8tMu72GySYcjrUaVfw8P8uAyTqRszov4cF1mrIlG/P8euEyk3SPz2zeNcU6bI6dR3ZwO7fkBzpkVZcD0J+sdA6Yc3w9q2q6jRPBrVPTCRzIl6MaBRuPEubnh/OXrb1pbtAKqfw2Q0bcUGiW8Gj09qDqGvp/bByqkS5XCMH5FviNG8NSX5Wkv7hlO1mWfL4Rqkho9pURatsVdXjh0iJFLVmQKnwY5cRnqjh3cV5LGUqvgz56hUlHU34M13DGqBfrGu55IPeVv0K/ACGt5tnSrvXJ7NdQsHO5OSHOembPYdQqsfeME9fpLy32il7yMrbnwCr5V7adbHxAseUzj8eCCqwgb2qAIc1pwE3GPPji8DTE+keU67Xrc5zKLE67UykLK6Q3yt5Db1RBK0d8YSlVEf9dnmOb0w1h7zFHOBt/sMA6gtvnYAvcqRtwEeNhKxKtIevWqZdL7zNLFTri+o4YPz97J2QeXwW6oi2I9NzMpiEwWI4NmnSdjR2huGyMRJ4ui6HCcrwNGd93ttWb26GqBQZFAD7X51KpD2/AUm+R8jXdTg4Fd7JGeCBwFJ1ZsuWOaCCvHvSYAQYLEDAOX4jHRhQQsgVVPw9kHIGCVjrWNk5PEIXEy3AEQ85Y15FpWI7NW5s9ekay4dVwC38g2sUAbQ6XYPWAOwoIqoL6EDmheJdkzBPww0qAMFM7r7mOmoBOXnNX/GvAWAJ17MTGHUI3euzAAZDhLRoPd3uPtVygM0+tfztn1xsNJZQA9YpUNU2Mr5ENE/wwlTPCj9ywkemNQ9E95nbnIndHo3t2Y157a3WG0wnccGSTBjm
 JqQc7Kz/
 bGb8loYr3g4+Yf8cNcwLLchdFXkaUysDkHSI1DJDmUsi2vC2Gj+XFJjRmDqFwiFm/uduKOwBlNkmh+h+Dn171sE0FuARQDMPCttQ+7LdfU/+i7k4HsxBP7B/ekQpHcnhXZf711WMDufjqEvRh41cEYiTVWLnYlY3DQNrq6skEx1y7SGJU5h30nhPKK3KejfGtoCUkQQBEqCvw2QAVKxJQdy+30anAr4nLPXmgNm4UcVM48sfN7UrHfazsRH0gezCX/QWq2SzRg0y3vsWdIgfkUVwzM5QF3DhHe9owAQSa9G3AduShiNRAD7wzIjV5HLfaY0NPBcTPtheN9Mh5jSSBWmyMjo6xOVvc1eEzIXWtfyqAiR8X5K/9jvIo6CxMzs8G1Q2gX8SvFO09/jPgOeD8o+vJyiRX9k0VBLHmWZ+Fs4n6B/ctsUXKrzEyhae9iAEpVk7nu0VnbNsWq8D5HtgdPrOwCuDNnfh7LiMGIebn56H8oieJCSHlYZQA2eolsfbBETl/DQPy9eMjIgvfEpjsnk2u0VdoMxasNdKeO7M7weJbVcZj2HqYJoymy/ASyP6uLgueI59mi88+xu0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On (26/12/06 14:19), Barry Song wrote:
> > > diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
> > > index cadce71c2d2a..820e693f0593 100644
> > > --- a/drivers/block/zram/zram_drv.c
> > > +++ b/drivers/block/zram/zram_drv.c
> > > @@ -106,7 +106,9 @@ static void zram_stat_add(struct zram *zram, enum zram_pcpu_stat item,
> > >  {
> > >       struct zram_pcpu_stats *stats = get_cpu_ptr(zram->pcpu_stats);
> > >
> > > -     local64_add(amount, &stats->stat[item]);
> > > +     u64_stats_update_begin(&stats->syncp);
> > > +     __local64_add(amount, &stats->stat[item]);
> > > +     u64_stats_update_end(&stats->syncp);
> >
> > I did a combo of syncp and s64 [1]
> 
> Nice, thanks!
> That's exactly the approach Hongfeng proposed in his original RFC:

Yes, kudos to Hongfeng.

