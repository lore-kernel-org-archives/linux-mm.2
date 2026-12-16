Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1BE06606A331
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 05:23:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=j7iLTOvP
Received: by kanga.kvack.org (Postfix)
	id DA5296B00EF; Wed, 16 Dec 2026 00:23:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D7CDC6B05B1; Wed, 16 Dec 2026 00:23:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C6B7C6B05B4; Wed, 16 Dec 2026 00:23:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 922AC6B00EF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 00:23:43 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 7FB8AC08D4
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:23:41 +0000 (UTC)
X-FDA: 85548703842.06.CDE25E4
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	by imf04.hostedemail.com (Postfix) with ESMTP id 99AC940008
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:23:39 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=j7iLTOvP;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf04.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.174 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797398619;
	b=EsRIeVG8I5f77bsgBGmPRIi9ceDlc21KJfbUxrehvTaele/33Ts054SjYDEHi8/nixvZ4P
	h+V/ilIaIbaMi5R+UrKSoXX+cacIULOBA7uowbHrniqmcZL4M+XtsaGDmDPNCZoe3leXzL
	3PhalF6MgP56kqpeNNsQiz4Psx1Ka2E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797398619;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6Fq+yq2e97xg3U4YUUJHwWxCiY7lGdFu1VZbrkbu93E=;
	b=WLEDn97pjPrLdBWcYyeeic8gGWYd9OgUfOlOB8XUqrDrdwESDBOb7jkoekegFiCWJnCNac
	OPuE4cSbpQYCUcU8r606CUZ7xrx+Xm6tV5AcuXmcAnypdiyzDnRiUdywGpIGoC1Ml2mzxd
	q4flAKOV+2hcFeEm3Qo/z1mh5RRxOPs=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=j7iLTOvP;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf04.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.174 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3874cf7625cso2220828eec.0
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:23:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797398618; x=1798003418; darn=kvack.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6Fq+yq2e97xg3U4YUUJHwWxCiY7lGdFu1VZbrkbu93E=;
        b=j7iLTOvPpiGAd+pXYnZAu3pI3PSiLDvxLDD12Pzc7vm+P0vry2keNz0I6yy5Ae6hod
         cRc2NQffs6E0A6/q3BGwy+haZQ8bwiu1XM5HE48Vri5X76hbUkPBRzYmv/OG1VEH029t
         0PdE+qh6q5/oW6mIMGgDIGllyV7SyiZR2bOWw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398618; x=1798003418;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6Fq+yq2e97xg3U4YUUJHwWxCiY7lGdFu1VZbrkbu93E=;
        b=fnLHAao+JViQ8Fz2ToGno+YbACDynPIAIBxQ7QCej6BnnEOmvIwCZXJXfJ3wAoWYeR
         1zYE35bW8B4tZcW7TDwxAa4rs9ZR72r2CgSuoZsaAjcGAlxUn47dVcVS6tE/pcThCbTP
         ZjS2/0g0VDNp2FCN4WXuoMvtUiJQNZTMs28fSJ6xLuzilM95gy8VoWOZCawRB4GVhMBd
         wmJtuV91hTSV4L6jqrAQGoxx46q2/fQJgmGbM5m9ELixQzOU1bw7hTBADC7rrhpwoGpK
         FBphVd/7ybM2+2OaPCtj61FYn7SiQbV2O0/fn3XQtZepbcw6o50JMgZ69F5+LsCBq0gQ
         dBEw==
X-Forwarded-Encrypted: i=1; AL+hErHUfxvXxGP2Ae7ZKi7NNQjspeyLFsXCUdlxFsBy8Jy32gUTXjdz1zpcOPCyZ+EtCIR7jp29Vv290g==@kvack.org
X-Gm-Message-State: AB4q+uElkPxDwS91VjN870Zd31XdipBWSUXGuAj7jYLyt8xY9w2WRwpW
	cQS8dD/RS14SMSyhbmrZFjONgzDH9RFd9yxzLZnNkoMldSCNc+zQgSJhFCXJSG0cBQ==
X-Gm-Gg: AZFdTZfhtzd4rg42aOfwnQgCvnyFKp7D+gy4d4wX5/nHDIdEWNUOfy2RKnuliXMRv6o
	wAh/IZE+o0sNxI6MEiYZb3yZYIkSVZsa0dmgPAIjWIm3aKZde0iaItjG8IulkBwRgjthlmdyC6N
	Mzt6vMJ90fleMCUlZxyRutr6dGc3vlVGoa6X+dxNE8iw1PUEwnxl8uibL8ZAU2pkUuFTdBLktZr
	27osFGGMdnceif7VZRS19GcXaGLEH0LNXOTJDWwwlJk1kThtLZmGDMZ+KhmaYetuiXXkRzJaJ9C
	s6IO24i3e0dCjKQipGk3Z/Hp+Q9gK0VzIPD9yTQ7uilQ2ih9JxorlDyl7hg67f7yBjPlqUvm+op
	67Ry566ECHP1x5LODbzNTXasWgQsoyuzHo7B8pZGo0aAggPDvFDbWNHREZrLmxDLRNtVfETfPpp
	+SbEW56Z+2Z3z4tYs2JU2ZWVIqlc1jCYx6ZKouzA10QrdhmgnIRkBwiTkNFHJzRhOp2QyZmJxve
	Wc8+spkm+9qJHlqr+oqx1bM9VF2+/CmBbc0aSNm4ykBceYsF+xS/jLj4bTjNowEY373dpcB6Iyb
	8/2bRYcRvlZiQjIUHo4fjhgNkaI4Le37BLhr79Z8Uh1s2tMrRJfXsW2WVjb6U4TCjceDpWFhsuu
	joaU2nZOrUt5aQg==
X-Received: by 2002:a05:7301:5f04:b0:389:cb97:4b9b with SMTP id 5a478bee46e88-38a576009admr1364330eec.5.1797398618382;
        Tue, 15 Dec 2026 21:23:38 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:ae99:68d9:847:1034])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a682d0sm10087341eec.27.2026.12.15.21.23.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:23:37 -0800 (PST)
Date: Wed, 16 Dec 2026 14:23:32 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Barry Song <baohua@kernel.org>
Cc: Hongfeng Chen <chenhongfeng0212@gmail.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Jens Axboe <axboe@kernel.dk>, Johannes Weiner <hannes@cmpxchg.org>, 
	Minchan Kim <minchan@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>, Yosry Ahmed <yosry@kernel.org>, 
	Wenchao Hao <haowenchao@xiaomi.com>, Wenchao Hao <haowenchao22@gmail.com>, 
	Hongfeng Chen <hongfengchen@xiaomi.com>, Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Baoquan He <baoquan.he@linux.dev>, 
	Youngjun Park <youngjun.park@lge.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-block@vger.kernel.org, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, linux-arm-kernel@lists.infradead.org
Subject: Re: [RFC PATCH 1/4] mm/zsmalloc: add zs_free_batch()
Message-ID: <ayIfzGPpvuSbJUDM@google.com>
References: <20261211072047.1868714-1-chenhongfeng0212@gmail.com>
 <20261211072047.1868714-2-chenhongfeng0212@gmail.com>
 <CAGsJ_4wZFARtw3rNtqCbN7dzt=vPUeM3sWeLfLz-hGTg4+Q18Q@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAGsJ_4wZFARtw3rNtqCbN7dzt=vPUeM3sWeLfLz-hGTg4+Q18Q@mail.gmail.com>
X-Rspamd-Queue-Id: 99AC940008
X-Stat-Signature: u4u46cg4rfy3dwdq1kw4guu5c8tn7irq
X-Rspam-User:
X-Spam-Status: No, score=-4.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797398619-448480
X-HE-Meta: U2FsdGVkX18bxIru/eC5DHHx1VtAVY4w7C0yMRP5BmOeERlzHAMnd6csDOla4KYcZxRLFp4hRNjkHT4FtCXvD2+WHaYg7wJpy3yskRsWv9ukI2vsMgswhIvlcTU4Ty1RwMHyrzInQ4SRVxPWfPmqwIPbGlqIUAtxf82MD9S5WQURd4QT+ojSYq2n3PDZjQvvApOgY3ojAHPWLSyxmRC1NMhLk2ILGuoH3u5uo0LJxzLv3TwweMS5FXZFCusLjOqkWmiqFJv4Cg0BYIWv4Dx6BXYXFZdU3rkI3U3j9d/9BB+J3C8FZI9nbQWQblD4GbzuqmrduCg22w07p+K3LilYWHMe1tG56PJgTfb7SIb+394rW/leDfzSnKnGD98psS7dE4h43whAkqArsWA85jWB9klih5qFEkK4VFmh6ruEniGWPmRILA5+xU0odlAfsuDrWeRIscICWvnK6TtdcKsguM3iuHkwR5yRrTT3AKbEoXbTZXnMhkqArF+z4WLaDw0amlVOseg+Xw606UL1thfEn9oOxHOEc00/pOTFVkX0G1Z4f5whm/VT6cpGOcn4Jd0yV4sG6klcsfb3QfKph9/1YmDGmemBSOVqOU9gpu2DNjRoI2V0/G1GzP/Z4I30kPrdXSbrRP3QHTv0vLyTOyurfY2ytebFNcZ6e5o03XxMVSBBbCXSUFj156rEIhVHSU8mYFOehOTbjyUEkBsI9BF5zYGh0g8xYrPCgFH0MqNJMAE3nGq7bx+p2mhejP0BceTmGCJKGGtdVTLMgF2mbRIyznVm61iJ6nAGw6x2UBJSkJ6OnAAbS69o/7HM92fw/YwMj82MJtEc7qwalPsvMVxzM//dyGJsp7gVSQ7uJ2V9Dfo6zoTuZJXOzp0N9xthQjc+lTwm72FH5p9z+CbNZE89prAjMDCgiA74B+X78I+rEzF3rV2Jp+E6tRfWhouVE/8CYK12YVcIKtOP9nJ28pM
 YzBxty6L
 PBrtbnHBVQCS1KJ0fVMtpxA2XmkFAqdZJrQ+CtCc+4tP4LUHPuvjj7YXPKBLIDVa8J9a44YOsMJbw096cU+QpFjY064WiKqCoB5Tu3HHQra+ArI0nPP+/7mpIF0uZy2echS2bFzKMhYZbgzNIER2egNFvJaM0vfZN+wPV8hI9JedmuCqy+l5V/zdfPC0gcfqmyOvJTmULwcwwu5H6ps16cUQPJwhINmCzCK4qhV+M8w+2/lnbxloAXtCoYD7wqnByO7/nXxGnB/C2xeBoeVbjsJktDDRmgUXQuYT+aMe3+21Pn0tByIXU+TXLtVuPGGJwpkJNaC3snKa68qNUnaUY+N3P436aJsWeTYjUvNI2MNTsA/Az0ZGK2GkgP82eofSCJ+yvWlC5H48NMrneczJEhrW+nSWL6fC3EvF8W4apyqIVOxPpedJP4nXXnjTmc1LdYyN2j1RytX9mGw+lSPcO4HsLLnVEwh3/oQYxSNYU23TSXuYrpz14/QNW/6KGGp0TzZVBMlWFHOofAb5g61kMB6vWkUXWJm2sTyfKm4kwIWMrDQl0yVCaQ2MUK2M3F+z00IoS4HmxwhV+z1mCzSxvFgJYX9/Tjb9PpVqLdqYe6BpKyCa9JcUh/fIVZvpolJyEgqMCyV0Rsy+AgKBIBvmrlY865rUwWUXwFSg2o0w1RYF0LV40ErfgCiCTP9frDLexLGCm
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On (26/12/15 06:29), Barry Song wrote:
> On Fri, Dec 11, 2026 at 3:21 PM Hongfeng Chen
> <chenhongfeng0212@gmail.com> wrote:
> >
[..]
> > +       obj_to_location(obj, &zpdesc, &idx);
> > +       prefetch(zpdesc);
> > +       prefetchw(page_address(zpdesc_page(zpdesc)) +
> > +                 offset_in_page(class->size * idx));
> > +}
> > +#else
> > +static inline void zs_prefetch_obj(struct zs_pool *pool,
> > +                                  const struct zs_handle *handle) { }
> > +#endif
> 
> Please avoid this kind of microarchitectural optimization unless you
> have separate performance data to justify it. If it does provide a
> measurable benefit, it should be a separate patch.

Yeah, LLMs really like suggesting prefetching and I think we should
just ignore such suggestions.

