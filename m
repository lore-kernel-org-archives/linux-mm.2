Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 258F9606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 09:29:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VMIl+sZm
Received: by kanga.kvack.org (Postfix)
	id E3A056B00EF; Tue,  8 Dec 2026 04:29:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DEBB56B05B0; Tue,  8 Dec 2026 04:29:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CD9E06B05B1; Tue,  8 Dec 2026 04:29:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A34066B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 04:29:05 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 301321A0AC5
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:29:05 +0000 (UTC)
X-FDA: 85520291850.13.6F99C6C
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	by imf11.hostedemail.com (Postfix) with ESMTP id 38AE140002
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:29:03 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=VMIl+sZm;
	spf=pass (imf11.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.43 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796722143;
	b=SgunjynfdP6ezjYeiqhCGnLp7PV23ECZWjtNh8qaQ9zEARvAOgM47bk+Th4dDkp4b5KRv9
	t6RTXdLHBSiXGbexTq8SG8NdVEju3zzcyENXgQVC2JcCyHWK102943IpSnWIx/CZockXBP
	tok97VLSDyxa2+2LHp7bFkg1tjMtaEw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796722143;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sPw+yp3YtNLW8PHRrhvWyDJlJKc8AXcGgXoAvTu22G0=;
	b=wOpD1gPyU+aURWCXi1pfk3FCmqUpN+bRiv6IaBRcA9L6eKYc3lVnv3iFw901uHOLY5NUDA
	pTKbxuh5DZSSeBhpq6+MQUBNoUfwXa0VvQ7fJoTNubUC3Oz5zW8+k1VmeCvKXSeJG1Biow
	8zMh9kD3ta4euasMHUrDHqMdpuinans=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=VMIl+sZm;
	spf=pass (imf11.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.43 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a358881793so2495950f8f.0
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 01:29:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796722142; x=1797326942; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sPw+yp3YtNLW8PHRrhvWyDJlJKc8AXcGgXoAvTu22G0=;
        b=VMIl+sZmfsDChpOt2OIyntisMVRkBk7NGU9MSb3Q5BJP49sejtZ3TPfzF056O3NOPE
         V625oj+o8loRbcMWkPKs5qRyhONKnUKn0ozHISW+vVsou0L2ap7IKst/Os+qpxW9GJUT
         XUtk+EjvzqDhDgdmEPRj7VA9jx5QXcnbiHiZt3hbh6P9TU5TWO/QnvRJzenC1uhfcxtG
         sRUYRxyrSS7j4QL3wqxJLe0tFl6ZphS9RRehOMMxXFJdVipve2nQAG4dwapiluAssvZn
         G/Q4wlPxTQCRalBAAF1mkPYkJBCGx0rrGHJJTilOuWFGmjKoyUtFbgFzY6h9GElLyjeu
         fk7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796722142; x=1797326942;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sPw+yp3YtNLW8PHRrhvWyDJlJKc8AXcGgXoAvTu22G0=;
        b=pZcz38cDFijcB4+I45aBCxAQvamZzJiAGKZsKPh6/cHrTabDwpFYCKqxgd7c6wccKp
         YldMsZusnVntrc+SXWbHzHNyK/M5NQrx/X0D7l098pMdyIA4tYpK6cHgd5Z9XIL/Y2IM
         eJ83QRicSMaPcJDKj11qfGGRngA3tdBjizCvDAcsZcWiww42M9ElFsST987gvesT2Xq0
         cUZei9G8Nzz/q3jXNYDDxqvQi6aU3j7IKfZJVMRM2jkkJ2MucERkJxgbgcZVDjfaTpis
         xF9kBu/gKXcs8Hr4SO9uxA3EIk2BZ95B1l4/YNAcLkCBOVecGABeoumHt0sJJ7YVfI95
         eNIg==
X-Forwarded-Encrypted: i=1; AL+hErFxlkVidI/MuqZpcsFUJx08aclnaQa5Sz1SrOOlg8lfVWN1ltNDnjd0jwR8tFgPpq4umEse6uAxHA==@kvack.org
X-Gm-Message-State: APuU4Z9LkS1o/ynRE0bKChDaI3A5ApXtyVNp0mZNrdNLWEwEHJFQgfpw
	HGH1UJ5vHh3z5t0UXUougkXH5GzkZKezgKzNmwBesG4x99BuWfUXqvM/
X-Gm-Gg: AZFdTZfZLOeaHxjX3EDM1zGeoJoXnZGSgAuTqmN7hZUpha3w6sDOjh8OLSoFbvgzhbZ
	QXSA+rVq+C30Z8sMDjNT+iAaEBGhtKGWZJ26TelSz1WDzJ7L4lLcBMTeQ5+4YFftkkevRnx14f2
	YdadzFoikIqSlV7i3fRNlmG1LtW0/0TQbK4IQt86IRtAuI9edFRXh5VRb8XCSSjahnZD0tRfQ6d
	PigYkLYXSDntvNa3Tl4zN4B1fPYv9j8XnJiaNDfBlJrddsOsc3OIzT37DrdmW//citaYL2qD1KF
	aSkfaUoLjawTIMXCp8nsSugos6wsblwow64TRGt8+0sIOjvuGyQJbG1beoLyfzLaGgfbu4oa0Fe
	o6YkTkiXztUy+VeeieTO7vQ8PoArztBT920N5HiflLUcXqs+hyZJ3RzCYFPy2/gvRwUF5izWjFs
	p7F8NoDJD5k9gJTKVqwKf3Z2v6nSriclTAup9H2OIHoLKe/mtcJUfTLwZHNj8MvVWbpKW0AxVBC
	xbC4+YJsgr2PnyjQra4QvmhZnoB/8M8uTZi5IWQV53SjtDsoJfrz15Hnb0FhogAXyvGJ6lBBUK9
	gwKUMpRFiPRPHW7pr2ADLJ+KrJat8vsC8x7k0uTEUY0Jrr6Kd7RckdY=
X-Received: by 2002:a05:600c:46c9:b0:4bb:5f07:10d7 with SMTP id 5b1f17b1804b1-4bbeb8eb672mr289767315e9.26.1796722141628;
        Tue, 08 Dec 2026 01:29:01 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07c03ab9sm71121295e9.2.2026.12.08.01.29.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 01:29:01 -0800 (PST)
Message-ID: <2b8e7a99-f1cf-4bf4-a312-1edd114c3148@gmail.com>
Date: Tue, 8 Dec 2026 10:29:00 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/4] mm: shmem: poison the full folio range on swapin
 error
To: Baolin Wang <baolin.wang@linux.alibaba.com>, akpm@linux-foundation.org,
 david@kernel.org, hughd@google.com
Cc: chrisl@kernel.org, kasong@tencent.com, nphamcs@gmail.com,
 baoquan.he@linux.dev, baohua@kernel.org, youngjun.park@lge.com,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <cover.1796703590.git.baolin.wang@linux.alibaba.com>
 <5f47be772b4dda51863ead86bf4f331fd4075b17.1796703590.git.baolin.wang@linux.alibaba.com>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <5f47be772b4dda51863ead86bf4f331fd4075b17.1796703590.git.baolin.wang@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 38AE140002
X-Rspam-User:
X-Stat-Signature: siw874qjw64uwc943csqjezdby1bp13q
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796722143-874335
X-HE-Meta: U2FsdGVkX18Nz1Pj3nGmLwDkZG7kSGHLrtYDaoJnyn+5h3EmpLc6yryFWNYwVumYJtmbIlb200gMB77+XvBXOrnvY+Us/FW4ww4TzzoT0jAcRgFxXQIV+8UfAAKS7fcddjZv4jUJhDjrts7V70P1E5bEmMSAE2k4TsRhR1A2WDXYnosFDMkScTfDdBIS5OU7O2OLyfHpsXE89vdsCNmZ8qHd73yCzpGD/OLCXdkPpSKqlwr6HGk3cc1zgE4RxYJp1G1/++hzG9IK8V4y9uy3IdZKsRxj11q1TZTNsPxyMp+YuAVqSggam+C3DoTiDuE0ILIq30j6AY+V5uxYd3Pe3d4ZAiPn2jZ9jfYbkjjua9N3HZK70b2yaFA51Zb5hrG6eF7Vl2tRYLhXZpafHa7Vq7ERFAnXCWZ0K7gERUqGP7ToHfPm8DLmDrqOPD/RIhbJ3xoiIgmxstA3tfkGTR8NkTcntSmGubzSpK3xEtL+lpNUXc8zhK4oW7vh1w2JtnukctZ/CHXJUqHOqNPZVWzqDJa4lpegfasD/gXpR0MhEgMXCXmg1eemYXytHAgeg4FinDVBGVP+Rx9X2ccyO6bzQ85j5UlZ4Viwn7qTHigw1oiC/GXr3ot1DPm3O/f2DphnGTXaZDKMZIm5jYh709GOFWBEEwxgoZQJlQ4WHIPqnk2D9RwF06nz5LaLdg/W4L75zIQqFYCXOvEaIrEajt8u8yVBsoTKtYU10aJHa7Zp6uJZmaPPJxg3J1WaiLG38eVMK2Mc9v/OFZkKwrio91OA7ylefJsBuuutG2+wkfk5XKt8lnKkjZEuvIhI/oV3Ugbaq2P0h3KgkH5WfZVXxLUZPWGz1TBkCwfhf31kjMFu4pbXVC3qDYNZIg0puMZ3VUQypwp8oVhsXPgsnnWaZ6LFNwPuiXrLpcN/NDGEYhghr+87EducnHbQu+6K4SaCyJZYCuvNVfyBMDQORxlDUKx
 czRgR3oX
 iSPhUpINFoboxWTgJ/9l20HWSnDm9FhIc30kiAUwLiK0Ko6xcjDKdvemwhl9jfQ51q6xYWjCnLRFarloIFuxQSeOQsWepPnKCEw5yjomaTVzI0aMO2+DTKTVw7+GIa3VbYl09AECow/s2TjTSHtb71Ag21jl9/0tdfCwWVA9V+csDXrCJdw7KhWcM8ZX4/wC2qaJyrN05POQlbqyRqmZWjn3FQCFAxKbUTRPYVbABX76rwiT5WwyI72JsvKvxlzYer0Dc7tjoKTOh92/1P+VFPSjSBeC86VyV616XlwCmvjZS5N1syyxaIG3dZ03OPfleflK/mQ2iMnJv6tfvOkVwVzjoq6v8uLQcdjHfRbYWtbrCYyTw/7fxL039bxV+raGiG4y8L5iDbKi3u1lABG5tr6qhAvAtcAxs3XmyYRIVEjt8qo4+BeiHiDUX4wqcmBjwTC0g2oFZjtskKcYp2i7j9w+L8K3mYzcJgz7J8DpETMcA1ycY6LDE90WkL8btA91PwJ4kEr0q8kAAOollf0S3RfkbT5IVE5B5dOXE0ledumbs82iZmXnASoLOnhHC67VBgdLU2KNoTkSgL9lqTaC2XdJffZkA4pYsjcZDa6XWhtELBG/gYzUdg9IWS4fdkERuz2hoH6bmttxHG5u9fQcn8ZEzk7Q3ElkOTCTZgcj/j54/avtrmPJm6n83YlLZtUaBpLm2mHUwBDjAAIIWOlFdW8BHD5V6T1AavTt7eh1bOxQrqycskK5PBxBwXkRM/X1TzchuzmeUFi4vadxC88spSS4qI2WjbHyYIqhL
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 6:29 AM, Baolin Wang wrote:
> shmem_set_folio_swapin_error() can poison a large swap entry, but drops
> swap references and accounting for the entire cached folio. If the large
> swap entry has been split, the remaining entries refer to freed swap slots.
> 
> A possible race is, initially, S is an order-2 large swap entry and the
> swap cache is empty. On synchronous swap devices, three swapins of the
> same index can race:
> 
>   CPU0 (stale order)      CPU1 (allocation)      CPU2 (split)
>   read order=2; pause
>                          locked order-0 folio
>                                                 find order-0 folio
>                                                 split S -> S..S+3
>                                                 wait on order-0 folio lock
>                          memcg charge fails
>                          delete/unlock order-0 folio
>   resume with order=2
>   allocate order-2 folio
>   swap read fails
>   head S still matches
>   poison only S
>   drop refs for S..S+3
> 
> The large swap entry retains [poison, S+1, S+2, S+3]. Later accesses can
> use stale swap references, and freeing them can decrement info->swapped
> again.
> 
> Validate and poison the full folio range under the xarray lock before
> releasing its swap references and updating accounting.
> 
> This issue is hard to hit in practice, so it's not urgent.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-d56c15f0-6bb7-4cb0-8a5c-716115caab8d
> Fixes: 5c241ed8d031 ("mm/shmem, swap: improve cached mTHP handling and fix potential hang")
> Signed-off-by: Baolin Wang <baolin.wang@linux.alibaba.com>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

