Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 21CE0606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:33:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Lv63m6mZ
Received: by kanga.kvack.org (Postfix)
	id DEF056B05C6; Fri, 18 Dec 2026 14:33:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DC6D26B05C8; Fri, 18 Dec 2026 14:33:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CDBE76B05C9; Fri, 18 Dec 2026 14:33:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 64BBC6B05C6
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:33:19 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id D3C9B80964
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:33:18 +0000 (UTC)
X-FDA: 85558102476.11.BDAAAC2
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	by imf17.hostedemail.com (Postfix) with ESMTP id D7AB840015
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:33:16 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Lv63m6mZ;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf17.hostedemail.com: domain of ackerleytng@google.com designates 209.85.160.177 as permitted sender) smtp.mailfrom=ackerleytng@google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797622397;
	b=At580bKIiwygG6UgcgpHqvd3b5+E7e3zWy6cksTy5Aj6H1Eluq8Y/NtCcLVkDlEXo3dpMw
	3xXbyYU+aymKPK2tkbQ6KMRhY3F28O28xPjWJWBTeDEnB/OTPnA9pWIgjKTSKbnBgoR5ru
	l+7M53ux6JDmKEvkA+aSBa1Q2JKaeIY=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797622397;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ilfP5tfdPnVD9x7d3JQ+2j/o+IZcbaBWTLCXtDSMOww=;
	b=apHGuNWC0zv46lEeczMXevAojECeU6Dy3kePlz624c8e3SDHRjdQ6Tc3Pn1q3Q8GEP4kwH
	NvcXN1PZ9+ag6/dYHXjcJit/JnmBt18z+KWXgYxFGSqbJ4YV1fm7861i0WqTKS4Du0zQoe
	XyIShJOp2+IyVDRsIiPueTkedAPeKVM=
ARC-Authentication-Results: i=2;
	imf17.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Lv63m6mZ;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf17.hostedemail.com: domain of ackerleytng@google.com designates 209.85.160.177 as permitted sender) smtp.mailfrom=ackerleytng@google.com
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-5365d26ccbdso26913721cf.0
        for <linux-mm@kvack.org>; Fri, 18 Dec 2026 11:33:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797622396; cv=none;
        d=google.com; s=arc-20260327;
        b=TvuLLKx0JcK8fmtbxFLpz+I1G4iPjr8+1dDS6rAkj0HLWexscuFLTb4Cm2mzXcega7
         qQCkOc72zpYMG0YlR1EJ6NENuiVaMhyYT+fmGMLXoNc67L96LH36+uzlaU61CvNKky86
         LFaScu1/y6slfkC6cTPg+XAHYeon7ykJElgHWlHC3yjMDduyeK6pwtifHKVcPqIhVwDB
         MICaCVFuWjlRAqFQnudPopz/+V/mokaEq2thJjdZ0Anixp83iHehOVjhVpI+RiVRGO0E
         hxCr1nnnnivdvIFj8BuXWST0ogYIQvDV39JtZhboeRFxPcgofNFglyLJK4ct/AzB/mjP
         z1Aw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=ilfP5tfdPnVD9x7d3JQ+2j/o+IZcbaBWTLCXtDSMOww=;
        fh=r0YZJMk8jtX8P8NTW497eHOTIZ3fkZm4qRAshSrTv+E=;
        b=H9V+kUCMqujeRVqfCXsfRZBDQEDjQbPYFt/bev4olw1cgm/l7bDcIRoj8T6n+hjMOr
         2Am0iKH1la1HYvRagoJCHFN2UtxPVX8VpqksMlI98l2l35NmZ5IpKLduEIFeOJ25wa5E
         +vLlR+GjHjF/8zbhaQUKMTob3MCH7mXekZhRZZeeqjkRaYgKIFQL1qyZIKl4WFFdvigP
         kO9Actmm0HvibumsjgUWf2PvCPgEBkBVkQri3cPTRjg0sonkeJDcOFlV+UaWLBuQaS+H
         9C8jCGIOjDk2pMlSSyvZMUXk7G/KXc6pxonugjojkGG2dPhjnulAWab7txFTGvEnYBQx
         8ZqQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797622396; x=1798227196; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ilfP5tfdPnVD9x7d3JQ+2j/o+IZcbaBWTLCXtDSMOww=;
        b=Lv63m6mZt0C91oCa6YugKXiioE13lBJN/fvGk6X8t/SqZBP1/5Ml+9eteNyhHXRXG9
         Wuh7gVRr6FNXZuW/BSRu/bhLMVcM3dWb6P/pvvfWP34zyNax7gf+n/KenNpB7b9Oec7a
         apYMIjQ/rnF8xTlKgTrOONINi7brm1Q06qbhHrdFWqir7S0l4s951Q4qfjm1mqanDZZG
         +gBXzMz9hXX8uPIy2bEZBDDidst+dOig2qod0AZoLw+RpzpPfinBLw2BjYjGAQ3JFPji
         dVHAWizFNvkghD6SJoy/cOrDGfooa8uyH0Bk71lZlhnAg6/R3cUu4sfcnoSRwzPfAPRa
         ocfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797622396; x=1798227196;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ilfP5tfdPnVD9x7d3JQ+2j/o+IZcbaBWTLCXtDSMOww=;
        b=aJ9YtciPlIu4WCpHxVgbaf5U9nMxuze66asUTvJ6A7JPVa7zOEM7u4nBJvoxPEQZDh
         kmm27ko3u5OYKCiZo5OkE/fUhDr5Sc4Zz02GEpHdawPwgbk/+ymAdKSIV+xsOCWf6HsV
         yDLQ3gP7Vsf9PtkKynTLv0G+aJ8E8lqcRPeIaX13r1AkJb+K95BghZjmqO+AcRCg6y5o
         PmAkvlqd6WFLsfzMxC5p9nHKFifKTssTuPh5N1+syNcauj56/QB2Y/EuzBlUR9VjVW/q
         dYl5WQRpSwB+CrwTC3hEkU5dtfieINvPBJKy7ykVQE8LMYX9pV2IJ8GeUQAP8l0+3UZ9
         BgrQ==
X-Forwarded-Encrypted: i=1; AL+hErGLvq0WSXoWrhO9adld0WwRAR7UNbWXd57sd7I+ojqYPQfziU9u+/Zh5FmutvrxyeGmH/IxAQlCqw==@kvack.org
X-Gm-Message-State: AB4q+uGqqA/5qF3M9SUBudB4UroOEWh+o+2RW+E1MiNJhRycban6RgXW
	PCRAeFl8CIDYtAelOT2JyczAXABfu76r/kFo0z3Ve2v2pvjJ/rWMl9xJQguM7+B3yqRUtgJnHL5
	LVJoLH8fkTONwPw+NLAeF+hKAs5s/Y1HQMR0+w8S4
X-Gm-Gg: AZFdTZfeFLDUZrPsT+ozOMbUF3qVCUBfjrDi1WXwYd9AD6WjMeattHWjoaKQYvJyeV3
	0YlVmo/yxcVokMNv+uyFBLBj17MdkItM9ZmgONIJhbB0jDv32seW1FCu64KzX40wjLMfOW8Wtpn
	xxi1t6RuhRXvgWdJziiowvvLepZHmKBoLW6CJH1cv94AflkmiX91J4Xvj2GOkvv7emN3IbgPnXm
	lrkBYBQNjilFXPPG/haklThmeSWXVHdRSSlAViCW9Aq1JToBkZMGwVYlOcZPMVZZLgSJeVOUlAB
	03eBP0EDgkd852u3y3hgeeMzrZ0Q9aGT9RRCdHcqlexgMngDjuimlGbSjJvvZfuigI+rE3NOcPq
	5N8Ba0x6Xpp3B0I/oAGQjgZz//0enDlFH+ccE05KY9bisV+Dg7ZWGipm7lV1ZPKFGpDsczL3Urm
	W+LLai81SijdIAgqac8XwPTLLZDfBo6Ydh3+5eGOXWf9oK4w==
X-Received: by 2002:a05:622a:99b:b0:55c:3b4b:45 with SMTP id
 d75a77b69052e-56050a1eb0bmr108312571cf.24.1797622395249; Fri, 18 Dec 2026
 11:33:15 -0800 (PST)
Received: from 176938342045 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:33:14 -0800
From: Ackerley Tng <ackerleytng@google.com>
In-Reply-To: <20261214110452.500509-1-joshua.hahnjy@gmail.com>
References: <20261213-hugetlb-accounting-v1-0-643564f4f9c6@google.com> <20261214110452.500509-1-joshua.hahnjy@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 11:33:14 -0800
X-Gm-Features: Aa3M54qkD2nquwz0Yqdn1iw8nSkdXnl0dyTsRrVDckVnEKNCmqi6536QiRHZr20
Message-ID: <CAEvNRgHggx1ep0JgYcWJXg1hcCnQcpBY5di=6gVUeNXJmgda_g@mail.gmail.com>
Subject: Re: [PATCH RFC 00/21] HugeTLB Accounting Selftests
To: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Shuah Khan <shuah@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
	Oscar Salvador <osalvador@suse.de>, linux-mm@kvack.org, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Aveline Noir <jm5905938@gmail.com>, 
	Chris Mason <mason@kernel.org>, David Carlier <devnexen@gmail.com>, Gregory Price <gourry@gourry.net>, 
	Hanxiang Xu <xuhx@hust.edu.cn>, Hongfu Li <lihongfu@kylinos.cn>, 
	Jianyue Wu <wujianyue000@gmail.com>, Jinmeng Zhou <zhoujinmeng@bytedance.com>, 
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>, Josef Bacik <josef@toxicpanda.com>, 
	Kaitao Cheng <kaitao.cheng@linux.dev>, Karl Mehltretter <kmehltretter@gmail.com>, 
	Lance Yang <lance.yang@linux.dev>, Lisa Wang <wyihan@google.com>, 
	Usama Arif <usama.arif@linux.dev>, Wupeng Ma <mawupeng1@huawei.com>, 
	Zhao Li <enderaoelyther@gmail.com>
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Queue-Id: D7AB840015
X-Stat-Signature: wn1yc311a5knw831feo3ybscn3z8ku6e
X-Rspam-User:
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797622396-786132
X-HE-Meta: U2FsdGVkX19FOW5zG8XdSp/XmbK7ubmkSHLbF2+rMwDP1dj8eg+YjIOLpXhrVZ4OZuU1Xf0ziZD1J3A4siJMCpXKRaGqNinpmBervr+Z7p8mR+ST4ww/wFojmq+wwKlpn4k/z0AAMWIV0QuH4VJ7/r7vzcQ5iYUOJjeCSsIC7o9t28BUSZcZxNub9whBs0jBHFnYo0gsJb+IxCrhvqMWM069/NGFkkXczkSOC0+/BaLnxyiwcBItlKTt5gfPuajAkpKxHuIHhLeFppG/JSgnuc02nY1GnA1pGPVB0dQHwqoAL/p5s7hNtr+D7mQs6vW0OFpwitx0Qqez8itd74/Ewa8Cpfsw2B6MxuD21WSVrXroxY/c+SLnsW718SczqxgcGv4Z+lku91M9FPUh3SzQ4PVQbh0i44bLu4UsTryPiQcrDQGYfNG8/ih8YdVNCFsoNXIIwJRD6SA4k6Gie95meEwsVlVjhNQ7GZ7bp8zlRhFwimncgufXslFuZwEIpeiZFBcJQkWIbPhpQmeVY0esgDxdGJgmIC0QGFYKO7lb4qVlLfoJFOLZnC+NCecUWcS4fsJbOiBe5NXFOnHikHQtnBTR5CuFO2m98W6FS5oQR/NY1SG12qsUlCGIrfZWa6kUTET773DKHHaQH243VZVHRfMCbUOmYvGy5+ghUzI3s76k6DOgD1kxImqAmvXuxEhueOBi0EUmNzRqhNpOO8FTCE5KKyVqjWXG5IyWRHq81H0SObkL0MN55kuVyQy4AjOYqtU9+Ap29VrWBnDQzGPQ/e0gHtSi83koOlCuFSb+9tS/WiJ4FF3jVm7uFvCp7dFhcWZfGZviSK6mzlYSwwEnG/zNtxkoaeMNVxhY3IMxjZhmNv0jLkWTVeKrmjsUlBVZt0BpJEZHNHL482ph9ZrdmFeDaSRgXvkb9MN15jnY/flOxOOgPRFZKYZAwRTey+P9E5nZL6hCRWLNN7CSBbp
 WHdPBpbg
 BM3NRoWZEI2vP69Il5JJ8bUqLWxoVRauFEOC/NeR1rXAzeS6SLqt7AeGEgRtKEDvj4wXiiIvilfWGBPCUk8iT/spw7jr7EcSdjaeRVe2TgUzeeEmRsrwP6hJUCliJH71kGjJv7T9LchJDB550AdAX2CRTpedzR6aslbon6+wSVbB6sOk+Vik4mCHyD0WY5NS6Y+XfNZ8yh6ORcIeFPMaCDVHYiqDR0otsBBS9V5QXbExgYk7t4wRB00spkpZxDKb8KGVE//ZI0Fxg7Iq8jUvvwd1q/QRarKRNyFqt4YiwNWhFhNoh8lH1tKPehcH5ACbnmDnx8PZp8QWudzAQAB+NzZ+jk8Kw0YWFmei6SdGdQSkkgAzTrmAmo1b+oyD5507eopAKOZy+PnQahcYaDBaorS5L23i5ZofoL6WZve1SxwZnp4drPKayrkYW5ywzxgH4nqzAoygk+SrK4pXuU0VeJR26GpQwcQpiPr/P8WsWYkrIpor1Z4IbWiKHJmyw+0ugnOLExYHdWYjvz8RLlwY4zNEmw4ivPJbb5Z9xbaYqCCB/WcioxK8nP62d4Hsit7PS5jz73yIsLTzalHv3JtLmkCRl26313w6gRAjI4XZ/OPG0MSDcfXUjIjwioNKWSHXzxCcr
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Joshua Hahn <joshua.hahnjy@gmail.com> writes:

>
> [...snip...]
>
>> == Going forward/asks
>>
>> Given that we're in a patching frenzy now, to make backporting to stable easier,
>> I think we should go ahead with any fixes and smaller fixes first. My series [9]
>> will fix some more failures and the splat, but that does involve some
>> refactoring so if others get to it first, we should probably just patch whatever
>> we can?
>
> Sounds good, I'll try to put some time aside to review that this week!
>
>> What do people think of this testing setup (userspace model)? Keep going, or in
>> some other direction?
>
> I am a fan, for the reasons above : -)
>
>> Patch 1 in this series is a cleanup to allow mm selftests to use min() and
>> max(), and I think that can merge first.
>
> I know in general a lot of folks prefer to see these selftests grouped
> together, but I think it might be worth just separating 1 out so that
> it can be discussed separately. And I'll be sure to review that before
> the rest of the series so it can be merged first (since the rest of the
> series seems to rely on it?)
>

Here you go!

https://lore.kernel.org/all/20261218-mm-selftest-cleanup-v1-0-cbd99a2afcaa@google.com/

> Thanks a lot for your time, Ackerley! Have a great day!
> Joshua

