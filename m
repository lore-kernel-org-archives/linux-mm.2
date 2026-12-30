Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BF9AB606A683
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 16:04:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kbjqwfu5
Received: by kanga.kvack.org (Postfix)
	id BAFEC6B05B7; Wed, 30 Dec 2026 11:04:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B88146B05BB; Wed, 30 Dec 2026 11:04:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A9EF16B05BC; Wed, 30 Dec 2026 11:04:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 8D2A36B05B7
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 11:04:26 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 0334C120C49
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 16:04:25 +0000 (UTC)
X-FDA: 85601121732.09.8094A7C
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	by imf02.hostedemail.com (Postfix) with ESMTP id 1C54380006
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 16:04:23 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Kbjqwfu5;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf02.hostedemail.com: domain of moha.bekh.pro@gmail.com designates 209.85.210.51 as permitted sender) smtp.mailfrom=moha.bekh.pro@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798646664;
	b=0L9Fm4XHfT1bThxWJcXJn6GdIQYmmpHH5uig7H0PcZhGbLZ1O3wm0oupAPN3GwIiKaUfz1
	yOiyQyVVHIAayj8LHvpTWr0AIUvDxBFKsWr2qunERhHMGqXzg8tyrqvmY9KuMU2T5F581X
	K7Jpkor1ulO3FnEWD8M54kWxCvpwgm4=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798646664;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=g4Lke0cdvudxOpzhfy4NtZ90zSQ3Be1DPaBrjVYQHeg=;
	b=QicWlr3XLlmYNpfz2i+1wYBqmQvSRB/kNUCRHswQEWS/xoYL1BN6x0iNwPPu1sIXHHW3jG
	Vp4TaSEpcR07o7aaY7aQV/yH66LatW4Wtzaq2tg0z8eLWkGJZnvvDkTmU0uuUPeKgvRDWO
	ElZmAdQpf1uZ4+k351KPxv8IbY5ualQ=
ARC-Authentication-Results: i=2;
	imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Kbjqwfu5;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf02.hostedemail.com: domain of moha.bekh.pro@gmail.com designates 209.85.210.51 as permitted sender) smtp.mailfrom=moha.bekh.pro@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-86882c3d721so664641a34.0
        for <linux-mm@kvack.org>; Wed, 30 Dec 2026 08:04:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798646663; cv=none;
        d=google.com; s=arc-20260327;
        b=jH5uaWUySgRUZOKGEvxIXFCO9IVUr7PVgEPFX93m15kJW4Mh/VAbFtU6cnJ92MUkPv
         nmN7Fcrb3f3vaB8bwe4I1PXlwo3cyXKJvffZh7UmjThkIbVFoFBUTbeV1T0kh5/XFlnu
         z4A/zDp/z6roqGMn8doVe55BBEz+0jTwKGjAS0nDSbGgyUGFuJZTbHMBfn8/8nVapXZa
         cVUodDwLpV9ANsXYVzSkiVqt+Y8RZsINEDIl2Gqb9zDCPbJw2LwBw4p5rpKCTxE6iwdo
         QmPog3sOAr6oI5Dc9hFfc9eWCREkbt7PfNXjXg10r43KW2um8gxNSM+H3Q/zrfw0Rsu+
         5zbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=g4Lke0cdvudxOpzhfy4NtZ90zSQ3Be1DPaBrjVYQHeg=;
        fh=LBiDpBW7/8KDZZFlamS+/JpmBAKSgj2fmQ0Lo2t11ng=;
        b=HfmHIcq6gaMOVtDsx88we2VNqXSkUgJhhnTRAdT3v1hw+USR1tWPbDnHIKq4J5FzLp
         qNg7nF+Jr9sHafNvjSJ2/362m4LxcJ2cwfJfo0faNlEKX0mCH06VjILbJYWcKuPq9Odl
         9zmU6TjoFgVZtK6GMWPzx6FaHgB8H40SGPiyu2WhEVFSj7CqM8EJuPYnhr7p05N+UuKI
         yhzVjjQGLZ+u8kosuWuOi/Rn1Gr69YAa2VdsD+3t8Qzihc0rQXYVRYSLeIO4FPYLd8cK
         svngoBXwBiwmS+mKlUO+c9XuZSjGjCeKxk/Eoxcd0Sg9987IfDL5MkkXXHc5zQahPob+
         y9sg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798646663; x=1799251463; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g4Lke0cdvudxOpzhfy4NtZ90zSQ3Be1DPaBrjVYQHeg=;
        b=Kbjqwfu5W0dqRDm1FB5QyXPi0JHUP2iv7rI5O/+m4aN8OwkN6ehX+rkFEIYkhiLTH0
         Bd+0Wg7fhsjcn/5A2GOxsS099nJgsnu1uPrEsgwEQNsFkcbaP41TolQns+2GAuTLQnlb
         /V65gh2URP48R9DFl4VWfXjjmvQ6gtijNYtg0zD8BOgdhCBroH4W5hMsbxjnL8oE8e9d
         eJ3DhwYyCrSUxdsRFlBU32fuI6AY23xRTVH0Bt7Mn7+zivbf497oV/KoFFG90hwWR2nb
         DP/LcWpvdDtqTsPANIZZaGWUrzGi92G6nApqL749bKLaexjkZqtMAXOBfTOkYFKEyTqf
         tI9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798646663; x=1799251463;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=g4Lke0cdvudxOpzhfy4NtZ90zSQ3Be1DPaBrjVYQHeg=;
        b=l3y6zt5/o8T9PD/DN1UAmsF8srIbvwti0mZQkJ4YvViDv8OzVd4O3CRN7qdPtNn/K1
         3Brdnb0XUtYesM1NHxfhrhz7jH+E/2H/Ky/GxbzmyUuF46XpGEZqqAhmWlN7dB1h2hwi
         UumzXM+LSV9EjSxwbX05m4oNTqVEQy1tWXXcIYRdFJjAv9oS2ainTUE+4UAF9MZGvquM
         QE7jwYfd7vPpgMj4K136PT5scaVsJjGdkcTXB7/pOX2bqEHX7Y1RSw5OUoVP/F/Z2Kpq
         O7f2Ak60iNiaifFDD9qGXkFB+RW0K45RvF8q8zZEeOGD+3x4jDvXAG3KftHPViVQD18L
         lRUw==
X-Forwarded-Encrypted: i=1; AL+hErERbzrcimXMC2u5ts96FLfLM97ru6YRz0+hxS2y5alE2s6R2q+WCoWOA7xNmBiyHYvh0wRUafVdFg==@kvack.org
X-Gm-Message-State: AB4q+uH2B51r6FYj2hD81e2+oFQcS9HuDyVuMRqoVWsuHDq2XdmaL9a3
	cIlK4vut3ZklD+073ZP69e4UNC0WVso7pBVTmHuC0AcNAaZc3DqOm+1Ig8D950WrV0L0vWT4Lnd
	FNfwsZF0jsgN/T7oYAVH90p3kr3NgJEA=
X-Gm-Gg: AZFdTZen9Hzsu02B9KFw95NUB64cLyqKijTl1uNF3WkmHvx3gsDsI5RVLSDnMKHC95f
	Cjl+pOcm3nLRcjgGdMu390H/qCbAyGVA/PtnPyF+HCUtRWRO9d1grQ7w2tAYB1MtELnGugnVubf
	LzhuzrfA0Gk2Z45P+2Nw8tzp11JE4cNCQ/BfdU/N6qUphnvvSa6DXTdt2WzeCO9azDYqGn0gDtG
	iby7HAxq77B7026EGrOlJZl6G/ezIgl8OZtaMaL+6QIWL7hHxDS4G5/1IspuaQ2LIUXS9+vXXE1
	QzTeHZ2cfiPt7p5HK3U2055Pr05DhodNnS/RCExloOxKy93MSh2UFaI0OU1F5peBi1HPnZshLW0
	wMk2nOovdiu7qKUrPDjvgf7wKRH1RmmQN4D5Drw+wEG/o/g0gxLYaiYWivKtSX+72Zyj5DbPDRl
	fEqfGR6SX+RCUx
X-Received: by 2002:a05:6808:c236:b0:581:4c78:2927 with SMTP id
 5614622812f47-5899cabccb5mr21861368b6e.36.1798646662659; Wed, 30 Dec 2026
 08:04:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261230135934.77825-1-moha.bekh.pro@gmail.com> <7b5e2131c34913eaa8916f0179a38dd6018831b2270a8531b009aa0aceac0fa3@mail.kernel.org>
In-Reply-To: <7b5e2131c34913eaa8916f0179a38dd6018831b2270a8531b009aa0aceac0fa3@mail.kernel.org>
From: Mohamed Bekheira <moha.bekh.pro@gmail.com>
Date: Wed, 30 Dec 2026 17:04:10 +0100
X-Gm-Features: Aa3M54oj_gG1LHDw5ylbeUIaHcS_efI9NWe3rAuwIYWMD8KcSz_LU3lKFmCwTxg
Message-ID: <CA+TGQ+obgV8ez2MXT6J_mHMc=vyfz8zb_xGP+TN2d-k8mE1ZkQ@mail.gmail.com>
Subject: Re: [PATCH v3] cgroup: queue css release work from irq_work
To: bot+bpf-ci@kernel.org
Cc: tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, 
	roman.gushchin@linux.dev, mhocko@kernel.org, shakeel.butt@linux.dev, 
	akpm@linux-foundation.org, muchun.song@linux.dev, vbabka@kernel.org, 
	harry@kernel.org, hao.li@linux.dev, ast@kernel.org, cgroups@vger.kernel.org, 
	linux-mm@kvack.org, bpf@vger.kernel.org, sched-ext@lists.linux.dev, 
	linux-kernel@vger.kernel.org, andrii@kernel.org, daniel@iogearbox.net, 
	martin.lau@kernel.org, eddyz87@gmail.com, yonghong.song@linux.dev, 
	mason@kernel.org, ihor.solodrai@linux.dev
Content-Type: text/plain; charset="UTF-8"
X-Rspam-User:
X-Rspamd-Queue-Id: 1C54380006
X-Rspamd-Server: rspam03
X-Stat-Signature: i1s5ipimb39khzbe3j7atza7riewspap
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1798646663-536868
X-HE-Meta: U2FsdGVkX18ergnXq7pIDjojQ6u3DQyAn2K3+aBLr/vFdYsr5jVc2JcB4H1RWhOW4AzASxaY4uWH9+H6nhQvfyfUVTejASQVrsrgbBtj5191oXGxmtRTZmq1RSyC4RBilipIBfnE16JtYjG51tmIaT+p4zBMPTmFz8m3hXin+ZUVIkYH1Mt35AsBgGE0nNGU7SCDLQ5KcpkJET404WJnyKzN4RealvBHe+fa792FII2GO1ogrCyaiV02dUltwv865DprfJ6WAlWza36cKu0HcV2UE+qLiBN+gIGCEiqmhKa+eTBhn6gad6L25kAolEV3zDpIG0R4D+25HUwXOMmhnIWXlwiWUiWhVat0HxzgrOvJpmhR6IIxjP/7MJIsIZ0QXAK18vstDcYz+2dUy/En/ZUKw3n3/rLfQon8w5CCRfSOokq2x9xRVAN4psLvqglJW7pNUT/cS3/wTvxIqDXOlFEF6PVjT2iE4WVtPn+iWQD7g3sLKJjuSNhHn53KmIlhSrUUqB617euknQczs0N7K/FogZkZqvkrV0h2lw6d+zwFcJuxD971isukg4JFyDBvkAZuonsVEIorzxMCPnWabTgrI/GzAoiaME5eVHMDM8bcW6Lf3qplU6afb0VzmH9O9b7Twl4HxQPvmpximj11vLF0uBEMPvLzeaUoOb/A/i6kH4KKmYh/kNM4LVuoMnWE2nMaI82DQipDY4Dr0bcommgj32sSYJpN4TlQ6BOPbsCkveXXvgcL75pRSvro0H/d6UK9nL2unYV7POFSoR8ZrqDLKXDCUN4QeDo1HBPLrTrRAJ4lSPYSb/d0FCzYl8Sr6EE4nMglvYf6yX4SZynzMpaXWQQe/uOShPxG69PDgsx8l7BO2DkUzjQyjK5/B3WJkB0YzAcLNjkYCE0jAxmPQrpy9I13b7AWebiyKRtL2UC8qGUVxzMDXQFxijK8wzoTSKDIHkR0aHP/3+7yp8n
 jk81y2M4
 /7O2a1HoaL08Z+Clxet2I7Lo7CGe5wRZEISPIzOAZj50Pvr9nN2k5+jbiYOaEhypVs6KL+uzTssnr64HudA1noBZ8gTS4GJWX8ijmgmj5Z/0R1Xj0QrEZyCiad1SdxH4kkq4LFgZ2UQ4Q+hOhDpjjjoMVVSob7IsFP+eR7v2alMJcR7LXzBHkvogoI6ArndDaANEFfLGQErGASU6WYUnXfA+rSjAYdMeK1DdxkJ0mZvkCIVe5ls7mhywQMR3kJQ6DicQKQk0AU+Wrqg+tiZaCQXBO6pvjJ2ZV5yV4A7Mw1jfO9dwpFykdlU8oi6swf6zN9CNF3mdsWzBRMtrZbMX2Y8pmZ1Ex95CYmoctuArlRU+Vo+7V8fNvW9FP0B7/y69zMy/cgTsMveezFOqkNdr3ZpIbTN4DGkl6Tob8AXkjfQPJFkMSDpQd2NV2mwJMZs6Gk8s/AvsohfyW8pBddJCz7SDQeDKPktVcykERM+EHkiGDuhR4sGjLvrqP5B0KQ3ulQiz3gEmXT7pqW69BNh+1b1SJnxDB5XQEBACvKHHZIlTIxwJWZobFfDYC9uQKeIsRd7TI18HJTzufoTtrrYFG8oDA3Tl+l2GfnRPHsmTB2yyLexqr7zXYKKXSwpb9n7Xz3zaPrt9n6wH9KBQ34Ib+MGrlSObY43CcTFc6jfofwrmn+SuUqadmWNxqTmm7twwNE0yfF6h++nSXSBn3XSz4S4KhfOti9eLOHBEbkuIpGXTfs3VYDmRPoM8Sd8nHC6sAoa9hAqHU/nAUcwVIgKuBHYPCJdglEveopY/bQmoByJR06No=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 30, 2026 at 16:17, bot+bpf-ci@kernel.org wrote:
> Does that match the tree this patch applies to?

No, both traces are from v7.3.7. Since ce857f202923, refill_stock()
calls css_put() itself; same deadlock. On a79543c10b20:

  queue_work_on+0x61/0xc0
  css_put+0x11d/0x130
  __refill_obj_stock+0xec/0x3e0
  __memcg_slab_post_alloc_hook+0x4a8/0x6f0
  __kmalloc_nolock_noprof+0x5bc/0x660

I will fix the changelog if a v4 is needed.

