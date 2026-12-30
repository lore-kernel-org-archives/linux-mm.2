Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EF0BE606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 23:38:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uw68ybF6
Received: by kanga.kvack.org (Postfix)
	id CC2216B05B0; Wed, 30 Dec 2026 18:38:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C72BD6B05B1; Wed, 30 Dec 2026 18:38:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B13716B05B2; Wed, 30 Dec 2026 18:38:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 89C9C6B05B0
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 18:38:22 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 3702640CB1
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 23:38:21 +0000 (UTC)
X-FDA: 85602265602.15.927A53C
Received: from mail-vk1-f170.google.com (mail-vk1-f170.google.com [209.85.221.170])
	by imf31.hostedemail.com (Postfix) with ESMTP id 510A720006
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 23:38:19 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=uw68ybF6;
	spf=pass (imf31.hostedemail.com: domain of zzallirog@gmail.com designates 209.85.221.170 as permitted sender) smtp.mailfrom=zzallirog@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798673899;
	b=LEoyZkuhMImdB8vfZLClsDABwh3uf+nwWPZJ9c5kYOQHQsj50T/Og5LTPw/1ikkjjj0u0V
	TK6QMY+JLb3HxBOC68P9G/kGLXpLb1cnoi/QSAi/vxZIbASnuNM7Y83gJtflQD/PArqbxS
	46LuUd+JrK/hlUnxeWfSYp1QFfkxvwQ=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798673899;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OXruOe3rteXG7Jim29YEzl9es5R5/tdo4gxL5KqF2l8=;
	b=zlIuJvloK9Cy3E+MpnzjWeIk4fa9fWKVUJJlek9pbQizz1dATXWvmsmIkMYURl4egeAQkl
	M9O35oBU/7N8LPYSwqgqJzo6KK01Ck3qq00XNJ0nkcX5jc28pPq0GoilI1hJkonYA8aXdl
	gDCsv53ffYhHzD+I0wtL3X165t3bh2Y=
ARC-Authentication-Results: i=2;
	imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=uw68ybF6;
	spf=pass (imf31.hostedemail.com: domain of zzallirog@gmail.com designates 209.85.221.170 as permitted sender) smtp.mailfrom=zzallirog@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-vk1-f170.google.com with SMTP id 71dfb90a1353d-5f1cecbcc5dso2229643e0c.0
        for <linux-mm@kvack.org>; Wed, 30 Dec 2026 15:38:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798673898; cv=none;
        d=google.com; s=arc-20260327;
        b=q3oZ4u7tgmZbPcT5lCkqWja1KLMGS00mseRU+ruql2Q2/916XBYx3uZ8GABJQOm//8
         Lp0Swk5K/v6SlaL579MCytYPvo6i5t84ccTSHfDKvvC5BUjzGBq8yfmfOnnAdMf2XBkd
         AtdSMLWFP3dLzs/8sTcRcIDyTkmyzmktl0ixy8EnSq9Fd8vsA5RsRA/9u6618EWeH+4U
         dWdzUeUt0n+DeHXlQGZ/Y1eGo1PtrzKNrRJrPg8M4psBvPx/qf0N5nI3RL7465Xfqgdm
         ZUEmXbXZXo7+CEQ29r98fijVylnMqgshFEoOmPhr8oOKo2PwikzljoNDhPh5aCWMpVbw
         lYDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=OXruOe3rteXG7Jim29YEzl9es5R5/tdo4gxL5KqF2l8=;
        fh=oDoM6eUbg1R1kz9q8mRLvIcFwZzv7Wel9DUe795iAVM=;
        b=T6HA62xQgx2Ud2pyyT+AeCcDhOOnlueaT28N1V/2/y9/ArD3FTRS9GhYyaWfjILc6j
         CL5/iCIbJGrDgQ/tF3bT+2g9QDLyGJfyWyy4Q4rdyS9v22EkiXtTId7IgtSrKSoV8yrL
         bE9915mKJItqiJ3jcdwVRPTgiksLMdmYjmXkmJsdA8DNrOA43GyWkPGN3w1cPagRJzIC
         FsyyEFgUWOSGBV7K2sV/8zaPDJryGY+UTl1oEsXLtRfkPci9cUbyTT2PuYNtIQv3lVXh
         6YNKEQ2Z620FC8pzGI2sci3UI0cCqocwNCfuIGR5c6GgEuobbzMDFey7dQ3S8zOx3oAg
         lIfg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798673898; x=1799278698; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OXruOe3rteXG7Jim29YEzl9es5R5/tdo4gxL5KqF2l8=;
        b=uw68ybF60tfovFCOvsPOappmC3ldfQRbleRGALQsOCJO4wmT143umt90a3q0E2/P9t
         UB8xIrlahbeCRVZWlyDaROO0W39dmSpggxT4l4TR1wagxLES1LyELeSSvQr7RoEMZyeh
         RqM59YxDLmCUkRonr5UXmVKw2p1S2H8y11U7PgKWneSB8vSCODpakP/h0eOdFiQJYX6j
         G3xappRoes8OpiKd3ISXwGASk+2SfSVbrssIWIBSlxdou7hYXPuL/Cwd7kx4etdvwxr3
         BOx+WwlYQjd9RsAIuQLT8mn27QQKo4GHKRTqXaRUGdNNCefpjN4frAyvT477enXFxvpu
         20iA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798673898; x=1799278698;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OXruOe3rteXG7Jim29YEzl9es5R5/tdo4gxL5KqF2l8=;
        b=iJqzi7KRjRZlb+GhoVs5hQ2peSVjnjs8WyMoeVoMgk40Pw9NIlVXQA0PjO+tvqRMFL
         sRTcsRsTSBmcvcIyw9YrYuRy7uIRpLw9op3ROqVHeA8i5JH/yO6SpGpmzIExHX/8K/vU
         ckdAhFQse3KrM7XvCexAu5bdi7JxJizLn3Bwurlv0ZgMOn0RMe8nbx4GoQBq7wEZbbXX
         y29cOX0rbzP28woGClbJpEMPoMIdMY3bKwf2QydBdjwt61f7W9879W0De8smxTbpp2MT
         lkGZ2d6SnROnMgjd/ZQ8lFkiqZe0h6wFvtAqHhW2cXrZ3P/neQOPEDSu5a0UTJtgdSBQ
         ZFTA==
X-Forwarded-Encrypted: i=1; AL+hErE1ouNOBWhVXVj/tEdTY9LXgwcPXOek6ZtxQw314mTZW++yjKQRrihx4vSlYR44c+ukwVeeDrBgwA==@kvack.org
X-Gm-Message-State: AB4q+uFakvo1fk1VfoWqEl9L4uMnqOJdkXBXRKXhdi6AGQPSTvySPAR4
	G66TwezYLqaF4kB2DMdU2HqjYv9a9Z6W/isNEf6IyfqZzTQd+09kD1w9M5mCN2aGSNYuRNOKlfM
	yr8qpRkvX6du6y26CnMn/WqrEqEMXcyk=
X-Gm-Gg: AZFdTZdt51DGTmgFbrCKrXgteWtRWM1LE3m0X4AU3GWpFx1IiYkpZRH23BwmPgN+iFj
	wetNo2Ao7o99WMOKu/nX8KeefjOiKCtNjCyiOno6vhTKZGtaXZGdbOnhvbWJc1m0eUzyF0XD7ml
	5c+ravGu/A9ibO7lW+Yh/O1WtUQmcgZGsIs7zdG496QNvBvzivo3rGxTdEcUtwroJMDumpEZpLw
	CsTYMD+iIjVwRqY8/rzNZICmAXoI1iYwEURUs2RMxA5/lcSCRs098H7IxxMCsU+OZpIyiSQ04fy
	dGeqBnVzcOS7iFYuPhKGGicpp6ofz7e+jlRSsJ3bBkiyMZn13eZaYKMbJfrXTE2hQ6T8OwINhdz
	Tqtljqr46OOn/8aN1NtSZ6xVxQRUQq5xAHTxvOqUU6hUHsial1LFnbSdrCyxl0ozrDo6aDHkkDR
	ThxBF4586CQHWhZUjEYdEYQpEnY3Ts6FZFsfKkvVndzK34GDhoc1Lk8vXi9F6Gg9LNJcjHHjPKA
	cOdL5DC5exJUV6sK0VzDA8prFJUnqjNubRJETuvEW3Fegp8zQdTl2VHYLF9Pin4UGdIpF0gYn/7
	KSM=
X-Received: by 2002:a05:6122:3d10:b0:5ea:c9ab:bd86 with SMTP id
 71dfb90a1353d-5f1f4bff594mr5866277e0c.21.1798673898370; Wed, 30 Dec 2026
 15:38:18 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261229-tail-page-v1-1-bf2edd86f0dc@gmail.com> <azVAZIa8orCs-E-e@kernel.org>
In-Reply-To: <azVAZIa8orCs-E-e@kernel.org>
From: Ivan BUSH <zzallirog@gmail.com>
Date: Thu, 31 Dec 2026 01:38:07 +0200
X-Gm-Features: Aa3M54phS0LZe69rZSnidaIE88AAxfhDFjlaTy1hp5CHm1t4jRRf3y9YamzoGSw
Message-ID: <CAB03pJr63SFxbX=yg3ct_1cnPRPFOtyfS6tzTiASpFwB8HGbzQ@mail.gmail.com>
Subject: Re: [PATCH] mm/page_alloc: inline free_tail_page_prepare()
To: Harry Yoo <harry@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 510A720006
X-Stat-Signature: ijc35fcw6yqqkmqwtm6jdwx1n9w8sjyy
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1798673899-234046
X-HE-Meta: U2FsdGVkX18cNNSx9Y/iiEBIbuKiBW+RgLJasuk/0rAVZqLmpl6zM41VXuqjfczwYi1c2PUGpzTTvguxrlCJPQFeqmMQaQX1xk69i3UGxK386rS0P1X8S37w3O6uRqtJCKpc0lxikhss04Q3mWmSwaEOboWiSntsoRZhZqWYpd+UNwAVxQZ+57zYvcvw3sWN3NDSWmsficKNNY73XsufJfZ/5qOK/XRafn6BLqXB3d53eEzGHg0KsjrLZqSMgqQfRyAKRVqoReDR/V3D6twoLW5pkTpc1zKbY+sG5Sp+nX6q98zMdVGsRFsKnWz2M/hMixixXja64OhTqH/eG7+Wh/yknqJToHbDz2cjXMDNgioPkoYhW2XeIW5GxNE9X689MHsykG5/VqWVjsJP9T5gMW0ORWYiBJMNaO8IszfyBTPAEHYYFzJts8FzBJtCkpwwlkiHyzacpytjtzZTil1gNjpbCxHdKxU93gRJehc8YRfbIXCl1yJmdWPTU2gA3UvWrn1J+VFFXNpPFqIxcMeEdfbbZnntgm4yh7CdkVQtHnE5do+Ij9lDpvH9GFjcPGBFHJwAhlR0OabGdAoSh1kA//sIDhS/buS+Pt3F3uEWFgkuUm3KzK/MavnzOxlfLSq6Qqn77HHEwKd5M4O2hDBSyc3v9W5XyFH9LTZAxbUjrlD1vHCBlguEXXDx8oURT6s0un8JiLItAindRIexweCci3GtJjVQErC6Ko/h4hDRsqsRyrsXitLRQ4Q/JpQ3OP0IYcGgaJdAfVOv4VgANDPE0GjhFUsJQE9c3kOIItZHwGze0ciud6wW8J1/9Eb1l1zjBPMIefj2ZI/GyfBZsUPR0ns7K9UxkvhKPXN8Fg9xB/jxduBwi0y5rDhu9wC11zQv9GhMyOrk6RxwnxUmogmZBTm/znRrjIrrC6XCMKCexCvI/IgyL1xerQD462IxQTe0bIZ6mbWMAIkOQl5FLDi
 zEza9Pqu
 sNXAynlkDLupLgfKCja/aQFON7N13uRNpxWclFGsDihrxtPjUerSyO/cHhgCQp0ZV/K2aZe5sODbkWzIZi8HrzJNtPABOeQxqG5j0KoKpOrvYF8daDERHEMtV4Nk9G2aOrTn0i6MtpZJ3pjwKVlxLwYSVXXz8K0nKY4Kn+XU+wsWqVfAxW5S3sUnU5qd9jcV7HPtwGghACCScYnI/S+bzu5P2T1dz6w7/p5kMelw1/o0naNK2DU9x/sy1c5c+sD5kCBifs5HTMjQgbVjTq7lDyGY3JksYoUaiToW5Zu+XBHgEpdZbzi3hf/acdhBAKPhATqBs1teMKKfslgz2zOvhpYkDYyUKx9QztCycnlfa0jU+fwjv4EqV8H8U45j06R+rpf4Ix39vBF208lVHLUvw6Jw91iMYwhPKgzAj+KS3yFV9/+Y5DyN/d8SLQqo3Z8AYP8ebFcnEzSeKs0cMeguhtRLZ+zlaA56z42pn6wT5en72Qtg8cB/prgcZThNo8CjfhmF/9sV5p4Yqx/ny8TFigG1HAzfOURs5+9DgEMD9NBI7uN/1glToFjRTYxdY2U2HHAcNa8+BHyHOtMtgl7EBzK1igQUWkaoNnqPFK6Nw6sEoXnsJ5/poKm1NYRAG2FSHreFGD+C4njWBcltwJlM0opZ+9NsAMve/I/IN
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 30, 2026 at 09:40:53AM -0800, Harry Yoo wrote:
> > a tail page with a corrupted ->mapping is still reported.
>
> This sounds bit scary.
> Could you please take a look at what went wrong here?

Nothing went wrong, I corrupted it on purpose: a test kernel cleared
->mapping in one tail page before freeing it, to check that the inlined
code still catches that. It does:

  page dumped because: corrupted mapping in tail page

No other BUG or WARNING in that boot, selftests included.

Thanks,
Ivan

