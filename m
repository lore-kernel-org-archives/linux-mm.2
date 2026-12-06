Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 89489606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 09:17:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=P/pvjxE9
Received: by kanga.kvack.org (Postfix)
	id 5A2246B05B3; Sun,  6 Dec 2026 04:17:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 52C146B05B4; Sun,  6 Dec 2026 04:17:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3CD106B05B5; Sun,  6 Dec 2026 04:17:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 0790F6B05B3
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 04:17:30 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 566D71C4170
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 09:17:29 +0000 (UTC)
X-FDA: 85513005018.11.188059C
Received: from mta1.migadu.com (out-19.mta1.migadu.com [95.215.58.19])
	by imf04.hostedemail.com (Postfix) with ESMTP id 3228340006
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 09:17:26 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="P/pvjxE9";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf04.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.19 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796548647;
	b=x/za53tAV6yHqUZFRsKKsK5hpqTRx7VGDFkfyHf5/RquUcnQLirgEPLsiNkUY2kG70rk1t
	ONhaK/GQ3tJkqt+8GOOyrkipmcAgbqDtMP1nq8meGl0HoH6ECSoxHJmqQjSyM4aJfwEVuC
	+jwMIZUQPtLqt3LBMlpBx4M1aGR1gXI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796548647;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=a1wpQJJvFfed1VuaRXa79UaMbhrOF/MhevjAtQ4nKro=;
	b=ouNntEL4us8tkevnCLtDu9GX0OW3mhIeXVk+8hMiNou/qlC0MeE6HMlzzH8YVlptJ/qSNC
	wn08pqWMqvepKG5PR4z5/xiS81huRgUpCx7Nbsa1gujdweo51UKly+pPRXruHmarlsOIpu
	JQ4f3jfsk+qVmidTNgkmipzNSNJWw3c=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="P/pvjxE9";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf04.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.19 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=lYQSeEwc1QNJbtgwAVyXwRzEhp73mzovB4EhaW//JtE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796548645; v=1; x=1797153445;
 b=P/pvjxE906ScAANz1TwzU8EQ+aHaYfpFzbh1pTP3riEirsQwKCl/em8pC5J3EWGGm1FVDsGX
 a4r1Q5p7ih/mYHTyo/zJf9y2an2ZuteNn5tk8GkG2pJESu68zK0TX4gNfrikGjQ5ikIplKHq61a
 /XHOodDu1/Nftv5jA6jZfpQE=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 907772c65a7eb453;
	Sun, 06 Dec 2026 09:17:25 +0000
X-Mizu-Trace-ID: 907772c65a7eb453
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2 2/3] mm/vmemmap-optimization: track optimization state
 in shared vmemmap pages
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <sashiko-outbox-252287@kernel.org>
Date: Sun, 6 Dec 2026 17:17:09 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Muchun Song <songmuchun@bytedance.com>,
 Oscar Salvador <osalvador@suse.de>,
 David Hildenbrand <david@kernel.org>,
 Mike Rapoport <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 "Liam R . Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>,
 Michal Hocko <mhocko@suse.com>,
 Miaohe Lin <linmiaohe@huawei.com>,
 Naoya Horiguchi <nao.horiguchi@gmail.com>,
 Lance Yang <lance.yang@linux.dev>,
 Qi Zheng <qi.zheng@linux.dev>,
 linux-mm@kvack.org,
 Huacai Chen <chenhuacai@kernel.org>
Content-Transfer-Encoding: quoted-printable
Message-Id: <15E72DA7-F9BB-4A23-BB73-C8E4D799AB43@linux.dev>
References: <20261206081324.8274-1-songmuchun@bytedance.com>
 <20261206081324.8274-3-songmuchun@bytedance.com>
 <sashiko-outbox-252287@kernel.org>
To: sashiko-reviews@lists.linux.dev
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 3228340006
X-Stat-Signature: e7ozssjwoogek39wj1pz6zdb86w5oxn1
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796548646-848253
X-HE-Meta: U2FsdGVkX18E1fw9wKY4JF5i+ad2Jh4L0y9jqwsGmWDvPze1e8sczeCLlHhBw+tp7lUB0mqxAfkaYikPAYdozxWW2okWYYy66sxMq7qsqkZL/0jxmLG++1bvokDEj2NIeKPZf3lg//tBwqtq0So9M1cARPVfiryey9lgeqAMolRv71yf5lcMk1t31+76S9jxOGdnf9fDmy1i/x1xaoCFc2SxjQeC/mWRZOJDXff30IlDnMpQt6EA5K20SU/Bpdwv8Z9UJenQELZ6NcMZpjPzNEA2p6+qO+42c6l/erBHz4AVWfHA6yAzNZlvF4pXm1X/AsWlQH0PPrQbvIqktWwrhmFjwd3VBXa+TdV3M17EkoN3KyhK6ZvswVZewHIHcbjukv2wN+onuSfin7dZ0PfyvlUDm8LNuuCtjZSwwfdBhW9c2Oh8ZtYeEIOSK66bFbM0glNaChES7alubxWC0okpee0tcOLngtz3Y+Y/DSsYlDt48+Xkz6U3DQqwElgrlotkhvhKXODlQpYa1P4cLm2iV0yvAuOk7RaL60BfFBbgF7EAeF1pJRYCwEc/hclhS4t+uYr+GafEVH1LAlIUKmxUhxELtesiAAqZ81LiNzO5sv4yfoqNPkndl2yyTlM3nF0zy8EGkFtlYc8+4GxzjVsqXTjqxYuxE1Pne8m/b8MqjYS14VVOBQYP5TPAOahWjQGGA6RU+Atcqy5Sf/l6Eav9Xk/5BdM3XryLlOMTMbCO1neyMAREhodAUEZiW/Q6h+Wv1x+VSf1dz1xfVKvGXrk3qE8Jd5v8s4n99Tz/pe8vRCHtO2mqT7IXSTml+w3BQX/H8cmrtGIs1cTyGP9Ma5xWBuj7npUwkfusl2jv83/ot4kNkPgkNeAUwb4bLYS35dT5QMqgNLO0isf9q56KDakThKJky0XTgqkj67OBwomQYO/v/2sl7SUvpdeWJYVyx9OGqJxTmiTNz3yoA3RksdO
 aTYJ+7+i
 EFFrCr0ZLOeJ9TOSIn4OyihYyTqTI05EfDyxYQROURKYsSEB1tgQdOkcAjY0EsRA28+RmxUbWxmrfwczMzsdzozvz/mg+nhQsWg8q3ervHe+WQ9YsN2xadZ7ZyOwAuBvK8XNJIWAOsV0KwOC3s/oxn8jbNUKjgzqUSQ6wRDUVCMmOpY7QeULU+/8Eu2Acg7JF+ZT5H4PKx3tNYgT5/MiJT4RY+oxu3ql9ZqZSgP8JtuhIUZGbdPnp+OWbLd92YwbDqfSjxQj7LzM/dG1v3VVcXidQFG1EYtwb8sjO+YwPUmfhvhWk0o+DFps7k1M7KLnXxa+/S13dcnyNkCCqRQPCYadjyeD8oFLc262yO15qzWwQGxXtNP2f7CjP7BGV/sUMf4qt0NKvydxWxr+h1eWNM4MmwSq44Yrs4iKYKfDxlO50hlRjFToRE9DnR114iSbyBVktNSIjbgibEpUTrJfmh5CXR1lNsqXKiF1AD2IO94MPuu2HEnJv4rKk1IVS7gI641g8ihFM20HOjXx8rFcAoqQl9qKw6GgQQCxpHz3NU/7wmy5etVUJj6BsunJNgCn/y+GmoQYDNJPXzxl13ayysQru97ADQ82svE5klF5eSl1uSdLa5cD3/Z7gvYdsK/tijlSgNKsQOGqOKjVMS7AOrZ6Ecw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 6, 2026, at 16:35, sashiko-bot@kernel.org wrote:
>=20
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mm: PAGEFLAG(VmemmapOptimized) exposes broken
>  folio_*_vmemmap_optimized()
> --
>=20
> commit c7681d6be3397bd678ceb2f8b16aa0dc4585ed33
> Author: Muchun Song <muchun.song@linux.dev>
>=20
> mm/vmemmap-optimization: track optimization state in shared vmemmap =
pages
>=20
> This commit records vmemmap optimization state in PG_owner_priv_1 on =
the
> first struct page of each shared tail vmemmap backing page and adds
> folio_vmemmap_optimized() to query it.
>=20
>> diff --git a/include/linux/page-flags.h b/include/linux/page-flags.h
>> index 2b8582838a4e2..377329a85151f 100644
>> --- a/include/linux/page-flags.h
>> +++ b/include/linux/page-flags.h
>=20
> [ ... ]
>=20
>> @@ -692,6 +695,9 @@ PAGEFLAG(VmemmapSelfHosted, vmemmap_self_hosted, =
PF_ANY)
>> PAGEFLAG_FALSE(VmemmapSelfHosted, vmemmap_self_hosted)
>> #endif
>>=20
>> +/* Only test this flag through folio_vmemmap_optimized(). */
>> +PAGEFLAG(VmemmapOptimized, vmemmap_optimized, PF_ANY)
>=20
> [Severity: Low]
> Should PAGEFLAG() be avoided here so folio_test_vmemmap_optimized(),
> folio_set_vmemmap_optimized(), and folio_clear_vmemmap_optimized() are =
not
> exposed?

I had considered this as well. Initially, I looked for a macro that =
could define
only the page helpers, but all the available macros also generate folio =
helpers,
so I ended up using PAGEFLAG(). Nevertheless, I agree that PAGEFLAG() =
should be
avoided here to prevent the automatically generated folio_* helpers from =
being
misused in the future. I will replace it with page-only accessors in the =
next
revision.

Thanks.

>=20
> PAGEFLAG() with PF_ANY generates those folio_* helpers targeting page =
index 0
> (the head page), where PG_vmemmap_optimized aliases PG_owner_priv_1 =
and is
> never set for vmemmap optimization.
>=20
> Any caller using folio_test_vmemmap_optimized() will silently get =
wrong
> results (false on optimized folios and true on swapcache or checked =
folios),
> and the set/clear helpers will corrupt PG_owner_priv_1 on the head =
page.
>=20
> Defining page-only inline helpers (like PageAnonExclusive()) or =
keeping the
> bit manipulation internal to the vmemmap-optimization helpers would =
avoid
> exposing these broken folio_* helpers.
>=20
> --=20
> Sashiko AI review =C2=B7 =
https://sashiko.dev/#/patchset/20261206081324.8274-1-songmuchun@bytedance.=
com?part=3D2


