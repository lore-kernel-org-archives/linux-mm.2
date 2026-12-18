Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7C270606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 20:29:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tOx1g71x
Received: by kanga.kvack.org (Postfix)
	id 264146B05B7; Fri, 18 Dec 2026 15:29:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 23B656B06A8; Fri, 18 Dec 2026 15:29:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 12B3A6B06A9; Fri, 18 Dec 2026 15:29:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id D95A96B05B7
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 15:29:33 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 566DEA099E
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 20:29:33 +0000 (UTC)
X-FDA: 85558244226.27.5DFDE83
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	by imf22.hostedemail.com (Postfix) with ESMTP id 6AFB8C000D
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 20:29:31 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=tOx1g71x;
	spf=pass (imf22.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.210.176 as permitted sender) smtp.mailfrom=ryncsn@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797625771;
	b=SBLL4VOFEu8zPx32asZPrWcRNnfGqd20rYXL0agu9okfhiAav3FfDMlJptqxxLtMrgRxiN
	CQ+UswBGBMD7J0Sep7+Hm31ntO+5T2PIh6yZmCcznk3LR3r1NclF/KlOpvs3ImhWTbudqt
	4Sh6Vn6z/TeI8+bzheKYy/tuaT2/y0U=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797625771;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=E2Dohz/vPAeZtoEiBi/a3tCfI5666GHSBOCqfMyid+o=;
	b=5uZAEicRb302TG5Rl3WyoiS0n8sGQ6aJpUUD1LvOHpkLKE2DOXu5pX9YT8/QH0F5AbpgYZ
	THkSw4WzOn2vNEtMVM6J6cdoOVh7Fkdf1FIgSTBaOy4m3QwsYbViJ3QsTPHGvT47TlZOxl
	gfAfphFznQnQWEfGDoFhy/mTFO8vJBE=
ARC-Authentication-Results: i=2;
	imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=tOx1g71x;
	spf=pass (imf22.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.210.176 as permitted sender) smtp.mailfrom=ryncsn@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e9cec84da4so1626572b3a.3
        for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:29:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797625770; cv=none;
        d=google.com; s=arc-20260327;
        b=oATk/HqonBLikMTqwGsyYoOsRIyGIXkEqMzfBMbdjf0XZCWYYzdaW1BXsuRSZ9dKjs
         S+jy/rp1MLZA0s55D6aP72q9y9x6+8KLBcd1Fsx4HLuqZEJOf4cFLPGNR1I9JGJvcddB
         PZYt4yo06nqsKUSipFcII+qzidLlqmYLheTdAbXFh+vW7+k8BO5xgiqQeZE7Tc0xoYKX
         3uV6ak/btdh07bfP6KXW+aujZgEASOb13404mNVTjeWqpilScyohjB//oX06Q9Zo8BzH
         kYg0d9Nwu73YXrPHgrbs5nzWJ/6IYV2GFRgBcUMp0Viq2m7TAInMhewdn20iX5lL3ue9
         5bZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=E2Dohz/vPAeZtoEiBi/a3tCfI5666GHSBOCqfMyid+o=;
        fh=4IiWEJKfkCJxElmTJUZMg2mEcrLGYmzIA8RsA47fmNE=;
        b=AVKrhroOrfXJITk+qAdnx5Ofo4UMQaHZHVIaWI6fH6seAmqlsrTPJ/5qMuBYLqMMJk
         zOHWmfKThMdYRF+AHKz3A5nsBVgkT2s0xaCCNihLsT6RSgSBlxPsp8yICwm67dl4/sYh
         uxcCkukArMLuiYslwOlJND6VuJWMANK1Vv+sOSZUP5L+BJu8L+sLXzqLXktxAEd3cxbf
         YNUHKh9NJNw5U/mL5q3NxZmYRfo5UnMCVveVyBYZXwPNTRvPrQcCqz32XWt3FxAfAfGA
         cs4hSrp1K2592VOdt0x49AjTh5WnbACsCNJA2VnEyG3IypYJGvA/RFFvl22qxJCMLEs7
         WiJQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797625770; x=1798230570; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=E2Dohz/vPAeZtoEiBi/a3tCfI5666GHSBOCqfMyid+o=;
        b=tOx1g71xfQTzeZjGzBn1MhONIlo/HB02nfy+26Vg/DtXWq2DZgKVN2HsBea8ilqRdN
         NlNDxPs7GKjfDw89xC4HbKJtG3t94uvCRMF4Q3oxlV8GpArfYz1q3+StQudqT1rxPFtL
         C86G5UvnPoKZD9eKiLPDBnyh2wqOoVtzuqwjaxE5/5d7EQhtqE9qlR0IbjbLeTPD29/h
         Xb6IUeiRwESG2ewTSJNLZ8n+LALYiZ8J1dk3mdXcRit/yrvBoRl+0/PyzSNa5RFDkCLj
         qqpBAPh5Bu6pV1NeDSvDbbf8cwxXq/9VvC9MAno3J7T9Rt48UIwKqZiD/xFPIudhiExq
         Zt2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797625770; x=1798230570;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E2Dohz/vPAeZtoEiBi/a3tCfI5666GHSBOCqfMyid+o=;
        b=p5aocpmV73Ip7DEoAo62iCGCVv4NmDeInfpTSplLQqJSpUwNJvOKx+CJU7WRFW5xAu
         9Hm+YiMGjDR5pnZw6/b0Wv7Y+czm+kM9AK2ECWMzh2eXkGF30o4WXLwR2NecZZMmFf0+
         1aPErv4vhDVa7yrANX6xyzf8a/fwXjbFYA1gTeXmQybyNHJ04TXNN08hbOX2UGV/uyqb
         D0YrESWR0TjMj4DHwgkYvcYvASiO4fezt2Z1rC9//pIDamv64e4zJ08MSggH8jGofiEx
         UBeMEctOPUe0lJcqDe/8LKxUOcR9VSmtJV8JEkVqwLoyHHulFFUfaUoKGAn8LPR2Kllz
         2bEA==
X-Gm-Message-State: AB4q+uHHO5kwNONDu+9Wc/RyPzoN0VUgHFfr942AopdykqiRxQWouiwI
	pygoglZPbVlWGr3uQN1dk07e5CI7UJ9jqdU6tyImO0XUfqBxeWYYEYrXmz1apAPpQovm0UgqYCP
	1cxeO+l68exNK1dgb1bhpVbBKueQWsngqNRT3SAV5uA==
X-Gm-Gg: AZFdTZcKOxfXrTGMDmQ/N1jrJqUwTUBreOu6xaa3ToxAbbWNoamj/1+yCFp7v7OsR67
	a0OlxWKGLMGioxq4GuVGgzHT1IbmyftkOyIVLTaR1+DdAZ8TM7l37BtBbQeHq53+tIRTQ4nUvmy
	pOpHPRd0Q4fAjFrxfU1qFNKWcHub1Vsh06RulUCAFh4OPE193HDpxgy26pSPg+EoAAKws4GGkPM
	upuQz5BOdmR9RtsxehsY37eBLiAdacv1hac2f89ZCb21CyI15VkT9/wX8IxaEIeV+OdNg4bmjfZ
	dB9Pq1SpxQo7vFE6XCJwjDkdnpYx0lytPMSdjDdzmiWJGbiF9xExULcDbgBbwdaNmEGAs+9WxT/
	fd4K86F6tQF9ZvNrrMKM8fJJ4sX88eIIacpYx2md6FSPP/ujzXdHRxiGk1+oVXLmiSLZybbbhZ+
	fTJS6fZNGHeAD13pcxKTyQAV01d1UsVQZQNn8=
X-Received: by 2002:a05:6a00:1911:b0:89f:454d:8e6a with SMTP id
 d2e1a72fcca58-8f22c5729dbmr3084316b3a.10.1797625770161; Fri, 18 Dec 2026
 12:29:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261101160427.85701-1-maxmuzaf@gmail.com> <179502478384.194898.8139869410612997037.streamfolio@tychen.cc>
 <av3vMMhFbiaop7zA@KASONG-MC4> <20261119082441.196139-1-hi@tychen.cc>
 <20261121205953.30737-1-maxmuzaf@gmail.com> <CAMgjq7DDUHrHEXiGDnPn6+keL6VxWWMabAr-BRrNM_bwsKPZnQ@mail.gmail.com>
 <CADiQCWJDCSMUvQrvrL9pvNiONAkEeh=Fv2q06YxguAn1PuGE+g@mail.gmail.com>
In-Reply-To: <CADiQCWJDCSMUvQrvrL9pvNiONAkEeh=Fv2q06YxguAn1PuGE+g@mail.gmail.com>
From: Kairui Song <ryncsn@gmail.com>
Date: Sat, 19 Dec 2026 04:28:52 +0800
X-Gm-Features: Aa3M54qgzhTusvl8kI1yOGVTV2DXohFfCTsZLTM4u8F_YwVHETACw_vCq5QMpJ4
Message-ID: <CAMgjq7C4Sd-n4F77=QKiiekz7ZKzuz9RECWRj9xfRkujvGa8ng@mail.gmail.com>
Subject: Re: [RFC PATCH 0/1] mm/mglru: MADV_RANDOM page cache never ages and
 thrashes the oldest generation
To: Maxim Muzafarov <mmuzaf@apache.org>
Cc: linux-mm@kvack.org, Tianyi Chen <hi@tychen.cc>, 
	Andrew Morton <akpm@linux-foundation.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Barry Song <baohua@kernel.org>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Yu Zhao <yuzhao@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 6AFB8C000D
X-Stat-Signature: te1m7f98knf6k8qbcjtk5em7cbcuwa1a
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797625771-876286
X-HE-Meta: U2FsdGVkX19TAcRACgXK9s1oIFvjgyrlrjImUizvevmGvJw6vLjb1L/9OL4v55Apj8A0dWyHalAcc5MMBKJ4fklvOizOSxnUqfHkNWJfrgyocxNFJ7660Hglrgv3/srAH7rYUOmTeb371vCys8ZlP6vVyHWRClsgqAsQZAqcpjttphoGzr6zeN08tkLlGJfWYf2RHzeu6w7zmKL9sjgkuCRV8PyePIPup4YSI73Cg8kmMdi8ihmYkgQuD2JK8HqmLZ0zLczoZIxT9fFRMYbHpdYCaFmjcklyrUavaQu8LvCWvA+DIx90kaYzYZzLimVlKttPJF0WxM8Evt3mgtIQttmWRgSSmFeLJiFygO5n8R2KXAe36lQOxofcqJh+/U9L4K6RjR3wIRo55O+qgQmN96PElRm1D8Hy4dwNKPYpAtwTa7ud24mDU732mnjIvs9W550iK5qK5Zs0HOcRDKLuFeFajiHLNyF1qo9bFkXl1P14MfcscAgz7rhJaX04KOciVJn/7WB0ZVj8pObX5FjF1jBtbmd8KaOIDKhI4uVzn/WI//UurC5AaPrZYHLu2tJRH7rLNQM47hKXt0CvzeGxqbSKr1Zh8JU7ffO9j6QasdlZWT9dsxbRUPWcWvDnpsMDFMBX6u3neprXtkYCpS+KDwQv5oHxQwd1ZCuIER+hOAKEBPAlIBIrY025KsAlMMn1TOw40N4duyCnanMg1Xc0VoCX201X6jYYMi5dk79cuyn1t+0sR+kzhxr6tcIaSMyUOQJM3oq3+4HYxyfo+jWW1DQ7h1X9HMXLj58SoDtwzASRo2yOhVZ2hdxXAYkIl1Vv4onmf0uT6Fj033ceadYVU5IlBzyVAUebC9uqRtxjbdtv8CfydWmVusIRHwB/30TLulvv9/YmyVZV6IXRI2Nq6vx6P4CoDuEUV/vIW8OvbDEE1TopMjYwo7a3T4qZt/6DSDBuT5OtqB0XbMcCk1r
 apncoNVt
 FtZcG0C6I4kSCdH5HC67pwb5Rhmddv1a7zS0oq2C+/c3KRtzEuiF/gl2+/IQf8n2qF9vdT29/ZD73nEiIilycG/po0pmwG6yMVK0r4+NwuevF0B2bcxC4tzHK/YEITK4Pze955J8A+lmbibnsajNFNiitLyfTljo3302VL2Wa7JvXbD1j5prMQdwm2etn/ecvAbeH3oQ7dXFAoez+zjqV60BoR3///iUp6w+yuCH2xvUMsnrAAg8c84H+XRxoD3TI/JCYnFFCSf3QN9Nxkq7eA6nIKwzb8/3d+IA+nd9Sp7Y/z9QtJbNcXGBzVVybJCMvBC6zRq/GlwQ7PRVuANOZxwCC9JUbosa2hRwOkzerQBgsm8i4W060Y8uzHrmsV97fFi6oYtD0nHEYUD1bkQ3IZZv0gv/wKNvd7VdBYgQK5a+d/VxQ/mf88jXI3zmCk0HaKw/QCLcl7Dv5IZuZboUN0D+0uefz1deGegZvwmzCMuJe8ATA+fuPNazWh8e4t64+ohgDyDe7ugGU7BjcPuXxC9gjWRPuaU18ciUy8yq1o6cqobMyURqibR2Ln6C8eadgK5O7hsh7Ba5EXJsJ22x+2h14sxmHyVWaRKkCHegJX8adU25kj6CN7pBnxZG066ITyOTlnKBUsusMglpvacAjSWxHTSf4PjFIBVVOdrX7qGvznw/2MgJCreVR+hb6DYHXu2plfR6sSfGM0FW+q4mD2oHhilS1YmPUA1etp552PfGKSug=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 1:56=E2=80=AFAM Maxim Muzafarov <mmuzaf@apache.org>=
 wrote:
>
> Hi Kairui,
>
> Now that MGLRU-FG has been merged into mm-stable, I'd like to continue
> investigating the refault distance approach and play with possible
> workloads.
>
> As all three promotion thresholds you tested resolve the regression in
> my reproducer:
>
> distance < tail
> distance < total / 2
> distance < total / 4

Thanks! That's very helpful info!

> I'd like to find workloads that can distinguish between them and
> better understand the trade-offs. Do you have an experimental RD patch
> or branch on top of the latest FG that you could share? The version
> you used for these experiments would be sufficient.

I haven't fully tidied up the cases for this yet. What I have
in mind is it will be better to do the refault distance after
objcg_map:
https://lore.kernel.org/linux-mm/20261209-b4-objcg-map-v1-0-a896dc7ca970@te=
ncent.com/

Because that series will free up 24 bits in the page shadow, allowing
us to have an untruncated distance and gen number simultaneously (else
we lose the gen number). We are now quite limited with the shadow size.

It might be OK to implement the refault distance part first though, by
checking recency using the eviction number of last gen vs the
distance, which is not that pretty IMO and we lost the gen distance.

For the numbers, yeah so far these are just magic numbers used as
examples to show the idea works, but I hope & trying to make them
mathematically explainable and avoid hard coding.

