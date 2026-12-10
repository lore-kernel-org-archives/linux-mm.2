Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A1EF5606A329
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 10:29:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=scylladb.com header.i=@scylladb.com header.a=rsa-sha256 header.s=google header.b=TVNvQsyt
Received: by kanga.kvack.org (Postfix)
	id 989326B077F; Thu, 10 Dec 2026 05:29:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 95FE56B0781; Thu, 10 Dec 2026 05:29:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 875816B0782; Thu, 10 Dec 2026 05:29:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1A74A6B077F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 05:29:55 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id A05FF14051D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 10:29:54 +0000 (UTC)
X-FDA: 85527702708.08.1F644F3
Received: from mail-vs1-f42.google.com (mail-vs1-f42.google.com [209.85.217.42])
	by imf12.hostedemail.com (Postfix) with ESMTP id 931E640010
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 10:29:52 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=scylladb.com header.s=google header.b=TVNvQsyt;
	dmarc=pass (policy=reject) header.from=scylladb.com;
	spf=pass (imf12.hostedemail.com: domain of avi@scylladb.com designates 209.85.217.42 as permitted sender) smtp.mailfrom=avi@scylladb.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796898592;
	b=kYKbEwz5AezbR1vm+TdqD6gjUiD8YRZbBTCG6F2sfr5iJT0EBEKdvdF1Cc7j8gAwxYMXHU
	pNAR5NxIs+8d9OwJt9T1iP6y4UwgTbfMM1QpkAGJ8S7w5ZCgCkRf90TFAOiR0FDaU4vhiP
	j5lrbvgxbyYJwgjYy5tGkGCq127MfkY=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796898592;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Tp4z/FBJL1jBI0bRGjBATp6D4ObAVVDRdJFNaTbqT30=;
	b=PWHAERmJteQtOj+bhayBtYsWBxb7v4PzgvK0mUmbJW4tOcR44EsmkoNOCHNtflc9+QU0dn
	dCteY0rpqTsveOuw1M8pucrd5ijJuu6UrRbVUdBYPusts5b9M0dKLl35MMB2pUsQqjAcMM
	igBnFpMJOSZ7ioxWCbQCeZHxtXTFwK8=
ARC-Authentication-Results: i=2;
	imf12.hostedemail.com;
	dkim=pass header.d=scylladb.com header.s=google header.b=TVNvQsyt;
	dmarc=pass (policy=reject) header.from=scylladb.com;
	spf=pass (imf12.hostedemail.com: domain of avi@scylladb.com designates 209.85.217.42 as permitted sender) smtp.mailfrom=avi@scylladb.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-vs1-f42.google.com with SMTP id ada2fe7eead31-7d65662077cso292573137.3
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:29:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796898591; cv=none;
        d=google.com; s=arc-20260327;
        b=rCbYT2gJP5FTiq4b1gghdRkIk8AuyuHpFoDjfo4d5+71QI2z/44B08k7JsXyWdfyW3
         N3zhWBIyjsgpVYLb9RwPsSNyLFlscthCMm7TCof1i9H4bLfMvRBOXBwZXXr/3E4YDPdZ
         TLhklIyhMZE211OuNZ3iLvozW8OxKBlezltEy/tq5CizMOoL4UaeqGcWC25Y9sj1aJcE
         8uz6mnRRPiu0tvXqEcxm062tk4Rf5+ncfTluQgmHouIXYr/zmxsbMJBEJW9kyLQ0TGJC
         7G5/4GmgCvdN2OJFR0yEekxZVazzDUJuNqZvePrKPOuO024xdjPjMHRtpRP6s2vIEuIe
         5JaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Tp4z/FBJL1jBI0bRGjBATp6D4ObAVVDRdJFNaTbqT30=;
        fh=evAy7VNI3XTxXpmDmFnsNtkUKPfEyOIGakFQBTAC/8E=;
        b=sHUX/dwk/oy4Z9cUoB5jGNs/oxGpDYuojs0ToXlVt76ib7X3VhO7CWRbIYEHfEuMxI
         yQcikpHTzuSY//eCtB0SNqjvFSzYgVH1vpP5YLevmnby8jf+kGG9kzL1idgJ/Pzxcf5R
         VNNunBIsnfT1wndCkgITczh9luheIttNsEbyC5Pg6r1trgf6hvUxOWc1A3/2u7pQpKna
         0QjUS2tqaMeq834vFIBqBVWHBBZWXctlPOJZyJaTkNSD/DM5frJ0tCWfWJ/1ne/wNVfx
         7JsVzDNEqwnRAqCWffm4EMlkj0pghJKN9pvLtIaf1MhVvj4RTLRt6wBsiZZ530AcHLS2
         Jptw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=scylladb.com; s=google; t=1796898591; x=1797503391; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Tp4z/FBJL1jBI0bRGjBATp6D4ObAVVDRdJFNaTbqT30=;
        b=TVNvQsyt8YAeYHtzE/7Dz1Au4r4R/L/9MkOBDy+CfJsz9rlXr1qMGA5PWftSt/+1Ds
         wYBWSx6cO9U7Kf2zLF3qvcG1TY+XGpRZBpjxgAC5DtnMKJDCgdlO6guzCcf0EpSvBqZT
         Cxw3rt7FZQKN8wQCfxcsMqN5FZfSk9Wc5WMmnQcgDD3ThJJwQUt+NG44089Ta2Sdvh5w
         5T1+q7uWaAVDwmSqwX9WhyU2vtAun9hyYhww2unVc3+Qqw8eo+lmN9T9b+fjZyRIdrVD
         PEllVatn45pyAzMr3EdYLxFemFjB08W3YQRRNOWknrFY2WsfGNNJ/JNdgVlXW5p8SqqJ
         wPjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898591; x=1797503391;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tp4z/FBJL1jBI0bRGjBATp6D4ObAVVDRdJFNaTbqT30=;
        b=OzdSmLw5ZmGtvelzodfZ1P5voCwe8f6nmt20hxQzB5dH9PVexSrtxoJzPTZzpbhO7i
         nZ9ejQDZUlGBg/reX4/OK6wNMKTbjOgdZrgdCbwdjIqkINqB9kChZNOjhbVSnDJxPAXu
         +xqeMkJNgzlK+c1hugxSeqO0d+ZYMZ9xXFKmwMzU+H6nlkp9iDYi3+KAcYTrHRV8gslk
         OUsR491DXwmRWYhOG7sPQEdNN2KsmUQiUV1/rwL9Xa8OLSsMl0o7PLsnFcQeEgU/gria
         bBKA8MyKBIKju9+PWSGgyrZe/kutIgEK0XyEmCG0gJdE56voKlo5zUpT5OvIvRxfEwxz
         3Lvw==
X-Gm-Message-State: AB4q+uEAT7ihssyFB4WuO4RjRYa43A5H0/eUFdmwC/S3KoWX3T6axCQc
	5z6zDYa2TmGkrInmXKJpzJsOQ2nrwhH4y4b+uGtSa5dw+q6v+BkR9Gyi+QcqLZ9V5O6c4HeDY7d
	amiDg4vBBOMCC4noG1HeaVQ+Vb8QA7I/kSvnyArcmBg==
X-Gm-Gg: AZFdTZe1LsCG6Qman+tYrZEKPEtGWYIsFeqotJE5WBfPq2OgQHOCx1ftLcify42L9r+
	dxu2M8laxQ+4IzcqQUrlqLLfaCed98VlwbWo94iINTNs/wv8kiMHZRYWeH3GFxLXW1Ah/P4WPwK
	gvjx9rkkeuE0LbngRidYDDma32WbOHwMUS+ztxBMQ4gex4zHpzNuDGBEQhN3tv0MnNSgO+qmS0q
	JujIjUkeEJYsBJgvUzKinffiWfv/mNCVjWqdPsdcPPkISBrVt0HOYS/UjWcMWj6mbPRQFGWmGti
	QWARgj9IfHGLVM/laKsRyKrr4CM5NJQIREiyITk8abEV8i4McnKO/ECVlJfK78iMPaCHB/RkrVU
	pN5i11spozQz+v4GVzHIBmvXoLQhRix5q7BIoY3U4RY9/2fItTcePVTBWFw2P/xSH+z/AZqpoQO
	B2Ks7RAV/myQ==
X-Received: by 2002:a05:6102:604c:b0:79e:373e:8216 with SMTP id
 ada2fe7eead31-7db488720cdmr2713409137.0.1796898591662; Thu, 10 Dec 2026
 02:29:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207-kho-runtime-disable-v2-0-6cd810c34767@scylladb.com>
 <20261207-kho-runtime-disable-v2-2-6cd810c34767@scylladb.com> <axoQRC56lORtFIO3@chrisdown.name>
In-Reply-To: <axoQRC56lORtFIO3@chrisdown.name>
From: Avi Kivity <avi@scylladb.com>
Date: Thu, 10 Dec 2026 12:29:40 +0200
X-Gm-Features: Aa3M54qN3Tstp3qRunNy1hl6Ou61XqeUkKQNvxdJGbYF_NbjylcLgylRjAhf9Zc
Message-ID: <CAF950WKMTpNP7avSL5atBUHw5civm0erp=viMsQCAzRkpXMX0A@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] kho: allow disabling KHO at runtime
To: Chris Down <chris@chrisdown.name>
Cc: linux-mm@kvack.org, kexec@lists.infradead.org, 
	Alexander Graf <graf@amazon.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, David Hildenbrand <david@kernel.org>, 
	Oscar Salvador <osalvador@suse.de>, linux-cxl@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: egwje89xsrwz1yxsrb1c4hcidrtpnpao
X-Rspamd-Queue-Id: 931E640010
X-HE-Tag: 1796898592-539807
X-HE-Meta: U2FsdGVkX1+xZHJnjrgadXrj7FyDpWIbRtNkBxJH9J0psLwiwZIVd2ITzue47GxTW+RIdFxG7RjYG2lTC656paHmHTi/0m1brwses6qbaDknNHeW5iGRmQDfrHTLQpPr/DwH/z/cxqq0pfPlPjCpIEtJ0tOdqaJVQsudYd6g8XQbcGt+q+jrXHr/yu/G8s2+CjbGpnTNmFAnTA3ZDa6pwX97XR0OiLZC9Uv+N6+NgsOHBF0CMGx04da9a0tRZynk1qO4iBMR6P9/+I6Se2fv3y9uViwzsPkdoVJwSROgOzI01rhDqch5aTFWPxN7kbD7qyGNFDqQfG7v8bqBtFBrA1LmUGnTkzNNSfKwRIVK3smsfUZ50v0+KBXQDT/3ZnOrOtVnke48uv0B2SBX9jLR7Gc1HfMroP4meRrTeWzkd55MqePesp4qfl5FVqdBCwkNEwiI5dbNbxXpBlmykDYCPoqCtLFUitMiUnnUQLtydbCA0YBu5manp79s8fqgn8vx+/WDfzYSaB86a4wQpghMRft16Mj4ceaVJugV3qLkHjP+GiULJAOnPLfsem5zlhzIMKOUtWc5X935oxQ6AK6ICh6J3xUr0OwEpi9rAN2E7nz5KjYMO4V4xIBsO/ZZXUSE+Pu5HdO0RuV9tiRr2fDUF/yqTBrQHkXSmpKez5CgZc8Rrl2ns+gC2bEpDOc33YNCYGyclDX64Xx3YJhTLp+QD1Abrkl54a/2I3rnUqf4KjmIev+LCu9F5akUfPQ8ZEipo2zK+UivJu/XXPoljEcJ9aHs1wmGneBGDFhWQq/pVnCPNH5jr9yGStzjGB3ucouqFxbMoadhzqM/+uiTWwMVelLu2RByN5qNcUObqOPoBC+CqJ66Oi8F/lcBK17/iCxtoqRi/3A6IhYXBaHVwBWQPlGgw3eWpALLHYzoGgEf+6QyMRD9IegeCGAvdjjf5cfvbpilOe5QsNWSifsA1JQ
 A4nLUp5Z
 CHKNPiEU4J+MosRwI9naLXBOgfU6p7zSVRNo9mRwgLpj1aakhOIGUF9IsR/dVw7uLZJSozbe72uqlsKDlqgm3eEvxE/VsrdsferVBV3pnoJT/NSq0R+NbiNNJZkPyUPoQTwfgh9xQqfUCTB/rhy3IDVqQqciAIJaXZ46jw9ABNnflhgLkqHpL9CNeQJjFYpRgOZRc0Bx2buu6dkMb1CYv0X+XYb1idkaFvLN893+Xbg+N4NmBo6g1eYwaav/q2b5t6gabhYptsPR1Tw8tWRZNlZSf6hDi5E9FJ2XIdvcMHOsoObacCxpDU7zcIonVH3YHxnuSIiHIkjsuTBecrYu2yoncAKVna1MugZquY7i6cui8S/d/JTZdWRlcA+aTMZwMUbVaRRKONwFM4FW67Ul/yg5IIPFoyIYy1VSblpCNec2iguIre6FVMSQN9cuiJwmLj//sI6Iyh8tgtVFgbe8ugicwNQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 4:36=E2=80=AFAM Chris Down <chris@chrisdown.name> w=
rote:
>
> Hi Avi,
>
> This doesn't apply to the liveupdate tree, since 19640f652acd ("kho: use
> acronym for KHO .c files") renamed kexec_handover.c to kho_core.c there.
> Could you rebase for v3?
>

Rebased.

> Avi Kivity writes:
> >+      for (i =3D 0; i < cnt; i++) {
> >+              unsigned long start =3D PHYS_PFN(kho_bootmem[i].addr);
> >+              unsigned long end =3D start + PHYS_PFN(kho_bootmem[i].siz=
e);
> >+
> >+              release_cma_pageblocks(start, end);
> >+      }
>
> 13bc8f5913b1 ("kho: count bootmem in CmaTotal") in that tree adds bootmem
> to totalcma_pages, so this needs to take it back out.



>
> >+      if (is_kho_boot()) {
> >+              err =3D -EOPNOTSUPP;
> >+              goto out_unlock;
> >+      }
>
> While KHO is on, kho_fill_kimage() gives every kexec_file_load() image
> the KHO FDT, and kexec-tools uses kexec_file_load() by default. So after
> any kexec reboot, this always fails.
>
> d5c7c18635fc ("kho: count bootmem in zoneinfo's cma after a KHO kexec")
> already fixes the zone->cma_pages part. It looks like skipping the chunks
> that intersect a CMA area would cover the rest, no?


Will be in v3.

>
> Thanks,
>
> Chris

