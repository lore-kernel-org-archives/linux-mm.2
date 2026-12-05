Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DF869606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 09:21:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ceg7iYMP
Received: by kanga.kvack.org (Postfix)
	id DFDD76B05B1; Sat,  5 Dec 2026 04:21:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DAE9C6B05B2; Sat,  5 Dec 2026 04:21:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C9D3A6B05B3; Sat,  5 Dec 2026 04:21:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A7E976B05B1
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:21:08 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 39D93402FC
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 09:21:08 +0000 (UTC)
X-FDA: 85509385416.16.150959C
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	by imf08.hostedemail.com (Postfix) with ESMTP id 4781816000D
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 09:21:06 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ceg7iYMP;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf08.hostedemail.com: domain of daspreetam4@gmail.com designates 209.85.128.177 as permitted sender) smtp.mailfrom=daspreetam4@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796462466;
	b=MkZYv8VUVdxeZpXCVxl7kaJ6akZmc+Gslge6HESWpb8amYmD28NLj55X9lnWTV0v9H0GYG
	vammZ8vZI4sNUFQBuJw4Z2JfmLRxbvvosR292c7oN2bjtF3BXMa7qL3IVEQGbKBTAY4KZb
	19fay5zV81xy5e58BOM9mYT36XmrNLk=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796462466;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ekqhzAeumk29NE9ZisWRYXreoH6OUWLUfSoYZN0BJ5o=;
	b=LSw9ELv8wMU3DegCSJXD35uHjhrnD685/K9Du70r5rBpT+xpPKwZpTb0RT73GZ1C8GrJ2r
	w/IiEu8h/7qNYpsw0ulTOl2kC+hBazpMsa3lvt8Yuxdv9XzVjycIMK3s8qU/lpFK0qtG2G
	/SXP8d/C4/XcNvECvz+s3+PiEYBpeLA=
ARC-Authentication-Results: i=2;
	imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ceg7iYMP;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf08.hostedemail.com: domain of daspreetam4@gmail.com designates 209.85.128.177 as permitted sender) smtp.mailfrom=daspreetam4@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b595601695so17534397b3.3
        for <linux-mm@kvack.org>; Sat, 05 Dec 2026 01:21:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796462465; cv=none;
        d=google.com; s=arc-20260327;
        b=On68I8x2rD3Rz4sDdBDHGWDWK6kwzAM9oLMD3PNwV4jgMLcRyIiYpeiHdxmiKBFYSK
         kR7WtpENrh6chtYz2N2zTxd12vwL7fmCgGN6Em/JHta1MdoMzrF7BFpZYUKAneNhHZ+4
         Fg1Tf7cTzyA/0P/kXA9kJbtcyRL+l1PX6AIywjAhCZfhPn6PNAeObV0cfXcKVg9H5deI
         TIr7p/q4YP2MR1B/8TE5Yacms2k0grQBXK1KhpqCCiCXmPSiMXLtdDKlKLpNo5E7cXsM
         U73PiUajNF4yZzyf6jKXCg5196oqWCR1RKZHuchdKiN/8yokzceXCC8TEMiVbZnSoRLQ
         MCug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ekqhzAeumk29NE9ZisWRYXreoH6OUWLUfSoYZN0BJ5o=;
        fh=xihPWYLKDAbFxNFUPUcrPihjZ7u68jb54Ct2wWTZYc4=;
        b=hdA4rTBVl1H9++5uWnvcGza+74z67w71DOg0nzbSmw9PeDcj8zt/QQYqSqeI9Q1nia
         XtP9BMav0V6mDbK1vkgZpdatrhpY8vWJ2unS0Sxj6zZkotV6sgSgy9AqvPme9iMi6G8Q
         299oML6TTZhCS/27sDeWDuiQtrPBR1KjwLZh1onu0HW3jRtLM9WdMMyGMS7tr86u0Mnx
         8FZhXVFo80mHUV0vDnSowYf9v7ug8zlzgOO2csQa1yzWRupUAtMi3c9LfXpZaoRpp5zB
         kgaVph6YRYYePKBpgT3duYDcMOlEXg/zFwUEH5jI853gqfxQrkHWBlMc0GNZ0EsRHtp0
         84UQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796462465; x=1797067265; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ekqhzAeumk29NE9ZisWRYXreoH6OUWLUfSoYZN0BJ5o=;
        b=ceg7iYMPcFLGxgNjFxH1gXfe67soA3nZ2mAymoLxw39bLB0ECp2FyTdD6Ue8aoxvC1
         oTmtdGt4ccE576GpwY3bmM73ftRUotRKbr5/f7WAYJJJhOmYZktdmS1/3o6LqyKamEug
         t+fapDYm/FTNWLp7/+Os2MJUmoKsoynnxQ6ZaX7pPvaMG6cGMI8ZRKou+uOydQagH1aV
         8UmYhHz5i6aCT+/Zf2x5yGBrGvGicA8VLxMoLAOcDt3knn3WrjVmCBvbtm7xw22ej288
         NU4Ktoq7kA5mQco12Yq3NQfZ0LA2PI/9zvnZpdSL30c4q0N0/HTWnJk5UCisokBK2bYV
         RJmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796462465; x=1797067265;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ekqhzAeumk29NE9ZisWRYXreoH6OUWLUfSoYZN0BJ5o=;
        b=MY6ifF3qYX3e2xJtUSUIbBqHs5PF3oD56pUGOCpahASD82LYQPe11rWFual/a0HgZ2
         gC58bYMrBeQs2XvE8kZaQDVqpzmMwDsfsoFUZslYdVZal2m1857X/4NCHIvy6YchC5H0
         bbR/+M7NnmOx+FAJX9N3p+POLBfgNLHM9hw83gjXKb+qUKRPQAZyHRbq54EZ5E2QeF1b
         TyJj/kDjm//yJnH5WVJsb77Ryq4uuz4QU3HpsnShehj6tLErdlPldaiXU7aZsWWrqqRD
         Ja92irtF46AQOIDm/xNHFycb6nwr7twwObSZd6Y6jh2ckaT+Ql5q8PpY/Rd0Fz0S58IZ
         x0Pw==
X-Forwarded-Encrypted: i=1; AL+hErE12Q6DaQbCguA2kEzSrBrWZddWAabVpah70LJm2nhvxz/dV6ESe2D3wtSoy1XNQ3+9gNzpR1pgGw==@kvack.org
X-Gm-Message-State: AB4q+uHZhxF04Lmb1dpzY1Hld3bUvUT3lzJ9AYMpcK+kkawDulX9BJH/
	wlJIqOkw+CokcLM7cX/cmVAgBzeWfIw5S33pBY0yCmUUNZzU2/sEBsxXs+fHG3wZgSwv4K4bMXp
	2QUXrc9OjB1TEqWlZdV9wMDGKnN14Vy+5xGBfZaY=
X-Gm-Gg: AZFdTZcXsGGtsHYMVAHlJTrBZWRSO5OZvqZnAYagVh3JjVDkVt9NKAnBkSYlUQit5lT
	LYyDSDB8lA7P/P9XqhWHy0WA4tzipdIMGa0sO6ay/5wKyVcqrYc6ZHks9TTtM2QUUtbNEOu2ImV
	qpteCxZBs564+L7Ql6N0jE02NmTuFszuao2YN1uP/Fb7UWGGKn9UdXLw7k+v9Ra1vX4MCTBaNYe
	nJpl8lFGycescNZNMCSjED4hsMAkZj2JTdsKYOUGFKvc9+jZWmkfiGKgYhgMOaIejv1ksWHdBrg
	ddci/sIYZ7tgUspICqxWPbLkRYak77VyXZgd90qgNMIBkY+dKQaAqrl+mSsm1j9wHrT/BZmeYxN
	GzRHJyeZxpHK+I+jo8ffQYN+NvyeqgTnPf0MmjXJDZ3xlhW7wLPFoGvMmzIS94tAAZPa5cGMdhm
	J6ICUoHISH2reBnetnlXxU/C4Ytaw=
X-Received: by 2002:a05:690c:a96:b0:8b3:5f18:7f81 with SMTP id
 00721157ae682-8b660ddbfb0mr16515077b3.65.1796462465269; Sat, 05 Dec 2026
 01:21:05 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204222623.50735-1-daspreetam4@gmail.com> <CAKEwX=NnvDFiLr+EDKiuTUTCC5T3G02aoSue-Kiq9tNFkiB1wg@mail.gmail.com>
In-Reply-To: <CAKEwX=NnvDFiLr+EDKiuTUTCC5T3G02aoSue-Kiq9tNFkiB1wg@mail.gmail.com>
From: Preetam Sundar Das <daspreetam4@gmail.com>
Date: Sat, 5 Dec 2026 14:50:54 +0530
X-Gm-Features: Aa3M54ri4OyxWozi7dWHhFhzPle5r0tbq1ek9cB-8ynbyh8OXNnTNdfE8p56KD8
Message-ID: <CAJK7woNkDo4pXJ-iau0-AZacB40hiw_4TrBBai8hYV7=v2hmOg@mail.gmail.com>
Subject: Re: [PATCH] selftests/cachestat: test unaligned and zero-length ranges
To: Nhat Pham <nphamcs@gmail.com>
Cc: hannes@cmpxchg.org, shuah@kernel.org, linux-mm@kvack.org, 
	linux-kselftest@vger.kernel.org
Content-Type: multipart/alternative; boundary="0000000000001841520661df8311"
X-Stat-Signature: zmcq56m8zd7zm35p355iei18gyfdhu74
X-Rspam-User:
X-Spam-Status: No, score=0.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 4781816000D
X-Rspamd-Server: rspam01
X-HE-Tag: 1796462466-946029
X-HE-Meta: U2FsdGVkX18c+/3VmNU7z+eufgXRqSI9o2+U/POKDSn2SPU5iKGunb4vd4Rebmrk2EAhrIKF/WIdSiHdTTyTrDO1rADHcQ5W1FQDw268BhlTpTInSBY1Q9UC21ii3+l5utwqhgDoQHoBdHEbHr8cKm1ZU6URAoeC4i53LaZtOCcQPX16uBNTRkxlp3oFmaf8dfyAYwR9+InJEJyBt9ut2BpYcFhkPbF5XncbhtVHUgmKybb92tnh38VG5g0E6vJEZH+vLy+4UBfK8r4uzJhfMA/kt5yMSZcuJiqNiREFbOvONSyEAu4CLbTlKN9pZUc30HhJHw4BrNTIeizeGasSi1G9JnNCztu9+Qwuqo3sp7zs/9DFCTV5QLiEjpBQSWQ2ElG6jagUaY5wW9N4DO2E+eXvbwhMALZluSQIDUm7tdu0Pe0Nc/mEJ3OhnGaTigJ+Ootv8XSCQiHbjHS5MaBhNnfCZug0MVsxA2C0RBv8vpB8zDGeVZYRoAvJmXWFBLdDnc+tvsj+KjVo1gbLBySkW5hOHQjF5aN7ffLrX2gvtB2klWWLdEobM7TKhTxZO4Kq7TiukVerDZU85428ci63054FLA7O0yUTvKxjSkSpbG05UENVPCTiEpqczlRbHRKeAFi68u5PKeVXUKPjPIBdNCKH4IzKy8NJxSuHBr/BKZdRDLOqSDzM9HPvW9elQQEBnISFHQWKpnkkgpbQysYCuH+JLZKcDEKmpP2ZbJlvayr352FjeoTDFyiHwxZfR5BlZIwroVWRMcmMRri2jREmJY3v9o5KLfNVVj2PD7cbPYtN4DN+u1y/VIqM7XekjUqxxDW3D6fMbPINeWHqitT9h2JkIIuLo3LKxc/nUTUcrSFcEw6D3j7J2oQiIzJ9UtUtjDZ/fIQCK5Nt0uXHw0yjwzdS9LMFE26B+D51ZUTiYg+KDsp8Lp/7PGVUjiqiD4LU/AxIsmQUAPlaA+BGs6n
 ii7EjABu
 f71TxooEGQqvvv1jwk50t1Dw8r/a7jIZOMjnVmj5qUZkAJlsBvFi2LuhnsYrKIIfXEmxu8QMC1MLg7HF1j6LQkMmtMC2VrGVsFzY/OsehH9Oko1G34jvsP2VGpJtdNapFgg+L8sn0MlhdDMLFY1s+W/XdQa9uQPSVPFd8oQR8S56eLOP/AbQsx88unXFUjDsXmEYeve+PCBtIw1TVkQtErZL/C0RAeN558nnS1GE+R+SSlrRrOmRjVA2rvw9rq3Yd3py7LJSvhIP0kwEw5AxHOagKN7Y1zZ7g425eLrkc6dqrrHw6Gtc+Y18exL4ASHuLfS8JwqFKwPSxXfn15whREkQWJclb8sLQ2zYyGq/5dTretDZ1B/dPZcr1fZbgCILiPPWjf9G8uOlAclFUuIbXYvWUZtUA+NmyagLw2Be/xaBBvGcPX1c2mYYe0gvm5gB9xwhBm9LQ1HfKdFnY11YPmsZghglT3zJKGRnLtWntOeMFKvcEr0D2KhoHvtlmv1Tx/+GOUBpW3q6au3kcaVoOCPFiM6EYIcPzc6p7meUGO6h8sfgBswZ6btDWu1pYd9lRx1SnLdz4NZDn6JzcM8RT21ZTUyt20zOCi3Fjl4h+zBh/RUVqwo9Z0+d0yAaH/N8TPCni67zuYns8JAJojXr1VeJUXuM7Ic+j5JC4nugK9KsQr7cgfIDoImcnorkM5iMbzMnmYEazHp+hPJT2gsJs00XRj7eO0G+ai7lP
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000001841520661df8311
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks for the reply. Let me elaborate.

The patch adds coverage for the following boundary cases:

*First test: Unaligned range* =E2=80=93 Queries a two-byte range spanning a=
 page
boundary and verifies that both pages are accounted for.

*Second test: Zero-length range* =E2=80=93 The cachestat API explicitly def=
ines len
=3D=3D 0 as querying from off to the end of the file. Here, we verify that
querying from the beginning of page 1 to EOF in a four-page file accounts
for the remaining three pages.

*Permission handling* =E2=80=93 The existing device-file tests treated all
cachestat() errors as failures, including EPERM caused by permission checks
on certain devices. This change allows expected EPERM responses for
selected device cases (the last two entries) while continuing to fail on
other unexpected syscall errors. The regular-file tests still treat EPERM
as a failure.

--0000000000001841520661df8311
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><p><span>Thanks for the reply. Let me elaborate.</span></p=
><p><span>The patch adds coverage for the following boundary cases:</span><=
/p><p><strong><span>First test: Unaligned range</span></strong><span> =E2=
=80=93 Queries a two-byte range spanning a page boundary and verifies that =
both pages are accounted for.</span></p><p><strong><span>Second test: Zero-=
length range</span></strong><span> =E2=80=93 The cachestat API explicitly d=
efines </span><code><span>len =3D=3D 0</span></code><span> as querying from=
 </span><code><span>off</span></code><span> to the end of the file. Here, w=
e verify that querying from the beginning of page 1 to EOF in a four-page f=
ile accounts for the remaining three pages.</span></p><p><strong><span>Perm=
ission handling</span></strong><span> =E2=80=93 The existing device-file te=
sts treated all </span><code><span>cachestat()</span></code><span> errors a=
s failures, including </span><code><span>EPERM</span></code><span> caused b=
y permission checks on certain devices. This change allows expected </span>=
<code><span>EPERM</span></code><span> responses for selected device cases (=
the last two entries) while continuing to fail on other unexpected syscall =
errors. The regular-file tests still treat </span><code><span>EPERM</span><=
/code><span> as a failure.</span></p><br></div>

--0000000000001841520661df8311--

