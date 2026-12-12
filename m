Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8AE44606A325
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 19:26:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xE3J0Zv5
Received: by kanga.kvack.org (Postfix)
	id 7121F6B00EF; Sat, 12 Dec 2026 14:26:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6E9906B05B1; Sat, 12 Dec 2026 14:26:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5D7AA6B05B2; Sat, 12 Dec 2026 14:26:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 391BF6B00EF
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 14:26:26 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 007FF120CE1
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 19:26:24 +0000 (UTC)
X-FDA: 85536312330.30.5455E7B
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	by imf31.hostedemail.com (Postfix) with ESMTP id 349172000A
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 19:26:23 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=xE3J0Zv5;
	spf=pass (imf31.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.219.43 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797103583;
	b=do87oRaCITs4hb0D/g/I0T53F2dT8MF5RymeJhuOg1EdNfQO41oKJ9o8SLZCH1F0mUMze2
	G9sVdhXXEQW6iZNQ5ccixrVCnRc18bv1zWoaLpFcgVryvoS1/67cTu3o2GGAD5iODStNkb
	ljo4n9JISOaXuuHfkyhn9KEvZpxAZeI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797103583;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SdD4ooTvXoI33pkZExCA+R6JyYr1nsv+fNC+rtvLcJI=;
	b=HXXsDtrl+1u2NcoAGCLghRKE761gFqT+XhLc4H0+AQP78lKWmk0NGPMPzDY02DeBTeLSqD
	Y1hQAWHGBlZHZ6poUSRDgL50EwK3P15rNv3mZSEziGO3C18DO5QAI+6t2AOgJC/FxzBFIY
	/TB+uWSh9NpYzz/t/TKsEHHD/7LaIgg=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=xE3J0Zv5;
	spf=pass (imf31.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.219.43 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-91f0274f88cso25494396d6.0
        for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:26:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797103582; x=1797708382; darn=kvack.org;
        h=content-type:mime-version:references:in-reply-to:subject:cc:to
         :message-id:date:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SdD4ooTvXoI33pkZExCA+R6JyYr1nsv+fNC+rtvLcJI=;
        b=xE3J0Zv5kx19fZz0OQQY1J47UAfBi8TzoISJbC8KamdIm56wb49j7FJ8/ZZ3ESYWZX
         U0kTRtyxSftcEtIvzB+to5HDCM5xz4Sk+Q1h4yZNzJ8AZAHJZlc8xUXmiVfa3Vng4VbV
         pK3N+A2/VFNSbCxsCl4bsLuZ4ua/GFOsPHcsywXChd1Xh8wzrQp0hnWb3cIdbCNAwl9J
         DcbNWGItyXUKL/4wkFaGWZ+3MMtps6kMSrvwxqOfWbzDH2NNj+sL1JSBgOHIoD09vmw0
         PpOIVFT+bAO85Zg76xBUKheVmCMt6uFiPCas679QtDtPLVGIVSnm8UiFqkInKVTyPylw
         ZDrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797103582; x=1797708382;
        h=content-type:mime-version:references:in-reply-to:subject:cc:to
         :message-id:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SdD4ooTvXoI33pkZExCA+R6JyYr1nsv+fNC+rtvLcJI=;
        b=OUEtRN7YUnH0XBqv6RMPD8XnXO/d+r/2hkvbr+mhK7YrpDj6rsswrO2r3DsxWxcjds
         N4gLEkr5pXXudaHiRP18w3oRpvN0vrChIuDPx4nLscFD6XkRE7bmSHevm76eiDXneBIK
         PYBk3ip6IbKsxdkvxvT2ln6N7/c3xfIpik6fBEzgA+5YOWxJDMNnoNgK65nT9mvV4Na3
         9/alxWmPqYozQEO2uBJWxjU9Wc15m0KzVM+tZbXCuABQjMJHuHNlPtk5fhu8qaKIZ69d
         EJv3G5EJ3DEIAqYBRBzSksuBxmKReMsx5MvvK4cqIfa7rjge/cBjCIIQWIDhOkvaCDyf
         SX8g==
X-Forwarded-Encrypted: i=1; AL+hErFJcV4jRqrG2IZrzoWIk/J4nrrzPZhJXv4aqae+Hcy7QVbAxuJwqlz6cbx/uqEiUsx74rOvgM4zjg==@kvack.org
X-Gm-Message-State: AB4q+uFLEWxUZoIA3CFdCoC6jmGfoEWrBhjn+9c7AXN2A78WTU9GvKmf
	/cbi5GKK3jZ7HfK8m9uA/mGQ3UsCPxL/bQAuvL8lMjAE2bceF/k8BIRl
X-Gm-Gg: AZFdTZeRGuiPGx2G+pEGMwS3lLSLXbKKXgS5IJOoMGaAItnetVIXfj6cZT6vxxPKB1w
	6YnRCRyDfXbaIHz384ZOt2TzMsJNDsts+fq2dEEKdFU93bjfJ111MxgdCMPxlw9lF3RcvezY8NB
	nQZp+z22a3qIH8IennUzQ0Oqb/AqeDX1aN80dnBQAF0//KpDGw3BYQFA6dCQqO9+T14+dihGuon
	yelYVMwYv7yS+AeIHEIkw81hE6Bf1X+/9twnjSpKXjWb1TU7+xV5H47OhbdUzbOroGQhvoZvphj
	Qp/NVi9bclrh4pnI7qTAfrxrb2MOVCC89ujMjjhQV+qsXUQ+1U7V1jWbwXcpkRROlEuO5yvAzsm
	hEThWktF64Bg+RzsIg5TBDKXZrl+gXRmgGbmzFU84oWXaFl9Lc62NO7qHcwNjgMt3roWz1TMfih
	up3o1BNMi6N2IdHdCWHUGyUy58LXvF5T8G7UGy0iTX6k2eUd+/ob98K3Dr2bkP6t4cwXh37L/OK
	16vYrrcUwCJIwsKZpruKPq590+HUpKXY2aW8aJSoqX40O6WY34OTz6ZQOviey/gQnkQ8SS5Zh1O
	kA6+oApgggtropK8l0Ds94At2L85uRBmZhi+Nig9fyhjQvDsH9bVuqD3ogZ8UuHD92LCut8VVRO
	tTLFMLQ==
X-Received: by 2002:a05:6214:4013:b0:91e:ac55:fe72 with SMTP id 6a1803df08f44-923fc164bc9mr31975836d6.36.1797103582206;
        Sat, 12 Dec 2026 11:26:22 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3f1198bsm50920126d6.38.2026.12.12.11.26.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 11:26:21 -0800 (PST)
From: ndokutovich@gmail.com
Date: Sat, 12 Dec 2026 22:26:20 +0300
Message-ID: <db0b648f5fdd7fd798ee9fc6338b3cde.ndokutovich@gmail.com>
To: Sarthak Sharma <sarthak.sharma@arm.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@suse.com>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Shuah Khan <shuah@kernel.org>,
	John Hubbard <jhubbard@nvidia.com>,
	Kalesh Singh <kaleshsingh@google.com>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	Park Tae-sun <ts930@dgu.ac.kr>,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH RESEND v2 05/12] selftests/mm: mremap_test: skip test when userfaultfd is unavailable
In-Reply-To: <20261102100211.141831-6-sarthak.sharma@arm.com>
References: <20261102100211.141831-1-sarthak.sharma@arm.com>
	<20261102100211.141831-6-sarthak.sharma@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 349172000A
X-Rspam-User:
X-Stat-Signature: ymbssmrtk85qsgwct8to3txwon8xjb1p
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797103583-485530
X-HE-Meta: U2FsdGVkX19FlUsy0gtHboqznp/GbS7dIoi6qR7T3Vvh8StOmyW5fLgQxWAe8T4aPu8WC5Tj7QFMn60o0GkiSlrLPTEz9YXLTJgNZlY3iiozo2j5+9bKOKUH5i76lL89yyU0cX6vtId0x/fNMWtZ8q8Xoaj4ts0GwTEaSZvT24um0anBjWQnhN/xqMc6ysSH4LvhWGSvWIAS6oA5VdSUvHGulnxknO80EMstGzkTp3gFfPSbBKpLXeR2CBPmWXyJyRCQHBsVqY4pOaq0rgRP/cU1uZveAWxzdru3wzm3dcU0SOEdZ+R0rHCUq+gaEuS1dhpDom+XoJlKuC23FPOG7iVyjGmAQXr5hv58Cqu4ut2E8DMiNrfXmvjPq4fmobki/DZgUva4jBIMMVwURIxphgR2uRHBAOFuMDqN6VbFNqS7RjpZV2Fyrpv1Uj4Nc2PHZCkSZSRvJOOPHgKghYU1Nj/RtlSSugU2d/j1ipnnGVh7Ib5rziccty/yW1d/XwGaWlfoO2yToYRR3smbuvJVaf775v/d3esEwuDnVIwiqWrFyAYsRDmpGAMTcm+leYsueZWi0M9d+DgS3O83piPPNoPZAgFnroT/mUMQ4GNKg2Kh5ARxRA8QXl82njCmWpQz3Vw5uBuhaF5jld5DbZjDcH2wZyVIO3qibTsKnErMJtK25cwOAvWwTmdXjwmikQDWFkMBOsPmzK8TCrMryCviXM/54mN014SY6B+JMegHVrb61HNuCW+owUoVzxDb/1FVgeA7XWbJfOmpJNSG+Xi5mTykhJ66TbNvMFnsY7l7N/5EpDt+9Q9k8eGN0NG3ruyGX1cjbQszSBkZfOx9GT+pMz1QwU2Kgw1lb1DB41/d6YMLOR4ORVhif0FEPuI+xvTHkF3/cehUovQirBPcoTFgPP2lpSOLah2DV4uLZCZbZpQs6I8cA9r2OR1deKZSNuKLF2YwQnHHgkVwVrupb26
 A6GKvzsR
 r4kYq3ozurrxvn1JeNhUtMtmCOT1+kz5MYI6tvCqbWS9uYnjUv9jng93AC6V4NYw2V8NqweW+PifUNU08solOyRhYopFLsvwYmOYOW2moZm0ckf8a3czW1bj5/eeVMD1ElHXN3d3lNatfWLaC1cbOExwZpYP3HPLYtDCtQDefUHBbgGInu8wONMIfRFoHvdfcNLWtbSLncW5aRBT7kK99p4JT/vKb/ceC9dOeWFXpr9zUVM//DA+o2PsW1kFamaw7p+oiXRhkeAcDzRZ0o0gsPH9EiBvvo06vEpYnlzLLdM42buGAoeqrAPqVzck2TM9/AeW7uGvarLMwhr6RPVMQdlQ5iLN45O5ZRq/HZ/IqBQGQoi2v1Ep1ztcpPGca9xR+7JPlK00+DtcjFVsQZ/Adej/igpcApysiaErnWZnfuu6riEKqb9CKygujmoqiiq37sSJTyhsO/RO2fvHJlDMZ7euFSdnLIWGTB61/If/xrWcavbPPm0XyEU95hDuzfpqDfWHZKGGC07vObRWx+SD1qcoTzm2ikL0YflF7IgF4XLuF169O2RmNsdGtrrmDTy+8ScMMVIRo3E56GVDYJiyElP1ysbZMKIoG52A7A2IlaYMF3pVhOnzKBPgFtrZRhAAj9QuzA4gAjbKgfd0EKEPlw2p8p3vJGEwgZLvQEwbQeb14KWQV8jU19ctlPhvGioffsDA4Hr4HJJLr6am/qJL40Sp9wEdyXKFyXppdxDz0xPMzmTvjSPd90+y5Mw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sarthak,

I applied the 12-patch series on 4ec72f133408 (mainline, after
v7.4-rc6) and tested mremap_test on a kernel with
CONFIG_USERFAULTFD=n, in a 4 GiB guest:

  mainline:            not ok 26 mremap move multiple invalid vmas
  with the series:     ok 26 # SKIP mremap move multiple invalid vmas - missing uffd

That is the only behavior change I observed.

I see 05/12 already carries David's Acked-by, so the only thing this
adds is the before/after on a kernel without userfaultfd.

Thanks,
Nikolai Dokutovich

