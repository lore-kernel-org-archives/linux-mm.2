Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9C4BC606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 08:58:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BruSNwWM
Received: by kanga.kvack.org (Postfix)
	id B2A676B05B0; Wed,  9 Dec 2026 03:58:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ADB606B05B1; Wed,  9 Dec 2026 03:58:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9CA596B05B2; Wed,  9 Dec 2026 03:58:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 72C7C6B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 03:58:50 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 10FD7A7C5C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 08:58:50 +0000 (UTC)
X-FDA: 85523844420.08.C82F2D3
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	by imf06.hostedemail.com (Postfix) with ESMTP id 2B28B180009
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 08:58:48 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=BruSNwWM;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf06.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.41 as permitted sender) smtp.mailfrom=azpijr@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796806728;
	b=yRWTOp8xectl7fvBVRUxqYmq/OFTbylSRclzF1WDmmhqbnLJDSTDpr5us6phtSeDEC4UOu
	dqDqhASB/mgXAY+sWIQvO0huZJQ6ZF0/nxQRJE0qEHinlRVMcL5pzCqxh0I9XT5opPyyNn
	iwYEUJsuHRnkuvBOqK+dJiAn5XCJLXo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796806728;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=F5gRfuEui0oQRU/YdLyEiA+9shyiEun+NngGyvucub4=;
	b=SROMxhHDPPBSwkFQz/gTikZDlrgZHvMGasVYBAsVHZ7/i1fSUaLOORR72nfr/Yw0EYQ8eP
	rJ/AEmKo3OZP8yCAVPBjrBDnGwJmdPZE1mrLbb30hWC9dKY6B8W2/poW35s5Bw3ZEiIzmO
	umyGmtJ7RLtck77ljLwhJzqBFjATL1A=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=BruSNwWM;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf06.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.41 as permitted sender) smtp.mailfrom=azpijr@gmail.com
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so4018185e9.3
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 00:58:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796806727; x=1797411527; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F5gRfuEui0oQRU/YdLyEiA+9shyiEun+NngGyvucub4=;
        b=BruSNwWMmJziXp/2ypm7vRT+7BjEZ/Hhz3kL4v9bP9km3Yzs38kgPeMy5KhxfO6Xnq
         mHAV0/r9CZplJze5lxuzdRlBvO+/OJoz/EJHTXUA+ud0TDvLGMc+P8HbuiX34Wp5Q/wd
         6wcr14Xh1AtZXrv6jTyDFefZWtd3rXVnvTvmwtjnpiRciY69o9A6DtYQRBfqm58PQHSh
         COKrhcYBUk1vA/1kDNwfi/mqu+NSUp3OZ7VMcqYRSDmgW7F/QzzXmK86VMiIvqoRXfip
         IVQ3LqDfcpEyPqLXYuQeDIWmml0Ua6By/zkapCIhEGjOhWg5sPVdX9v4pkWGyTQAPz69
         +PCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796806727; x=1797411527;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F5gRfuEui0oQRU/YdLyEiA+9shyiEun+NngGyvucub4=;
        b=UOQt1t/OUQcq4Zx3sZ25BBs5R//tHT7DS/0XpiGU/ZXMvdFiM7DIWAMtOZijXnDbrQ
         hrdZeKWlekPWKiV7AQqtkqJ5f7Ku+24mQCfISU6pr6fpp1DAl91vZyErk+DWgP+GkWqd
         +76MYFSqcauhRr9TcAR1rAH/N1tIrdItDxJ+8riLAFueuu0TOI50jS0VHK1ZQU0unvr8
         1l0oHeuTgk05SeoGjsHBFSBJ/cxOBRop6w4mKSc9l2CCCqMayNfuDfCHG6UxTsHStYnC
         cbN1ubOt5on7z6Gp2JsyOuIWR+vZcnPM+v7j3WCRwN1vjTUfa881ka5v0HS0wjK5lYzS
         sMpw==
X-Forwarded-Encrypted: i=1; AL+hErE15H9VJRSkqo36zhVg4DberNUtCFEUFVP0ppBYa/qZJE4AQJbYlIjjEO6lNRDlwHQvi8u5nZP5sQ==@kvack.org
X-Gm-Message-State: APuU4Z+pSqmIQMausoCIJt4MZP7F+A+kpq4vHzi+X9bsM9GYf8pUtIQw
	9yG8+dtEmr63DK2zehFwd/6Li1hCNjS0LQdtHri92R6/BywxXCi11A6w
X-Gm-Gg: AZFdTZdghmCKEK2eDXBxZBWI4lIE74nNgV2U/hWYJp2z8Q5e9Nlc0neRVX89wVNdqHz
	keAfI229sUbHhtRWxXIT+7D5pp4UaAr7Z+NUxu4ixoqnnArVRSiM57EFOXtSIlWz9VHRVjwuAxp
	q1son7Ajc3uICCLOID2N6noKqXSy8iCZGBGmryrU5PYQxEIezKAN0wgXvkv7GeTPny+E9utXWTy
	sL0tvq3BdZt7Zg7oeqXBzpZ3wndkEjXbp+juEoV8Ra6sYBiG+Ts20B+gdPBB2Pgp3LiQVbsATuD
	Q+MQUr22cNf9YFanJnB3Koul3R2c+ghNIf7Z0LDzM6yUh7TniuFEC+hZa6GhVEIPzJfO0yPVksS
	YMwLLy4fluOacp6ionBGSTqkmc4Dlp3aNB04yOOOzARY8SoIYl3Y1eQ2q0hRrSEAWrMi+Wvo0Kg
	DdauZA7jgP5ocKbncFm5RzEiuSYCihj7STVOpd2skmZ3qBjI03lo6akvlhEYIMlYuaiL1Xyuh2R
	lwfUrDjbqtgKl/woqeV3+MfD6xlLr41G22zzkL6D1jLUCe720yfWXCvHOMxRSwWqMWwvDljPMGT
	HmbSasX6zP2gonyCHePko/DGo8MvJXKCXZt6HYlAyEItCIJWhpUkA97k8Yprpe7gkOjtdzMKYkO
	I
X-Received: by 2002:a05:600c:1d28:b0:4bb:e92c:f0ec with SMTP id 5b1f17b1804b1-4bc0ed26b15mr35109515e9.19.1796806726492;
        Wed, 09 Dec 2026 00:58:46 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11d90bb9sm15814415e9.5.2026.12.09.00.58.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 00:58:46 -0800 (PST)
Message-ID: <eb32df19-c821-49d0-85c4-12c4840d81cf@gmail.com>
Date: Wed, 9 Dec 2026 09:58:45 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND v2 3/4] mm/slub: copy only the requested size in
 kvrealloc()
To: Sang-Heon Jeon <ekffu200098@gmail.com>,
 Andrew Morton <akpm@linux-foundation.org>, Harry Yoo <harry@kernel.org>,
 Vlastimil Babka <vbabka@kernel.org>
Cc: Christoph Lameter <cl@gentwo.org>, Danilo Krummrich <dakr@kernel.org>,
 David Rientjes <rientjes@google.com>, Hao Li <hao.li@linux.dev>,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 Michal Hocko <mhocko@suse.com>, Roman Gushchin <roman.gushchin@linux.dev>
References: <20261209-slub-calculate-sizes-dead-return-v2-0-cb6b2be5e5db@gmail.com>
 <20261209-slub-calculate-sizes-dead-return-v2-3-cb6b2be5e5db@gmail.com>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261209-slub-calculate-sizes-dead-return-v2-3-cb6b2be5e5db@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 2B28B180009
X-Stat-Signature: 68ib51g3ebwjiuq9dgyy5a6fsn164nr9
X-Rspam-User:
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796806728-835794
X-HE-Meta: U2FsdGVkX18nhDLWY1izVgq/8A6nPauFLSttE0hoUov5EpgXcmq0HVpCTzZ2Cj468CrUKxk7DH/7vD16dsAsRmUr+/l6o9eSjlxlmcvFCHNNHA/9V4UjusnQEGYbay4lr8Kn5J8Qvrhhx395coJn1dEDDVVbm5lSqEAHBPNuOGiO/8khu4ifysVU18yAaQ5QfkzSk6E2slJpFu0e/4S3CQWlKjk1KVYWgqTZtmanjA43XBKfjfGQ0dJAAmUayF79X57bt88xQ9sd0MGUlHSp27f9X4miPP8xVJFw744aS7wII/2Yp/J/wMD6HOpZeSR4o9Xj1p6DCAdj3w9LBIw+mHpfC7WrELYRvnM6gdsbfJVjh9M0v+dU6SKukoNZlYrEslNMZ+IkrkHHBTd03Pb29oSnSNH4zWL63s7sCWOtsv4GD4pY5camY+6Oyyiz7E0vIFcw8hxHhLUwtlcDnBx89W7dWH52Do9+9LDpXhtgtdGAdQjDSVr9L8ii4cvoX8cc8UHquRW+RKEcHY6ImR37hDAYz5t5/HjLkq3ZvBJrvq9TpYUhol45cy6TUCWv5NSqAth5KfGfKALmZePyoB+swXmQvDn4/dciftf/6bNpbC0VZDzbGhs1EQY/+9LESkIh0pbibRKCIMG3O9XZDQAWI0Dkw1rr5IGfankI3xem9tPsHNywV6wgknQK7zHV2ZLdJ7L1AHlSCRxafjLK1hqnpiQubkZ3D7VAeJiERAURn7sdwvtsK+bArX/OaI5R12bD0kzPc1Gy3MvLJ51WSaC2zHKHa5xptppSDCdVLo5EiKEFiTh3pqnuMjtlkpIa+5cgcj9przSKhkQnqX63gJNzK060+UNvY7u6IDdNLe4XE9XBh3rtG6QBCmUNPWz1GNox6n1JrhVH4ZI2+P0D+BfgwGo69B9GyPeU9nZjLKLlVpinmnW6cDDetQpb4wftW6u3USYrrTO0qDAVkuDbRhq
 9dzdf6hC
 r1HOlw4gL2G0qmeXCIBBg+tgDFZTksKVt97s1JvD9U5aCuRCMaHodvuvufFTlmjCR+hVKYdI2URrElRpNV1tO9uRx2E3/ASDRjoIVeKBhKQIyAkhHQJMonzaZp0vOw70y7f86A97iyR+KmDge3K5FmYUhE+evBaUwWc5c60WESC2pHCKSXj4ZN55DJTI9f3YxvRSQRyFhTi6um2dNRs2M/0MSFpHc30U9t3LxPaTYtyb0ALjDD1A+7h4tFJn4O0w+N69DotY2bFmCeZOrcZevzm6KeGVj2jAn6QbqgxprtGv6pNmRlWBq81BacbumEl8/Fa7tB9S4SOjFo8yIf5w23W0yM23Qw8DeHoU+I/tyOOD2uoVElo21BBlwF0k5uOJO+hldC/Mu8XN8U11+1CUthigz0Wa4SAZxeGsAMSBTkYdciP4P/q/TqdKn4DT/EkbHbQhckA9bjh+2Qs+tOzYXuQIPmlr4FnW89rb1UrFO6FsWONWsn3T9zERSP5LimiJwcjmp6hhHTFVCAI410vrIDKBWQoBJQER8rUQ5l6BhFc5XweDqnhY6LQ6chH3zlZ0/nbkJW61ARD1BpHeHN6kXhOzwWrnd95maVWE8z3ubV/xy6cSX36qLx8T7BIthKTnLvm6dsAXXhLm+0RXzWMp5gawxNJCXkz/iZp7xYvO6VmuZQWwPdKC7+fElpOSTEx9udmphdwd1skEXxbh9hIZqczGZ5dTQusqcPPcNEZMS+YXCTt0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 5:58 PM, Sang-Heon Jeon wrote:
> If SLAB_STORE_USER is enabled, the requested size is tracked and
> kzalloc() zeroes only the requested size.
> 
> But if kvrealloc() falls back to kvmalloc(), it copies the bytes beyond
> the requested size up to ksize(p), which might be non-zero even if
> __GFP_ZERO is set.
> 
> So factor out realloc_orig_size() from __do_krealloc() and use it in
> kvrealloc(). Since realloc_orig_size() returns the size of big kmalloc
> objects, remove the zero handling of orig_size as well.
> 
> Fixes: 590b9d576cae ("mm: kvmalloc: align kvrealloc() with krealloc()")
> Suggested-by: Harry Yoo <harry@kernel.org>
> Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

