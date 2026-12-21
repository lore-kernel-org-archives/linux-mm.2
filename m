Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3BBCA606A336
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 10:26:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oP516xpr
Received: by kanga.kvack.org (Postfix)
	id 4B9316B05B1; Mon, 21 Dec 2026 05:26:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 46A046B05B2; Mon, 21 Dec 2026 05:26:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 358B36B05B3; Mon, 21 Dec 2026 05:26:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id F3A6B6B05B1
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 05:26:11 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 745991A104D
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 10:26:11 +0000 (UTC)
X-FDA: 85567610142.29.BEEC046
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	by imf27.hostedemail.com (Postfix) with ESMTP id 7C23C40003
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 10:26:09 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=oP516xpr;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf27.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.221.54 as permitted sender) smtp.mailfrom=nphamcs@gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797848769;
	b=aTwQriePbY4ZybHYkRz5sGubBpTNCuGNGzL8oKMC9M/H6vPXvx5erV6ZZTMZ5abI4iD02k
	hZN2XCD2WR51Ia2+MkUdLlX98E12ZTNiKcqLAefmupJaTU+E1AchFwTwWJwFr9BQ5HPamb
	tveuwc/Jd6kvN1Nu3b3J2mxYMQCkp1g=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797848769;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=P9E7URYR/XBlywOIW3EolyYS/Nb2ckMa7fgL/9JNI30=;
	b=kBsJghFZy48WRCYYrfscNX1zlhcq8ZzoxiNIK7CTE5JzUdGF0HhMV11Jp9SPJd8cRWusPO
	M3iqG7K4PnoApeyQrNlIaWItxf+BAhQ7olHFj/i1tbtb6iPlpo7iXKx4TNrJTfHJuf31F1
	VusLD/7cu7e9LoOA3N8VxS6vLXDGRe4=
ARC-Authentication-Results: i=2;
	imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=oP516xpr;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf27.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.221.54 as permitted sender) smtp.mailfrom=nphamcs@gmail.com
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4efce145bd7so508176f8f.1
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 02:26:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797848768; cv=none;
        d=google.com; s=arc-20260327;
        b=Pjeq9MHw18/cJf6/baRBJdg0f/0N3YxlwLpeO3rOiMDnVJA5u4Cl2cVKlUFjdnIZpn
         FziMRkV1DhOSpIq4KEUVJq2DVp7sgtyAfpfhhyeUTefGQwfWe7J6jHFxdsvDs1sSOCFv
         y0y2ukpO3K7B2nNN5jHvKztyg5NyM0rC7wqAYJJsDG41DTxs5uKrdOXcvRL2kw6tX8oS
         svFYgU01ykB+S66W3/aUHH6s/PJoD9zUKNTTrHdlZ1wuiV3Q7VCcdfY2STaXcc4L0Cst
         8elfS1DXNvbHgdu0wcsf+2nZTX9XRTNaHqifYmM/JGxfrb2KU0Ali9LhFhXnZj37bF7J
         ueDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=P9E7URYR/XBlywOIW3EolyYS/Nb2ckMa7fgL/9JNI30=;
        fh=HlBlw8MnpFwWAeiolxG3RjtobqUTv64qcLyvUDO4Lo4=;
        b=GHJT1DteAsXOhS9iod3BU1V8qwGXYdoIk6nYODFKpt9KBwgsC7vKDGCThklGX5lhJs
         D9ACBj+m8HFkzgcnC8AmNaGp0W0x7Xd1b8vYfH0qXjcweyG6muh9ilE1OUpLVY/Z6+AD
         l0hlbi+CWsPHuZlS4s47Mn82YoM7Opc5xe6eR/DfD4udGmpwTbTavbi4eeYHgP7ggR8L
         baCVdlyQQihiAMfKUXmNI40PvYCMiDoKrDngWJ/wKAJIGGwyVCGVr1vVWOCkVj3U9CiX
         67LYI/DvHqk6gszdTMmjZBFktQLMzlqrHD1AFgLz3mof3W2og37gHS29Ts+D+PcHzbOw
         U6UA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797848768; x=1798453568; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=P9E7URYR/XBlywOIW3EolyYS/Nb2ckMa7fgL/9JNI30=;
        b=oP516xprKnhARglXd+/B3ZEqXipQHUAwCdJZwKFV/EjBECSL/GGHdn2yLda3+wJ9hu
         GVIud9sdTQeETtmxUxEkADCQ1c+/2x7yd1DwYzDlflr9D6mjJ0Z3ByZvE0HSjCgJ+cIt
         T7qp/5MHrRs93LoBXTCNT3JX4NAUm2fTu/O7PJONfUN3mLdASyHsruXIOFR85uxHeMeO
         V9JJYJH532pmvdqTcAuJoXibQGqEzepAjczy81gc9s7SKFd8edpZhfcz+Rv0wjoRmcJZ
         TacQTfVV8mkwonVEaHF4MbqO41vP6QmOy9piKpi2NjEq/UTTlN8+2CZeSkuLCXqoszHm
         l/Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848768; x=1798453568;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P9E7URYR/XBlywOIW3EolyYS/Nb2ckMa7fgL/9JNI30=;
        b=2FggGimpOGjYQL3SAvDOsNtvfXcuRYHsQOp3xiU6KSrsNoY8wMFIJyzQRruiJ84DJL
         OKtGOv1r9YXJg+Ro7mGrTuzCYuatK40doJbZpu5tbV/f/+US/CUESh2Br7AODCfvuBZP
         rdUIbwLn9mgIrvEI/CX++Ez41Q/2zcwloeqDlgMmslRz/cj6BoYdT2Kf4/hZPVa0h3IH
         +SC8yKWIcJxn/U+Pv//JGyDHMh0xDfdBSFKAvZr3tFXwdzvxHn2xIQ4kV8lH0by2a7SA
         5x+ZlI47EhXqcUDcVZal7ML1j9RXmikwFpRQXb0j4xvyFBNRMwKJ50o/eaQY553o3oEy
         i5Lg==
X-Forwarded-Encrypted: i=1; AL+hErFlPrnhjxDbkKZ95Exn/pyhROloSl9yhF2s4uNH/qfRaUnrAx7cfz+bB6k2sdT6rPImdBM02APflw==@kvack.org
X-Gm-Message-State: AB4q+uHWzCSB0G28chIN5vsDJSf9FQcCHPx0nKa7njtFDWSf95pOJNRz
	896O/9Fwzpmt91YngMZnmKuk0exEpumalI3RiZ6/CfoJd1LQtwKryH0WzJpFosrHoKY2a1xFfNW
	lwvNL0xc8xslpEs+DLKOmcfbHuc/BAqQ=
X-Gm-Gg: AZFdTZcxAv2BKxahW5xb2IonTlUFSwIb2VTyBIS1m+K2Kwzw5dj0fnW0mHeWwBo3ZTS
	FzBJGG2+BW0qUBgbUhhxvVcvh7Q9e2lEoAZ/Rz6DJzb+JC+StxcAI9OpkduDIk1Gyqacg8VA2Ad
	mckIE6EULrv+4lk0CdsqKhO/oPCrFCYQudBIcc0bY6PewH9KwAEcvRP9DuDfw+N8SxnRNOs3a3Q
	5QZRv5ztcFmM6tLwoZF95KU4i3En04CdJbs5w+yo8XDnwZPSyMg26uC83Vm7Uv7YWQeq5HzWFVf
	625XPBY53MjFI3bSWLU20Ok+v6u3w5/VYe/EZtAgED5Bc/3iI+5rZUaV8h4hZNyrmzCp509v0Rm
	gDiYihDSQoCY6cPeWEWA3rjMz0iX0QbyY7UOtUQBGmEwcbNwvf93VyzkvXvxcLeY2P/UiXlMWTb
	cF1PR2meutrKAxm/LSphD5F1rwI1sAVeCYftMU8SQF1ZnhDq+3s7suTUBT2nBncskZLWAV0q4rb
	v/msV4V2c1UmvKYGvUXIcUNn3l+8Ksy3GPs
X-Received: by 2002:a05:6000:2285:b0:4ef:da21:c0fe with SMTP id
 ffacd0b85a97d-4efda21ca4emr3271963f8f.13.1797848767709; Mon, 21 Dec 2026
 02:26:07 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261220064108.9457-1-wujianyue000@gmail.com>
In-Reply-To: <20261220064108.9457-1-wujianyue000@gmail.com>
From: Nhat Pham <nphamcs@gmail.com>
Date: Mon, 21 Dec 2026 17:25:56 +0700
X-Gm-Features: Aa3M54rTTUpQRDZC--ftzz_YbWsqWsRAxqcFve-FwwcSSp9PlChnPv-3SniuwC4
Message-ID: <CAKEwX=PH5zL_xVdgUtBZx2N2bbNCvtMv+yhxy9xvtEm-4f9RVQ@mail.gmail.com>
Subject: Re: [PATCH] mm/swap: skip swap areas without a block device for hibernation
To: Jianyue Wu <wujianyue000@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Chris Li <chrisl@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
	Youngjun Park <youngjun.park@lge.com>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Pavel Machek <pavel@kernel.org>, linux-mm@kvack.org, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: sf99c3zrp1d8dpduzmccgjh1bf6hc1dd
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 7C23C40003
X-Rspamd-Server: rspam07
X-HE-Tag: 1797848769-918383
X-HE-Meta: U2FsdGVkX18a177J7S0DMMUIgiPMcg4+rOD9KCjZC3x4KjQxxGb4H5ZPSYUy0KsbLNFymQziPx1zn6aECeMI1WCnHwEauN7ahNTSwE3qIYDaGKRMF5BPHOfierhuwNa3hKweX7QMLPR9vEsVZS6XoTBHYRiMTqp7YUu2lySdqO3Cn0H9SkLW9fsiBh6bImhz8YAvgIO7FGofq5plgjt8B3QB333OFRUR8vPfkfNmYw44d/lRQqjIt+bo9yymqUCIzfFmzrrFDRRe54wp+JBOkvH4Bp/uygBRdP0fB17gO/ptWSwxMbPgJouZhA1HNF/sw2mi6M9EeM5SfXH29eGb7q+P4olm5QzXuKTJJe2/v8+JVddwWk3XcMe+v6ZIDPpqxHnFtmF2O3e0SengnNWDgFbp9OgH8kHzxGry3l1xkTflYvXI7KFDWTw2+AzB7/UQElGmGeZnZ83z3rCxqH8AN0IfwJ+/7e/0PR9/lQOL77aObZkSYxI1NQIXHBXXkohU5t4Dm2uuMMAlBnRBKkQMK0yt/2U0nqHrnV8BypIABZ3HDUfj6JfqFe8/X1yC05Kah4MLZ4jSzZ0sL0WcXPrSDLgWX4bCC/nIZ9r4Dl3KSSvivUJIAPCgA9mjidtcJ+wC7RXf13W9HUpMa3ZH529SwKWmJkzatfl31HQ0MycOZPCnmRASUGek8FYWyAOtcOBg7r0Cb8+4j/LtbYZYXg3bjOpktuvAyBWByuHREAG37aBHs3nW+vicBKjXKPOphyZLZJ52YCRrBvu8qk4RYloxkeSG27qiZrmUhMrYVo8lwlqRzWK8rb236NLZgc7Noc7G0Mfr1We8R1AR1rIHl97JHzwu2SS1MmXK54QpEo5G+jgmxpzuehf9T9HuAaTZhP0aI6SL2GwxwG3wfcwxSspfV1A27P9kLs0Pbn+ip2nXqR+XW5zNFs42k++GT3Wl3ZzJdtxj0AyPG/fHdjeeSef
 uzYKSjLD
 oAYKPDPAG9JPjHDTJgEcowAPC9yfN0BRGNWuloz8diESFlBTELEezXxDvc9zP3NKw+81fwhSxWE7a1+GduJzLUh3tyB5NVt/ms5oinG0mk9wjSz9gXpwna7OnSU/Al63mg7Oauu73518V19F6jHj78XJ12l5dh6vb/GBna0I6Zup7Xit720sufBxsdHPtod+nyGcADBu4OPBlSrsmFwKPmAwJcWHQdz/1+oGKWROvhGn9ezRksJ4ZRFOqFgpRsu9TTOiOvS9xiD5NnwbnK50cjY40JcaBUivlc1jBSfSQ28Rk/KzvuBQJSFAk7dI9ekS5qgBQ4xdBDF6MX8R43FV7wY8arCMepkxBnxY/vwVuX3wPQJLZrzmQ3CK1RqiDOijN+INyiGMDHC26EgHCwR6BHcgzVNTMymqxqia23k1BGDywILewhG+ofSZA6gmLTVMKk2otB/euUzYwPm4AisytVndMcdk+wh5V+uKgSjU0zXMbhhxc5sp7S36RUSofufu5g0dfOKoAQpDT9r7dbBOhdcRhYKXtfUIt/snM92axhbWzqPYoRbGAmw1Hlvg5oSyLfLLQmQo5mXC5b1bTdhw7G1AS+IEp0PactTdXZ1grAm7UA14NG0ivSnH2EYvAYtBo/Fqlx10s4z/8xcEMcLbnKE2BkUHSRZdf/BhP
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 20, 2026 at 1:41=E2=80=AFPM Jianyue Wu <wujianyue000@gmail.com>=
 wrote:
>
> Attempting to hibernate a system with an active swapfile on a network
> filesystem (such as NFS or SMB) crashes the kernel with a NULL pointer
> dereference.
>
> Network-backed swapfiles have no underlying block device, so
> claim_swapfile() leaves sis->bdev as NULL. Both find_first_swap() and
> __find_hibernation_swap_type() dereference sis->bdev->bd_dev for every
> SWP_WRITEOK swap area. With an active NFSv4 swapfile on an unpatched
> kernel, automatic hibernation crashes in find_first_swap() and
> SNAPSHOT_SET_SWAP_AREA crashes in __find_hibernation_swap_type() when
> the NFS swapfile precedes a valid block swap device:
>
>   BUG: kernel NULL pointer dereference, address: 0000000000000034
>   RIP: 0010:find_first_swap+0x64/0x80
>
>   BUG: kernel NULL pointer dereference, address: 0000000000000034
>   RIP: 0010:__find_hibernation_swap_type.part.0+0x2e/0x70
>
> Skip active swap areas with sis->bdev =3D=3D NULL in both lookup helpers.
> Regular swapfiles on block-backed filesystems remain eligible because
> their sis->bdev is non-NULL.
>
> Verified with an in-kernel loopback NFSv4 swapfile:
> - NFS swapfile only: automatic test_resume returns -ENODEV without oops.
> - NFS swapfile before /dev/vda: SNAPSHOT_SET_SWAP_AREA succeeds on
>   /dev/vda, and automatic test_resume skips the NFS swapfile and complete=
s
>   snapshot write and restore on /dev/vda.
>
> Fixes: 21bd900572f3 ("mm: split swap_type_of")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jianyue Wu <wujianyue000@gmail.com>

Reviewed-by: Nhat Pham <nphamcs@gmail.com>

