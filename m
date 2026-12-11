Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 38469606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 12:34:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dnWLt0M7
Received: by kanga.kvack.org (Postfix)
	id 4D39D6B06FA; Fri, 11 Dec 2026 07:34:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4AB4D6B06FB; Fri, 11 Dec 2026 07:34:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3C1C16B06FC; Fri, 11 Dec 2026 07:34:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B8F6A6B06FB
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:34:39 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 4ED6080A09
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 12:34:39 +0000 (UTC)
X-FDA: 85531645878.21.2E3AD94
Received: from mta1.migadu.com (out-71.mta1.migadu.com [95.215.58.71])
	by imf11.hostedemail.com (Postfix) with ESMTP id A21DB40010
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 12:34:35 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=dnWLt0M7;
	spf=pass (imf11.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.71 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796992477;
	b=cHTnGnFPoBtZAmJmBZqiMO/AXE8bbNqJRg42k/5wpjf89KtLDKO3lwjonE0hzbKYnWF/x/
	DnoKkhCucY4t0U2MHfEkvFl/WI6e/NZ+q1IYNKlXuWX599YT+bqsrq4RUqcHlzmunZs/2I
	e3Hb+1eAdYtHx9CRtV3grQd6jLJrCNs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796992477;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lYKaZQoXThlFbTqJJS1cM7oTgwgl8JTIeIeRlVk8sjE=;
	b=1fCbNwZwba+fWTJF00qOFERb9XMOhdLkPfWKE5mi9R1kzYqTpTeoOhYqrh+pVNVCOIJvg7
	lwBZrdz8PV98nhxA8I1FlshebzjYgjLRnAUvy7VYFD6DfZg5QgmhuFbT8AgfKsjQ3LO0SZ
	akHdK+CJwMwvv6q3I59MaFnJBNjJeZc=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=dnWLt0M7;
	spf=pass (imf11.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.71 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=kFFPtwkSt8SdReZtK4fFpgs3yqh9B9Sl21F2Mx3wDh4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796992471; v=1; x=1797597271;
 b=dnWLt0M7nBde9n//JmQ6LpKfyZ7SzYFTh6UHFaU6CzXElS1k0UaLVO0R2JgIbltZSe/59/47
 vQEzwMHfcQHvTB7ZdxG9jwV05NKQj0u/kqNvywmpxh0/M/kifrWiwitlMT6dF/iRzhEEAooRYlz
 0u7ThiSCINgoZ1NdpAO8JdWk=
X-Envelope-To: linux-mm@kvack.org
Received: by mta11.migadu.com with ESMTPS id 9b8e512ba68c2ea3;
	Fri, 11 Dec 2026 12:34:30 +0000
X-Mizu-Trace-ID: 9b8e512ba68c2ea3
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v3 1/7] kmsan: encapsulate per-page metadata access
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <CAG_fn=Wu1Z9OzzNQM8EkvkZvkLSrmGt6HSaGjiFgy5G_z5kkVA@mail.gmail.com>
Date: Fri, 11 Dec 2026 20:09:57 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Muchun Song <songmuchun@bytedance.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Marco Elver <elver@google.com>,
 Dmitry Vyukov <dvyukov@google.com>,
 Chris Down <chris@chrisdown.name>,
 David Hildenbrand <david@kernel.org>,
 "Liam R . Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>,
 Michal Hocko <mhocko@suse.com>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Zi Yan <ziy@nvidia.com>,
 Joerg Roedel <joerg.roedel@amd.com>,
 Lu Baolu <baolu.lu@linux.intel.com>,
 Pranjal Shrivastava <praan@google.com>,
 Ketan <ketan.kishore@oss.qualcomm.com>,
 Mostafa Saleh <smostafa@google.com>,
 Sang-Heon Jeon <ekffu200098@gmail.com>,
 Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Sashiko <sashiko-bot@kernel.org>,
 kasan-dev@googlegroups.com,
 workflows@vger.kernel.org,
 linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 linux-mm@kvack.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <BD7AE50E-F62D-477E-BF8E-F60DF311B061@linux.dev>
References: <20261119065812.89959-1-songmuchun@bytedance.com>
 <20261119065812.89959-2-songmuchun@bytedance.com>
 <CAG_fn=Wu1Z9OzzNQM8EkvkZvkLSrmGt6HSaGjiFgy5G_z5kkVA@mail.gmail.com>
To: Alexander Potapenko <glider@google.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: A21DB40010
X-Rspam-User:
X-Stat-Signature: gndcdfjzi1jy7m6nst5i3uqtp6tunpam
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796992475-298242
X-HE-Meta: U2FsdGVkX1/XFR/hDMQ20WZ6XfMjwTogl6r9q1iGQUD/R/uGVDb1tW4TcGpZW6K8h8QisX/SUnLEzP+6F5Xvya2p6u7S/FeHSzb1f7a/WORwyCsI2zI+cRwUy7Ia8QMG1swNTZpIJZ7/PXPZ8YnbZuid8tnTjBF4Cw7rq4v3vJnTd0mb+24+rphoIRS6VIsjLKz+rwzpkLdi3YvSzDpaplOvP3x8HR5SJTemmiWcxP9qrXm6k8+CSOB9fJSzvKKdSqX5wErhJTSWDHX9YOSRIJrIL/EDhk6vHDI6fN8YLI2mxiGnJrZzBpfgOBpJYO7/oH4NSS8RARI3RJXr0FQKUUYWrGWCDeVid4eswhkCQ12TBd8u/W21HAdI3h7q5ElARC4DfHD21SfYd0e70YWwe1+p4SMyRmIn8AVRJPxvC0RB/GseUHTnR5vRUt+YI7qM6gkWuBpW2/8FsX1fJL7LTU9ofqYEQ06B1I7Ik3JCmKPNZBNpsDeTldHo2Q1k8OscwBkay6UcN0CtbCXk+1M7ONE3B3fRr9/w7zGkZ3b+oqq88PHWMqruX9gIdyy2OLBs3qUQUPlq5IeumksdY0TQIJY1t7sFaFhqK9sd5gi+pD3vLQAkhzYJrUpfYNPbmBJ0UANynJKtr3rkIyEZyMstxf4s1KrhGVikzTnKmalerQVsYjAismeeFBg/OVtV8D5KD8SGJR3xL0oIeExuVkXXbVBmBZeI9Zd0ffQ2mQphB7REW0t14ct+L0DEf1kgyTYYSd2iWP+rX6ueyIFd8x/ev86qmlqe6JqZ8KlIdZl4rSaw5vwoLxTmbdB1UEXcROWcHU4ohV8gHuaclEz4Vhm0l1gvh3Wyg40ePULR6OTpeT5HP3Dsko3GBM6G3o/b8emeP8riTf1JBImsIidnRFsPilhUt89endYOWOzbHpP2m0xE8jNGu5fcWTOaUXCg4NFGTRleYUXz0uGPx+eOmo7
 56l/xk/o
 ACglPF+gJEjKyuiV++NpLFTZ9y4ZgZmyAcdA/hsEocqFbQIvLxUPZC5CHktooQ/a/BeDGaF4IoTDR+hHPGShq2wgd67gSN14IqhC1kRFI/gebJKvoQhGh5ZJhkS0PZYBBQz9b26tV51ZY1Nj/l8ToQWEg4cBeJpLjaSL0TOS77/rgJyRLDoVN5zpN6zfOjFCiPulBy0Rhc9SS6MyPKeI5CsmU8eokhW8yepK08yXGlFJGJ8ihYW/yqROwEkJz+0wPLIe2HCIUQhtl24+AP02BNy2FGVSH/COmd35kPJPfgJaupriAW7PrOQgtcg5JVxKWN2t/u3UUGP2+vFjjMl6S3QjAa9uzvdB0DzXf7+7o4dV3iochuf5I4J7VRjeYnxXiPSuCMDKzRphNNoXYTcxdlFO0rptRlii88hgJEucOrSFTGoDKUJMT64wDsaxScJHyD308dwt8uyY8RoSh9Q+MjwYDsineyMtu7t4K/QacjB0AacpfuzNef5EGUEKmjSe3oofjMmIBDhgFu+9AAlo8vPnOLg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 11, 2026, at 19:43, Alexander Potapenko <glider@google.com> =
wrote:
>=20
>> No functional change is intended.
>>=20
>> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
>> Reviewed-by: Chris Down <chris@chrisdown.name>
>> Tested-by: Chris Down <chris@chrisdown.name>
>=20
> Reviewed-by: Alexander Potapenko <glider@google.com>

Thanks.

> (feel free to only fix the nits if you respin a v4)

Will do.

>=20
>>=20
>> +static __always_inline
>> +struct shadow_origin_ptr __kmsan_get_metadata(void *address, =
unsigned int mask)
>=20
> Nit: Can this be named kmsan_internal_get_metadata() instead?

OK.

>=20
>> +{
>> +       struct shadow_origin_ptr ret =3D {};
>> +       struct page_metadata meta;
>> +       struct page *page;
>> +       u64 addr =3D (u64)address;
>> +       u64 origin_addr =3D ALIGN_DOWN(addr, KMSAN_ORIGIN_SIZE);
>> +
>> +       if (kmsan_internal_is_vmalloc_addr(address) ||
>> +           kmsan_internal_is_module_addr(address)) {
>> +               if (mask & KMSAN_META_MASK_SHADOW)
>> +                       ret.shadow =3D (void *)vmalloc_meta(address, =
KMSAN_META_SHADOW);
>> +               if (mask & KMSAN_META_MASK_ORIGIN)
>> +                       ret.origin =3D (void *)vmalloc_meta((void =
*)origin_addr,
>> +                                                         =
KMSAN_META_ORIGIN);
>> +               return ret;
>> +       }
>> +
>> +       if (mask & KMSAN_META_MASK_SHADOW) {
>> +               ret.shadow =3D arch_kmsan_get_meta_or_null(address, =
KMSAN_META_SHADOW);
>> +               if (!ret.shadow)
>> +                       goto lookup_page;
>=20
> Nit: Can you please add a comment here that we assume
> arch_kmsan_get_meta_or_null() always returns either both shadow and
> origin or neither?

No problem. Will fix it.

Thanks,
Muchun

>=20
> Alex


