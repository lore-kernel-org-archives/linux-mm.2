Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 25F58606A334
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 10:09:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fgc2bRsC
Received: by kanga.kvack.org (Postfix)
	id 1D3416B05BB; Mon, 14 Dec 2026 05:09:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1AB276B05BC; Mon, 14 Dec 2026 05:09:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0733A6B05BD; Mon, 14 Dec 2026 05:09:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D10EF6B05BB
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:08:59 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 6307640343
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:08:59 +0000 (UTC)
X-FDA: 85542165198.08.109796F
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	by imf05.hostedemail.com (Postfix) with ESMTP id 7D5A2100009
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:08:57 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Fgc2bRsC;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf05.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.47 as permitted sender) smtp.mailfrom=azpijr@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797242937;
	b=2ZPwRdAo73TxNzwdmeA4sFrOdfxFTqMr4Y7boLxSa03iv1eGAjE1D6HrsqCHPU1MPrL43k
	Tdpn+AvMPmsCeuRb79D1oe5TVEM9ZWBkjxxeLmt1xm7VJT6Yl5Ktf9xcrdASOfn6kVn0KD
	ljaKT4EbM1FIdyx+Dq935ShBpdqvLQI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797242937;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CopzMn3/nFerBnE/GdblZ7zK5v1ArYsfJb6wtirCbOY=;
	b=0snFZmsnzq/qLukRps90jrqjwTKRFN7bhExTSBvHFU3Q/f7MbA8Syam0yAqIYN8Lufc3QR
	ZG2lyIHla7DCp+cD6MsXqOtrtXoX07eY0TiJ+APcmoQya6c8LqWSe2pMpwjM0yGGmgKbPP
	FWel//fV/yQfLpjWNm+GR+aMnbNvDfI=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Fgc2bRsC;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf05.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.47 as permitted sender) smtp.mailfrom=azpijr@gmail.com
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so1787282f8f.3
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:08:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797242936; x=1797847736; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CopzMn3/nFerBnE/GdblZ7zK5v1ArYsfJb6wtirCbOY=;
        b=Fgc2bRsCEQjWzKgO3AFAWw8ODUFvR7F5w96TV6YYPFudzlnAWfUhDUd0QOk/LVXCit
         Damp1pR9rUzlEqZxlNjUsxVfG+K4F/reyEGSWJjecQPsb0X7jWS1emzxhtOmGSZtWB2X
         vLf/NQsoIb3EDiOvblp/SkYdWTWhVUj6BK+TKO+ot+1UFA7Dl5IhEoleJS1z6Sn1jJy9
         /D1Rzu1EH0JypLHfs6YnN3AMlM2/BOd4sfp9wCAlqJF87rCpjvfe+tK4Qav7Un4fUkkF
         9mCWo2yZ+2x1QH2R3dUlHeGH18K8GJjNiB7AYV7motINaQdguLxhjMahVO79Y9vvvw33
         dLrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797242936; x=1797847736;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CopzMn3/nFerBnE/GdblZ7zK5v1ArYsfJb6wtirCbOY=;
        b=K3SZtVxZwg8mr3XYgaVUaP9Y8C9vF6sKamgJ278vkR69yqZKn2noGCJUWACV7smJSP
         mhgCo7+MIWydM3xSUsg4ux0fIjN1mDQG7w1SgCiG+RlIodXAkG0Kz/swMWddlVTmVu/6
         575RvXnee9HNRl/zLGyjQjNwTJfpq7x/ywap+9s/iex6YohK+6ALGnNaMSGMStAxn0UP
         HEBwRVo5kJu5FREVs7J8ogAczTNCLCTRhQiAr78SUy3v60ptQUkfizg6qpRy+2WcyWjB
         4s3o3XuPJwDaZqoF2/912g5x67qOYlemwUXv6BNI3enL1168nRIRGPTI1b/TYjAv7mtD
         IaVQ==
X-Gm-Message-State: AB4q+uHUnx4c1GLcQGeNgNgrXRYUwGOLqs07SXqD93K7a9TcHs1hjKj6
	KyQtO1DmMJpe2hOJDXOgTXgJnogI/ngMyw9Mh4dF7ULY7gHsbmSkccfi
X-Gm-Gg: AZFdTZfzQKxiIkd1UrlrNFnSYOl51ZUUK48O01dKQ2CyY8ZmFge0MXw67W9ch36pH7m
	v5ao8vel+KvpcUdvnRcf/7sd5ATFGr9VH8QJAf+BoMivL3lp3yXI4XfsOhAjAcczqlclbSi9OPK
	WBb4zX6h6i0zBp/H6kOyFT02bwZEKScrQ7AY/Q2hQy4Se8YrsM4q69cy0IQXE7iHHrf5WcEj4XE
	QVfYHVJtIW3aKvrDHJ6ZHfk9GVCKyUw/r1b/K5kHaha2AWLwzyuNmqkhaiCgsDReXiBgjlzhfFC
	HlZZQ9cbz285peUYOQon6A74wL/wkAGY08hmnWmaeQH0MKLcL0+6/r0ejSydjn+mgKDo3YPJF4O
	R4Jcmp6sNyAX5DsuqDrXO9NcSJXyJd3UeOAePm7cI2VNhUNnUG+CK4L/y3aQqelzL80uZTOBXrd
	ULUE/3Slc1MeFYYlv8/gz0GivXaWZjSZdT18pqdhyPVPG9FQjqiKsA6dx5pe/gDHaO2VWOCRemu
	/80afDO3UiGAIi3nlKiplQHaHfgfFW/LIBKQ8sStzMdzT9ZG6THRjPB5t2MQCR50KMw4C+qro5P
	hJK+dapyyQYDifs7aBXcpRcvlexIrBCaZ+hSSldZAbBsmwABgPoeOVaM
X-Received: by 2002:a05:6000:2585:b0:4b9:15d1:46c9 with SMTP id ffacd0b85a97d-4e4e3405bf8mr10826376f8f.5.1797242935694;
        Mon, 14 Dec 2026 02:08:55 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c20941asm9142629f8f.12.2026.12.14.02.08.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 02:08:55 -0800 (PST)
Message-ID: <d3326f16-8703-496b-bd98-30c30bc28ed4@gmail.com>
Date: Mon, 14 Dec 2026 11:08:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC 21/21] selftests/mm: add shared unreserved allocation
 rollback HugeTLB test
To: ackerleytng@google.com, Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>, "Liam R. Howlett"
 <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Shuah Khan <shuah@kernel.org>, Muchun Song <muchun.song@linux.dev>,
 Oscar Salvador <osalvador@suse.de>
Cc: linux-mm@kvack.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, Aveline Noir <jm5905938@gmail.com>,
 Chris Mason <mason@kernel.org>, David Carlier <devnexen@gmail.com>,
 Gregory Price <gourry@gourry.net>, Hanxiang Xu <xuhx@hust.edu.cn>,
 Hongfu Li <lihongfu@kylinos.cn>, Jianyue Wu <wujianyue000@gmail.com>,
 Jinmeng Zhou <zhoujinmeng@bytedance.com>, Josef Bacik
 <josef@toxicpanda.com>, Joshua Hahn <joshua.hahnjy@gmail.com>,
 Kaitao Cheng <kaitao.cheng@linux.dev>,
 Karl Mehltretter <kmehltretter@gmail.com>, Lance Yang
 <lance.yang@linux.dev>, Lisa Wang <wyihan@google.com>,
 Usama Arif <usama.arif@linux.dev>, Wupeng Ma <mawupeng1@huawei.com>,
 Zhao Li <enderaoelyther@gmail.com>
References: <20261213-hugetlb-accounting-v1-0-643564f4f9c6@google.com>
 <20261213-hugetlb-accounting-v1-21-643564f4f9c6@google.com>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261213-hugetlb-accounting-v1-21-643564f4f9c6@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: bz4w5dsordn8n7p6fer7zb8w3tqbds6w
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 7D5A2100009
X-Rspamd-Server: rspam07
X-HE-Tag: 1797242937-745399
X-HE-Meta: U2FsdGVkX1+mN9fEumwpSdMyUfuzDGAJEiJOtjGsh3cdWMz3kaeGMwKF90BXw7yT7p/B2eiaYIbRvRekV/iXJq/cUyKdjFkas48qrsDsSh/oYPU8Ssujz6FnC1fynSTBlvT92jmktkkerXcTBtjSyHS1JRE51RNwIWDaD+Tp2wo7dr4xZ8fkHT4UwNUMo0rmohe6FYJzgIckGxVNE0aaFJkUPM4Ut3/juEnf41UM7pUXn9N3E/Z2D6GYfGdy4EKeqOfW9n8JAeE25IRI20gV7NoX7cJL/Pb+d3rYnuptxit2zYj2OhF7036+rYmfbJiNjzi7uVQYUswAjjy0xW5kSZysUbAOOn3NRHF6VBvtkOaZ2dGi2/DXxUCky2eHIMCGW5Jz4XjHRZDR85DhLMrAjUdUfjpgD7uIV7zHP7EVKob0RYXHSyg0BPFrFbQHw4QatRtbMGryPqRMTfgz+ZEZ6kiFyG6keZY23VWwU9vpzxEd0rdZFduYJmMCBwN6oIzAMiUR1SVJyJzO7G5HJK7j42zLIGeUSuYJ63I7d7qiew4k+p5gdKucm006KB+ZaXruTztovi3BF5GcAnGY7CoM99AyPP9zyN6xLk6kAbZc2K0XiJjnwol7B2JMhLyvT7z5K9N41X21SsWKea1eb+kOa6A+ARlu1AYR7aN63PNpdzblIuXaCfp1ZQ/K4GUndDBcUZdg1KUd8XqcdJs7ap8V983BQgfYwj3aai/2VSXBnzhAX1aCz3sk1YrV4yDWU0PaO4VXrGR21hWvYqtTSYmkLTDw/XrPJBORDW6Ogx809uc12QQp80y6BDUjkTjFMw0xc09Pe6EOOWJUQMiJ3W5ZoBpNMrXIN9eu/r//PeO17cOSHVGRTwvxxpv/s2WuzC7Eek5InNcOY5B4XMl8MKG3vqvNTGMEAVV8r6foBQV+X1sqQczWo3IGyKcVUs1UnwgSPMlKCcZn3JPjuQ5eJB0
 m5teKKRe
 oUGmJued/PmASIshpURCnwWXp3njNZNlG7Rss62PhN/5b2HtoBJHTe7VY7IWBdVmI3HMzNbhrpdF6iXCOWA1kdZBK0NYiDIyeOkWp5eSrTcbsKog4zQPSIySQ6mFUvsLdl0obJh3Y0G23SbZP9izCM2YHYwIXRp/fTu6Er59C1oofnaWJJ3tSyo+xnbmNhp4xS0ru7s61435+UJj3bh1cbCv0VvdoEZGjZiDi7XB2+AlCBCmAx/PrTRdqzLti5vCm5cIsNz9TQJc52D6GKC8dsCxXhxjLEUVcm7oCsQ8PxGDhGjwwkW9181Ag7suWMUsxs0njMYTYu2T2+yaXx1YML0cbT2kcy4oyyqJx9NpyPvrj4XJF05X09a4vQiPjcYCwuXMENqlyqwJhIo07jBGsuorISeoBJ1ef7MXSXhSzuVhVcAMclDGXNLvgmw4Izkmukt0JD8RIGVWuW5UhipyQigTW6NbOh3fC8nVuzcodfXHE3zeyQntuiGjOe3i/XMuhYGf9z5e2oFt7D6ITggZU5At6p5nZy2lAr0COFJhfEu103fTSZrBrrCtpuKtQH3JotFb7BOOLjKRgBogw92+qxl/Em5L4qgGoe80xzQcr69NHgz1G0pLIdiByt2MeMIHL9oteixugEWTIBwEbX4yOUsksO8vFNnxIEsGWlDTKRP+1XLmrJ2Nx8HeMTq299LyQuzNYiFpITz/O0NAo6fJTsrszXW1RTiww5p0IRIclZzAXONAQ/Au0ckMGWDLz9/Mo/s7w
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 3:56 AM, Ackerley Tng via B4 Relay wrote:
> From: Ackerley Tng <ackerleytng@google.com>
> 
> When an unreserved shared mapping allocates a hugepage using a subpool
> minimum reservation and then fails before instantiating the page, the
> error path removes the reservation map entry while leaving the
> restore-reserve flag set on the folio. Freeing the folio then
> increments the global reservation count without returning the page to
> the subpool, draining subpool minimum reserves and leaking subpool
> usage and global reservations that survive unmount.

if I'm not wrong, with the flag set the entry stays in the reserve map,
and truncation gives it back to the subpool, so nothing survives unmount.

[snip]

> +	nr_rollbacks = variant->min_hpages > 0 ? variant->min_hpages : 1;
> +	for (i = 0; i < nr_rollbacks; i++) {
> +		uffd_copy.dst = (unsigned long)addr;

all the copies hit the same index, so the floor never drains and
min_only passes even without David's fix.

maybe use a different index each time, min_hpages + 1 of them?

-- 
cheers,
jose a. p-a

