Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B5DDD606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 16:15:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=frdqRgbl
Received: by kanga.kvack.org (Postfix)
	id 82B436B08B8; Thu, 10 Dec 2026 11:15:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7FF796B08B9; Thu, 10 Dec 2026 11:15:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 714E06B08BA; Thu, 10 Dec 2026 11:15:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 10E2B6B08B8
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:15:52 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 6CC8C1604CA
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 16:15:51 +0000 (UTC)
X-FDA: 85528574502.17.A925905
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	by imf06.hostedemail.com (Postfix) with ESMTP id 6910B18001A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 16:15:49 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=frdqRgbl;
	spf=pass (imf06.hostedemail.com: domain of bxrrosbusiness@gmail.com designates 209.85.128.47 as permitted sender) smtp.mailfrom=bxrrosbusiness@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796919349;
	b=TfzujikzhTHnXb88T0uoowesZk6BiZAmTA2DHdoDuBU7p9NgD9Mc230eS8ZvVE2Xuk/unn
	7O4APTyosJyQ7vWvWQcCNg3nzPEA4OR23wtu7SeI6MKurn6+B+cdAfrG6dIXrfuyeDbS/0
	SQX0hUMCACkU/kluLESAko2gke18DYg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796919349;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=S0tOCsAfoo6PAnuPejTh1FX967ZkXsHkB1jSwwvDXBE=;
	b=eyYQCsi7SCtEXTCxkwowjZkJ+7k7WxCiGSXYD/7KkeOtGw+5ENjWlXK2TjnrjEE3YZHqi9
	BQOkjfCcwmsQUXq4jp+KXUxtbGRINDOwoe2B6pM5pmeghAkgrjIy8NoV6MR+SjZOR1GvZP
	cE2LQY1ex87INZMssXBOqQPVtVBzRFY=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=frdqRgbl;
	spf=pass (imf06.hostedemail.com: domain of bxrrosbusiness@gmail.com designates 209.85.128.47 as permitted sender) smtp.mailfrom=bxrrosbusiness@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so14810865e9.0
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 08:15:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796919348; x=1797524148; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S0tOCsAfoo6PAnuPejTh1FX967ZkXsHkB1jSwwvDXBE=;
        b=frdqRgblZzkIBZEr0shY6NrexvFgrv9FoWu8vZM+8xiJSsWCO/YE6YcmbSHpNEAFId
         SilV2DBScjOEQAhJJUpCMpoKTBotKYe8d/Y3Rv1hG3d72KVzVDn+2D+lng8AwgS+bVyF
         EakE9AbJrBJbiPRPLi4XuYn+gmt5gSsNjVE+grDR9GwBciyPjVT+LIhY/MJJO+AFj/1s
         PI1r+7Z//zBo4PZvkPI9hIOrCsHx7aYxdBQv+v2RzJxNjDpmeheQNLOof7qfC8kFIH9I
         76WoZGc4Vgcw4ggHNSrCpDnz9uFiEmR2o30Iant23g3U2UaPpk0t8frQKr5ZA/568cYs
         a8/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919348; x=1797524148;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S0tOCsAfoo6PAnuPejTh1FX967ZkXsHkB1jSwwvDXBE=;
        b=DqC/+wud+KL7CLS/v4rtd1Sy/z5v7lEWLW5bI/lcUA1vtRacnYhCi2h6RvYLatmOI1
         hTstkZYyOvS5SUFxXOoFrVqmsBY8Xjhg8GoSjdsGa9QVBEM6LtG/+WoK+MP6skyx5zMN
         cp2m5GlRU7u6WDN+Og/3/9JT/L9h5lILdYUstEu6RA46ym5CgxfNnn0zoCP1PimjTzJk
         kQgLJC3kScphN+ADwSw5s8/Kwp8E8VTy0qBfhJ1pl2GwQ7g6yu99HPgl/kCcTlpf8/oz
         onWm/jYS8O4j9lvqpcXIALhWafVumDmkb3UNnBl5Pw7a3pr6vv00RkHAKTxlAWZkB1Hc
         /VSQ==
X-Forwarded-Encrypted: i=1; AL+hErE2vbyT/N+nyRoQoIWskHt9yZQAq6bpGMgQVwukauWQEOgSXulYpN64dyXrIXMtqg5oW+kC2jCuEQ==@kvack.org
X-Gm-Message-State: APuU4Z+KSAsq9jn5IX0frADQ1cwjFpd8RQ+RG5lnbPD2z6FCQAE6DkAN
	0Iv14exCPuPLIglaS3B2Bk0Aeo9ZyGkJ08rmQNCSNCjC8CPCYunyIr8l
X-Gm-Gg: AZFdTZc2LgXtuPNh2t9XNGtsu2egLuREt+cYTKFkYegNjG/WwtuWPzD7hdypzwT7E9w
	PcZwXK0lULPYH9Mml3d8fBjMztcKS5afi+bRrvKyHNvtJIp4R/9T4+Eylty4qdOnXxkH2gZBOdk
	qd0ISDXYMOEE+oHxoFz2uP3vFUgoQIyCOcSvAxzoEQLLxJbQCyOBPMJhTUSMCu1m+qzLa6tKqFB
	g/168nSCZO7yGtUvSnBL0wcRkW6djq+9cbM1ci2IamG4WfQgMLBbf6bAbr1FSKxOsAyc0Sl3yuU
	CjW7y4POS1qokzpOWS0lz6rVGc+r50rQjpckVrlQkbctrQB1MXqtDO12QyE6D5TQEBSmlpLuWM6
	D2sdELZCNnUeO5YICamXpH8HaryteYmi9BEbI2aOKBur0ocCFXm2N2vAWtFN8l8tqoiMxSjSGB+
	py5AhGWCk6Xvx77fqEc0DAVHpYcKNIXbjjmSJGjmdyi8EOCKgY63Q1E1og3ce+BXRSvKQwYvf0Z
	OJC+QGxJnDuYriDyFXJPQ7d+hnb3w93TyIz6OxtzFQZSyfWH7jssz3VLc5UqzDmE8GIcoP9WuCZ
	CK9G6Q2OjiSHhQFGjfuUMnSs3srJ/7eW++sB9Jah1HdnuQZnmDc7VouXEq5T5g==
X-Received: by 2002:a05:600c:3e14:b0:4b6:5dac:b61e with SMTP id 5b1f17b1804b1-4bc0ed34192mr110464845e9.32.1796919347929;
        Thu, 10 Dec 2026 08:15:47 -0800 (PST)
Received: from barros-lenovo-ideapadloq.lan ([2001:818:ea89:7900:5e73:4c2e:6c44:5c72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc26e634a4sm504215e9.0.2026.12.10.08.15.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:15:47 -0800 (PST)
From: Guilherme Pinto Barros <bxrrosbusiness@gmail.com>
To: SJ Park <sj@kernel.org>
Cc: Krishna Iyer <kiyer@crusoe.ai>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: mm/damon: CPU TLB hides THP accesses (damon-tests THP 'always' case)
Date: Thu, 10 Dec 2026 16:15:27 +0000
Message-ID: <20261210161528.13158-1-bxrrosbusiness@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210021341.94285-1-sj@kernel.org>
References: <20261209192616.314864-1-bxrrosbusiness@gmail.com> <20261210021341.94285-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 88s9e9ekhxrbqto4k5ekxinith5kjg6t
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 6910B18001A
X-Rspamd-Server: rspam01
X-HE-Tag: 1796919349-336766
X-HE-Meta: U2FsdGVkX18+YbVfQdAyF6u9iPoc5GzlA+WRdBFV1dfX4Ugw90XdIUegBW/ZOF0PTA4ZMGOTmU4u7RGGkqag3Esyfm92Bj/xc1gGREfRLCHGGUkIaf3BGsJ9hbtmOCpSVup+3gs5dZ29US/3BfuJ7dyUuF2C26txsoVAYchsoNNuTpSuWupm2z8fTTIsmTPNgogMtAmZf/7ew3G0q+Zc1uXi+9v1yAW++49hRg5AHX0Nz/0So0LT30Y5MoVktYDhas6Zy92b+emViGqRmnjM1GPUNRdYWeAWnlRBwbFeJW/+YCmd+CWe78QL0+u3Uu0wdThmspo4ExP6tnTjXnOf6Uichsn5oookBaH9Rk3/A9Q52acuPniY7coX+9/0Vrms4VZJT2pqZlh+geHaqyKOFpQez+tAj/1drHbWBneWtnvzKuxupjlGhw60ZQP7f1bJnWTDOvLmMueI1KBNPcCUeySWwohEfwbhRukwEUs02WLIzVuLcivrJvkM84cejlPG6YdWx7MaIvQvIFkGzCejOhVEf4ZSVv7cXiQwdpr+JI03/OSIqoRctWv3FkHuPiClFM+hcoHpFwVHpXyNQIovVcM2UFafekzwEJJI+oMFjNFZtqRxyY2lbMqHbpbQxjx1zifanf+lDucs/FF69yBYBS/tg9XVNd/YHCnsplVQVwKKzlbdsKXzBTje6QNlIY6A6GAIez34fCS9aUuyILOuf/80Do40dr//ZtKdMoulBksy+sJ1uPbc4ZRYWhpqdq3zuGNjWgIzpFZ1RntwpTSptm3cmqAGrBfOpIqeKa+eK6ev/jeQ1h4cnBME8OjnyNJt1S9o5S2wnHrfcDPJYT523VOyvRXNFiBXqTzG4UC4hdzJT2n1eBUKrb7F9JCEDkTwthZnyP4m5EmEA8glc1/uN3YIy70P4sLf8qVXlXhAtcl39DsIasVMa/64BthUmkXggcT0SvjbKjs6Wc1n8ZB
 P0jxrXvI
 NI1WM+kd+TpTNTYWbSuOVvKtt+5l/Li155s228AoijUwBPEsi7+9L0arPaUtOSmSlF2qTKxXiO6FSk27HSETOaQNDdSx9jr0CmwgMSpylC3XTfUw938fvJZ3S7s66Hg6mVdCHJ82GNGhBUnDxQb+nhbRLjmwCpcGXDJ1ForHDiUuTVkfbh8xnGVkdmM1SqSqkygMFT9HGeRTWMh6J4gRQbKY5x/76F5v/VFRuNURcC9rPO3vNBwQyKKeJoGTYKr3xXcjdO4VuRGBeo2QE0WHDRU9F6HbjWT8GvL5nc60GDh/ghPlNxsG44C9rDfKwDxvZUa9/TEMteHDU6nwp2boDCFRRBcKLowdhs9O0ldLjDX8MAGu4pTfmxuaTNP1YMbg0lz5uPAgi74qxlW0JDmlYMGmfpzzOcOLIBPivOzF+vbrJBHcpzg24rPerG0xRN19WMW5NIxZ5L5wBgwu3BPZdV5FiROiL7LWsJg7a8zD/s/IH3W8qy7B8vFyq1M382RTblYQhCqhGizUv4MhZZgJR33tPefG2G04Fiy6B4fnN/+GZHpJCSEoVqBRy8wV8ORe9IiNxlUrLvco9IbrKeZnMnEIhTXDA9/V0hapaHBSzGzDKOf3oY5oedAQW8QundGqxK3G915TVZHVEZ5AK/qCIhx3GnPgNyzNbIkeDWP5MfG2mv/qhiZCi0OIgv9bFkQuzTWSi
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi SJ,

On Wed,  9 Dec 2026 18:13:40 -0800 SJ Park <sj@kernel.org> wrote:

[...]
> But DAMON show some access after the program access >=2GiB memory?

Yes.  With THP, 2, 4 and 8 GiB of hot memory give 18, 17 and 18 out
of 20, while 1 GiB gives 0/20.  The cut matches the STLB reach of
this CPU (1024 x 2 MiB = 2 GiB), and masim stairs keeps only ~10 MB
hot at a time.

[...]
> I'm planning to try both when I get some time later.

I saw DAMON_PREP_SET_FLUSH_PGIDLE in your damon/next tree, still
without an implementation.  Could I work on it, starting with vaddr?

Thanks,
Guilherme

