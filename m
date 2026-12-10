Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BCC0E606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 00:07:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Esi686tF
Received: by kanga.kvack.org (Postfix)
	id BF4CA6B05C0; Wed,  9 Dec 2026 19:06:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B7EFB6B05C3; Wed,  9 Dec 2026 19:06:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A1FB36B05C5; Wed,  9 Dec 2026 19:06:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 2AE356B05C0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:06:59 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 95655A0616
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 00:06:58 +0000 (UTC)
X-FDA: 85526132916.21.7D98259
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	by imf13.hostedemail.com (Postfix) with ESMTP id A4DD820004
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 00:06:56 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Esi686tF;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf13.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.221.50 as permitted sender) smtp.mailfrom=nphamcs@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796861216;
	b=LJf43cSL6QEcNN4ydCIOdEfHCIrrLhRCmNWtlUJcPZwWzrFQ2ELLLy5b7vzKfqHJ+3om57
	Je8VL8gJfsc0fxrDUzpUwL/QHZq3Kmv8TMe4eu/SIXZasgUpgR0T/DEPLlgb/reCia6e7n
	/sKM7y9XDhU4sqHppEaTkcgnclMHbTs=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796861216;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nJcyUsOR6Z18dLOqanp245Lnds9OXKNLpza+ZhAX+SU=;
	b=MTZoUZ0NUo2PA8CScTVvCDK8xz1CA/XFJuZllJDLBLwDw7Mv8+6VSWlekoytgYbc22JpfD
	HcZU4D8x4qrqLDWuLQVQvYKAvzMKX50XhBI6V+9y5q8dpNb4kYzbf36nXikSTc8221RAWL
	c+mCq5oIDeuvQXA/FAUSM7VUyPUwiAs=
ARC-Authentication-Results: i=2;
	imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Esi686tF;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf13.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.221.50 as permitted sender) smtp.mailfrom=nphamcs@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so51743f8f.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 16:06:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796861215; cv=none;
        d=google.com; s=arc-20260327;
        b=PcovOF2e9x/u7t+xHWIXVhXCb07ImqCMpvJM/k6maw5x5cPV57i4NUzHxvkUZuzGmn
         UT0wNaa5rsXfX5ca9/Sg5dseESzP8ZVpdi9XxXU9UUHoHqs9RWItzM/ZyQE42W0WYJEL
         duugiPb2XswgX6JnXtUCk1POLm1PvdlGrApEPZ2v5jyfFqSY7UFp8IE1zBGXFb53XguK
         xo1y0qEDgSjUrfTsmCWCBwtZjMNwLL24rOg2kRvQ6qseHNYdi55CO3yysgGYvGUB8R4s
         QfzGrs+CnHiUHt1XmlvCHZzc4afd5x9jjYuXUWBdc5pjSPB2o2Xwemulv9aeZn9j2Srx
         w6Aw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nJcyUsOR6Z18dLOqanp245Lnds9OXKNLpza+ZhAX+SU=;
        fh=pfHhl5vogjS3qR9yx27bA7elKDvn+0MOjRSHo0cFpb4=;
        b=LQ3LMPe8Louod7W6rFAApUtop4lRkQUi73go+iSv84JR1zfXDkFRBmQITxhNWQxwuE
         dE1mXAj6whnzPfvTMbzfjqT0Z1c5vCtpIzu50at+DJ3H8vrhuvM3lMbVVWGPJxEsknSJ
         Aa6kziX4wt1yc/57TdpYNhlIzKYjS89+hSmeRJjUMbLyU2obz/8zmYicjJcK0ykIdXgX
         hJXt19ac9tGYT7A8uREvMb7jPPE6vbasaXTR0kRPsGGcpEG/qIGt61Rqr5OjMzd3FX2T
         xqVO3gdIYndsv5h/CiZC8RkYwP4acIac/rH62Je5lPsfG5vI3mZ0xawEOhEaa4xGN34+
         wj9A==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861215; x=1797466015; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nJcyUsOR6Z18dLOqanp245Lnds9OXKNLpza+ZhAX+SU=;
        b=Esi686tF2sn5gvuxFgrReUvGhVb0lvOGbnCVRQb2YZKEOj8w+lKtdX25sA3WjQkApi
         CjvpTA5UtYHCOEoNWrpPoXMQ6rNOTzyXHjz9r4niyOOCai7pu7STo8Vldj7Pt/v1zS6W
         9Nkptc/IZsrZwMhTVJPfv1z316vXqa52i0Kempo6wDjYEInzrWBmXG6JVLxvPHny54L7
         +ZK5Pow4Rvb9EEfW7mqahOtL+xD5pWrrNXY4FDBsP+LM+EXBn64JVU+Nxc4c4eBbC1zD
         Cbzv6SNO7ehIyJzzWHe8MKeyV/FrvSF9yHajYHZgWhEGHmUcXuFGchELUWDPuAI9/vJB
         KKgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861215; x=1797466015;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nJcyUsOR6Z18dLOqanp245Lnds9OXKNLpza+ZhAX+SU=;
        b=gy23IYnP9XQbECcoPcGFFdoF169Mfl+xe2OZ8X+g5LVLmbHBK0WHdi0Hz+RLtZM0LW
         zHG8UQEBEvZ+IYojrMW+dQ130gRoeOhX9K59jbE7enAZ4QBG7rs7WxpJ/8NiZ5M/xie1
         /dZK21Pek3bvzEXK+Bv0uezlqblstUN+UHYMKZng/oXD72vKL16b3F2IlLbnz8+z9ySR
         B6dmZZ6eADHfK/YDMlzWggNcoU/n3zhL+5h961mbRjY5nzQQC2b25PKMj/OsCrS6fho2
         znyZJnDLHqkHXKZdMMt4yhwX1POJs00eQlPqr0LOXpj3batGsmg2celbHkBxAdA45NIT
         Netg==
X-Forwarded-Encrypted: i=1; AL+hErFPOjrGpdEGQF7mswJnaTmhEOUJtj+QcftIcvsg07yZbKO6ICBdwDPlbCeKfD53tV3O8nm1yywfOQ==@kvack.org
X-Gm-Message-State: AB4q+uHY23G8g1e+B7SCmyOhntVoqSB323yMlx3tjAMFMEAwPSmbjDvc
	8feic+mWW2TakY32qRckspCiX1dHGUL+ko1bIOb9lL9i8hbZ4ZFMEGdOif6Q09ohx+TTP/TaHNo
	eZJ9PBXL9x7mBzkRg/5mvAc8Ii13PPSE=
X-Gm-Gg: AZFdTZeWecvLy5PhurcWjW921pH24rjqjDWZPCRAsEu4OuaUwz52LCYuba5OCAv2Fsc
	/kESjYrjXWZb7M29qgcWx3Vl1EIuGS+0Jcot8OaC9BuEtG2nEoo7ExEK0+4w7P7X0grvD/LWoSB
	tRz9Wf2nRI5GWfU3FHU0UjqYa/GgI4gZFFxU8PX6p4+fvWHDMJHxMo/H+VKDBllQziZ3BfkES+p
	jd6m1U/BLGgxLdK9+uR8vG3YfTxbZCY/BaDHYWJbN6GowXCndvUMpabgHHVAQm9oMfgFomA7PEl
	bCX/IHwHqSts26SuK5heENOPpfMeQm/5gcPs26hteVQtrqgtxF4j+TlAVIpHXBMREm/qG9tdQVt
	mbOA5Q+gJCw8Z7YCkDs/v4PchsZi1QmkbNjR3ea6/OqAP6U+CbOeZm10JyO9xcHgMK57woKE6pf
	brbNgBDzQcySDsQIu4hnChW9Wf8z9bRVK58ivtVQbyNuS1jyMDC3PG
X-Received: by 2002:a05:6000:454f:b0:491:45bc:d69a with SMTP id
 ffacd0b85a97d-4e049f8a463mr5011962f8f.44.1796861214793; Wed, 09 Dec 2026
 16:06:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209194716.661271-1-yosry@kernel.org>
In-Reply-To: <20261209194716.661271-1-yosry@kernel.org>
From: Nhat Pham <nphamcs@gmail.com>
Date: Thu, 10 Dec 2026 07:06:43 +0700
X-Gm-Features: Aa3M54o4iCWgm8-srSOKdlBJWD-Z1C754zszA7FyXCH9E055oaFFO3Dt7nZFL80
Message-ID: <CAKEwX=PTbwv=FKpK9PtWvez+YVnyeMN+xKyL9dxse4dQUx-ohA@mail.gmail.com>
Subject: Re: [PATCH] mm: zswap: avoid OOM kills during zswap writeback
To: Yosry Ahmed <yosry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	David Hildenbrand <david@kernel.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, Chris Mason <mason@kernel.org>, Alexandre Ghiti <alex@ghiti.fr>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: ibpssi3ykq7qohgbp4fun5hrkrnuc9j8
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: A4DD820004
X-HE-Tag: 1796861216-597625
X-HE-Meta: U2FsdGVkX19Ig4WyG6zISPpcEz4j9fdUM9tHVOPW76gbCu1SoH8sCraVIjnE77qujwSxGh+4WK+diB29M8IJQXqncw0c7mjYJq8gUhtBe8A03rFs81v6z/LPaQ00QwM6xUE5NPJcY8xmyVIrQs8BUhCQxQJ5nhKixNdYc9+rxgts07pP8LIH4rW8VO+HDNwpZbIHAA/JWXB77mJS9vgf6DxLADQ6AV+CG53rzIfFinZqS6xdLKGNoVg74y+xqUcpbpR17V3Un8T2yNWtX/E8cS1LVSHkZNyV0poRv2H2jVotG9YcpkViE6k70igX08weUFcXhyvp3yjnWZr+PiKQ9sIx7QsE3d1/7efRpEJ16C1AAPX2qg614l9aCLJmtVbSV83f1m1xInq+G6AjtIggQwn0IcQdDIN5wTjiN73YlX/IfLFpv2oJ0XZ4PM554aIVqHJJUVRWFIK/LC/d5P5RftDXsnNTZbtArDdZgxqTXTZ5/WrS0StVsefjLTkXFUr4VAlEjyRQ+Q5AeqTRQ5oFlrNge74SndP4ZP7AZ/kLjI7VcHjBvoePLcp6ruVXTmdm84nNpzkvQ7YjCjMEE60JTXpyrN0+7MD4A/ikOm7JxT7SgaXQ8Tv+k+/2KYCCrTSjRWbi7LAwW4QUBWU+VJeQqwq0XBhgXxePRXQuCwNv3qbhZYfjB8l5LZYbYUSfuswak+xoB9RkL9omWMxxghstypV6QI/ns2+a+RTysAJuLuCruaMa6e0sEcPaPoEWhTvfK6meQNtnGoCyq++DFJUx70G0hNfGZLQYOJzC+t2Pr0IHdDSHWzs+tNLwVFAVK3CVkxW/mn4Z1Y03qxKBD7j5nIIK/FHMdeACHecPxBsX29YWyvynQjtJv/W1mZ7wJ6ub8KuAKVb9D08Rx81/S/ppHAoqmRyoOauQAUfEnuZxBrilyvjS1erGHU5N9zPEZDrYkhA7KpeseyM8XyJneI+
 onAWBKqo
 rv5mGKL3r5ghoXHjOqzzBExq4gl2oTQizIWq/q0bgd5/27t5KL1Pcbk69zma7SRQhGOb1fNPpxLQlN8vtNiBL8tHQ+Vy+05Lq9WQRzu2bBMb8IAbPp+P+9/zDNm6bjWhvBtvzR9GCGHlMl1mehLx8sMuxgm8l+Odc8ujiPQtBYzpXbtpIHO3E5cvnfiQMSwwHdv6mXZrDfe5P8jhcdTowY7gF+pogYQbhP4GhEOEQa0y+SojDhC+N9HQX8EL+L0x9XWV7ZIusiGT4ZZetvyOJLEnVmw3GkaitDyUPCWsnG6MWUJTKWOB70U7s9khcTROXVurFGK8Y6RLnJ1qILYgj7CWhqthaHZS40LlVOCSYSK7uduabWNBaS40vxGLs9marXobzQ++2wZTeHliGf+wrWz9QNk4faY6OchZ5/z+2yuAJnKvMRVzIQRLe4f6V+lWNBJ/vTVDgLny/7yleubd9vZMCcahAy1G+JxWsCHK4oeYdTj0hp5uv5K6q8xWW4P/4mu/r/CPzS5LHqHKw3bsD0G1e6nr7ecc5U+niHtc05IJJBq6vRyuDtlpHSv9k2jCPS7Db6/TW+DNvCmLpUXA+N74IO//CR9spnGGNMpBCKZtynhr8BNwvJIYcOmBN1syZ6eTo9jNnw8doQrxOgQfChca3S9UTvvsKZUKS
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 2:47=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wrot=
e:

(+Alex, who did a lot of solid work on zswap shrinker these days).

>
> Zswap writeback allocates a folio in the swap cache, decompresses the
> previously stored page into it, and then writes it out to the backing
> swap device. The allocated folio is charged to the memory cgroup that
> the page was originally swapped out from.
>
> As the folio allocation uses GFP_KERNEL, the allocation can trigger the
> OOM killer if reclaim fails. This could lead to an idle cgroup getting
> an OOM kill somewhat randomly due to a task in a different cgroup
> invoking zswap writeback. This is possible in the limit-based writeback
> worker as well as non-reclaim shrinker paths like drop_caches, which
> unlike normal reclaim do not run with PF_MEMALLOC and therefore do not
> force the cgroup charge.
>
> Use __GFP_NORETRY | __GFP_NOWARN when allocating a folio in the
> writeback path, similar to readahead_gfp_mask(), to avoid invoking the
> OOM killer. To avoid the LRU walk hammering on memory cgroups that hit
> their limits, return LRU_STOP from shrink_memcg_cb() to stop the walk on
> -ENOMEM.
>
> zswap_writeback_entry() currently mistakenly returns -ENOMEM if a zswap
> entry was already invalidated, which would unnecessarily halt the LRU
> walk. Return -ENOENT instead.
>
> Fixes: 4c6355b25e8b ("mm: memcontrol: charge swapin pages on instantiatio=
n")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Suggested-by: Nhat Pham <nphamcs@gmail.com>
> Signed-off-by: Yosry Ahmed <yosry@kernel.org>

Mostly LGTM. I wonder though, if we should only change this kernel
flag for the background shrinker. The other zswap writeback mechanisms
already happen in PF_MEMALLOC context and would not get OOMs here?

(Might actually ended up being positive for performance, who knows -
just trying to reduce blast radius for safety's sake).

