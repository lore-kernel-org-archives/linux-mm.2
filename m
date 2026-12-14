Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1470A606A688
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 16:59:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cmpxchg.org header.i=@cmpxchg.org header.a=rsa-sha256 header.s=google header.b=SZI2+WRG
Received: by kanga.kvack.org (Postfix)
	id 302566B05B5; Mon, 14 Dec 2026 11:59:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2B30D6B05B6; Mon, 14 Dec 2026 11:59:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 17AC86B05B7; Mon, 14 Dec 2026 11:59:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 99B1C6B05B5
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 11:59:36 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 8D1461C3C62
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:59:35 +0000 (UTC)
X-FDA: 85543199910.18.EDDFCC1
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	by imf14.hostedemail.com (Postfix) with ESMTP id 5B29110001F
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:59:33 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=cmpxchg.org header.s=google header.b=SZI2+WRG;
	spf=pass (imf14.hostedemail.com: domain of hannes@cmpxchg.org designates 209.85.128.174 as permitted sender) smtp.mailfrom=hannes@cmpxchg.org;
	dmarc=pass (policy=none) header.from=cmpxchg.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797267573;
	b=dwa5pL17QlH04KXlZk0oUHyFhIe2Pz2VgvmC5O17QxUGEQGzuxj4EcYP/doFN1Y2MVT5FB
	zLKa7ejP7WFWjAd0sj0SVxJ9k9a0jRz2LjUH95JppJjF/wdzBpsYTiKO9LbSPLPqOiHNFS
	x0yOZC6sEfLcbYjz4pEUeKVqhWRLHNU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797267573;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=I74qjv4j2HBrRpL6z/Tl5eAuzst8RWxUjtdZIFRZDmw=;
	b=cPwNsGfs8omQkZaP9pbzWUQeU9U0qk0wppVb3/VWxzVjBXuziqCd6Ly9ure0EQAh0/hK6n
	4kIfNqxjHDv78mYMFPs8nvDEgnqBjzHwsJ9719EFIHYdMBPjFwOVRemlNM6lLeGQW+gSN+
	egScTSb8bDMIYx5iyuqjDBoJ//Od5xU=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=cmpxchg.org header.s=google header.b=SZI2+WRG;
	spf=pass (imf14.hostedemail.com: domain of hannes@cmpxchg.org designates 209.85.128.174 as permitted sender) smtp.mailfrom=hannes@cmpxchg.org;
	dmarc=pass (policy=none) header.from=cmpxchg.org
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b503e2a87bso35034607b3.3
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:59:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cmpxchg.org; s=google; t=1797267572; x=1797872372; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I74qjv4j2HBrRpL6z/Tl5eAuzst8RWxUjtdZIFRZDmw=;
        b=SZI2+WRGcz3b/WVaduLtiYjOTtkM3KtXUESamIR0ntX6JfR1wqnVPZU6WaNqUpXbcj
         Mc/GaS+9XHWRbFO5bU+xUDl/sgnnsXBhtX3nO5mKRVzPhjsrIAMxwjGMPgb05C8kCCxe
         NKK6MVUhSHM6smGZQVk4Yig1VeXxM6I8SMTR7RUIhKLBwmn5HgMn/V3PH8ShJWZq1Sa8
         gw6WzsfSfh77QrAbWEre4GUC2zYHHOmMJBPi4LgtBIWNpRG7eadnAyONxK90Aphp/yqX
         tWXscEzbuMJT5g+Uhi9lidzjLtqeq273vb14Q2eitBBORm9HNt1/OyN2/k5xv+xjcmPb
         T5gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267572; x=1797872372;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I74qjv4j2HBrRpL6z/Tl5eAuzst8RWxUjtdZIFRZDmw=;
        b=OknKF4nCyi/Rl0gno1TvJ/eCxxsYvZ6VMPPVcOsgSOLxi1R+JAZg1VmfSqpNRY6KxJ
         ep8jTvo25pdt0TIclJOrBwEQsVq+X6PvTzIp01I1T2B2cmHiTgcSHjQoiNixpNyvGUCr
         pIWOt+N4bDSgDSPvwPNpHBmIjmzYdnrDZXLiNecgO5d6lfVG3LC/0hegfuhtL7ZJMJ2Q
         nbNbvSuMr2VAZyNsdccH0HkknpsEh6nva9m3jr0BFuAGnEC+NvwTS13WPqkjG3iOCq7d
         bbIT4WNGNDqIXCjZd4nj09FY6MEnpsyniAfDs6uLBASXLZWxtqEsRBHpxd2X5HcmTIBw
         pNlg==
X-Forwarded-Encrypted: i=1; AL+hErG0Tx1aW4TsswViNDYMo/I/tIlhoejffyY2dHJSsw3ZLcyqKMSi1LH11wDD+sECtZ6ktiHw7PrbzA==@kvack.org
X-Gm-Message-State: AB4q+uFQdTt0cLBpwnYTC2dBcmkFQ4QH6707fXgrDe6qiPUKkPy9lxrM
	+onkqKmNGSziCCIeUisbLQwofhmWmNm5+KwhwflmLOYnB9Jhzh1c/tub+uo2iYs52l8=
X-Gm-Gg: AZFdTZeWYuI6r2rTSqrz+XWYzrW0E0KOkxQfBB4fxtD0Qq89dQe6l+YMykSTCcTCd4p
	zaW+A/Byp7une+E/j5GlVNhyeoViujg89j8nlK75g27pM4yC8F/CccdqpZbIhOLAhLB1XgaxJmh
	HzGfJfnpPc1fLEgBpXDinOGlthDJ5rrbn5liqLBF0aioiW8V5VTvXTlxz1G2KkTnzNP7pnKIx/f
	mVsRKtx7F3NVinWv5LMOmkhmsC3yEpua2+8YLb8Pd0hMoIfkQOA+kOKFlya2bJ15BOEuculeOtv
	XqpMvwMpfw89QI94w3/3dgTGd/AOtBAeAWxoFmWUMTST/O9HrXFYZJwCIajnVNw/m6KsrKk6s8G
	CnJiM8m3x8gkK2hD+WOL9e6/DrayJdFo9mnj/Xzlupg/16sBdRkUqRAeJaVUuxgKKKf/IM4cR6v
	dHU6QzkR0uIjD+Sa6ROAJ4tLvLPykNzYqKieHXCFwT/nziF8CbHZg9SIXVbcpD0RfbgHAqRHIkL
	vIeXMiGNjNzJeWpZd57T/Gj7keQw3K23zlWnltZZJa0PDrujNBp6/el6vTf12MnLSDP+4XN6V6P
	BRKErM0/+L0BzgHvWpYLCr2Qlre2E3l/frz5mU9DtLzmiUz6VtgKZjNyl9Di0Se+MUSnlg==
X-Received: by 2002:a05:690c:60c6:b0:8b4:dba5:f12c with SMTP id 00721157ae682-8b7726f5cdcmr34411027b3.28.1797267572374;
        Mon, 14 Dec 2026 08:59:32 -0800 (PST)
Received: from localhost ([2605:8600:200:dc6:365a:60ff:fe62:ff29])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b77b84112dsm27573837b3.30.2026.12.14.08.59.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 08:59:31 -0800 (PST)
Date: Mon, 14 Dec 2026 11:59:28 -0500
From: Johannes Weiner <hannes@cmpxchg.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Miaohe Lin <linmiaohe@huawei.com>,
	Naoya Horiguchi <nao.horiguchi@gmail.com>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>,
	John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>,
	Xu Xin <xu.xin@linux.dev>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Byungchul Park <byungchul@sk.com>,
	Gregory Price <gourry@gourry.net>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Alistair Popple <apopple@nvidia.com>,
	Michal Hocko <mhocko@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Chris Li <chrisl@kernel.org>, Nhat Pham <nphamcs@gmail.com>,
	Youngjun Park <youngjun.park@lge.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Nico Pache <nico.pache@linux.dev>,
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
	Lance Yang <lance.yang@linux.dev>,
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
	Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>,
	Yosry Ahmed <yosry@kernel.org>, Muchun Song <muchun.song@linux.dev>,
	Suren Baghdasaryan <surenb@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>,
	Rik van Riel <riel@surriel.com>, Jason Gunthorpe <jgg@ziepe.ca>,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 09/13] MAINTAINERS: remove inactive zswap reviewer
Message-ID: <ayAgcJRaH1a0eI_T@cmpxchg.org>
References: <20261214-cleanup-inactive-mm-maintainers-v2-0-01225afefe67@kernel.org>
 <20261214-cleanup-inactive-mm-maintainers-v2-9-01225afefe67@kernel.org>
 <ayAC7-5MFPK4wEyk@cmpxchg.org>
 <ayAS-KtHz67wcL-3@gremlin>
 <ba689d57-ead6-437b-a807-9fe896747bf0@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ba689d57-ead6-437b-a807-9fe896747bf0@kernel.org>
X-Stat-Signature: bga9wqna8g4kdqt48fq9nwnj35htse14
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 5B29110001F
X-Rspamd-Server: rspam01
X-HE-Tag: 1797267573-77736
X-HE-Meta: U2FsdGVkX189RcmXB19yRVF9M0oY+mRXj2Uv1wYpIcuXE7YyNHlD8L594hMU3YhJ/M42ldpF/UicLGLpOoqrZyLcIKZzc1rvK1mGnRyeMr0B4ndttuvmppUqmtJ+ciLT3iNug0uBmhqF17ct/nNghu1aRtS0wFcwX0bNercQGoa+o4SglOCx3E18RS4mmEhaYEbeCFCmFK4VU+AkUuAEMWUT/Lp5/5U8YS3zGpyoEwmSAbZbNF5tNfOwsyW26iLAWJuoA+hPfN2sWHjpp1b4JJZwn7TkqWu9X7bjaiqZu6kSgyzsn+L0+a9VtFTWnc8BGimnny1MwJoZzOYDJ30jKqwCsIE2Z/qP1ujMS13u8nBBST5prkY6Xtq4af8taOJwSiuREw/gstVE4wHusgMbn7br19fQw7ngNBpTtU23SUfZCnEQ7K2rXUDInmM0l6qY+k1s8NIQCjk9Zta54K+WUe1Zre6uwN6fLQUcaL+WOQ37LFL2XZPqVtafaxr8SSNLfJUrOrGglZfk40DctnqKiBaFmnrSQLYamGC8939ytuDw7AwDkJE4o7BbmD8XkvikaG6jOSNz1vkPAoVObSxTDqh1VAtQ7t4JV1oLVtvtes/PWNRi4SCQuO8zJkVmoQyi9aZwGIg8Ttx9sngYSlgGDfzchP+Ee3WKjhqHfif/aFsHHWikdaIdapXrrayr+LjuPlfd3NJG5aGiJ4y8Y2i6/6O+hoEYVRHvgBn93rL+al4HpmGtj5dNHUzUfNYuxYZ1qzhAjcK0TgbPUhu/Zw/zF1eGPBt/w8cNL8vKKaTgvg2J80VVDd/1hc4OvUhOAzogDleAmtoVANIEFUCaSYZySc80mcV5mi47KDsWGQCCJeXqT9k0A9aH8bZSiVbwieMXKiFbu1+StfE2JuoeFNrbnP8goUXg7AlgefOqYvgTjoy9T0GnE25yy70jpfcxiTHATLVVFdzDtdBMnyvAejW
 T1kYGC4t
 0QAF7Lrrrvgoiv1nuCYp+YkKsLiVGApOkiXy5szMoEUbUNRS1/fOEIU+0xD5Pf4adXykBDenOAgvom/uAZb+IpitUIALcARhq7BwAn4Z12hx4+QD1YvT5OPK460zfZLBdfZtusEKxNlAut81blNqMNxQV1A4ZJk/NXBOyEZ09vSLgSDHq1Jl7ZJtwIdiKgpMr6ANbmnNkCwFFwF/PtliCEOgs+bavVvm7QgHLPu+qFli5qry7+b/4MZObTzZ0XVsZf/vfBp8bg1Aym0QsJs0idHZ+FTdN1cJaLnyHjvWpi0MUV5qEOlXzhmvZfQl08wSX12EjWnMdxMDic6UWNyfFSvRVSRO6NHStxZf2MWdZzuXo63WcXAyhJlCfmpSKOVuinn7vH1vqBnk0tpGsruUNSa67sygCbky3YfVw09VT01XheieDRhe6tdqmvLGOHm0ey/DpTsapTmuk3HOm5vgpMscxlgh4Y5p02SYF14lG7/53/rNK85cT8PgK0JTSOWpzAcTWC4eQnFRz9rWUST0pKdkVs6mWRCnX5UzNKIDX7qVz7hmipDfKXaabC49bUds57z1GmA8IXINgcbM91kHoH6s1uRE6f9vz19ds0tNKzVnFEb8izqo6+hD/bdZ1M927ukxsXuv+W1vmz8i7b3mAZ+1Yu81Go+ViuyP4Lo58gg4AA38PAdBck1tcDnHIzmia9hD9ElwgkRKZUkIOQCLrxrz/d0Fpv2z0QGuk
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 05:45:32PM +0100, David Hildenbrand (Arm) wrote:
> On 12/14/26 17:07, Lorenzo Stoakes (ARM) wrote:
> > On Mon, Dec 14, 2026 at 09:53:35AM -0500, Johannes Weiner wrote:
> >> On Mon, Dec 14, 2026 at 10:13:17AM +0000, Lorenzo Stoakes (ARM) wrote:
> >>> Over the past 12 months 189 series touched the zswap entry, drawing 893
> >>> replies.
> >>>
> >>> Chengming Zhou - 2 replies.
> >>>
> >>> Remove them as a reviewer.
> >>>
> >>> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> >>
> >> Chengming is very good. My understanding is that this is to prevent
> >> the situation where people send patches that go unanswered. Since that
> >> is no risk here, I would prefer to keep him on for a bit longer.

Sorry, let me elaborate. I know this isn't about judgement.

> I don't understand why "that's not a risk".

There are multiple people on the zswap CC list. The risk of a patch
going completely unanswered because one person on that list is
low-bandwidth (right now?) is very small. The cost of keeping them is
small.

The cost of removing them is potentially missing out on the odd chime
in from somebody who is very qualified and competent. (Plus the
social/motivational cost, as per Liam's email on this.)

I don't quite get that tradeoff.

