Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A196C606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 16:01:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mNTImZSh
Received: by kanga.kvack.org (Postfix)
	id A9BC76B05B2; Sat, 12 Dec 2026 11:01:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A73AB6B05B5; Sat, 12 Dec 2026 11:01:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 989FB6B05B6; Sat, 12 Dec 2026 11:01:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 780DA6B05B2
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:01:14 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 94E03A8A05
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 16:01:13 +0000 (UTC)
X-FDA: 85535795226.22.BED9CBE
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	by imf15.hostedemail.com (Postfix) with ESMTP id ADADDA000C
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 16:01:11 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=mNTImZSh;
	spf=pass (imf15.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.132 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797091271;
	b=la4wvKaNJZlwkTMTi6UA1ITe+RWuROrOOpedDu3cc6pbYlARFD2t+FEPL+b6ByA0ZxT7Wo
	R9IJVwS+zmHqwfCSYuFMzHJkG2t4yfOdQYzzVFPSUFsbR7QI7LUaVRT46I013f7hZmI5+H
	/Pc4LAfBBTiWA50Q3ENK0iSZuS9PX2g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797091271;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9mzCQh9NyqoBqCiGSyVWjSkk5k5EVUQIWynkaFrTY8w=;
	b=j+GHAkWIiVy4iPCGigQ0EPoesvGygFhrN+c+1/rrHKbMF6CgKYmXm2Q1kZAfkD6sNwvwPd
	JgapGLuoKxbJtYAg/NmXDyl2DtlEjJYSdxPy9p9+4ElbrFjfnclNndeF1OitBCCTGpGREe
	RuK0dUjBnAiCWyZvyS7wzZ1WiefUV74=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=mNTImZSh;
	spf=pass (imf15.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.132 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj2-f4.google.com with SMTP id 98e67ed59e1d1-3b426133d98so652414a91.1
        for <linux-mm@kvack.org>; Sat, 12 Dec 2026 08:01:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797091270; x=1797696070; darn=kvack.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9mzCQh9NyqoBqCiGSyVWjSkk5k5EVUQIWynkaFrTY8w=;
        b=mNTImZShjMqN2N5GHemizXHGMVr4hLfZd3vqeElNVxhNROaFJcxubj6en1S2Pety+3
         FFtVnQMuu77N5fCVEUSXoIet69ROA3ixDtKT9k2GcM7rZn2snICBehBLuDMnxyM0BhpI
         NZJb4Up+nLMWJGam59R3LtR6qJxEJdPlXreoadnEFBCE2pkeyv53gzqkliAAilqCPmIl
         /nocUvFLzxoehYYSiL372Ec8d+Yo07seXZmZi+IZlaMIkNljvPVzHxIdMhz94cXAJpA5
         GvEFKQ278n+TsictYoE6Q3xxL9YcS/7To8EcIn45Fjh143HXLpZVQDgnln1LZa2gVjBt
         QRKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797091270; x=1797696070;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9mzCQh9NyqoBqCiGSyVWjSkk5k5EVUQIWynkaFrTY8w=;
        b=azxPWttwVfZzXiDrMucgiT7BGujwhSTqjDW+s4twSlVGE3cXb4eWhY1S6GJM8LjMf4
         M9oGHaO1OSjC9zqff+/TYFzXXULBPDD5GIAMli6Z+P+FFdHU5XopFR4YSTOQlwQLcm+S
         Wrby1pN3xujyP6Cv2ir95g7Cf6qjF+9N+1UtV5pcyWCE+9aUkj9mSHxylMkA51wZ3ukK
         TnQW5Px+9NcaEmxnk7B+wjZ/w9XJMP1zfP6hi8aS4CH9BjKGDR3genJY6QTviqK+6DV4
         dXUhRXJGs/0SATUuudUAbizlXpPuMzWVNklX06TNMwrQX2GwMOqReQdvV5bORQ6rfau7
         AoQQ==
X-Forwarded-Encrypted: i=1; AL+hErEK++wbyGzQIe/d4ry1Zqqj3azMkgau1ZXXsZqBMxpcxH6nkLbf6Y9FyKi05fvYlI/3ItAAMjCT/A==@kvack.org
X-Gm-Message-State: AB4q+uHaLCYKG9plCxo8qBKuNhWXBNSpJejCUH+3Wu/GSEO5R6yIcG4V
	KX2eAp2sDclZVKC91XatY5enVk14ubvTRgrOXc4CdGefDyCxGNfWaGPH
X-Gm-Gg: AZFdTZeOv8iMi1AlZsXguDoCPgO74mq8+/oR6CNoiUwZG0yGGuh4iTB3LZY+UIHh9ww
	BqNS3tLVk3IPzog9PggiIlc0InSfWE0QKQH9MARJkhhoeIZ6D6z6MnXnnz3p6eqZsVsajX28/ks
	5xFT/HinxqbQg/bLbRnXP8xzwuspqcMe6hM6bdxpCqcYy+GB57U4pba2xwjP80jUlgH1NmPcwVy
	JGOf8Trhl9uH2SRYaz2HumFd8xtujfjC2e0JuV1xtnWST4PpvI1Iwu+6oK90ym37vOosb4MUjXX
	dRRNJqRILlUHtHnx4aCUmtsL3kL4isweHrvIGLZ8g3sU8t9hw7+gIUVl+GeL+cnj0I1vvzTct42
	vtgd63LtP7EQ2XOvsY9tYfz45v1KABZmPTtm1gv16N3zxKEZ2a6D3BCv6A/qfnTyLxsBWdYkkBg
	M8PjpHmz/XoQQmNWDGincDRyPmq9gGgudX51BWgAwCnH+s75BUHLOZnqUFGTMyN3VJnILU0tUIi
	R1wxP6odSh0aCslhb3QEcW3NyZtXQMW9S1MLPMSyr7hI3/mumE1rp1rVYYdOqenDZdIGW0h08QT
	Ns5w0uulw8LhYaae98zv8X6NcAqhBD5tKFHXwGJmL2ERArkSNRSqFmUMKQ+2lRPOkaO9bu2xS3j
	9wobExpeR1D4FwkYs2KtiCRdhcjmDTLgQPUnlpXLrKhIg9qZDIcdkVuxjgQ3nGhw=
X-Received: by 2002:a17:90b:33c5:b0:3b4:eb3:a34e with SMTP id 98e67ed59e1d1-3b8ea00fa36mr906589a91.21.1797091270413;
        Sat, 12 Dec 2026 08:01:10 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf00470fsm8843626a91.5.2026.12.12.08.00.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 08:01:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH mm-hotfixes-unstable 1/2] mm/damon/core: use pfns
 covered physical addresses for eligible_mem_bp
From: Aveline Noir <jm5905938@gmail.com>
Date: Sun, 13 Dec 2026 02:59:08 +1100
Message-Id: <179709114873.3.11840247103806270126.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 linux-mm@kvack.org, mm-commits@vger.kernel.org, 
 Ravi Jonnalagadda <ravis.opensrc@gmail.com>, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, stable@vger.kernel.org
In-Reply-To: <20261209142639.87202-2-sj@kernel.org>
References: <20261209142639.87202-1-sj@kernel.org>
 <20261209142639.87202-2-sj@kernel.org>
X-Mailer: b4 0.16.0
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: ADADDA000C
X-Rspam-User:
X-Stat-Signature: b1q6k458dt4nuhtk5apsz1jpsjbaqmeq
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797091271-701740
X-HE-Meta: U2FsdGVkX18AaY+qf6Ip/ZJwLqpp9ntC6fWJLP7gqCARsoH3kO4AIVbuGm/tARhJjnNpkb8wnjfuKDCfTlSIHIssjkx5x8UiIpAx2Q6j5z0avf8eQBhWmbIVnCcYaI23SrhrYoP0RSWpikwv/KdQsD6+rfepGb8VzYy2KCv0u5WqFMiT2RZQoSq3MsUHNZFKA9amC4zJt67OqDXFL5QiB8jxqdfUnJWv1jVoSQMzpF6t8DBIUAR3ahPBjwSeMeT4Dfk67o/M41Kvdq9gjrDxz695QH7XRMz+qypkgBDL5yG21fYAp8MLH8ci9NNbMccmKK3ZSXjjv12S5NjGwkckeHU7ZMMA+b0+PHMuaPFLvMc5DLYt8DB/mxoFTgyj4kRzKavq/P8FpnguU1r7aOTE79Vp9zGgRK4KI1CIh8LnXSw6H98fRq2YeLFWJcvw08C5CX0q2kFREVmVmVCSMg6Jwzwci8SbtKrI/VOIz3wsTR/vgckW4FwFa97qSNppWBZUKC7OHAQmVtSu+GMsZXN9y9PAdPFNmjXuo8NU8dItGMfwmt3OeG7bpB4m+2oo0v+ZBJj/BdR/5IjTAhpwXnvDJrx35maA4+ZBQDSxqkqt2HxdJ5IgP9+rOiD54cXDQ3IUn2xJVWnsvPSyTwrSVVg9+g+OA8K/nvynFHjiXOEeVas5Dr44mTziBtBGoN8Iuqx21/JBke4YzU5fvOHfScEZV8TpuYeX349FYRukU5jr2+o6i0oDX9HzHvdfq1kze9ng8kkNZLeWDKsFClzaXRJwfat48WDkAPzbcXBIk48XkFvjSWYttgiNlKGwBLaMwqygOQtHRy5qRLtMhmAnBtjtuWqgkiThzYSVZJ/l0mWCOayhs2a2OhFlfUPW/lBBcj04lazrABNwmfEvuCuUdo+ZmDofvkg8pw+Y8e3T9BfjPGolV/0BLkRKfj2vOALWKkT0G4lktylhwVreWeklc+m
 TQZBPTn9
 yQ58kQrwTeHAlsJFSq64pa0DkxwuO9bD8yKQfhhFrsYUV9jntStAyHTIE6QpV1Tc9+eYVk/EHC/ZXzGAJNQ7jcOndsGSzRhOgwtHTWmlrf0IIjjAPgFgmE7RWwlQpimcKif64vpEmqwiJBwJm77eNH6oEvGWpFQ+LggfBU3ADbbW9yVohLx0QuKwdN984a531uliptsnDVqMiS9KuqIsFUViEsM7TPjVfvvYUmEmFhWkRqbWSmGQLV+LWLR/hM9BaZDsj3dEGYeT9dH/Zqx+EfANYfd20r+aB6LCNI6pZLUHneCDLal/flnYiOgqP7abeIVA5nP7aiC1q+oD8VzQEeVIvRy9RgzZ17LGPmtb2LdhsEsJj9b0cNmH5M+OjFlC/r0B0VR0bzinkNhuWNElPEE3GdoOgc7U8F8XNVI+r0ls3cPsJxaBexMyKvARKAPZ6vFly6/Djiw+Kkiio/JhF+ySxQ3GkEAFJwynqTQGjUnBbT2RONO98w7izDF+Nw8kiOvS62M8pcgG/ZIWkgLK53dMHW8enjgoNe0AspPXaJTiNVzlMJIBI5kaFcPzXNuahLI31LdED0Pzds+itptT9jnFYgL5XeCqKIZBNf+R9XlpEWWZAi41LrqhTxWCOPoUddrHHudBUUdjvw60VLV0z2UiGf/UoDbZCnoK7xKPspCrF3Y3WiTB4vm21AhM8+LFjBmFakiIm0jkCgROLR/95h/ReQFIjeKOwDy+m+jZrPn3MZN/TSsK8OqAMtmxYBXW0dPS/amS/jYDGDyHUufPegmPdAgQ6QLDwStIowuvrdycIm1oKF6Lkqacnvg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi SJ,

On Wed, 09 Dec 2026 06:26:37 -0800 SJ Park wrote:

> Fix the issue by setting an upper limit of the physical addresses.  The
> limit is set to the highest address that pfn-based conversion can be
> done without the information loss.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir

