Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3138B606A326
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 18:56:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tdrFX9JU
Received: by kanga.kvack.org (Postfix)
	id 457806B05BC; Mon, 14 Dec 2026 13:56:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 408816B05BD; Mon, 14 Dec 2026 13:56:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 31E406B05BE; Mon, 14 Dec 2026 13:56:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BF6FA6B05BC
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:56:32 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 52ED614020E
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:56:32 +0000 (UTC)
X-FDA: 85543494624.27.14572F2
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	by imf18.hostedemail.com (Postfix) with ESMTP id 51D361C0015
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:56:30 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=tdrFX9JU;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf18.hostedemail.com: domain of ryabinin.a.a@gmail.com designates 74.125.224.47 as permitted sender) smtp.mailfrom=ryabinin.a.a@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797274590;
	b=Q4mU27O0cV/q0eQKEa5hCHlwSpogbavvm6OahQx1iWREbCLNyP2+luPlJrTIg3A2K9m/2Z
	q0rSdc8Pa5z++F4WBve7mzxlxuUM3BDwUVg22yvv0LZk230KrB9nLcz5IVy8Yp7uRB9y8z
	FJNPwcNADKIAy9j8AGV35Rn4PPDD26U=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797274590;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AWcunZgChqP/+SyckaAS0t1T5WnSWxhgXTzdrtmh8dY=;
	b=nePKtMKR5chjJSRnBekdXeWqwkASVoHs83Kd0V9xC0AyUUtYKYlJlB1gc4wlhSXz++Fv5J
	qPstdkfe+tHvmm9r1Bvb3NSdEPC7rYBipVOArklXVL3NvTLUnRx22HTG1+snrbGfaWukvu
	8v+kHLIpvJa7eVteDhXHd7xjfq4Nm2o=
ARC-Authentication-Results: i=2;
	imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=tdrFX9JU;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf18.hostedemail.com: domain of ryabinin.a.a@gmail.com designates 74.125.224.47 as permitted sender) smtp.mailfrom=ryabinin.a.a@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67da2dd63ebso546691d50.2
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:56:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797274589; cv=none;
        d=google.com; s=arc-20260327;
        b=MV8QhZQcFovcCezu99hTVV3BDnVVjvmYPeYoWNur8Zn+0yAGeClzViMkCNuHbQ0p61
         5X0uG/F0fPtiN973z/SUA3z00gjJswIXoUJJKrWNsdbZMmW4TPTiGJEuKeYcmTRI0Q7m
         828U08mw5fXSVNW02KBNUAB7patZyCh2W+NiDKhGhD+VDvB/lUEEPzkMqKM004S76b32
         vfGLI7ilKNga7yITUrm+aIJrd7SdD04tXLeOKoYMMiQ1ou7dk4c1/2cN9OyQnowTAlJ/
         uQhS6lKL5TRx0x/x+x4ZDFw3f1PaIAhwOfXPv9uQ8r5bFFLfOzw1Pi0miDgLd9NcngnW
         ezog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=AWcunZgChqP/+SyckaAS0t1T5WnSWxhgXTzdrtmh8dY=;
        fh=E4z/M5Z37QYc//uy+YxrQBDNd4NCL1nRQ2szguG/wNA=;
        b=eRYfSkPZOBdp16IzUgw0JlejNaZrojiOT3kVhIY71d5M30SUIgKXV2OrLywbF0Kf8q
         3tp3GaZvjWivOvbUigueBiaRT5A4d4hzMHmEcX8XBJBysxzdBYZAtGPzMUQGISlIumtn
         8zl3jKQlXUsUxKS0ke4rdJsjgGru7i9rTf7jZ+yqtD85Y3wO50SWELklrlf6A0sQPHBy
         1HJoLunILCFcojQYgNDYhW8xlLM4/YUslBUVFOrVUfskEE/mtZgjbmuE3ID1ZYLcxv2k
         I7iQqzMquXVD8y2DbFSJAMzySM7X8DPvhZF9yRUBHDZFtze6yT2qxDG85mUxWRh8PjD8
         re7w==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797274589; x=1797879389; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AWcunZgChqP/+SyckaAS0t1T5WnSWxhgXTzdrtmh8dY=;
        b=tdrFX9JUeEeLW1FzLqV5tM5o5IaGO3eBMPt7y+ax0NZR/CLAW2MjkpW3CH+dSLYVSP
         l3+W6nY/Tj9tC3lhZGdoZCo4dsebBO3rPneuh8RtnC7N4rGsVY7ecxIJNSF/AAehiy1R
         szYanl+rWGTq9rLz0FUFPiklWjCl30pJs+GFSsa0xid/pmESi/qZCjyFM5lIf3sPv6ui
         k8IB/O/QckJTeFQcuZu4SUXzBzj+mEy8sHWmy6+Mp9HOMpjd1bOjwVjrVzKEIMG1O3bW
         Dv8CF7EwoR+DKomjhYgYrWjGLAPpHteZKuSa6Ajhh3ETXDzSxd13Aqy6sl2OmCR/18FM
         590w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797274589; x=1797879389;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AWcunZgChqP/+SyckaAS0t1T5WnSWxhgXTzdrtmh8dY=;
        b=LqZ3aJjRh0ORt5HzOb6HZWaiG6g1vw0HHwTNXg9sfd5UQOV/pNh8eYduMI+u+FPqo/
         COePNgWtookbHuxTw3zfneJoKLMLQOs3JyLmXaxCP6P050r2O0OQKRrWBfC6X7LviQ4h
         fdF82jKHzQOpG3vJF1uzgbSjXnyuA9Op0po9PWHfpkF0ek/zHmXpK9DslUy/NVIJ3ZqG
         d1wUlwvvFh63Qzlso4V419lU3kt9iHJgbbEAG8Xn2Es5Dt14AZ/4cS1tBAmXeNBroWJl
         Njwvd4cF8BwHJxASgx9qINqtB1Bl6QfcRZpo1tgWx94Dis2ooMeAHMkMu9mtoWE9dzcJ
         asZA==
X-Forwarded-Encrypted: i=1; AL+hErGMKytNyyJDmUqCH94GLxrutJ7XQ6wk6sU6qUS2ny/hFoDhKKJEoTo2Hg7UyIY2zaQ0/oFQXAPuJw==@kvack.org
X-Gm-Message-State: AB4q+uEa3/faoVPnJhQ/GZ+WOghcMhSG0s2vFOV4Qz6nE+NSVjz/iapg
	4MmjMZq76e+CoJ0laEYEQggZi2q7sONhTBkqPaRYg0vv5cHgl7N2JGwHPsU445KKNpQX6gn56pI
	1r0QzcjFj8r5HlNZY4KNPIw27EVxepUE=
X-Gm-Gg: AZFdTZfUk6oDFFBBsI9njVi2pizkwX/wM2jmHlKz2Xyx3d9T0QJQfSdLUFb07HAXPJq
	AbtyUuQuiZtbElF2e90i6PL8/4eQlXCYYVe7qxJY3XIRr73Abl6cX/f+jR2dUBz6Z5gYqBroGH6
	c18J/kd2Ptd8Bnj3xFE/xZ5u8YwnPeR3LlGIpvdIydS308H7UfboReFkuuqprbpS4nvzap56I3r
	JAeEq2PPLJBYuPbJii5CYgkofZrrHW2ICqLiVbNwqGpqIJ8mBe+dod4WA+7NpzpUhg+/voJE7Mw
	NrsQEuMkDGNntSpilDKZ57cF2iTg8XpLyWiw2sU+3tIAR/bm809Kp5qljS+54ycAIhbRaCd71A9
	bi0MqKLb8hdeDyFnclIDmNx9meAdRUBtPPFrmjo1kZzP4mfsnLtQT1ywZPw==
X-Received: by 2002:a05:690e:bc2:b0:67e:47eb:8f80 with SMTP id
 956f58d0204a3-6805e9607c9mr7487332d50.5.1797274589346; Mon, 14 Dec 2026
 10:56:29 -0800 (PST)
Received: from 95991385052 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 10:56:28 -0800
From: Andrey Ryabinin <ryabinin.a.a@gmail.com>
In-Reply-To: <20261211002027.1385448-3-jeffxu@chromium.org>
References: <20261211002027.1385448-1-jeffxu@chromium.org> <20261211002027.1385448-3-jeffxu@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 10:56:28 -0800
X-Gm-Features: Aa3M54ottWS4ln7uNnKfaxbNYfScjK14xgZzL7w5X2EacduPwBbG7hHt0cdHwTg
Message-ID: <CAPAsAGxRY=DWhN4aNE_WVrO0N583VMd8QNFuNXgTkvZ9WQCbTw@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] mm/kasan/kunit: add page_alloc_skip_kasan test
To: Jeff Xu <jeffxu@chromium.org>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>, "Liam R . Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Alexander Potapenko <glider@google.com>, Andrey Konovalov <andreyknvl@gmail.com>, 
	Dmitry Vyukov <dvyukov@google.com>, Vincenzo Frascino <vincenzo.frascino@arm.com>, 
	Marco Elver <elver@google.com>, Boris Brezillon <boris.brezillon@collabora.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Chia-I Wu <olvaffe@gmail.com>, Dev Jain <dev.jain@arm.com>, 
	Ian Rickards <ian.rickards@arm.com>, Jann Horn <jannh@google.com>, 
	Jeff Vander Stoep <jeffv@google.com>, Jeff Xu <jeffxu@google.com>, Kees Cook <kees@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Collingbourne <peter@pcc.me.uk>, 
	=?UTF-8?Q?Pierre=2DCl=C3=A9ment_Tosi?= <ptosi@google.com>, 
	Ryan Roberts <ryan.roberts@arm.com>, Tomasz Figa <tfiga@chromium.org>, Will Deacon <will@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
	Miklos Szeredi <miklos@szeredi.hu>, Baoquan He <baoquan.he@linux.dev>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Allison Henderson <achender@kernel.org>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, linux-mm@kvack.org, kasan-dev@googlegroups.com, 
	linux-arm-kernel@lists.infradead.org, linux-fsdevel@vger.kernel.org, 
	fuse-devel@lists.linux.dev, kexec@lists.infradead.org, netdev@vger.kernel.org, 
	linux-rdma@vger.kernel.org, rds-devel@oss.oracle.com, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: nchibpjpxmgo3hs5615d3o9pbgfd376j
X-Rspam-User:
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 51D361C0015
X-Rspamd-Server: rspam01
X-HE-Tag: 1797274590-227978
X-HE-Meta: U2FsdGVkX1+rwZ6Tlmn4AgR7FSDy73mbN8hpzAYmh65iXsctHe9Calhu11ZDBjLg7F0asR9XHD0VUK+vrHO4y0vl/Jlj6afD3BNBRiODecxnFkG2FIvyQRG7Jf8ukDrOpTB0/ldPPIUQgar5iuFoWjHAqGP8nxVeJ4tDoXlHZkbbG/rzBOIE9ICgD9XxAuH+vFjpvC1+3ZdYrJLPnT2k3jFEre1SlVOWTK5AaAj4Ltuwv0tuBoJnB+QUqoVUGvQCLqFVBGxPwKsZjgD6M1tRzORjfzaEDSoD1wfottjXrniuqjbovlTO5dK70Fz2NibQuueDdVQRVLG+Op39sZF93QFzmed1+P/9RVv5ic/nKMFEwteVTpMuCXTEMEL3XiO8iVD0M8YmcYETIYTrm/nVQ7lvcpFeFpjPl1RuPsufF9oyk80E1u9E8w4ohWRwEtbDEV2sZYQEs60LjSILK/PeDWX2nEc+Oaww6YggyHe4z00RcctnN+hTyQEsl66zlQq162H8o3FqoZwuc4CEEYAr7LhDyUu8tekBOHpvQXfhxTB2rHY3M8DK8bKJ55216whyfBUMqyebxPiPMrPNg+xGuWEuPX6sYJJddH7VjnHh91G4h5F0NOlI11x5esHNigo1NRK6vrnqSCMd7X/V9kunQeDdYBIvoXG18jBtf4kR77hazsmTx+22rEB/1uyILVUfCWdOVbjFn4Z5XBYmK3oK2o1alN2ZRx7cPA0XZ26FLIFHmQjkqKvqPxgrSyL80AqEWdFNTAKAb4WHHCe/ZQJ9bdmFEmAiILo+C5cmoH5Ar1g3iLZ/90ZmoL5xm74Y0B1XARjBxV1zPSPTRGeOz0nwbBkzfEM3Bbhh3EjZrXkdnct5Z9G5ynkU7cZEljbibRzd0z1tc118Vh6/SdV43eVUT46j+KtiS2r7r5+3dj8jmYlqj7uLsptWfotLIIjPInwkxKMF6l6EBpum8sXcR84
 bPufXLIE
 TnLJDpH7tYsN0Elogs+gzqwt6aH2hIEmGeHFprbvGWPJdYXUM7bf5pm5P4Dna1TdIwW5XfHHJ9lgV1Ky3v30qEX264clREh0OKYZZPQW71B+TBFoVSMEK9dbTGJIAidXFTQzT7VK3lNBQ/Rme1HObkeURyw88DitzdGi4cDP4g9oZPspSDWogHqJvnY+fI9x/QJXx0FJ2MdGqpNOavjErs+C8eG2bh4xDSgF5ZKSwn902ZE7oj/FJil8ycL6f2722ZTkCGT4tFK0r1Z6RygwKTCN4s2Cr1/nz2jmO+pJZzipNZya0jkaDc5GRwNPiuoJVfcAdAncRDZkE+Pfch2N76KuA65+TX1HhQ62np9jeTyqHCCOtmdq9zAu+nCAEum1eT96D9nV73j2ymg/YWL+SUqcyueuupS/sAC+wLiCx7snDqDGpKFtS1RjJ2Ks7u8djB5Bmzk6b/ayulu4UIGHCVlY6XgNuCmLP81Dwh9LzDJPGehzt8+PlU+zQIPaoxRen/n0y7h8xPItAtU9qUEzFYvW121OjiKwom6QFu4dGDqTzVe/uVSK8OwaWxlpN8tAnOicpXEGgOeuPZA7U1gbCv/j0ExOl+vVb7CXFTh+oxhn3/oo13BZ8a/Ztsm0w3Il064fTIccyDE4yEpXrmbd+KYrzff3uEJxJng6c+1+/g0tD3FrhH5fj8hhZzHxAzV3RHB6P1PB5EcwxOcJU7sPxlN9iDUIJkmwJpRdDVHB+AtlJAoHyuTSy3g6/RBFED0rMVNz9AXVMvb4f59/Kdsl5VAeiTGWR8UtT5paAGujPFYtzStY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Jeff Xu <jeffxu@chromium.org> writes:

> Add a KUnit test (page_alloc_skip_kasan) to verify that multi-page
> allocations using __GFP_SKIP_KASAN (GFP_KERNEL | __GFP_SKIP_KASAN,
> GFP_HIGHUSER, and GFP_HIGHUSER_MOVABLE) under CONFIG_KASAN_HW_TAGS:
>
> 1. Reset page_kasan_tag() to KASAN_TAG_KERNEL (0xff) across all sub-pages,
>    and
> 2. Return a match-all (0xff) linear-map pointer from page_address().
>
> Tested on arm64 with CONFIG_KASAN_HW_TAGS under QEMU (virt,mte=on) with
> kasan.mode=sync, async and asymm.
>
> Signed-off-by: Jeff Xu <jeffxu@chromium.org>

Reviewed-by: Andrey Ryabinin <ryabinin.a.a@gmail.com>

