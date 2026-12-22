Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 63758606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 18:20:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zAK02VH0
Received: by kanga.kvack.org (Postfix)
	id 46B496B05B0; Tue, 22 Dec 2026 13:20:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 41CA16B05B1; Tue, 22 Dec 2026 13:20:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 30BAD6B05B2; Tue, 22 Dec 2026 13:20:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id EEC1C6B05B0
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 13:20:12 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 5F186C03BD
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 18:20:12 +0000 (UTC)
X-FDA: 85572433464.25.E35FD31
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	by imf19.hostedemail.com (Postfix) with ESMTP id 7B4591A0004
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 18:20:10 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=zAK02VH0;
	spf=pass (imf19.hostedemail.com: domain of david.laight.linux@gmail.com designates 209.85.221.50 as permitted sender) smtp.mailfrom=david.laight.linux@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797963610;
	b=WACughRSuTCHUVTQto6d5NC6qmRUxKFA5GAsbYxAFhH/4yB8DiKZTl0A1BcsE5W9RYvkuw
	CC4qGkucnVUCvBHRpXICjx3/tmWp8JeZsx8l1J8EYTQJSRb4gtXm27/zOSxFsw9NgArakK
	3FYQoVXtSTNx+ZqiW9QHzbAR/UkQmy8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797963610;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZhqqmPVa1WWn4L/Ea/PUYYP2Dkkvhg3NHIPT3xYZPog=;
	b=13HhXp0QRIz/GIFJ93fW8Av8QRAVjcnuuDKLOYHiT2ty/QfZkCF0L0u46mnIJSBQtqOjQy
	6q4FtE/GNZdQrp+T2JeHEQaHksXZaVu/1FPJ9B9japkUw/dFYvQvddDNxFrlTuR4SfCP6S
	87Jb5NiLyxku4GoN0GmlLBWxqg6dAIw=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=zAK02VH0;
	spf=pass (imf19.hostedemail.com: domain of david.laight.linux@gmail.com designates 209.85.221.50 as permitted sender) smtp.mailfrom=david.laight.linux@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ef23c94113so1009703f8f.1
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 10:20:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797963609; x=1798568409; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZhqqmPVa1WWn4L/Ea/PUYYP2Dkkvhg3NHIPT3xYZPog=;
        b=zAK02VH0uKcTit9Ml5Jmn2okBLHTeoNkCAiePwu3lMRO86CAJTvH0ehCiIjrg7p/Pb
         aa7mCMv5MwRPqYRPROcuEgVsM3DNYPEQm57eym/FAvQjDalPQy+lz+dQ9sv3E9LIO+qK
         Ds7Ew6JHQaL+tLuY6rAO18DnzmK/2Hi0IsvbIBXDPbvNdudStbaW0yC5h3MyAL0OrGEr
         /vv24M0cPPw8Euc8RV6yQ8FGYyqooKyE5hiu3yeqP8UWm61G1B2Kk1wVOuzr5/kTwyHy
         Y24DojH0U/wfrp/DvfFoJ9qemzJ4K536Fa5fTNZ3d7K8zypEg4/lPuQ/5K7Jc05kET3P
         QO1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797963609; x=1798568409;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZhqqmPVa1WWn4L/Ea/PUYYP2Dkkvhg3NHIPT3xYZPog=;
        b=M0iOQTk7/Vt465AiPrz4tZVmBoOqlCjAYuMaOrU0SRG3X07OaKp79Lsm2BNLFpnikR
         vu94B3+U3ZGYfYcsi0r/nMS/uY6yVgi0fBROfpv2w3XBoAxO55bxlxP7dLcLUdfuVJRn
         c6lqN0IGq+zIkVnxo9zjc9GS0i/ubW728yXZXLjJNZHFlOcYjPgrjTUo+oM49kJaQv/K
         WkucAzOZp8ktjGfvNuCQBtbnLzsLYfwaeYugzZlr5JHh3Khu5AZQmlgtLePxhaxCZktd
         Z8tS4IH9dTwfA1mMqSGrnqcVfl+xppXCHoPdryJqhC93yEZR0o/WF4oudaI4LDXp4RqT
         nDOQ==
X-Forwarded-Encrypted: i=1; AL+hErHe0klux9w7AtnFvb4xuIDnO6SqkmwnmXGoCGeKa2C4TunYxyJ0QCgdndn+94DhGmk8K/CqSUMxcw==@kvack.org
X-Gm-Message-State: AB4q+uFSnq3q+ZzVECXJZ3RH2E5x0lejMCsEBeENOsj9quHaN26xOzA4
	9QdrOAbmmDEVW7L1r7/NOtOGYHCPDLK1paSLx2XsKPMcvnysftn/R8F5
X-Gm-Gg: AZFdTZd68pBIDds90kYnJLW0KGK6B7izHLVnw65+E7DnC0cnVsMf8lCWnSxzs32UXXD
	NI4o+US/tTYzltC6iEtN849UBnIYm3FBCiTVdMt8LVYDQQUvSuhVU1LrqPUDuJxhqgHWF9pyp6N
	Znv2qGrXsLVfaU4m11amD8hCxDt6ftc0NpkzEal9r0/LD77wt7RIhYz6gDJQikorblclj8meFnV
	XRIYUQIgtwsE9wb4rBaYXgusr1+kNWx9k3lax3RDNrQdFFOVIeeCmNCDkkfbTwTMrnBBm1+A0n7
	bx90wwBf0n65fIBKtO69Gy1DoZCkHfT9uJyvh9nTK3idmkH7iX/GkcZV5jwxJb1LDZOj88Ftmrm
	G/bhqFpvYH+2VR3DhKIhYUCxwZd9+nPqoxw5PBXjokt6ZH7xJ/pJNZ5eTEmFbFJHMbR0kDJcz0K
	JF5XZvj6VqlEIxfDT7v0m6Sb2Umgu/PU1qJVHHbZF1ZF0ko+Y6G80mSQVceaf+LkLYRXKBPUMgP
	r9h93a7zFSp5RoeXVzblYFX38AAqm+mY6jgiZegxYc05Zg89YW3mStwdGZGK5A1F1MjxE480n1k
	yVw7WO67hfEyJIjB+HN/bbGtySMwxwLEhBQdchkk1w/OI1iNwuBgucEgMKlD7WUgGsi9bxYbkjQ
	duUPC
X-Received: by 2002:adf:e013:0:10b0:4e2:b53c:87b9 with SMTP id ffacd0b85a97d-4eff7c29f96mr5889236f8f.25.1797963608725;
        Tue, 22 Dec 2026 10:20:08 -0800 (PST)
Received: from pumpkin (host-92-21-235-9.as13285.net. [92.21.235.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13f133095sm71752f8f.14.2026.12.22.10.20.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:20:08 -0800 (PST)
Date: Tue, 22 Dec 2026 18:20:07 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Liam R. Howlett (Google)" <liam@infradead.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 maple-tree@lists.infradead.org, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 01/45] tools/testing/shared: take the word size from the
 compiler
Message-ID: <20261222182007.3998be66@pumpkin>
In-Reply-To: <20261222031645.121343-2-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
	<20261222031645.121343-2-liam@infradead.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Stat-Signature: fu3sr6otjby5s4nsskdozzmjnt3d61z3
X-Rspam-User:
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_2 autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 7B4591A0004
X-Rspamd-Server: rspam01
X-HE-Tag: 1797963610-120239
X-HE-Meta: U2FsdGVkX1/3nkC0qrUnLzrjJPnQnq0fJ5i1uHUkETr+4gFZihZ6caTSHc3ljQSf9Qn/GysgvePZdugH5QjQBYGP88M7JUAOnymAki+DY2R3REKVWJhsP6WF+m3Oi7Zoxe/ZQ7mRWhXHfEMa4xpe6S2uYs87Qza1R+TWOJhk70Bu2W57aOMbAYfi2+4Di1lm3H3+rmV2P2YXLuku19rAwstIrQnfypmScIffsa1n9WT36zAWWxlUcycxJC9yE+0oTy8cLhgLyEX5+II4iFhsKBLkbbHrKv5MTnzc0t6ZCNJNMsoXDxTbAqWV5Fr4bh0j2rmc2nyZe+FDo+KDXVFtABAOGkmKapibkjoYDjMsCf8xTs9EXjp2wU3ypw+XJikUdX0SNxkWyiCMVODcDnLSJWLRkIpZuFsoS2kEDdPqFM3E6VzgTaL5gn6IqB+B4N770z11LLCHuw0aoMR0ualmJFlfk9cbvo6KHyrsJrKJmF04KcyLKJCFAyXqy72WYmVqPKIBlK7Jq+5z15UiWxSodYAB6/AI1RrQuU2X+El+AJP8GVFnPTzo/4b5aCkzNzuyoY8vqJtFUubNGiez/qMXioyQAsxMkVEsP+UasAKlUutAQx9Sw9IprEArDp6WZVA8BgH0jFLp/Sdae1CLa1mqRCfiLSd+wxVYIAZ00qTA+4wWnD/aBaIZNvaTUAx4l0XPPxkswv8yOzcqfKKt/w43bkyIgDwYbVPyGkknFsg69dc7LbYC7QgGbgq2o5+ekLcg/fHWkiGR5ci7+2+laXtonMIxfp4g6Wg8HDZ1mMvmpdZOO1LJeX1prL3w8d+BArQIXknG/qsrB6LNOIUga7I8cxVvctIcugwmyEy/omACsqhzXggsqtXXILAmaC8eyslDZLySxIIVtpiybwEJ9OlCWte9HELudFGJDOlM2EbRwcWNg0ZADFTlitigVWCCDdnjtLnVyUHmFMcmbi6wAQS
 uiruA2vF
 5mtGUHgiDHsdYOo2NdsWenJA3nnV5abT+1rlW9V4FN2UbMGdF6FPYW6efCsoa+dgF+/sDuW6EaCvBzdeS5cbUxPfqEigNma9Bw8u8As0gshmILUiJTuoq/6HqG6yh5cS33+ytkGwwxx9pddjBjOesxrtQZ6MgQ9q8wGWjaRsJY3fvN4E5VkP1JuUjjYFLo2ATwEXmRiB2tc8Iwo8sBxGy3u9qsErWj2XTkAmwjp4vhC4sv0QSdU5deqIMXJdiCPB7Fk25xc6RSmiUbQuzsBCFRFbLEBjmdVmw88K9StU6o/Y2MEMPpTWzu7oL7YAy2rqGbTGL5LPNPz+CT8ncYts8jp6fZw7EmW0sJQ9qbKpYt8N2Vswtztni6nRV44BpXOt208u6/+ULkjCIQAGuy8k2wR3n8xDrE9DcGQUK/ylNuxKoOTgvob2VKorpZ7kVgoWBVyeN6ZLpZ4mlnV1dtjgk7rH+ng/nC9WRCqjt9EbytMd5GB8l1D4+T+79P+nyuHhBuYQQ2i2kUiQhsW0hnROSvB0NEe/pfwRXK3wnEoM32620+tBPTgOpx+au+7yWsiUfa1Ymw871ABP8j3aadeziv0GrnsUgmqfDQ2cNaZ8cEnoiXW5qZPsGfKXP/qcSKRqYVBNCeFd+YCjp2TZXw9/L5bauh6j1AOYvwqqEug94nyJqbTeaVmpX8p+6Gd+CmMHJu84i9YwMt4Z/lgo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026 22:15:53 -0500
"Liam R. Howlett (Google)" <liam@infradead.org> wrote:

> The harness defines CONFIG_64BIT or CONFIG_32BIT from LONG_BIT, which
> shared.mk reads from getconf when it is not set.  Where getconf is
> missing, the generated header says CONFIG_BIT and nothing selects a word
> size, so a 64-bit build takes the 32-bit slot counts with 8-byte pointers
> and every maple node comes out larger than 256 bytes.  The kernel test
> robot built the vma tests this way.
> 
> Ask the compiler instead: __SIZEOF_LONG__ is what the objects are built
> with, and it already follows -m32 for BUILD=32.  Stop with an error when
> the word size still cannot be determined.
> 
> Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
> ---
>  tools/testing/shared/shared.mk | 7 ++++++-
>  1 file changed, 6 insertions(+), 1 deletion(-)
> 
> diff --git a/tools/testing/shared/shared.mk b/tools/testing/shared/shared.mk
> index 5bcdf26c8a9d5..4d3c530617856 100644
> --- a/tools/testing/shared/shared.mk
> +++ b/tools/testing/shared/shared.mk
> @@ -34,7 +34,12 @@ LONG_BIT := 32
>  endif
>  
>  ifndef LONG_BIT
> -LONG_BIT := $(shell getconf LONG_BIT)
> +LONG_BIT := $(shell $(CC) $(CFLAGS) -dM -E - </dev/null | \
> +		awk '/__SIZEOF_LONG__/ { print $$3 * 8 }')
> +endif
> +
> +ifeq ($(filter 32 64,$(LONG_BIT)),)
> +$(error cannot determine the word size; set LONG_BIT=32 or LONG_BIT=64)
>  endif

Why not just:
LONG_BIT := $(shell echo __LONG_WIDTH__ | $(CC) $(CFLAGS) -E -P -)
ifeq ($(LONG_BIT),__LONG_WIDTH__)
$(error ....)

Should be a lot faster - even without the awk.

David
>  
>  %.o: ../shared/%.c


