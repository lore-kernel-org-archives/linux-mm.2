Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 07772606A330
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 02:55:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h6a5JXvG
Received: by kanga.kvack.org (Postfix)
	id 03F8F6B05B2; Thu,  3 Dec 2026 21:55:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F33646B05B3; Thu,  3 Dec 2026 21:55:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E6F7A6B05B5; Thu,  3 Dec 2026 21:55:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B51256B05B2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 21:55:31 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 3CC98A75A9
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:55:31 +0000 (UTC)
X-FDA: 85504784862.11.A5E8EE6
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	by imf02.hostedemail.com (Postfix) with ESMTP id 5913D80009
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:55:29 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=h6a5JXvG;
	spf=pass (imf02.hostedemail.com: domain of xueyuan.chen21@gmail.com designates 74.125.82.172 as permitted sender) smtp.mailfrom=xueyuan.chen21@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796352929;
	b=Wzj2fL4LG0wpwXMXHdm0PNvP38Pvxo6sKxe/tOTobwTm9eXEmBKPHe70hacx+inHcBzDB9
	hr1n3GSnYd+CJko4tPp71rvnReHYetdtZYCKiLpEpDIJlVyFLidPpoNm9h/RTmgskyksix
	pp5iII1+/xQ5Srk2MNVOqGiFaHFwcro=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796352929;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qoA3pPf3YTtwZE3KVatgGXhrhwP2vbzOeHkZ7Y655qE=;
	b=dtiweZjkFE0Mbg4e99p0eqhfJ6x6Tsz9n0NCLHVUbDZZ4hZekpA/icURUNLG5Sc36NIy7c
	sd1qGwqpG9x2sNAMFTU/Pfb/qlbGYw5Eao7XdSDYyN1YRyVA7/l0IuXOYqcA105hJG20+d
	OKpZPvn9i7lf2RZpqxYppOlW8SV6b8w=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=h6a5JXvG;
	spf=pass (imf02.hostedemail.com: domain of xueyuan.chen21@gmail.com designates 74.125.82.172 as permitted sender) smtp.mailfrom=xueyuan.chen21@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3874781f6easo65841eec.3
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 18:55:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796352928; x=1796957728; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qoA3pPf3YTtwZE3KVatgGXhrhwP2vbzOeHkZ7Y655qE=;
        b=h6a5JXvGZQ18Va1N/FpL85AFvQ8Y9dZMKX00f7sDxnAOZyKh+dZU84lzALFIb5v7rL
         I3EoTleVppqAfpXVfPJ9GFLx7Gs8M2rzOe2yuAqFcDCC3mgGgI0yZflGjXfdQ9mHfrAN
         GdNfyA3slyMF80q5rXuGZE10NZhCc3oWzvpFxD+aVmcLGKxl2OOjO/RtcayRx73anfyh
         z/5Wz/r/13IaOQ9sVG/n/TkwjbjXcf7fY8vTXjkzi2o3Ra+Qtt9T7AmPxpcg+St2SbOu
         r2v1wmLV5g1iSNnVgqON31KzDysVm48Qmv1ReKaubebC2e80DpsSXyjuuZjzBC89jofv
         T5AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796352928; x=1796957728;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qoA3pPf3YTtwZE3KVatgGXhrhwP2vbzOeHkZ7Y655qE=;
        b=jvB60u1hWdRzWM0CE5jyqBusbGMNHF+tj3kVeq4l/qx2b0dyafREYHiE5nqxLtDrZp
         Cqcq7EBwvfeJTXUojbqFuBwfvsjCLwVHydP84HqG/0QKGr6vIIpXOazBtVouECJnYqe/
         euyOXZ1nb8ryYuR+UeIl2ru4/3HHd4HH1rTpN5zSxYyDWAcLXmg7ohUgHUbNParR0zxm
         R5rYcVi3ASTs0LBfMojcSb7BKR3CWfplWcX3Cy26izDWepb2GyVuUIIA4dvQo8movIZ1
         09GXUarIM2UgyGW9WwOUWEiYHTt+yx1D4Ei3VrAgoXX4sHJVRnG29rTvdiOoQTuMD//5
         4g5A==
X-Forwarded-Encrypted: i=1; AL+hErGIBs/J6623aWfcBGZYFSso2UEvJyMZ7E3Fqq31iC8g3H8Pr4GYjkEQ4sFXWiY3WqW7flZVp8SoMg==@kvack.org
X-Gm-Message-State: APuU4Z9yr1jdiow7iJeCoLhb+k2lZRZH5gsmPcwFZMUKW7Hc3Yd7Md1g
	IANkhaYjd6Z8aZkEB14KGqG+OSY3S0B5mO77agrrDPI46p0eZSNb5Loh
X-Gm-Gg: AZFdTZdRDeZ79/rxdVLL7dlEY1cTNFSiVPpPXeraaX5KTJUsplea523X3O/eaVdP0MW
	9hIVxWBoqsPlg9BpkFHTXXreq3x/oabvnkeVWKoKZztWxULBWrZRWEhJGfNbKIoeWQmQXq8GQIB
	srXgtwbNGO7scbhBr7Xs3UwwmpjpIo2kSZD5snedxBPbnRzzv2WIYjTZqvC9TLEkmu73Ma1iZZ6
	ziHWb4CVRmLcJR8vpXj4i8ODgcKoCttQ/gKKemV5PYkILUW+b0xV8XcZqxUKJHUPOuRnEhf/90z
	GDwlUYSKySr3uxRLsGN5UpCu9oundapUf+d6QABfx2hsP35rM/j9gTV7FnS6Kidg7PAfueHOuXw
	PIBxMMRgAiHcUQmTAz5DhTDUmUPsm03qJ7w2pyLIJyiljcIqDgORebFm+bZGBnzuPCg8ZqrQT09
	fa6bfHMs/1QzSeuuY0LiD+nfzfxk6q4mMloO+fFVFoygAx6Yn0noSnb1jpb5f/As3I6KTYZrKGd
	4q75jBg8M/jFO4y0m3/tpopfQZMLLubVpRJjUdMo7Hdc08jcLgwnoB5CQJD3/uKgr9tYXAdwLzJ
	xvCkuQb+RM+Q05+fgmAdxKkZovWeCOTHMxdrW8ExXb0FNm4pN2DV8ff0tz8VGjhkCgU=
X-Received: by 2002:a05:7022:b1c4:20b0:1b5:d170:5f55 with SMTP id a92af1059eb24-1b5d70a48dcmr1123916c88.1.1796352927192;
        Thu, 03 Dec 2026 18:55:27 -0800 (PST)
Received: from o6.lan ([2602:fce1:44f:115e::])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642e254sm2845218c88.4.2026.12.03.18.55.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 18:55:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [RFC PATCH 0/4] zsmalloc: replace shrinker with deferred
 compaction
From: Xueyuan Chen <xueyuan.chen21@gmail.com>
To: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Yosry Ahmed <yosry@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
 Barry Song <baohua@kernel.org>, Brian Geffon <bgeffon@google.com>, 
 Minchan Kim <minchan@kernel.org>, Richard Chang <richardycc@google.com>, 
 Johannes Weiner <hannes@cmpxchg.org>, 
 Chengming Zhou <chengming.zhou@linux.dev>, 
 Xueyuan Chen <xueyuan.chen21@gmail.com>, 
 Xueyuan Chen <xueyuan.chen@vivo.com>, Nanzhe Zhao <nzzhao@126.com>, 
 linux-kernel@vger.kernel.org, linux-block@vger.kernel.org, 
 linux-mm@kvack.org
In-Reply-To: <20261203101411.3609533-1-senozhatsky@chromium.org>
References: <20261203101411.3609533-1-senozhatsky@chromium.org>
Date: Fri, 04 Dec 2026 10:55:19 +0800
Message-Id: <179635291992.1911544.5833379956441668587.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Stat-Signature: jrxt9eprfouwaasawxgrwak99rh8oux6
X-Rspam-User:
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 5913D80009
X-Rspamd-Server: rspam01
X-HE-Tag: 1796352929-334025
X-HE-Meta: U2FsdGVkX198cxWwgn2R9y2LE2fBaeH4nfhrRbBnq8IRetk3B9pwqX3Vmj66QNZsGcnn02Esgq591WWiIjGUIrIuDpD9PvvLHIujAawkB6+t8oueEx0agpVXCiOZlGBw2oUG7KOXGtuIkT47gx2OjvnbobaE4CnkgVb4KeGnvk2JcK6MtpF7qieIi+37U1jEksC3yxtHeVrdkARKy+6tpjQW82eJzDQ8M6IhjByNq0+uZolrHX7uRWVXoLn/IXU8kP6QEyhkdB7AEYgSUh0WneE+YNn1C1enaBSDWOFS6efOrbP8CWpHd4Q+v1SjCxXChOeSJvxWcg09FZ0E8cEXy0HxS5h8TAamHFsI06OQ5Gtx6WD6kjtE5UxbyT3ooV7v7cGBAYppM1voHX2p9wLZ4PTCkEHxrZSMMpme16XeR/x4iMBelsPJJ35FC08QkqhXNkd4v4MTHNnzhFqKKdYAlPYHBb158Jw4WnLYf8qGXlqzrtVuhBXJmiFCXCoKqTJ5r+RiEIPg1OAD29rVfOQABP8kGR1PXCZGknKEjD6aTo2/2/pxjm0SBEGb9MAl2AfrGHooUqmXQkzEKI9r9sT8HvjO9C90GqjDlcUARU3jHg3sppBiivC4E/R5eo4+i/4Tfz8ycTE22nwBrvgTiX9uFXfHp9/N93ZvPN+xfJ//DQ6WD7Qc/+2YHH0bdDfE+Nu1Um6bkwuFEzU7MBp/vyfpbylc/1AZfCoxhQoLfmz2CWsPeUE/vjVS6WmDdZICJFwHOqXbL+QfRRLEIOnljPKWrnnCQaSkJygv0E91vW+9BIUmORls0xz3cE94bXqviNB9j9ctDI1Crj74MHIfxC0TKP1yAur989gi0UEj0FWeYjQ3AorpDlsvRLto56mv/bKeqI43540qtcTja90REaCS/V1lNO+HJ2pJY4kiY8+76rpkmWNQXX8vKzgYTv8dJ/W5Ut8TkdpcvFe2DMFc4UQ
 CwL7DWnQ
 260jEvPG0zFU6kyAVwqXeDn08Lv9I8lQ827l2tKWlK/7EeyWvsio2xt7rGcOGGMDK1SwV5/vKfSt5nzgprgCVt6tFmbcQ2dUocxMt1cWsa7R12mZ6SIiaoEoVXOFpNMrqh+FyDz7pJEKQ3JWgwlCmYwYdfKnEc4ycAqwctHY6fKFEAVaTUYTvLW7I3vSGujWXpEYhfNC1yWrW4WfvRfy6u4F/S6wFmHF4FTwA3RISd9kecOAtqtYSgfFG1ghlgDrBY/MceE5Q6swWPV0uIGm2pAItqkDALklMggZnr8Mjkb66s/oguVg2Ln1b8zzR+Jlj1x9sz6R30KFkqVyMXbO7jbQf+MksgEGUsVJ7IBX2BQZdIiasz5jfZYuZ7Ac5vvo7G52VpByUHlSR56BFXJGlEfD/A8Fq/OaL9LDzB7TmoRbT+RNl05J9SQH82JPJJpPIA9SlktUl2eJnyMDXRjMGZW1YA5YljYsQzN2+QzcoOOrxJLkc0vtAh8gM4Bb2JZxxoDv+tvKIv/uL9dIQPM0EF33NiukOG4rSh5eY458hp94bjLHK71vbeJqhXMpB/fzdBIh3OZwhebYFeX3zWql1gW98hwefJK6HpJGk1pokm21FelHFwdRfzupGALA/5ulLRe+AR8R0syfiKZ9nuTKTe2TVO1U3HhUlexC6kuOHxgQe7j3qnKGN4VF7qA/y7JSqy/JWQEB+xhdBc656T0NkbZWIo0+VXguV+HyCLcS1QC9xfTR22RGUHfN1pGBcC9mfj3YUj3t1HGa9pi0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-03 19:13 +0900, Sergey Senozhatsky wrote:
> This is a follow-up to Chris's shrinker removal patch [1] and Barry's
> Pixel 6 fragmentation numbers [2].
> 
> Removing the shrinker avoids mid-swap compaction stalls, but without
> any automatic compaction we risk regressing memory footprint on systems
> that do not run a userspace compaction daemon, and on systems that do
> proactive swap-out without hitting memory pressure (no shrinker
> triggers).
> 
> Replace shrinker callbacks (now removed) with deferred threshold-based
> compaction in zsmalloc (plus a runtime-tunable zram sysfs knob to
> configure or disable it).

Hi Sergey,

I wonder if we could also consider cross-class reuse to reduce the
need for compaction.

In my Pixel 6 Pro workload, I observed that the 2048-byte class
grew by 3.5 MiB within a 2-second window while other size classes
had about 125 MiB of compactable memory.

When a class runs out of free objects, could we try allocating from
an existing zspage in a slightly larger class before allocating
a new zspage?

This would introduce some internal fragmentation, but might reduce
physical page allocations and object migration during compaction,
without changing the existing zspage layout or the allocation fast
path.

What do you think about this trade-off?

> 
> Link: https://lore.kernel.org/linux-kernel/18ed2967f99a2eff.3137322e32332e3235332e313736.2c2157.0000sendgmr@google.com [1]
> Link: https://lore.kernel.org/linux-kernel/CAGsJ_4yoogQHpxGigawTfMPEKL_A6OkfEfsmJHzDHLPS3FCUQg@mail.gmail.com [2]
> 
> Chris Wiseman (1):
>   mm/zsmalloc: remove shrinker
> 
> Sergey Senozhatsky (3):
>   zsmalloc: introduce lockless zs_class_can_compact()
>   zsmalloc: add deferred threshold compaction
>   zram: add compact_threshold sysfs attribute
> 
>  Documentation/ABI/testing/sysfs-block-zram  |   9 ++
>  Documentation/admin-guide/blockdev/zram.rst |   2 +
>  drivers/block/zram/zram_drv.c               |  45 +++++++
>  drivers/block/zram/zram_drv.h               |   1 +
>  include/linux/zsmalloc.h                    |   3 +
>  mm/zsmalloc.c                               | 136 ++++++++++++--------
>  6 files changed, 142 insertions(+), 54 deletions(-)
> 
> -- 
> 2.56.1.987.g2ec0ab4260-goog
> 
> 



