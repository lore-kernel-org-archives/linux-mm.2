Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 21DC8606A687
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 09:04:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lpT1wmf1
Received: by kanga.kvack.org (Postfix)
	id 325986B05C0; Fri, 11 Dec 2026 04:04:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2FD3D6B05DE; Fri, 11 Dec 2026 04:04:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1ECDB6B05FB; Fri, 11 Dec 2026 04:04:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id E954E6B05C0
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 04:04:45 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 7897FA09A5
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:04:45 +0000 (UTC)
X-FDA: 85531116930.10.17988D1
Received: from mail-oi2-f1.google.com (mail-oi2-f1.google.com [74.125.231.193])
	by imf03.hostedemail.com (Postfix) with ESMTP id 4E2C82000C
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:04:43 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=lpT1wmf1;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf03.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.231.193 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796979883;
	b=7R2IUmVPhosANdlxo1/NHEqjfbq0nkxD1NZKrW+t81xfU2Nnu7gzUb94BhzPaOMqfF5n1i
	EObeXtZyXyiyjEXslEGp+QkG4EPp25BiPmOw5cJ0HRHl2kYqBLce23AFzE0o+sjWYs2JUh
	Hi+0v20ejrVaRd3Wf2Rj1FF3NfrVEC4=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796979883;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=F3aLCjEOZTEoekO9E4YK2xqtz6926t5qFa+XtcYL9V0=;
	b=2hi5Vw1nUop3o8IIb9M/03H6d0TfQy3WKiazN01yVwmqSn9cCeYDqN3yHvb2IZz5/9pjaA
	NLevq52J1U4PFBap+ChkfsrfafNb7Y/k7Ipk8qpJ7KiC7WAPXj29rqDI3bTbbry1VI8fE5
	l+xCkruF2Mb7kG1uJPucg7tQqWkIn9w=
ARC-Authentication-Results: i=2;
	imf03.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=lpT1wmf1;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf03.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.231.193 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-oi2-f1.google.com with SMTP id 5614622812f47-539d2baa897so281528b6e.0
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 01:04:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796979882; cv=none;
        d=google.com; s=arc-20260327;
        b=Jt8iEFJW7k4IlcrQ0DfE3ID8fZcvUhXBoywrCPivfvrp1MuQUfJ5bfs7Rx4GX3jCib
         7oUdcQ/oNYu8aaN+xXAbxdxHbl6fwxhcA1wZcRZSgyOBIBEp3Ur/WeKMstdaUudd2cMi
         KWGn7OzdV6urUxsBzIsWFpsO1VoBqLUZbxuyBGNFqW1HuARhrung507x+GEUg0x66QhA
         GBqijARRFWsowjAlCOD4y7bZuw3QAWMF3BDnP3J5PqPS459IvycdCrfJIBf4Fw7MbCOW
         VcqJY18vQxT9HkbgGutG/5MEjpveBkS2c95VMXhOjZUbDbnzjqta6PvtjUS30F+ErSw2
         5LEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=F3aLCjEOZTEoekO9E4YK2xqtz6926t5qFa+XtcYL9V0=;
        fh=1l7EBeYebpi7a1z5BQZLgQTOmQmQnaekOhNSh4EfPtQ=;
        b=ZaAdZDflqGxZ3i2cauwzau20KjZ9RKAhf8tHL6nkDYqxOtVdnldKI+HTlMFoS5hZ2i
         JGZrvkpno+SV03MIPqx2MH9KLmjsSu+vB2wXByeVGVebbkPgM7n+CzfHkjv6mngSu0Cn
         eXgzFYslbDCMO8awcyaCr/ssLAOo1Tu2ATpxs34NoI90lda9XsGcYtKZpJZ79ShKilRX
         1VZUIInwvJmlv1PM5rBsG3yeTXLXyn0ujwjWjOJAWC4oeMldIlXB5nFHveOYMjiNuDy3
         /pD6lKvNSAaLP5mds3p6masRdHqZi356usMla7E0B/a9DZfE8yagycBoq2z+V/AGNp/a
         3f7w==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796979882; x=1797584682; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=F3aLCjEOZTEoekO9E4YK2xqtz6926t5qFa+XtcYL9V0=;
        b=lpT1wmf1N44q06Y/kczOscyA4YWrQN3nPJpZwoKD33e2KHFGTXEqQOEJ7UIGnDBWDp
         X7pVKS7Uj6Z22lk6ONTbzPu4vExS9d914fN+wAmUOHocd1bvpg0bDMK4RzFF+XG1W1gr
         O0fMa4BV68XtCoN0O0+aiddVU+3chJZHGLQ++ey7DfaAuB/kAfsqnHJXns+kf3CkAeOc
         eEifNDIxtg3bDpCtRokQVP+hvT3HPBLosNL7/+9VRPGrd8oq3r6qiak58wctO1v7YANo
         C03NffxxD0Tp0aYoecdPqZt5X8tR3ELnZCjuWwoeCO3IcbYnhwn2A+8XThQOUrEePVY9
         XWHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796979882; x=1797584682;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F3aLCjEOZTEoekO9E4YK2xqtz6926t5qFa+XtcYL9V0=;
        b=PUjM93fz+cPSZZcPFnkMD5yaITdML/T6YFBSA8BpgZ9pXBU40CBknD5ihnvGymq2Yu
         pv1691ZoV1f37w9S9dWfOIMre95LcDr/VXrDRfoVT8/15DIPQIVFaoh61wBTHuyOpWWu
         aSD5lbAtY448PzBFzwCr4w4bQ/+penyWLwvaRHHEEQTU9akXqx1ua1tXw/JuKfjGuaTK
         9yt/+FPrdcLq4MqYCWX8rbP/CqiOGIeGDmlWMP95nPp6UKKqK1Zumf9kfBkGjIUFDDbt
         x+VXiQHbxu/KQQljRg7Epmhj1Ir77lTKU/sPHLRNCjwz/9SzvVJx91l0PZ/TJJGKItse
         ZTEQ==
X-Forwarded-Encrypted: i=1; AL+hErFY19TZTTTjPOhrM8PtiP1P4pcFykPMDcYYOJzOhWeWDlqQJpVkgF7Lyyst2fHBcNo0OkVa+ye4JA==@kvack.org
X-Gm-Message-State: APuU4Z/R/V+2vTWD5bUzmrk00mrpX4sRX+jfcvGju8g1X3LmR6TwmYZh
	UXcCx+djYG9o1dPl2fiLTno3JYxP7sEspnzyMx8m8veCunkyJQxqcjOKPtehr7PfdxS3EGR54eu
	dZM/kceikczmS+DBz5kMfn/ci/qjTEkw=
X-Gm-Gg: AZFdTZcCQJsRfANZepZJWV1k6qHGA1N4pbUz7pBkjG1Mu6TUYNyDbowDcP/tUySXydg
	i5iiQS7Oa1pEtyXP4f5yaqMx+rELU2aY1Uh9cO4ikLlNXmWDKo8uL8fKhcelgzF5NPhsT0Mi0C3
	5AWiVNwGadYzpuO1bU2bIN5e5AJYj8MeA0jjMwhXh0nyD7GKr2iFaKP2VTwYh5mDeD6x2/LDcZy
	kwEvQ3Yfl+t/EGnv/+KoH2zyVDRXF3ow4ERONxjB73NpvxCEki+IpXVJ8c7MxrIY7b7f8kKmL7S
	KqqZ5tX9pKsMsyHcjmovD8Vgn0AdUCdeDO3YKtPURwSll37Y9dmLcfiyRNKfQgBeYyNuBpffsxF
	CAtiqX5gZX/cY/luOgBB3xlKiH7ImovQbnlVX+0UZi7VtWbAUrTkneRRp4Je/ZedkSGnywin3WG
	ZbkfGZNtr2V6BGBP6sOZlCk9IgUho=
X-Received: by 2002:a05:6808:50ab:b0:564:5fe0:dd76 with SMTP id
 5614622812f47-57fc6284b72mr2163774b6e.18.1796979882187; Fri, 11 Dec 2026
 01:04:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261112-mglru-memcg-attach-fix-20261112-v1-1-4c3c707ba922@gmail.com>
 <179697482851.480236.883600760611251350.b4-reply@b4>
In-Reply-To: <179697482851.480236.883600760611251350.b4-reply@b4>
From: Aveline Noir <jm5905938@gmail.com>
Date: Fri, 11 Dec 2026 20:04:30 +1100
X-Gm-Features: Aa3M54oqpMTqrXLWWe7c3vpsgY65-FQznn8MESswrREPAW3g6J5ndhAEazZNYoE
Message-ID: <CANOyQmEJyc3apGJZqaqRukjAKjPMUsUK0_EAM7SrkER2DWQkSg@mail.gmail.com>
Subject: Re: [PATCH] mm: multi-gen LRU: migrate every mm owner on memcg attach
To: Xueyuan Chen <xueyuan.chen21@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Yu Zhao <yuzhao@google.com>, Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Brian Geffon <bgeffon@google.com>, 
	"Jan Alexander Steffens (heftig)" <heftig@archlinux.org>, Oleksandr Natalenko <oleksandr@natalenko.name>, 
	Steven Barrett <steven@liquorix.net>, Suleiman Souhlal <suleiman@google.com>, cgroups@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 4E2C82000C
X-Rspam-User:
X-Stat-Signature: 8nytzgkbyuccpkgjgbh634y3ru865xto
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796979883-546464
X-HE-Meta: U2FsdGVkX1/Tm9eqV8zVX8TMvBGzrO5Nho3gffxg7TVAhchyOugTZXTjyys8AEutbZ4ekiUUhMgUr7RuTN17j6SyxGgdv3BrfQ04WqbM2tiU+yLfHosRRUuSTSRSeeHUOlT9Fdn3ccERsOgQ/lxfWciCwTJfbrigPX9PCHYMI46J7YT5Qzcb9RX4Or7ZTcl9Sa7wNlx8KQH2pEiPI1ciMVFj8moJHBXpvnVOGsj0eGjAmdtEi8AjDOwBfrygAq5r9rOVzG3IRDkA98uFr3Vb3o2rubiH3tJscBo/voFlaaX1Z++Y6T44kNixIzm6kkZQSZy1hj7jIqzNsbfnV6e6WU5WprJ04lAwZecAqt/8hpTPN2A2T8cOSX+1nRkOqm4C2WUuDSIvuOPQt2oPt2vqzFxIOuLQ1Mrxfomv3LsR5bKJFBGSy6f16vVfNkQ95ApCVfFm7kEGzpJZWeQIZKW4LK5r4HPu9Jl0Xqx7BuRrffLQjtTAGd+t8d5eWdxLLG1+ANn+qHPBKD3Eoj3VWTSoyxOsusBVZqJfsd5J2ddr9JrP0sAk8sp1gLUG+WU1ftbJaxUWcizp9+l8jPhtAKvPuIdWse+hRRW66MltwnyjAWuwMiTl9KgLyHujJ1zLC0ZzZlCvHJd9Alw8sU10A30JpWI6h0RLrAitI5dP85Nn48YfkZC4tPC/AapmTmtlGRGA5gDozxSqqZqb5u0vOZ8Ky30Ia+eVxcw7d4XjB9JV7FhHz1+9Ip5qkAJq5QWx35C9cZkN8qbW7nZdQsnilomkYELLSTLKX/9XrfZpEq4jLBjTQ6xex2uphCgXKAxkfU+1XLGBst7qeRAcre62fUa8nTFxtZYJhXmsrbEih2R5LHvbju7vRAjfBQ95d+K14xjj4gaBgGt8LrvhZUq8yuRtQ5JsLh1Ilzqw3qw7xVYjvRN4LJzdhuOHJ4JxbRbBZ04O/TsfXz2te/RTEB/F5mh
 nFUOCSS2
 hDTiI/DRQJ7A0PtCIakByHE+VPzY2fpCTs43uUT3FgjSnbxtHtTUaJl71wML4szmf9LdfNT6k1FFGs+hrTh6pYAkKenRj+58pq4ladyRDTFZp5NMIijwzaVwezTMxFuFhu0zawLNgeI03ttrRRwZ0aexzLcTMheTXcWlMCbRrJN458zIeCyWU47NGOsIIR92yM1MkPHeyMOjPFcBqsmyr4WaQ9xx0jVujUJdymDyqbRWfi3ZnITaV+IOqlGY8/qblVOAOWtquhfoabsa8pNEsX4f1wRMt470jF/D5AQIzuKCKos63e/hUGVSBCtOTGEO5imngdj9+HQ6xYWdhoeifvFWKIG9+jX0AOFAs+E73dIXC4xDox8gmysjfdpEEsaDZRoqQ6vVpTWYgwlbkslUD/F8DGZr6GRMk0Vyb8UX0g6QXSYuMcPGvkHU5gWSLBLASzOMouFv92xS0bZ1LHHPBO+V3fsE64U/OrPZdW1fu2ubtqY3mGfHiSvdTy3WdCIVuPstZFy98w0rv0Crd0R/55gx0G4flrhoyMA7vg/zJ+bffO2I61GsOL4TrUbcMr296h3Pp7FnVA/AMOF/jZ3j4PvyI/wFfcbciZgiBGtfvTeLuuX8eLe1F+CbPlGkpreTN7nvSIemmsPwf9+e8HLNWf8X7fzvLFQ1EgfZ+MOhdkaaP2fdA/2WklXRD+wIdqcWUTre+st2t0IAH8kM9P31K3kgN6kr09uU/+5PGuF3Eu+AiqzNI9kjOlDJmmA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Xueyuan,

On Fri, Dec 11, 2026 at 6:40=E2=80=AFPM Xueyuan Chen <xueyuan.chen21@gmail.=
com> wrote:

> I have an idea to reduce the overhead of your patch. Since threads in the
> same thread group share the same mm, could we cache the last successfully
> processed thread group to avoid unnecessary task_lock() calls?

LGTM :) Will do in v2 later.

Thanks,
Aveline

