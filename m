Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DBE86606A327
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 20:21:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q1cIGIu7
Received: by kanga.kvack.org (Postfix)
	id E5C556B05B8; Tue, 15 Dec 2026 15:21:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DE5526B05B9; Tue, 15 Dec 2026 15:21:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C85B86B05BA; Tue, 15 Dec 2026 15:21:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9A9C16B05B8
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 15:21:31 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 2580C803FB
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:21:31 +0000 (UTC)
X-FDA: 85547337582.04.09EF120
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	by imf07.hostedemail.com (Postfix) with ESMTP id 3105D4001A
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:21:29 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=q1cIGIu7;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf07.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 209.85.167.42 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797366089;
	b=4M+MZSdwAriW2faDICZSQD8DLa3iVhK0COtII9A6NKw3AojsAtbMLeMVLx2DecWHJBa+8g
	sRcegK3ay52afDjP+LA9+pHdB7ZP2y5ppARl/eBKm5uXf57HWqSYJ9xSXzx/uYaLjsPE3D
	YtzyRRhorbEC6t5wFiXsouw+Lcr5xtw=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797366089;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FQjLDjo592I/bzdPAQhekakgkVzgKB1tvAqy1p1h04A=;
	b=u3f1RUaTUuL10C8ux04OqJ/n8fb3d6qQrRshq1k9mSskS1NwhOZ9pQzVTOjaU0lXm1qN9t
	qk1Iz0ZELaBDRDU2Kxd6YMnUeG5WCAkE0pxHRJxiYv+VIYal5PNLFvIBFDl8Z3VJFCZRYU
	Idb+lz0ylKMHEwyWEHxRJUIGofG8UCk=
ARC-Authentication-Results: i=2;
	imf07.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=q1cIGIu7;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf07.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 209.85.167.42 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c3a381c84eso809978e87.3
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 12:21:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797366087; cv=none;
        d=google.com; s=arc-20260327;
        b=PGPfV7sntK0JXC8m3EHtniGC+aOxkhcW7h69zi2fLuCNRtC6TCW3njoh+kofCRKUfA
         z6qPB8EecRT1Kwjc/+6KbkoDx8J6U1k06kSEsEKoPZqE3gS6RqiOClz33jfs3DvJ/0cM
         rprz/3YLU1kVbqSIMGCLgsKms5aqBN12UAxSp8V/+HdzDIBl/3PI3ARGexy1COk422jt
         TpzP3vYTO2NqroEck/t9hQOY3YHcDLf+ozuqoT4NJoAZwDY0HEjnLR7b/l/wRQaHmekD
         R1k5rOmvTQX6SQLFkqubyNkc3AIP4mBh0A+iV2Ueuspvqtn6risleHv4/OV3BBwtvee1
         FOmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=FQjLDjo592I/bzdPAQhekakgkVzgKB1tvAqy1p1h04A=;
        fh=/19PeFvnYNBf9KyfF/SgCZ/ojiu2iQ0Hww6K8FYD408=;
        b=XRytYw5EFWxumoNn6jrFbWM5rJoQ6OU2AVHiQL9RWw8fo+coTiDmXtr5/gXCYXKIkE
         V7Ahm0x2SD19dRdEXOZUexCWQfu8sde9qvWuZnv/WYEUmBv11OKFOYnFFWCgJs9zZMcF
         BwFL9yr1outaEUjAbcK8qiNCPPLQtNWH7VoUG/jbTGRFzWRCAvwDHvqt8mBPtBMwPmKr
         IgtZrt5YbJYnKWNYvapALqo/c15MlyWXbgLZL4pYxgpedxhb78v0sMvI52lRe+H3kAiK
         j6KwCWyHIIgjdoqVfJbBrYtibKVIktzrpPjXlwZJEfwvfSi3dzNmqRbedOJF+/hzTe96
         bc9Q==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797366087; x=1797970887; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FQjLDjo592I/bzdPAQhekakgkVzgKB1tvAqy1p1h04A=;
        b=q1cIGIu7Sb+E16q8T/pv9+vEB5mAKJXuJ1nqWWf9s7DTXdJThRfPi1tNSJZDuSIaaX
         jZjvh8hZbhMytLXZdyZs+Sdx9oez3xbBELosEj6Tq1h9bInmQT94mCxIGJN20KXhUl88
         kpJR5PDmmBBP/2pZ6UYcNQwLc+o9fMXxxv7vvS69lhqh8XihDW5fmF3204MV/dsfcGWJ
         ++hzOK3CwKR4Go+3b56+WpvJyvk9/9Cngoa4rTOUvg8DH86I2JQ0lHAiKbdRAuleGKhb
         ylQmjC05T+hcUy70aVy9vB75wuqGes6La0bL8vpZQM7G4QB2GD9rxD6wuQS1ij3tGKxy
         fHzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797366087; x=1797970887;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FQjLDjo592I/bzdPAQhekakgkVzgKB1tvAqy1p1h04A=;
        b=tPjnjKqUqtwgwbIOEBK02+wFe6uba0/OCVt8NKmuLILYNzRsWftVNUnMTZ7v/d2tBD
         c2kPIR6PwEj+T/8aw2IdyMjnAW5rj13Xghz4QJirf1uaL9ZgbWmN8x4E1UtamyNjOIbi
         e0nD935fmEBNYMY3L06cqgqFZ35mYLQtQjgtOZxdnaT5SGrYwPAYcOS4eo3euSnRfi9G
         bv2+NrBc+q+3WPbnwjXR9UEJm8WcAhWx3TMOKkDXkkFAOJDd0HSuBvknhr/z3zd2RZXn
         DzeGd7+l7eILgGnjagv2cxcTQ1h+Iouy27woZRvCU3hYiYIAeaww/k98W44Lqk1WUyGz
         WHVQ==
X-Forwarded-Encrypted: i=1; AL+hErHnamecBV7V4CIRUSPdVY6jFpqVwfw7XOEp57lV1XxKI/sGM60SdEzEmaiO0gClmCoxl4kNTduYAw==@kvack.org
X-Gm-Message-State: AB4q+uHNIzCMNHXfS5n0dK0ZTIkrv3ppMPuAvGqZdYkZFQY9XVZ7wJdX
	upv5EK/vb/cgZOdoI3p4ZYSHWPEyxMi0zLxWcpTpv8ycpLI/AtzygEhOGIszcQjVlk1kNGamA1D
	oOXY28V8g99SRC85y4v6et8IhGisk74A=
X-Gm-Gg: AZFdTZfPVK40zmLgsJAnhSbwZV0O42tnQO9YnwjTMis8q8bpIA4Xq1S86ntCGGmaDWD
	dNh95HEz28ovaUK93yoJR68Gz7W9ffb61HDp6FOLsbNEuWXpGc3Bmr7ORksrQfkvqK3Vn3qK9kv
	YqCLsq38qto4RO7imHJFv8tW/awTsQF83u3UreEoME8Iw9ZPOCKSp5tdPB4xpwXvQAs7GjAT/ht
	OxbTCthzKiu4t6smNCbm1ZDTq50ffgbsvjSAndWzBnSw468l+hyXYEHs5+pEIIjpFAEa8p1HALJ
	Kpvj2X1JfrdDs+Wqa5yjH7Gbjko+kUCk1ch8o2TltCjGt7mT2TEb08ILTTxTJKZo3n1O/LL6/2B
	tjAHxjyAB3yBmrySym+sOzBluZW2nsPzKqb5Y
X-Received: by 2002:a05:6512:1109:b0:5c0:c5e:3d7 with SMTP id
 2adb3069b0e04-5c54bff82c5mr87175e87.52.1797366087033; Tue, 15 Dec 2026
 12:21:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215084216.426-1-kanchanapsridhar2026@gmail.com> <CAO9r8zP77ff9HRTCQw=n-Va=VhVK+2HsMGA=ZZ8-MeWN-tvsFw@mail.gmail.com>
In-Reply-To: <CAO9r8zP77ff9HRTCQw=n-Va=VhVK+2HsMGA=ZZ8-MeWN-tvsFw@mail.gmail.com>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Tue, 15 Dec 2026 12:21:14 -0800
X-Gm-Features: Aa3M54rar2s_bYR09WcwGLt_yqd_8ErNI_VQg0rdCqMgd7cC1BWIp1Ytx6AkVTM
Message-ID: <CACpmpoem0=RmzV-M-RcRTa-KkE-rPTQiGxBYtw4faYOkuj-riA@mail.gmail.com>
Subject: Re: [PATCH v7 00/10] Batched zswap_store() framework with compression batching
To: Yosry Ahmed <yosry@kernel.org>
Cc: hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: multipart/alternative; boundary="00000000000026293b0662b1e7ab"
X-Stat-Signature: uezd33jkwwcuehqa1uzd19nb58u9edaq
X-Spam-Status: No, score=0.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 3105D4001A
X-Rspamd-Server: rspam07
X-HE-Tag: 1797366089-971879
X-HE-Meta: U2FsdGVkX1/GKyreb4loUgGsxC4ugwj6GKN7DVZ/3t75NRKh9O6Ki/O742s9HO3EpbxGdheXohT2RSmttIpUfeRWfNZd5EyI7ljv6HssyvIvwpPgBxdDJzEuqcVqckfuzFEf/es+/b42ayM/tHsIAW+h4k0uWEJ+z68r1M+4YRgGdJXgtFK9PqaeJHmvhk6uOQe6vwi4Cr9m4NjhYt3HAcNdLaRFxOhQNbeWI+AKk7m1p6nkiQYyQt2WXAJbLCw3Q4KmN9GD1l0wkwTgzqlJtn4BvQD3gkW1IPWK2BV8CPcQ+vR1kiv5Pf7mz7WtAtbgjV3gc+GiScYr9lJo7BYuVtRW6p14ELEp8qa2knM4zfj2LVZwnsxna+DO0R+s56EXNcCqdMMGU2KJsQdsfGEmirRvEsDZyJDNhqod186zHZUFEH/sH/zz4bRjVfK/R1EjP3+2pNKxaV7ey+Xu0EjwUQxkc6cA+OmKeiM1ylqzGsX8WDp72P8Igj5RJVKCFwY8SguA9cK0ffdMKMEjwTQ0M3sb27cfYYJnMgyfRDkfcr8ekH3/i68jGqN81mTdZs4hHRfFJ7Slx93Lh1hel5ZV32L+JXdx8qzgJKC+DUt56zPqfXy/xRdvABErMJGT8TOZnQFlpFMVpVs9SqupnrcQGIJSSGGsvX2fvh2ee9PZB6KDFgLmdghpyY4rqyJ4lTEN3YfI37vDOTT2tTXdRoqtp3PqCfWe8YbyQCfc3+zDl2E96EetR1Ib1zaDSB6XsplrgNgBEUlRmvZ3Rq0zZqgEPGuPutFANEC66/JPclx5En+3ouJV0p5BhlHcUlxHb4Lt5EO8CKfIM5hn42JVutHa3rdIRaUK3uwYHQd8hsF48U5vasgYW74uLII+tOOK8rJrCgKKcaAEwZ6WgmdfzmRhv0GgLcsspOv0QFPJqhvZ1CFlLwZytPSUUBkJb2bOpy1C7YSgbBmt/3pYZcU4s6E
 MVG3g5L9
 INrTuDkoHD4EvnHjMw4VPRLaH+V6/CVNBzlobdAlhNm6hCLZKjTAM6vL6TEFQ4nk1KAYBfBcF4UUi5Qv/7qSVg32ZWpbodleOZ4U7+XiPUyXIZs25F2+nnFuQtspmT70ENYf18n1chK9N19mU67ZZOGSjd8JZjmnVA4ZfXUjYV3epZrhGYBXqcTiBp/gOO25sIAF6LPDG+rGf/ki6dQgX81ANXlkIZkeJKxsBb0WMZNJha7N76FC2SpB2Tgpf5CgCu7Nj8dmhNFLdwy5lc4JcMh35tjRvTRVtZKFxpG1bnMdCVrh3MhcpmUmJ1w57XlR0nhx/W+85z9pG5RGDQ1ZGq7k7Eeh0r/ZsjsMK/KRp6UdtQi5ri3sAw+b0+3kUDMfd62svtf4n8aWSMPTNUKiPaTFhIpspTppBOKiuMx0GfldtNUPpZB3SOUBJKfs59WxeKSwHdNlVMKoaG1A2h0NtoKHFvl5R2rYGBdWYQqVxhdxc3sOKeuur+9X0BIGF+gvauRVdMKF79ZJSutcln0Q3cBAk0mv8d/itP0Y3dVM+tvbQjQ9oWkAlNU+I8sUyt1RxF3dVKdUdmBIK42SQgT/gL3QOmAEXyEBgWf16gvTAX3JljyozcEIZUbNP2l2WijmvPpBbB9FSMFtFh2gsdxKArI0vUElFcijj3AmNscZ0eT+obSBeGEarqThEjjybpsW5u+7L51x7yCEEOgdntqxDQamP2OAxDu+rjtbVABQhe2lSXYEk09Y/riXb92bvTt9BJDiQfyzzP6YjvE6LR9eOBN9aWj4hCcJMvBlWJaB2P+lu7yLhKbz/VSPO+husN208VDi5XNIq2NL2jga2GrHjPtJPZaTPFWZEAgoz
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--00000000000026293b0662b1e7ab
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 11:26=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wro=
te:

> On Tue, Dec 15, 2026 at 12:42=E2=80=AFAM Kanchana P. Sridhar
> <kanchanapsridhar2026@gmail.com> wrote:
> >
> >
> > v7: Batched zswap_store() framework with compression batching
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> In case it wasn't clear, my NACK still stands, and will remain
> standing until the feedback I have given in previous versions is
> properly addressed. Sending a new version after a NACK without a
> response or any attempt to actually address it is.. a choice.
>

Hi Yosry,

I have addressed all your comments, and Sashiko's. Please see the "Changes
since v6" section of v7. I have posted incremental data on patches 3, 4,
and 10 to clearly quantify the gains with the Silesia dataset, where there
is no ambiguity wrt zsmalloc page locality because Silesia is an industry
standard compression dataset.

I realize you have objected to zswap_compress() batching that I have
included in the latter half of v7. However, I urge you to take a look at
incremental data on batch compression gains in zswap_store() latency posted
in patch 10 and reconsider.

I hope we can agree that the data should guide your decision on Ack/Nack.

Thanks for providing the folio_memcg_zswap_writeback_enabled() API. Based
on Sashiko's suggestions, some of your other feedback was either directly
addressed, or covered/obviated by the v7 changes.

Benchmarking data:

=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
    usemem30 with Silesia, ZSTD, PMD folios, 100% over-commit
                Average across 10 iterations
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
                    mm-unstable            p3           p4           p6
     p10    Gain
                     12-12-2026
             v7
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
 Workload metrics:
 -----------------
 Sys time (sec)       3,737.9983   3,725.2198   3,731.5372   3,710.4901
3,698.1512   -1.07%
 CoV Sys time              0.85%        0.85%        0.63%        0.69%
   0.67%
 Throughput (KB/s)        63,311       63,329       63,260       63,705
  63,815   +0.80%
 CoV Throughput            0.99%        0.88%        0.71%        0.86%
   0.80%
 zswap_store()        2,285.2471   2,271.4653   2,265.9400           **
2,262.5814   -0.99%
  aggregate latency
  (sec)
 CoV zswap_store()         0.04%        0.04%        0.03%           **
   0.03%
  latency

 zswap_store() bpftrace latency distribution - PMD folios:
 ---------------------------------------------------------
 Average (us)         16,006.664   15,925.824   15,850.314           **
15,772.051   -1.47%
 p50 (us)             16,883.760   16,801.496   16,713.317           **
16,638.863   -1.45%
 p95 (us)             20,323.428   20,269.154   20,199.495           **
20,106.987   -1.06%
 p99 (us)             20,689.746   20,591.615   20,543.885           **
20,442.296   -1.20%
 Calls                   922,601      922,600      922,607           **
 922,600

 zswap_store() bpftrace latency distribution - 4K folios:
 --------------------------------------------------------
 Average (us)            29.383        29.155       29.203           **
  29.345   -0.13%
 p50 (us)                29.310        29.068       29.114           **
  29.283   -0.09%
 p95 (us)                31.924        31.695       31.709           **
  31.817   -0.34%
 p99 (us)                33.835        33.533       33.509           **
  33.642   -0.57%
 Calls              275,147,524   275,130,861  275,170,246           **
 275,162,578
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

Thanks,
Kanchana

--00000000000026293b0662b1e7ab
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: base64

PGRpdiBkaXI9Imx0ciI+PGRpdiBkaXI9Imx0ciI+PGJyPjwvZGl2Pjxicj48ZGl2IGNsYXNzPSJn
bWFpbF9xdW90ZSBnbWFpbF9xdW90ZV9jb250YWluZXIiPjxkaXYgZGlyPSJsdHIiIGNsYXNzPSJn
bWFpbF9hdHRyIj5PbiBUdWUsIERlYyAxNSwgMjAyNiBhdCAxMToyNuKAr0FNIFlvc3J5IEFobWVk
ICZsdDs8YSBocmVmPSJtYWlsdG86eW9zcnlAa2VybmVsLm9yZyI+eW9zcnlAa2VybmVsLm9yZzwv
YT4mZ3Q7IHdyb3RlOjxicj48L2Rpdj48YmxvY2txdW90ZSBjbGFzcz0iZ21haWxfcXVvdGUiIHN0
eWxlPSJtYXJnaW46MHB4IDBweCAwcHggMC44ZXg7Ym9yZGVyLWxlZnQ6MXB4IHNvbGlkIHJnYigy
MDQsMjA0LDIwNCk7cGFkZGluZy1sZWZ0OjFleCI+T24gVHVlLCBEZWMgMTUsIDIwMjYgYXQgMTI6
NDLigK9BTSBLYW5jaGFuYSBQLiBTcmlkaGFyPGJyPg0KJmx0OzxhIGhyZWY9Im1haWx0bzprYW5j
aGFuYXBzcmlkaGFyMjAyNkBnbWFpbC5jb20iIHRhcmdldD0iX2JsYW5rIj5rYW5jaGFuYXBzcmlk
aGFyMjAyNkBnbWFpbC5jb208L2E+Jmd0OyB3cm90ZTo8YnI+DQomZ3Q7PGJyPg0KJmd0Ozxicj4N
CiZndDsgdjc6IEJhdGNoZWQgenN3YXBfc3RvcmUoKSBmcmFtZXdvcmsgd2l0aCBjb21wcmVzc2lv
biBiYXRjaGluZzxicj4NCiZndDsgPT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PTxicj4NCjxicj4NCkluIGNhc2UgaXQgd2FzbiYjMzk7
dCBjbGVhciwgbXkgTkFDSyBzdGlsbCBzdGFuZHMsIGFuZCB3aWxsIHJlbWFpbjxicj4NCnN0YW5k
aW5nIHVudGlsIHRoZSBmZWVkYmFjayBJIGhhdmUgZ2l2ZW4gaW4gcHJldmlvdXMgdmVyc2lvbnMg
aXM8YnI+DQpwcm9wZXJseSBhZGRyZXNzZWQuIFNlbmRpbmcgYSBuZXcgdmVyc2lvbiBhZnRlciBh
IE5BQ0sgd2l0aG91dCBhPGJyPg0KcmVzcG9uc2Ugb3IgYW55IGF0dGVtcHQgdG8gYWN0dWFsbHkg
YWRkcmVzcyBpdCBpcy4uIGEgY2hvaWNlLjxicj48L2Jsb2NrcXVvdGU+PGRpdj48YnI+PC9kaXY+
PGRpdj5IaSBZb3NyeSw8L2Rpdj48ZGl2Pjxicj48L2Rpdj48ZGl2PkkgaGF2ZSBhZGRyZXNzZWQg
YWxsIHlvdXIgY29tbWVudHMsIGFuZMKgU2FzaGlrbyYjMzk7cy4gUGxlYXNlIHNlZSB0aGUgJnF1
b3Q7Q2hhbmdlcyBzaW5jZSB2NiZxdW90OyBzZWN0aW9uIG9mIHY3LiBJIGhhdmUgcG9zdGVkIGlu
Y3JlbWVudGFsIGRhdGEgb24gcGF0Y2hlcyAzLCA0LCBhbmQgMTAgdG8gY2xlYXJseSBxdWFudGlm
eSB0aGXCoGdhaW5zIHdpdGggdGhlIFNpbGVzaWHCoGRhdGFzZXQsIHdoZXJlIHRoZXJlIGlzIG5v
IGFtYmlndWl0eSB3cnQgenNtYWxsb2MgcGFnZSBsb2NhbGl0eSBiZWNhdXNlIFNpbGVzaWEgaXMg
YW4gaW5kdXN0cnkgc3RhbmRhcmQgY29tcHJlc3Npb24gZGF0YXNldC48L2Rpdj48ZGl2Pjxicj48
L2Rpdj48ZGl2PkkgcmVhbGl6ZSB5b3UgaGF2ZSBvYmplY3RlZCB0byB6c3dhcF9jb21wcmVzcygp
IGJhdGNoaW5nIHRoYXQgSSBoYXZlIGluY2x1ZGVkIGluIHRoZSBsYXR0ZXIgaGFsZiBvZiB2Ny4g
SG93ZXZlciwgSSB1cmdlIHlvdSB0byB0YWtlIGEgbG9vayBhdCBpbmNyZW1lbnRhbCBkYXRhIG9u
IGJhdGNoIGNvbXByZXNzaW9uIGdhaW5zIGluIHpzd2FwX3N0b3JlKCkgbGF0ZW5jeSBwb3N0ZWQg
aW4gcGF0Y2ggMTAgYW5kIHJlY29uc2lkZXIuPC9kaXY+PGRpdj48YnI+PC9kaXY+PGRpdj5JIGhv
cGUgd2UgY2FuIGFncmVlIHRoYXQgdGhlIGRhdGEgc2hvdWxkIGd1aWRlIHlvdXIgZGVjaXNpb24g
b27CoEFjay9OYWNrLjwvZGl2PjxkaXY+PGJyPjwvZGl2PjxkaXY+VGhhbmtzIGZvciBwcm92aWRp
bmcgdGhlIGZvbGlvX21lbWNnX3pzd2FwX3dyaXRlYmFja19lbmFibGVkKCkgQVBJLiBCYXNlZCBv
biBTYXNoaWtvJiMzOTtzwqBzdWdnZXN0aW9ucywgc29tZSBvZiB5b3VyIG90aGVyIGZlZWRiYWNr
IHdhcyBlaXRoZXIgZGlyZWN0bHkgYWRkcmVzc2VkLCBvciBjb3ZlcmVkL29idmlhdGVkIGJ5IHRo
ZSB2NyBjaGFuZ2VzLjwvZGl2PjxkaXY+PGJyPjwvZGl2PjxkaXY+QmVuY2htYXJraW5nIGRhdGE6
PC9kaXY+PGRpdj48YnI+PC9kaXY+PGRpdj49PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT08YnI+wqAgwqAgdXNlbWVtMzAgd2l0aCBTaWxlc2lhLCBaU1RELCBQTUQgZm9saW9zLCAx
MDAlIG92ZXItY29tbWl0PGJyPsKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIEF2ZXJhZ2UgYWNyb3Nz
IDEwIGl0ZXJhdGlvbnM8YnI+PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PGJy
PsKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIG1tLXVuc3RhYmxlIMKgIMKgIMKgIMKgIMKg
IMKgcDMgwqAgwqAgwqAgwqAgwqAgcDQgwqAgwqAgwqAgwqAgwqAgcDYgwqAgwqAgwqAgwqAgwqBw
MTAgwqAgwqBHYWluPGJyPsKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgMTItMTItMjAy
NiDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDC
oCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoHY3PGJyPj09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PTxicj7CoFdvcmtsb2FkIG1ldHJpY3M6PGJyPsKgLS0tLS0tLS0tLS0t
LS0tLS08YnI+wqBTeXMgdGltZSAoc2VjKSDCoCDCoCDCoCAzLDczNy45OTgzIMKgIDMsNzI1LjIx
OTggwqAgMyw3MzEuNTM3MiDCoCAzLDcxMC40OTAxIMKgIDMsNjk4LjE1MTIgwqAgLTEuMDclPGJy
PsKgQ29WIFN5cyB0aW1lIMKgIMKgIMKgIMKgIMKgIMKgIMKgMC44NSUgwqAgwqAgwqAgwqAwLjg1
JSDCoCDCoCDCoCDCoDAuNjMlIMKgIMKgIMKgIMKgMC42OSUgwqAgwqAgwqAgwqAwLjY3JSDCoCA8
YnI+wqBUaHJvdWdocHV0IChLQi9zKSDCoCDCoCDCoCDCoDYzLDMxMSDCoCDCoCDCoCA2MywzMjkg
wqAgwqAgwqAgNjMsMjYwIMKgIMKgIMKgIDYzLDcwNSDCoCDCoCDCoCA2Myw4MTUgwqAgKzAuODAl
PGJyPsKgQ29WIFRocm91Z2hwdXQgwqAgwqAgwqAgwqAgwqAgwqAwLjk5JSDCoCDCoCDCoCDCoDAu
ODglIMKgIMKgIMKgIMKgMC43MSUgwqAgwqAgwqAgwqAwLjg2JSDCoCDCoCDCoCDCoDAuODAlIMKg
IDxicj7CoHpzd2FwX3N0b3JlKCkgwqAgwqAgwqAgwqAyLDI4NS4yNDcxIMKgIDIsMjcxLjQ2NTMg
wqAgMiwyNjUuOTQwMCDCoCDCoCDCoCDCoCDCoCAqKiDCoCAyLDI2Mi41ODE0IMKgIC0wLjk5JTxi
cj7CoCBhZ2dyZWdhdGUgbGF0ZW5jeSDCoCDCoCDCoCDCoCDCoCDCoDxicj7CoCAoc2VjKSDCoCDC
oCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoDxicj7CoENvViB6c3dhcF9zdG9yZSgpIMKg
IMKgIMKgIMKgIDAuMDQlIMKgIMKgIMKgIMKgMC4wNCUgwqAgwqAgwqAgwqAwLjAzJSDCoCDCoCDC
oCDCoCDCoCAqKiDCoCDCoCDCoCDCoDAuMDMlIMKgIDxicj7CoCBsYXRlbmN5PGJyPsKgPGJyPsKg
enN3YXBfc3RvcmUoKSBicGZ0cmFjZSBsYXRlbmN5IGRpc3RyaWJ1dGlvbiAtIFBNRCBmb2xpb3M6
PGJyPsKgLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tIDxicj7CoEF2ZXJhZ2UgKHVzKSDCoCDCoCDCoCDCoCAxNiwwMDYuNjY0IMKgIDE1LDky
NS44MjQgwqAgMTUsODUwLjMxNCDCoCDCoCDCoCDCoCDCoCAqKiDCoCAxNSw3NzIuMDUxIMKgIC0x
LjQ3JTxicj7CoHA1MCAodXMpIMKgIMKgIMKgIMKgIMKgIMKgIDE2LDg4My43NjAgwqAgMTYsODAx
LjQ5NiDCoCAxNiw3MTMuMzE3IMKgIMKgIMKgIMKgIMKgICoqIMKgIDE2LDYzOC44NjMgwqAgLTEu
NDUlPGJyPsKgcDk1ICh1cykgwqAgwqAgwqAgwqAgwqAgwqAgMjAsMzIzLjQyOCDCoCAyMCwyNjku
MTU0IMKgIDIwLDE5OS40OTUgwqAgwqAgwqAgwqAgwqAgKiogwqAgMjAsMTA2Ljk4NyDCoCAtMS4w
NiU8YnI+wqBwOTkgKHVzKSDCoCDCoCDCoCDCoCDCoCDCoCAyMCw2ODkuNzQ2IMKgIDIwLDU5MS42
MTUgwqAgMjAsNTQzLjg4NSDCoCDCoCDCoCDCoCDCoCAqKiDCoCAyMCw0NDIuMjk2IMKgIC0xLjIw
JTxicj7CoENhbGxzIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIDkyMiw2MDEgwqAgwqAgwqA5
MjIsNjAwIMKgIMKgIMKgOTIyLDYwNyDCoCDCoCDCoCDCoCDCoCAqKiDCoCDCoCDCoDkyMiw2MDAg
PGJyPsKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKg
IMKgIMKgIMKgIMKgIMKgIMKgIMKgPGJyPsKgenN3YXBfc3RvcmUoKSBicGZ0cmFjZSBsYXRlbmN5
IGRpc3RyaWJ1dGlvbiAtIDRLIGZvbGlvczo8YnI+wqAtLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLSA8YnI+wqBBdmVyYWdlICh1cykgwqAgwqAg
wqAgwqAgwqAgwqAyOS4zODMgwqAgwqAgwqAgwqAyOS4xNTUgwqAgwqAgwqAgMjkuMjAzIMKgIMKg
IMKgIMKgIMKgICoqIMKgIMKgIMKgIDI5LjM0NSDCoCAtMC4xMyU8YnI+wqBwNTAgKHVzKSDCoCDC
oCDCoCDCoCDCoCDCoCDCoCDCoDI5LjMxMCDCoCDCoCDCoCDCoDI5LjA2OCDCoCDCoCDCoCAyOS4x
MTQgwqAgwqAgwqAgwqAgwqAgKiogwqAgwqAgwqAgMjkuMjgzIMKgIC0wLjA5JTxicj7CoHA5NSAo
dXMpIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgMzEuOTI0IMKgIMKgIMKgIMKgMzEuNjk1IMKgIMKg
IMKgIDMxLjcwOSDCoCDCoCDCoCDCoCDCoCAqKiDCoCDCoCDCoCAzMS44MTcgwqAgLTAuMzQlPGJy
PsKgcDk5ICh1cykgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAzMy44MzUgwqAgwqAgwqAgwqAzMy41
MzMgwqAgwqAgwqAgMzMuNTA5IMKgIMKgIMKgIMKgIMKgICoqIMKgIMKgIMKgIDMzLjY0MiDCoCAt
MC41NyU8YnI+wqBDYWxscyDCoCDCoCDCoCDCoCDCoCDCoCDCoDI3NSwxNDcsNTI0IMKgIDI3NSwx
MzAsODYxIMKgMjc1LDE3MCwyNDYgwqAgwqAgwqAgwqAgwqAgKiogwqAyNzUsMTYyLDU3OCDCoDxi
cj49PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT08YnI+PC9kaXY+PGRpdj48YnI+
PC9kaXY+PGRpdj5UaGFua3MsPC9kaXY+PGRpdj5LYW5jaGFuYTwvZGl2PjxkaXY+PGJyPjwvZGl2
PjxkaXY+PGJyPjwvZGl2PjxkaXY+PGJyPjwvZGl2PjxkaXY+wqA8L2Rpdj48L2Rpdj48L2Rpdj4N
Cg==
--00000000000026293b0662b1e7ab--

