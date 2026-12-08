Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 80F9F606A32F
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 02:54:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nXbGArcj
Received: by kanga.kvack.org (Postfix)
	id 6B68E6B05CC; Mon,  7 Dec 2026 21:54:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 68E096B05CD; Mon,  7 Dec 2026 21:54:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5556F6B05CE; Mon,  7 Dec 2026 21:54:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 28FBE6B05CC
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:54:11 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 04D8FA899D
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:54:09 +0000 (UTC)
X-FDA: 85519296660.28.DA17965
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	by imf25.hostedemail.com (Postfix) with ESMTP id E173BA000A
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:54:07 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=nXbGArcj;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf25.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.219.53 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796698448;
	b=AHvCmcEU7rc395+CIPlaeFB0C6G9+HxFnRvO3fYjAMFlShaPyzJPymoRTAmN9o6YYMVuy+
	CXJ8fD1zi0ZWAs5wwsnGSR/gZnKuE+6HW5IXjjvPjA0I8fD1WtwKsM0vrrgU0iXC9POoSR
	daet0p855xZ/MStPLbkj9cgKBiNXlQw=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796698448;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=28+CRzBMAXsboSwnTYGdBea7WhM693zLDsV1qViUaeo=;
	b=X64mYI79SiGXE/K9C2HyX/os2c+Nf0EzhiCAlF6hzKXAGCgYG5SC5GCzuFKJgDVooeouDA
	LyF7Yc95JbyVxmLcZHgZNp8+F5FDltev6HEVxecIdUwVd5RuRdL6dJ+aD0NZzyMels3lRs
	kd+RleinrNBsDa3TwqjRafCWhwun86U=
ARC-Authentication-Results: i=2;
	imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=nXbGArcj;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf25.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.219.53 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-92125687442so44813606d6.2
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 18:54:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796698447; cv=none;
        d=google.com; s=arc-20260327;
        b=eGIeGIToNqVjX9pXWGpycHb8wp0/EdAvHf6IOVy5JKM59jJN0B93HR0gBrdXugwo0x
         6RHkciBd2qY+nTKxLtJeEZA8drJpypWw7ThQM5hVrMgl768lK9q9yFeMK/24WcHO4/oo
         Nr/sKVM9Fx980ZMkCDiaayzH4MuWUpiE967RGdldyhhI/yQnCuP1QARlekTrhGQZJV7x
         PiAXwK2m1GQWMevNVC+ezZWMvpkoYUj3sZz2ElzYDdAcR3ULjHnsQTfpiSSglOqdxmir
         trOcTB/Y7BAllTFT+wMrTOoPnK13DpQ2E/lh9frR8W+4u42K5Nf5Is/T8D08dsCkTGhx
         +gNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=28+CRzBMAXsboSwnTYGdBea7WhM693zLDsV1qViUaeo=;
        fh=LbheLnq8Cdqjzu31QA8tXvS42d/C8Hs35iOLmJvXpnA=;
        b=C/hbcs7cC+MWkUoZUU+/YLbvsoWIQ/6uuN9QZMfa00i1fTv2SN2kfYx+mJ7exvTUVW
         95zKv3KY71XM3xVc9rPWRiGyNcg83IogUCSD6KadytEvXhanoYyf/4HUnulqyAh4GMVB
         68NFZDeL0tasSyhun3Gk4nDjui16pdxT/0Cr+mlaBKWJcnCwEXkV4APqzMIxhO4UjYOC
         v+nC6hLL7lBzOwfZCe4CG83PUR4BbWIvPcgL/za4mLbCSZxUFFAXyW3ocE/FEgl1YQl9
         cTRvC+u7ITfQPyIaWmtkrPpSTJNagB6K42N0T2/h+1IRIYaeQUb823XDgtDkZg2ukIn1
         gXOw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698447; x=1797303247; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=28+CRzBMAXsboSwnTYGdBea7WhM693zLDsV1qViUaeo=;
        b=nXbGArcjL5zGmf+/lCk0S34L1XKpVXeAiMNzT1psVcWCOayHuayq5Xfb0jnseYZId9
         zbBOq7JcqEwsBGm5Z+ph1bDHqXZQK0jyQ/q9SdCArJsHjnqZUqIbhfDeoZOnlc/9egWG
         /YQqOlH1OmtM01EgT5QrXQ347djVXtbYo3HnxZXicw+ncMRmxeBkp5VUQG2I02Ll7XaS
         A8GsJZNHsHwGPkUentx9XFAcDIW7273Fh0MGm8SzoaQQJl64CH7zwnXas0VLR87Y7Bq6
         HZFHp8raykAu5DCAFXemJLd5I3u2kfnJ2uuH72p4OKXSrEw0MEhR+EyMcoJmypdUGadC
         bHvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698447; x=1797303247;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=28+CRzBMAXsboSwnTYGdBea7WhM693zLDsV1qViUaeo=;
        b=TpoOhUyUwC5UB4A3Pxk+inZvbGzspij9LfagGcyFwunpzUkayB/u2v22n0pgUfKjsf
         EcupQ/DFsSSdWuZJPNm4ODz3z6QPqSaFOMuQdGTX1zJvZ8fOm2wZQwF5rg0K5b4bTnOn
         HHWF6vwhE4Hu5NjgcM4Nhght/PkgeG6zd+g+pBOml5WlMDg/B+Nw90oLuh+4gFuKGRY+
         608OxRmTnSRZV5ZH47tH00Up2AuPCBgin3c//72dnfFO3wS/1ZIycp8n5+z1nyuIM51e
         SXMhMOfApEUlnpBQwitHCew4OEUQ6ACCFxEQSF06yQ8M7nSWY8Ph8smBWcfY2Gzu9waW
         l7Aw==
X-Forwarded-Encrypted: i=1; AL+hErGrVCA7CkDLtwzr6MDBTb8jiOxAhm9J8ooF+Tr1l6Ds+HROPkBtVgrsOSgkJKgnUVIyCY78OBGmBQ==@kvack.org
X-Gm-Message-State: AB4q+uGr5W3q3G9dczUYH78pAo+NE+GmrJNHSFd1aIIpWULR6Ac0XAC8
	kJS6gogAVomLsq9r9MXCD94H4teecOWZLOCN6/p1gAf4GiEmcZiebmcZ4EqPImklkJpt2CUBiTu
	k7+7vtbDlIUwVR8y+WznZ0mpRcujhjXg=
X-Gm-Gg: AZFdTZdVoyKexChNFT91jzGptrSSo1frdRYLBQpDB7wRATWMLY1nau349ns9VWqZTvu
	7Z8JYXyUlFxH9GEI90SKCYB4yYrw0wPf/xfER8TBmfhxKZTvLw0I9NK4yBaN8PwlGxlAxUDzXU8
	E2elA/S9KeP8I+HfU43epK0Dp2fMqQxOkVHEgUQNN5PVm1zLuZwdFRQ+BC8ThTzcseNNrD5IQCZ
	g+w9poVUJUl0OE/arL7W1x8VvNaU1HvXv91nG/VKvbvXSqOA7CuD4byFiIU1jO9R8umB0wjKoqA
	AEOxzOsWAlsK2M/gxQlrtmF7fhZMTy7lN9ro6I8Pr2X92z01tv9/IuWrHexyFl9KkR9kRHJbe9O
	CJ0GViiR3s/M9RK3D4hZkRnumMXP8DwJDgZH63A==
X-Received: by 2002:a05:6214:8512:10b0:921:fbb9:9290 with SMTP id
 6a1803df08f44-921fbb99f4dmr76372786d6.57.1796698446896; Mon, 07 Dec 2026
 18:54:06 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 7 Dec 2026 18:54:05 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 7 Dec 2026 18:53:51 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 7 Dec 2026 18:53:20 -0800
From: lianux.mm@gmail.com
In-Reply-To: <20261202084826.2131931-1-youngjun.park@lge.com>
References: <20261202084826.2131931-1-youngjun.park@lge.com>
Date: Mon, 7 Dec 2026 18:54:05 -0800
X-Gm-Features: Aa3M54rqOBLsp7VOv42A7T8V7QD2cwpE2S6xKaMjMrvsC4ptCda3iE1VZy-CTqY
Message-ID: <CAD1ZK4bcNz72oWxpOTp46iNUY-e2c_hjLkBzjDTXtWtTUPkEqw@mail.gmail.com>
Subject: Re: [PATCH v12 0/3] mm/swap: swap tier phase 1: priority as tier,
 per-cgroup via debugfs
To: Youngjun Park <youngjun.park@lge.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	Johannes Weiner <hannes@cmpxchg.org>, Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Yosry Ahmed <yosry.ahmed@linux.dev>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: x6cpny8fndcif16m5t8pcmfmnwf67edw
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: E173BA000A
X-HE-Tag: 1796698447-436270
X-HE-Meta: U2FsdGVkX19Y+dpmIBAvU7IKV3vSFrEY2TixjxOw3HQJHgMlDSpB6FlkvkL+0FquYNocSu84r34zkE0BYxTdI8LtxTA0lY6X0ng8YRPYo00qF2++BWeIIMAxYD0sdDlxEVR6vKUFXCsRuL5pkHQXy23lX7BtVB++8BUuHe4mZvQ+hMwaQ3ATnvEOdZx9MqnZJ+Y/zjO6duTr6kVrqmKXOFZjFUSjHBtGQ9we3DGcs2rbxMv5XlJTXpkVvdXiDGUuvN87gq/MVpzNIsDKdeLxdFHlqTBq1heh/EtHmxibfc/7QDG4Oh6B0kYURP+5E8hhoqwyDkfAHMQ+EaXpiYN2izwNkf0T30dxEGyuDxZFyEkYLT1/h9LLLmwFoyTcYVivcvWIMHYPMeqbxmikbpLdHF6ADvp3CV4RU3vaE+othVhP5i6tcVnsbJOcjN/A1kJv+HOWrnTeBptSvFenau1mZeY5WywdL6a8a/Ks9aQSu6InoSVuKF53s+5GR9je2xYKM0qAnRafrLMCD39ssntloLONKdpcR1ZtZwExtVJqJ6hjjtHjLQz7LcMMQgpYmQyiAU9HLXXdI6HPpTljKSy++QOv0VzsW9ZIe3lN2BAd76O4zDBY4hg9yp/20ysvKycgsZ1CH/aeDMFH7Nbb1bQERo+9xHBit3ob3IelAxTS9HJmaH3e/SwiDzeUscyQ9EjT9jRJW8gJ2NB5Qb/nBmSsGOwbUwsbOYPXVUEe72Mnsd3ON0xU+GGB+ZQ0aImDe6zx8kcfIHW9ux7vpZ3/69AZuyVZzAHwnYrLVP6mzrfxMXIAn+y43gMdDc0LDKH0a2kaHg6RAzMtM4fQUfiu0QHdGnRHf6v7ACUpJAURxkFNGP1PF1LgNxif62O9FH24kwqwV/FrUZbOgA85SjNAbHm5aAbsnay+/SFLG+o4moPejBZ+PKpRpygiNMDs3p7FhpXcfDV6o+CMgUzvxHNIajQ
 7KkhVyA4
 HHVOnkQLAmOCJIcDcKBs/FgdcNcRcFR0RTpfUOnEpU1Sfs/fmTikKTMro+Ji0E97JESzxo7fBzQ1JGwPdWfzUl6zqa9kXjW1N3Fpcrka2ub2aqQQ2TB97TUfrlxdh+tBk7uHDxKv3B4wEfqXcBN579sVEzLsnOjBbU1WJl2CaQzM+eoageeHsVxPjIHdmh90pklcYlnZ8wABPQI6huyClIgYKnzfkKetZLlGbP5aIGCKHBQL5/0g9KrsTyBr3NsJzGjFDzPa6ysmNo++2NVOe9yIoA4mzvl9Je7+xXZ2ifnnUkGnBhLN+MxpmQ9zkx8r8A3cXbUAHKUXhtJ4Y6x6EZfAiEVhM3p+wyfb7/dyDgx0i+sZR3eUWZ+o6EgJskkesGeYUMTkM7WlRXMC3KyezLZWN/TAtEDAdVXSfXsI2q+gevBHmqICkwvY1Lzff+ef40eAtXP/JQwrZpWJTI7eg/iy3GGP+kB7vikYZyWgGhL4nOaQb+s+/hh37ieHRA+P20Hvj2+Nm7wkIzuDRQWlKIxRkym0MEVrdjP7jfuJsPxUoLcrCXJosSxWc2jHhJEboddf404hnO8uwnIsn/G0aCnb849qa3sciQQOA6Y4Yac3RiJ6sa/LBZJ/PoMlUiG9QCSPnpUeNQNIufJee8ok1I0fu5KwovTw25yQMt2d3ImiH1Xt5oLedqRCJpC9ZKnY+Bvvcptuion/Jfsh1bFi0lzCu1g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Youngjun,

On Wed, Dec 02, 2026 at 05:48:23PM +0900, Youngjun Park wrote:
> The swap queue of the per-priority allocation series [6] is such a
> per-priority group. I think that concept could become the swap tier, if
> the discussion goes that way. Kairui, Chris, Lian, what do you think?

I like the idea of treating devices at the same priority as one swap
tier.

Chris has put together an initial array implementation. I'll follow up
with him soon and rework the queue for v6. Chris, Kairui, I'd like to
hear your thoughts on how the two series fit together.

> Whichever lands first, I can rebase on the other.

That works for me. I'll follow your revisions and help with the rebase
whichever series lands first.

Thanks,
Lian

