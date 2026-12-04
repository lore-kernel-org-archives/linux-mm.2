Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C416A606A33B
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 20:32:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=ZC9cUkbv
Received: by kanga.kvack.org (Postfix)
	id 7FFD96B00EF; Fri,  4 Dec 2026 15:32:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7D6FA6B05B1; Fri,  4 Dec 2026 15:32:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6ED456B05B2; Fri,  4 Dec 2026 15:32:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 38B256B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 15:32:56 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id CF015C0603
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 20:32:54 +0000 (UTC)
X-FDA: 85507449468.10.1FF6510
Received: from shelob.surriel.com (shelob.surriel.com [96.67.55.147])
	by imf07.hostedemail.com (Postfix) with ESMTP id E12844000E
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 20:32:52 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="ZC9cUk b";
	dmarc=pass (policy=quarantine) header.from=surriel.com;
	spf=pass (imf07.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796416373;
	b=JuRPIRSQxhzhWz32ZY7qfEsWTqZs43bW0T3KovsZMxXowM2K0NDawPormxhPDtWcOt0RvF
	02DRN6eZo/SJCWAxnCTezhLdCI74nn9aPUoHC9HszE8WeERtFnFhG7yImyYoRdXi0LnInW
	uMRhyZ3vK3wW3EaBW7QAnxTmUc0jafY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796416373;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=c3davbxekaBfsKcGQyugBat0CsqsDpZaz4L9qNBVavc=;
	b=PTwXIpKlU3xbhUfKYCs2ykhMAkjS0Mh/jPt859mvj27qjmZ7D23Fq5yKF7vNsCCXVFzhOV
	7GIgYjYhK7nXfdAIMc4VomQfrX3MwphSIYtTYFJoFlKLlA7sImNRkOZjqskIRKgp0so/YP
	EpTPTLYuwr9yxpfp5Z52W9KntIe/+I0=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="ZC9cUk b";
	dmarc=pass (policy=quarantine) header.from=surriel.com;
	spf=pass (imf07.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=surriel.com
	; s=mail; h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:
	In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=c3davbxekaBfsKcGQyugBat0CsqsDpZaz4L9qNBVavc=; b=ZC9cUk
	bvwSJfzoc/p8W57rODD5OQJtBhMus1fJKPA4psLcb3hthXGMP8iSoIO09MWb13xklWqzQn7oskJ1B
	g2VWA+oN6ISZ86VX5+D12om/D7P7AiNKlFRFG0z7Q6D1P86GTNDLWNWbKZq6qO0XvnGwiqLSXMTda
	5lp2NwDWSHKj5v3AHE1NusnwRtnoP1OnJ10zvb+5z2snFy9Ma6EGMGq+oRW0wBEVQ5sNoPClIMJDt
	iFsaBgwCbgPTJgEoei0MLO+zKfiShKPhujkJiKnHpy3ff2gDY1AiqQUc+9Tg7KJHBrQ2BY6zHCh1M
	QTrzyBYP7J76dDRaGsf1IpgXLhAg==;
Received: from [2601:18c:8100:a0e0:5a47:caff:fe78:8708]
	by shelob.surriel.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.99.5)
	(envelope-from <riel@surriel.com>)
	id 1xZZwl-00000002XTT-48RR;
	Fri, 04 Dec 2026 20:32:00 +0000
Message-ID: <23c44369bd3577dedc5026cdf37e7b48bbd4b740.camel@surriel.com>
Subject: Re: Virtual Swap Sync
From: Rik van Riel <riel@surriel.com>
To: Johannes Weiner <hannes@cmpxchg.org>, Nhat Pham <nphamcs@gmail.com>
Cc: Chris Li <chrisl@kernel.org>, Kairui Song <ryncsn@gmail.com>, "David
 Hildenbrand (Arm)"	 <david@kernel.org>, Baoquan He <baoquan.he@linux.dev>,
 Michal Hocko	 <mhocko@kernel.org>, Roman Gushchin
 <roman.gushchin@linux.dev>, Shakeel Butt	 <shakeel.butt@linux.dev>, Muchun
 Song <muchun.song@linux.dev>, Kemeng Shi	 <shikemeng@huaweicloud.com>,
 Barry Song <baohua@kernel.org>, YoungJun Park	 <youngjun.park@lge.com>,
 Chengming Zhou <chengming.zhou@linux.dev>, "Lorenzo Stoakes (Oracle)"	
 <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil Babka
 (SUSE)" <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Suren
 =?UTF-8?Q?Baghdasaryan=EF=BF=BC?=	 <surenb@google.com>, Qi Zheng
 <qi.zheng@linux.dev>, Axel Rasmussen	 <axelrasmussen@google.com>, Yuanchu
 Xie <yuanchu@google.com>, Gregory Price	 <gourry@gourry.net>, Wenchao Hao
 <haowenchao22@gmail.com>, Jonathan Corbet	 <corbet@lwn.net>, Hugh Dickins
 <hughd@google.com>, Baolin Wang	 <baolin.wang@linux.alibaba.com>, Tejun Heo
 <tj@kernel.org>, Michal =?ISO-8859-1?Q?Koutn=FD?=	 <mkoutny@suse.com>,
 Shuah Khan <skhan@linuxfoundation.org>, Kunwu Chan	 <kunwu.chan@linux.dev>,
 Meta kernel team <kernel-team@meta.com>, Linux Memory Management List	
 <linux-mm@kvack.org>, Linux Kernel Mailing List
 <linux-kernel@vger.kernel.org>,  "open list:CONTROL GROUP - MEMORY RESOURCE
 CONTROLLER (MEMCG)"	 <cgroups@vger.kernel.org>, Andrew Morton
 <akpm@linux-foundation.org>, Joshua Hahn <joshua.hahnjy@gmail.com>, Wei Xu
 <weixugc@google.com>, Yosry Ahmed <yosry@kernel.org>
Date: Fri, 04 Dec 2026 15:31:59 -0500
In-Reply-To: <axMYDd1BrX41s_H1@cmpxchg.org>
References: 
	<CAKEwX=NXSwSiuY65EV5nqFocMLd6-afsiJfgy_ahB2v_MDmcng@mail.gmail.com>
	 <CAKEwX=O2McF-gyqJT2a8R5q79+QABCPjULrcjC2CC0v8TnXxJw@mail.gmail.com>
	 <CAMgjq7DE4EbeUOrqys1kCjqc8Cte4x+7=T3p0RW_AonRn3_hBA@mail.gmail.com>
	 <CAKEwX=OTDDASS5oWpLV1NMDDbymrUqnXimOSE23TMotUBBhqLg@mail.gmail.com>
	 <CACePvbVFCmj6X0ya-2VcBTf0x9ifYA4EPd_wAhE5bEy8T+7GTw@mail.gmail.com>
	 <CAKEwX=MsPkczkkU8HsbOOCC-Ntf5k2wea+u51cgdnpGy4vD-uA@mail.gmail.com>
	 <axMYDd1BrX41s_H1@cmpxchg.org>
Autocrypt: addr=riel@surriel.com; prefer-encrypt=mutual;
 keydata=mQENBFIt3aUBCADCK0LicyCYyMa0E1lodCDUBf6G+6C5UXKG1jEYwQu49cc/gUBTTk33A
 eo2hjn4JinVaPF3zfZprnKMEGGv4dHvEOCPWiNhlz5RtqH3SKJllq2dpeMS9RqbMvDA36rlJIIo47
 Z/nl6IA8MDhSqyqdnTY8z7LnQHqq16jAqwo7Ll9qALXz4yG1ZdSCmo80VPetBZZPw7WMjo+1hByv/
 lvdFnLfiQ52tayuuC1r9x2qZ/SYWd2M4p/f5CLmvG9UcnkbYFsKWz8bwOBWKg1PQcaYHLx06sHGdY
 dIDaeVvkIfMFwAprSo5EFU+aes2VB2ZjugOTbkkW2aPSWTRsBhPHhV6dABEBAAG0HlJpayB2YW4gU
 mllbCA8cmllbEByZWRoYXQuY29tPokBHwQwAQIACQUCW5LcVgIdIAAKCRDOed6ShMTeg05SB/986o
 gEgdq4byrtaBQKFg5LWfd8e+h+QzLOg/T8mSS3dJzFXe5JBOfvYg7Bj47xXi9I5sM+I9Lu9+1XVb/
 r2rGJrU1DwA09TnmyFtK76bgMF0sBEh1ECILYNQTEIemzNFwOWLZZlEhZFRJsZyX+mtEp/WQIygHV
 WjwuP69VJw+fPQvLOGn4j8W9QXuvhha7u1QJ7mYx4dLGHrZlHdwDsqpvWsW+3rsIqs1BBe5/Itz9o
 6y9gLNtQzwmSDioV8KhF85VmYInslhv5tUtMEppfdTLyX4SUKh8ftNIVmH9mXyRCZclSoa6IMd635
 Jq1Pj2/Lp64tOzSvN5Y9zaiCc5FucXtB9SaWsgdmFuIFJpZWwgPHJpZWxAc3VycmllbC5jb20+iQE
 +BBMBAgAoBQJSLd2lAhsjBQkSzAMABgsJCAcDAgYVCAIJCgsEFgIDAQIeAQIXgAAKCRDOed6ShMTe
 g4PpB/0ZivKYFt0LaB22ssWUrBoeNWCP1NY/lkq2QbPhR3agLB7ZXI97PF2z/5QD9Fuy/FD/jddPx
 KRTvFCtHcEzTOcFjBmf52uqgt3U40H9GM++0IM0yHusd9EzlaWsbp09vsAV2DwdqS69x9RPbvE/Ne
 fO5subhocH76okcF/aQiQ+oj2j6LJZGBJBVigOHg+4zyzdDgKM+jp0bvDI51KQ4XfxV593OhvkS3z
 3FPx0CE7l62WhWrieHyBblqvkTYgJ6dq4bsYpqxxGJOkQ47WpEUx6onH+rImWmPJbSYGhwBzTo0Mm
 G1Nb1qGPG+mTrSmJjDRxrwf1zjmYqQreWVSFEt26tBpSaWsgdmFuIFJpZWwgPHJpZWxAZmIuY29tP
 okBPgQTAQIAKAUCW5LbiAIbIwUJEswDAAYLCQgHAwIGFQgCCQoLBBYCAwECHgECF4AACgkQznneko
 TE3oOUEQgAsrGxjTC1bGtZyuvyQPcXclap11Ogib6rQywGYu6/Mnkbd6hbyY3wpdyQii/cas2S44N
 cQj8HkGv91JLVE24/Wt0gITPCH3rLVJJDGQxprHTVDs1t1RAbsbp0XTksZPCNWDGYIBo2aHDwErhI
 omYQ0Xluo1WBtH/UmHgirHvclsou1Ks9jyTxiPyUKRfae7GNOFiX99+ZlB27P3t8CjtSO831Ij0Ip
 QrfooZ21YVlUKw0Wy6Ll8EyefyrEYSh8KTm8dQj4O7xxvdg865TLeLpho5PwDRF+/mR3qi8CdGbkE
 c4pYZQO8UDXUN4S+pe0aTeTqlYw8rRHWF9TnvtpcNzZw==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 1jkdqwewu93x8ga39ko51t9zm1ej8frg
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: E12844000E
X-HE-Tag: 1796416372-267070
X-HE-Meta: U2FsdGVkX1+B4GiKDNsHtIYNxt3Fi5/InIl2sK4dE2ZcYR8fTaASB+qj2rTQg7IA8gCVi3MuDioNpWD19+jKhhuk/544jwH3oheEJdyAVM+9VnPA+A/jfel0QRaeaBCZUPmH5mdDG6ZIDhf+u/urLmboLos8cB1Yx9MW4lmdt9y7y3VT5oJocgB222qQdpcrBUK9PR2G1pmBhGsjmyAc7hUZmwSlubk6Py0VWJg+u2kUkLrLvMRJ7boZjp8eiqfn19hTmIEJp8pK/yfAXOJMLVPysbnxJNe08WghOwtp/afHvOnxwJym2Kop7dZRVXEe4zKpH8+3xrvV/gTr6pzLTkfpBKNW+xNlCjYMUifNLbBTT3lNQGx1PTb2WnkdUHxUVJ+TAKLALrFXErMKXK5U4nJUNWjq5bi9AJV2l0kNtgCusuP85PPlI2nbVJuKaDFrT8dBXQb0TWRh/XutjEaHqFoEIRX3HJanK1jOHxJalxOjy+YFH4vHOcx/ngYd5VOLJfjwTg/jqFxecLQnZYIV8gts7NETCPOwej99elGFG8ARtFUvaba53iK81TJymurI1J3ANbcIvVHok0l8ctS1/rhLb9Gh31K70VCDT4Jllc9GhBaucJdrZZZlqZNIPeNgXxbxscMho+jdjXHmN3sUCzLDdxEg+fluFEVuo2ms4qJJsDzmqMvcgTnssNMcBORGhQCfvVsf4CyrSd2LSSfU6hoT++z+u7pLGzHcmUDpZg9jHVGvIl2UI0HgN1FsgHjSm5wH13lNsDH/GX5UNgJISoutYYrblJjSp+e8vCVhuze8gRWUWBxQ5/ppmzYmzPi0GgJPLpsyJrytd2dSivGc5QdtO6XWwtwpQTqmoiqamc+vv2T4oMyaNmzmDpjktgrT2w43HXZmZFk7fVXQZJfTsojr5a92iGdQJsqZIp2M9csSDB+fy46FGTTasGUg7y+0WWboK3Ok7J3WDt7y6KD
 5D1j3qXP
 qJsqfuliijfdpg8LZyTdAKq89g71RezH+W1poXcKpYPML7qHceW3l9YRpgRmd7e6cIztZLXFHS13XGdTBxbgOvMDEa1aGJX4xknTMr62xHyrmcKR0ovTqJOfVrZUxv6nTc0VY3CWxRroeGVyaDiDOvzE6hU+sWl+yE2Rzg40bV5KPPwfQHYw0cS5gxatKlYPRG3RQ28DEURI7VU0hHWi/fRLR32sRJpxP+sf0eMn0sw0q9OTHWPxGnWtgR1O3BbsJzP6+9y7UuR3UXXafRjVBuK4gkgnTgl3YUz+KewPeHAVZHfpiMc+L0Azbie8Izns75AhlzE0QVKRUimi1VxajJECgsZzXBYZnPXXZUHdCQmewQrNoySql+CQ+Ih1DODpkATzJB/LR6OeetDKCBcoTFSYvJGdk+LX3dRSl1DsENgxuMgNxPSi5lgafRfrwHNl6KhZDUeexHLwkHPw0sYIDAJjVijk6tYE18CmV3TD2zIJpM+VYpLvbiTk81WUAqcQ7LwN3IhzlnnJ7VYpaVphjuK8ZCoMbtDwF+3D7EeJQLSXP2iXXa012fgqK+GvAXvsyskM/o53IVhtviIGSMSCMQL0zt1ToLNSKYLWDvptfEBO0sZvmdnzicQvJIA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 2026-12-04 at 14:44 -0500, Johannes Weiner wrote:
> On Fri, Dec 04, 2026 at 11:30:46AM -0700, Nhat Pham wrote:
> > On Tue, Dec 1, 2026 at 10:27=E2=80=AFPM Chris Li <chrisl@kernel.org> wr=
ote:
> > >=20
> > > On Mon, Nov 30, 2026 at 4:26=E2=80=AFAM Nhat Pham <nphamcs@gmail.com>
> > > wrote:
> > > > Ah I see. It's logical footprint, but enforced on an
> > > > allocation/used
> > > > basis rather than mapping (i.e address space reservation, which
> > > > existing vm.overcommit modes regulate).
> > > >=20
> > > > I think swap sizing is still the wrong interface for this.
> > > > IMHO, it's
> > > > a crude emulation, with some downsides:
> > > >=20
> > > > Say the desired logical memory limit is 4GB. We have 2GB of
> > > > physical
> > > > memory limit, so we emulate that by setting swap size to 2GB.
> > > > Now say
> > > > I have a hot file cache of 1GB, and 3GB of cold anon. That
> > > > should be
> > > > allowed, but you'd thrash prematurely or OOM because you can
> > > > only
>=20
> It shouldn't be a vswap blocker. This is as incremental as it gets.
> No memsw setup is broken, no zram setup is broken.

Agreed. The current upstream kernel does not support the
total logical memory limit functionality, so this should
not be a prerequisite for merging vswap.

This is something we can integrate later.

--=20
All Rights Reversed.

