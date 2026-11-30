Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5D9AF606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 12:42:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a56AHWUY
Received: by kanga.kvack.org (Postfix)
	id 807B26B05B0; Mon, 30 Nov 2026 07:42:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7B8D56B05B4; Mon, 30 Nov 2026 07:42:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 680466B05B6; Mon, 30 Nov 2026 07:42:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 407646B05B0
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 07:42:10 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id C65281A098C
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:42:09 +0000 (UTC)
X-FDA: 85491747978.21.F224437
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	by imf23.hostedemail.com (Postfix) with ESMTP id CF72E140010
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:42:07 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=a56AHWUY;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf23.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.208.181 as permitted sender) smtp.mailfrom=nphamcs@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796042527;
	b=gku+KWzm3E3lCRA7BqCb8LZH6Xsqt+BBWBt9ekFp4IhWbM1noSKrQ/ojQwq6Q0Ucc/Ukx4
	iimg+/ys7RUjWnGfI6+BjvNlQKsRBkuHismMzFfXLa2jl7gYPaR3L6Me9kGOrTJGEsZpEk
	/6RpfERPpfzW1QjeOkXtfF3GYPjyqMY=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796042527;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MsOl4LqrqtYbbt1ycjycxOCQitHRWcCqidNTjXehg10=;
	b=wjUZTf/zJbjw3itEvYKYtLcn2Sdhh6AvhQJyvg2YJJsIwRWUV8pMqagKfBXFJ0mckKK3ip
	5QKLuCVTOX575apvuibOoXmCyBOaUh8AeMJ9AGmZyynKjzi7ADA1W66LCe/LlqdQtWpT35
	3mqzFXHxjx0NfWIAcv2SpVSmP6yF8Jg=
ARC-Authentication-Results: i=2;
	imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=a56AHWUY;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf23.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.208.181 as permitted sender) smtp.mailfrom=nphamcs@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3acef9307c7so84764961fa.2
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 04:42:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796042526; cv=none;
        d=google.com; s=arc-20260327;
        b=V3auUO/vMD49A3+kM8C9J8Nj3CPosf7RfKCmP4kIoumIk/+SF4p8fWxtQlyUxXCq/P
         kBU8/X2Tvom2LpYnVHdtgm2P/PwDxdQfmd9x7UMXMSIOuxZ/MIErSZZ+4K78NzPlGSNI
         CEPdzihpvxwxkwb13VQ2CEnqxB8AmKPT2YE53KptUZWwWsuwrSq1axZOw9yiojw3I8WY
         3fq7Q58T1rXKrj5Lxm1YFTVRw9yuAYN1SSE+XpAiEDnq/ME6asyMEH82EQzkEZsCgHuM
         YYm7b50kf/u7BLpNiPtrdDuW6Cq371lpxoo8wtuL3KTJf62Kqhg9YPBM8aqzra1SXw37
         phuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MsOl4LqrqtYbbt1ycjycxOCQitHRWcCqidNTjXehg10=;
        fh=hnt7s6iXV/zOwKCvUxHwryayJdfbWT5kC4t/HWy8CcE=;
        b=WapJaR2bSagLRyjsDW3xOVPMRbwtLIFx0wZggTvEf8cp54Dx3kTHJnx7vy+kakivW3
         PetfBKyfV6p6a5kL+hK5OoZ6yCQANf9ffbSBzC8M3Bjjk3XKTZkBaTwI735pIcqh05DP
         HZPyxi6JPN4sYLyhy91uxjKfmL37zxW6cmmO2I97poOFQ6L00WX13wclpAZwDeo1bxrn
         SLCCMHh3WS6B4u8uMVMM447tJskbEK2jocKuIX2Nflv4/6P4ctylTY+5hfw3XycaZD7U
         yLP/JoA3JAmuWIOBNO2RHdmwJFtOa7F5QN97v9zH4x0y5Bx8QaTUmfCUb4WwhjBgC+tJ
         LocA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796042526; x=1796647326; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MsOl4LqrqtYbbt1ycjycxOCQitHRWcCqidNTjXehg10=;
        b=a56AHWUYo0njRcwLnHiB5IAiQPubl4A43oKVIu8DqgIf8mtAzHiYstkujMvI7YYA90
         9EnNr7aAz1z6mxbPHdknHYd9EZ2xo27YEO/0dqTlj5msmOfj79/8fe1Fo7LlPxUVdZm8
         LewyPEyiVIYpfHPZ3RTPeGCEoKUuPwVbwonr+OjJ53C3Fx6sy3pZpVN0O/M27nHfASoA
         Ydw/uH7bkp9Jk+yPhzepNfq49aFy1URapAwh814JcufNtLvxN0+O2bLKjJ3D8b+JBuZG
         zYruCUVIsUGlSOmAavEo5Jo/TlXRz9kWYcgH3al7JNt4oZuj8ZsPaaVlvrTmpRi3bInF
         4GYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796042526; x=1796647326;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MsOl4LqrqtYbbt1ycjycxOCQitHRWcCqidNTjXehg10=;
        b=b9VrBXC+WtKAvatoRwz242z+6I1fpnLP2iDLpWBGHWQG2mRG7LNTfmdZu/o/fQCE4j
         ay16W/BbEfaB4oeFq30MP+3TOuFE/Kxh2yGzjM74XU/eLf1BNyO0YQKAuw/muTBeVoLD
         WkSnH3sVnYpqLk2IhoDRhOcIrkf/lJ2MfKoRDqxd+dHIzAuEzQNqxMOGW+y7AzmBNpw7
         iOO9UBXoQx5RXvDR+O4/3cW4yYFeiWr0zjxd04lZfdx8zApVGrr6Wd9gd9JUrPk4TvTw
         /h1bWCd2aVjRRTYnr0NxPDAhuX0amk624+NPyWbDSCpCf3Tbw/VOyBQ5hzPFBvt+gal/
         0sXA==
X-Forwarded-Encrypted: i=1; AL+hErFfTmICtgS/rAJ0bQZVEvFy0bohaY35T0t/ZDL+cHpV65wWGyL0UFJISJUKrCIgoKinI1p5F8Nlqg==@kvack.org
X-Gm-Message-State: APuU4Z9RRR/WOE/zScLSNGRHq6XT9gCb4ui/P0wW3ZAo8OnYf+MA3ALr
	lnyj0iVhj3/UYk8BWQCb5GBAxlZL9Ja6I1MdOYFelBBo2xqABHV+nRBhPR3slXLFO7tt7IJ8Gr3
	e8qmOkKPvRY/RPmMOz2KLmtNk+ZrGrhdFTru0
X-Gm-Gg: AZFdTZdva84bCK5Swi5SAXKFufcf4csnmEq6mP4aKmgOakX1xoY1e0sN7jK6IbHgy7Y
	KiQ43yPRB3GwIHa/rakq7KoLrXHo4M8iRZdal83p/jzTjbMTMdiRPgqP2zF1yCAkfq+S/ErH/st
	Ycakv9TWhPpEuvMEbiPAILR0y1JSKqQJ0vNDYKt7NkmmLltqGAC1xNfvxqFfm4eKpZyqdUYIpzS
	kcapJgC08BQ+Eqx7iXJjAxakI9pax3RNARGKXMv5dyZRo0o8HePKKc0h+QQ+UQXpVAGOo2s6/lg
	SbkRvKyWNwpMNTMpY9dmh7rERKuVyIcLkT5T70Y9HdfCDmnUjMu9gPg3xe6NSRHl3D34K0u3KvS
	/T66VCTZlJGKZLkmN2ZTfj2u9YCkL57zKoOKDo37douAWXt+7I1b8adR6DsA+/EJb36QWDiKkgG
	P7YsRLJF2MOOkJCqIWX3sqavqMdkvfYwPXHrP2krpJgR1AzlbJ70lk
X-Received: by 2002:a05:600c:64c6:b0:4bb:6a75:d04f with SMTP id
 5b1f17b1804b1-4bb88807d96mr638718205e9.8.1796042070524; Mon, 30 Nov 2026
 04:34:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAKEwX=NXSwSiuY65EV5nqFocMLd6-afsiJfgy_ahB2v_MDmcng@mail.gmail.com>
 <CAKEwX=O2McF-gyqJT2a8R5q79+QABCPjULrcjC2CC0v8TnXxJw@mail.gmail.com>
 <CAMgjq7DE4EbeUOrqys1kCjqc8Cte4x+7=T3p0RW_AonRn3_hBA@mail.gmail.com> <CAKEwX=OTDDASS5oWpLV1NMDDbymrUqnXimOSE23TMotUBBhqLg@mail.gmail.com>
In-Reply-To: <CAKEwX=OTDDASS5oWpLV1NMDDbymrUqnXimOSE23TMotUBBhqLg@mail.gmail.com>
From: Nhat Pham <nphamcs@gmail.com>
Date: Mon, 30 Nov 2026 05:34:18 -0700
X-Gm-Features: Aa3M54pOHMEaPFNi87v3n-LiMcjQpIuVhpYY_iveN19JBgbfKo2MvBtAr8fQgrw
Message-ID: <CAKEwX=MzMm2sh=PQO29vA-jCE07TPA8-Gv57L4=T5zAykoG45w@mail.gmail.com>
Subject: Re: Virtual Swap Sync
To: Kairui Song <ryncsn@gmail.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, Chris Li <chrisl@kernel.org>, 
	Baoquan He <baoquan.he@linux.dev>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Barry Song <baohua@kernel.org>, YoungJun Park <youngjun.park@lge.com>, 
	Chengming Zhou <chengming.zhou@linux.dev>, "Lorenzo Stoakes (Oracle)" <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	=?UTF-8?Q?Suren_Baghdasaryan=EF=BF=BC?= <surenb@google.com>, 
	Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Gregory Price <gourry@gourry.net>, 
	Wenchao Hao <haowenchao22@gmail.com>, Jonathan Corbet <corbet@lwn.net>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Tejun Heo <tj@kernel.org>, 
	=?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, Kunwu Chan <kunwu.chan@linux.dev>, 
	Meta kernel team <kernel-team@meta.com>, Linux Memory Management List <linux-mm@kvack.org>, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, 
	"open list:CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)" <cgroups@vger.kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Rik van Riel <riel@surriel.com>, Wei Xu <weixugc@google.com>, 
	Yosry Ahmed <yosry@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: CF72E140010
X-Rspam-User:
X-Stat-Signature: d4c8ksom5ggf8m8pa87ztp161tekxg7f
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796042527-563547
X-HE-Meta: U2FsdGVkX1/y0uagfsId96+cvsK3JdeosRvFk4krspyjiP2ABz6iZ+UYTclCOjEqAqZRynRoCN0QyWOZ3NeZ4+mF3aiZ8wCUMiZC2q7hOHWYFKB0VU/0W2bwjkkSOtEijnTgXtPCGnALYrjm041O8qFkmjI6bmDm7huF54I9EMm5aAxehnywQUhxO8XLYi639OylkPLsw4vuTZYxmGkQBdpB/qLEYYkdeo8uwKRrMFGmtHNCwI1du1R28SM07LZrE8TR3kCmWXL4e7vDIfK3pnKes2rEFU59LGFReLGTP2tuxu+ti5LqqkP74U9R40TXVi/qVmDo8dHvOhG5BWdovLo6hsh4epH+jkJoAF1V0OgTs9Jzwx+nSw/IFJiU60uHLwYMgxFslGlmqGGIcKB11Xp57/TfEd6U8yJpPbuJzIKqgz2p/XsY3oZSoaB6nXc0sh2jfyp1qFXtKSvbZdynDyU1JFxu2XJ6Oj9Vr1k90r9r2zEvLTci8JHdnth4c42PKs6IOCp8Qx6Efk+s0XnnDgCknrEEWBBzW0ljA2OYVBhvO4TpHiHs4gprNfwkGtNgseBxjtn5/73A4f47sY4XkVUBultFLthos/WiSqeyL7K8Bbc1qfmR0r6z4Qe6Z8XWojbM7PdA4ip9ntp7iv7LkmtkQ53d250BB3M5UE9OnJvmH8+sAVMT8dv2xTH5XB+R9SFvcTWUKX/QEZS3jBMrCM11mVv0nQRqnNNQQhxsX+0+Ts78PkE3s1BowgFteKWhMXLwdc8Qe2uInIsE1OL9QV5077OVzgeOluiGD+/wqpHbzR9utPzvmxg1GghTp3Ywt9EYckfIp67VIzlR8mYQwFcFVSZg+zJ1Ss/dUO3dATLcXX0PhiOZG3VHqAnGN/C97mzRu2dHW1gK6EJ63FTov5T41ubcLuT+/A97OOCDhxaU1n9X6XjqGCFoLckZMA+FsL+HxW4O/xrlvggoHoJ
 hJBEs8AX
 l48V5ouyF8E22ddGPY1qIal/hP2vMmhpVFvDrAIPbMAhcZwvbUG23s+UNwp/TkTB0bjjmPk92HuMg6L5RDMucyb7h0aDqEITDFsiI5iW/WEkfxCouqQUUmPSy82IaVR1IACUrgiXAJveN4zqdP0NVpPkVjbQQ08TizhhRC/N4rsREcR9VZvjasbh8huUAargn1NEbLwaUuvRU9Td0ZB8Td93dcs/+SMTiTxKK485VwgxyM5RBtjiArGu1er0c7n1i5Hv0k2l1dWXPlGgA3YQre4/PGrlQefEsQbNTh0daJFZIEoM+EnS9x5JYAnr0z8as9uMbDj6A3HRcWFHVVi+OvjORRw4fqsIPrX1hHURP0b/B21FD4HmErwZ78Kma8xvR7tWlxZOqiGYDi8vW1qfVicQ+iBe+gLR7EQo8QquUzGSl4qKsiXELX4YCGaAmVfBmQFRhVnYa4rDJsmY9NJ8U0Rct0Uo4Ko5s2p2ax63HAIGfMlibiJBq6zJZ/SdwsQ5TA/fQYTwFrtYjRGAotHem65H0mwJRGZL+DeMq4XZ5QP9BxEtjsetTgsbuqo7gMqLRz81zpG6YLd3dLj98/D8YHZ9ucrlaKv7nOxXO+8LkE5s/cCcqzN+USEAhd8yt5UsSLk/KpAxuGvbxznnIxah8msSCBnb2ckY/QZKS4TSZaMfe2HOeLRKWDEby/MR/mAI4CL2OC5U1MsSdFMFXl9H73Ax+/w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 5:26=E2=80=AFAM Nhat Pham <nphamcs@gmail.com> wrote=
:
>
> I think swap sizing is still the wrong interface for this. IMHO, it's
> a crude emulation, with some downsides:

I read that again, and it seems like I'm using limit a bit too
liberally. Let me clarify a bit:

>
> Say the desired logical memory limit is 4GB. We have 2GB of physical
> memory limit, so we emulate that by setting swap size to 2GB. Now say
> I have a hot file cache of 1GB, and 3GB of cold anon. That should be
> allowed, but you'd thrash prematurely or OOM because you can only
> offload 2GB of anon, and compressed anon + 1GB of uncompressed anon +
> 1GB of file cache does not fit in that 2GB limit. If we can just

limit here being physical memory capacity of the VM.

> compressed a bit more all would be good, but this requires knowing
> apriori compression ratio to properly set this limit right.

limit here being the swapfile size.

