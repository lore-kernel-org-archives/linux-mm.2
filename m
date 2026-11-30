Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 18665606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 04:02:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JTA2CoP5
Received: by kanga.kvack.org (Postfix)
	id 04AC76B05B6; Sun, 29 Nov 2026 23:02:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F3CF06B05B7; Sun, 29 Nov 2026 23:02:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E04C46B05B8; Sun, 29 Nov 2026 23:02:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id B3BB96B05B6
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 23:02:38 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 69A11120986
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 04:02:37 +0000 (UTC)
X-FDA: 85490438754.07.6AC3840
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	by imf05.hostedemail.com (Postfix) with ESMTP id 749D2100004
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 04:02:35 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=JTA2CoP5;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf05.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 209.85.208.182 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796011355;
	b=oYzmG/bxPZQY2T7pt4B/ziTSTmvGqcT84MQWDShVViIuDSB48Ml2y6M7ANNYe7cGubHnwd
	DPAmO+zYTS+Q13dboC8O++/2YjrylKn5taElRRhhy6NfrOEarzmCSwpvF8ONrQlEpJs+hR
	5O3byhzCBXJ1rdjoKlGKZQZOzjOZXyk=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796011355;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=K1PyUFDqQkWb8lwb4LV/P+fdLeZg40BPGIwqXQy7xR0=;
	b=WXKWxQMg8QZvxtX1S7qkXjgF5SCo2VloM47fQm4E+SP2okkGWZRfxqSG7Ub4kKVaM/woJR
	eryHC2RIqMUM15YjRLA86RguHJIBSYqiFC9/9NCSCt2NFyTQCYXgnxADHs8dafa6StVIMz
	rQqLnyJ5yH8izvBiQzkdicHcm5wc2AA=
ARC-Authentication-Results: i=2;
	imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=JTA2CoP5;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf05.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 209.85.208.182 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3ae7d1ce1bfso83217621fa.1
        for <linux-mm@kvack.org>; Sun, 29 Nov 2026 20:02:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796011353; cv=none;
        d=google.com; s=arc-20260327;
        b=jw4lfp3sRaZif1ryJs0nvJ5sXOGvkeL3q6+wHr31+7DitGcKIXnQq77m39VZgKdJZb
         HGA1kGrs3EcG+KQO9fvT6HKbjxJ6ihVGK1R+RjBNL9HWKrvr1ijFJlrYY3FwonSkEjCO
         Jn8lPzEhR5TyhuI9VTUVglUsSTLVgFQ7hGvPEXpHaZk+RAnDbAAULcJ6KTCtR6CiFwSm
         ui148cmHpCylyX+NnQTwLKyZYrr27Rpi2LV4+76J4m2wMV008tZvg0s+QRUpB7X2h9En
         W7p0rWzahQtb7HOr91GsKdATgLGeu8VCemnOg/7QdbLny4MadYRi4q68hoIap8zUDwb3
         /k2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=K1PyUFDqQkWb8lwb4LV/P+fdLeZg40BPGIwqXQy7xR0=;
        fh=fM5MVWb2P8fPFrMk4qmMkEUS7R8cBTfW5VhOaTPRtQc=;
        b=Kv2gdbu4SMPjokEGNgD6u9ag4G7QVlmDr2+2mhZSj5KqaTn+pta04jmIFZKP59Zpgw
         u6rRbzpZybEQE+RDd4X26IJ/Ht8XYYqwVQMfmDmUQew87TdTct3yImC4pOqEZCjFEruE
         5GOzZusqa0FQ9cZ4TvnAttfFvW5RaiYO964NN2jHOWWHwIY9QYT1e55NYMbcuSMoSQ8n
         Zrf38bZDjrg78pMC0b6YHjrzEjgXh3SkSol45u2UF/X2wRKTM8S7CeXXb1iyLFmYEZOg
         PciSdnxuT0FoNi5l9KUcsqPz3X8s1Zn+05Ebh8nUgc4iMKS7taoWthY9lXQOEauIhYyu
         xLsA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796011353; x=1796616153; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=K1PyUFDqQkWb8lwb4LV/P+fdLeZg40BPGIwqXQy7xR0=;
        b=JTA2CoP5HvTqmbUXAHvYt3f0nw2rbzbt9of5vTmfIOVqfttBfdeKVTskZdKFha9gDS
         BHyYQSDyiNnZVgfgEj9UUSctCLSsFO5YNCn3XiX0tGpXHft35sr2xYsA5C96j4wc9q/A
         FDszHJheRHrW+mXC6N33aeewVnoPyVkD0NIXojIj7UM9nd/qXM0bH3AQfJI4LChj8Vsv
         w/2a+bonCG/9LhFMln0zpGyXec7h3B2UrLF2NDPxZZJIV6dpOJTNbVlMlIPVVD6UH9kc
         cy5GOdrsafYPlOtkQC3EQMFrh0YHJQhfcPe7H0r4qCBj0A2Twz5j3oKJvdjM/FmWuL81
         ehZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796011353; x=1796616153;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K1PyUFDqQkWb8lwb4LV/P+fdLeZg40BPGIwqXQy7xR0=;
        b=TFwQHkrxwtgMknIsnj/2MjtBzlSm8wlZ5g662ThtvThO//eRvcf+FOWMDBWaUUYjCr
         aF6Kdsv+98TJ0hTKJme5FU2qlG1Xi0oWn/Zt619KKtkpbbHkGzSO1JOPSYLAVWMV0WF5
         TG6JKG6f/5S/EN+RmUNBaZzrZulHSaupnnfVvwFWJCTjiHH21oqw5WTahv4bbwYVlPY+
         0IZvPJ8NjzHp5UEqQsCCwGHdfRJ8O60ioBb2s97vNwVPbjkFfuHUhvfFavA8MnFk4I6/
         PB7xQdUIjljQwgVJv7g7Mhrc1ZLA1eOBw2ZKMoQz0afKWNcgpqVxQp33pz4I4NdO4PII
         DOQQ==
X-Forwarded-Encrypted: i=1; AL+hErFalksE3OVEVMOtobIxr5pM4i3aBQYsW0ZwmOKnnXvrbKZrPcc1BdhwiWUbuclmAh/u2TMybR1aMg==@kvack.org
X-Gm-Message-State: APuU4Z8RFytT6Mu9gJmhEfsTk3pCr+OSetSwHVMxjOsAalg9Ew7F/Rem
	m7XCBC93C2L0cM7ndvjKpTxolnZO2s9Sv7xpUxRUv8Qy948YDRagjoUmVw4zwCuDTpn/GIIU07S
	BORz8sWJ9vmoaZSVLLNdSHuqNb9NJVTM=
X-Gm-Gg: AZFdTZdneZzRcdzAEWMl47IPy1G8c6uvRv9iDzOF+rC0U1zIkrqcjf14lLeZjiSkrjt
	0MTMf31uSPEUWB2to0AjVgq9svSxh+s8h/WcT0IlpH8hv+JZLXZtlNyc8fh8DQxk8QFw45eu8MR
	aZU7rv8bFPIgCffjZdYpwNiYHwkyKBNyrue0De3TLB2uXhs5Rnm/5JmvPKFuyQtS3zcX+UpX99s
	xKFOInoP9Kg5CIeof1WyQ9Xl0UKil1wr7ruEF8xTwoD15Uj1bRcBi8hQSOE0p3tekGo/NMeIGSc
	vw/HTnVtxZ1uXMt3eKU0X7T4mpPuTgVAaeRPlnXwXTAcHyvFvCA0s9yb9fihffm71dnVuzV84OM
	zAvtwSAQvvGZmXBQQux4ppv8+wg6xHot1ZaGdhTvee2KMxkULrhWIZgorkQ==
X-Received: by 2002:a05:6512:224a:b0:5bf:a287:dabd with SMTP id
 2adb3069b0e04-5c1bc801218mr9570308e87.36.1796011353178; Sun, 29 Nov 2026
 20:02:33 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261106072412.7909-1-kanchanapsridhar2026@gmail.com>
 <20261106072412.7909-4-kanchanapsridhar2026@gmail.com> <sashiko-outbox-202709@kernel.org>
 <CACpmpodxjJ3ZQt4xOsWfWQNjgMtPzKx0oGMy+mJTU1wxVWdMUw@mail.gmail.com>
 <awQCFZSSng2LLGnX@gondor.apana.org.au> <CACpmpocCqenTNv62dGoeSLP2zs-AXJYhXM-tj2cytm4zQTj1cA@mail.gmail.com>
 <awafBxDtUoIQW9iR@gondor.apana.org.au> <CACpmpocWW7pWGYiF==DupmZDB0-jETu32C3-9NYY8nssKcDm-g@mail.gmail.com>
 <awfGfqMK8FfrMNvz@gondor.apana.org.au> <CACpmpod012iO48=dMSKOBXACwYVgiWw4A+2pjARG1qYSz=7ZJA@mail.gmail.com>
 <awzjOAKZ1-6w4Hdk@gondor.apana.org.au>
In-Reply-To: <awzjOAKZ1-6w4Hdk@gondor.apana.org.au>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Sun, 29 Nov 2026 20:02:20 -0800
X-Gm-Features: Aa3M54qHUGDMPm6fFnNy3-MFpd_yf9d8MemkPrO2GhjZbMxR_XMMrfD5heJLjqc
Message-ID: <CACpmpoe7MWgaJS1KVFqxAS_xOD+cY0XY6Dz8dEmZGCQ6kw6p6g@mail.gmail.com>
Subject: Re: [PATCH v3 3/8] crypto: acomp - Add trivial segmentation wrapper.
To: Herbert Xu <herbert@gondor.apana.org.au>
Cc: sashiko-reviews@lists.linux.dev, hannes@cmpxchg.org, yosry@kernel.org, 
	nphamcs@gmail.com, chengming.zhou@linux.dev, akpm@linux-foundation.org, 
	linux-mm@kvack.org, davem@davemloft.net, linux-crypto@vger.kernel.org, 
	rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: 749D2100004
X-Stat-Signature: o6gyxzc6tab18xqtmyphktswxpwci6os
X-Rspam-User:
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam04
X-HE-Tag: 1796011355-9593
X-HE-Meta: U2FsdGVkX1/or46JzqGvABYHPiUKzCGtR2PzPqYa0ZSpPqvYbLhCzeamcZitt7Hl82mY0kNY5CeonKlunvYlMxWMUJidC1aSW8pe6Q1NPHqxd7moSxSOtWL8joSbxdOkN4aL0q7QZ0BttW/aVsgwv1qI6KCtVNmeKOz/sKVdcccOwtr70HegJYW+rvC+3pBu13lzCa6Qmtn2KtCvbiU/TW5UikHNRr/xzSOjfVj8bkSEyznWTD+4ufiRJMzuVt0Vr1/XNU4C1OSfUqqWaIGuAHulirq/aZN27Wse/+hsJQVDmQRujSYoxB/+6oinpj/FfGW3eVxLDCRQ7etTE9ZgLbpzrzCSBzi2KqYKTeJjqUwsZZ+XlbkyVE73nLLwA7EbTcWnRyrEY/p5hn5f50yzUMNdq3ekL89xit3gYD2l0hg38g7jxn+7GnbJGWPSgrtAG1ua+cDEejzlNjOy63EiB0NDYawAiVCV1e1jpFM0asE7FrWKcmCxxFEEhH9ItiWqT0tPRFRoiWLyIeQrL2f+ulaezhQH2xDWaP/BdEzOAavGVd68FYZip/cVnYwpJSmnMB8VMH8FcKarsToc2A9CuaUBY7BBk0l6hK0PKYlcA6p7f69/gO9HqJ0vhtbiMPYOPW0KVd2iP8LyAg5LNLsYrAHDizQItfBl/EwK+Z7UEM6T2EBDPNqSzIWCo8pAKtTMlvxrlBvEwWt3Hi/GcX03j1Pe2XsRDPG8whJ0aY4bv6K74Q3/B69XOTo0jk4xMCwDgORc0RzPaMZY/UuYI7nPJrVgMUw0r5WxjxLHgGmKqvwbilUAiCDQycTaGagQZ/HTO7BQr3dg29cTpwPSjXITrkp/+Dmx679zwwx/iNroDSnH0xg4NyXaBSqYk+QbDyi0MchlKYIJm5sZVmmU//J4yW2AilzH/eoTAtn8ma6jrArOfw6yzWQCJ8AJ3aSfqYeaJb0wj9sV2GADfP3nRq0
 93R5MNQi
 f47BeTao5ZSk6PXQ8vx4nTSzGN0nUDwUXIlzDl/JGt2sRuXAQPiUG6DbprpuBeBL5sLtwkHsai9jCKivh6/1viayudW09q3C53pmSe7LBp/0WE3viiilzob2XO/plFEef+35i5Ufr64Pvcd918BoEEvq7FjUQqCJfY9hI7pA/22RzjvaGafj1UPgQSjDEfOsOpHURf783irTDPOTdYXZFtCefL8C1L4h2SxsAcRociHrYuvOnuP93wBHUAfwr3Tk7TZmcLiRkZDg8SsHnkR7mOd6edO2PfeqttfR4p6SJNQyrzFWLJeCT8JEM5J/yrzQmYFGJXoEIOVywPHNmUmhhtlqyvmPCO/UD10UAe9KoiYHgGof5VOAZraCyJXyA1WTsfztc++YLADpK4TOAygDbt8fR/a8FEFc/8PiAzIj//VVSd1xL4Iy3bf46aH1itML8LMjWwyVfIz/RBKj94Lh4nyTDKWfkn+CW911daZDj0a9AzRsxjGWGrgcgX2iQfUVDykbOqrqe5xak5T1V58tELu25xwRq6xJgRLqUMoAqxELQXNpbJ+Rgt5rvVtISLonm94Ben5J9C/5rQzuBnBQLaCRTdEqAJY/lcP2tAgs6piy89ncP2PuQ5wbi/Auwz/hNkNenJ3S1EtpZ9Ng=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 29, 2026 at 6:45=E2=80=AFPM Herbert Xu <herbert@gondor.apana.or=
g.au> wrote:
>
> On Sat, Nov 28, 2026 at 12:41:17PM -0800, Kanchana P. Sridhar wrote:
> >
> > > Also how about moving these API guards into the top-level compression
> > > and decompression functions instead of in the shared path.
> >
> > That is a good question. I think it is a matter of balancing between
> > code complexity of the top-level compress/decompress API, and
> > encapsulating some of that complexity in acomp_do_req_chain(). Would
> > it be Ok to address this after the patch-series is merged?
>
> I think we should do it in the patch rather than as a follow-on
> because the same problem will affect the driver-side too.
>
> Either the driver will have to do its own check or it will run
> into the same issue if someone decides to call it with an illegal
> combination like virtual dst + unit_size !=3D 0.

Sure, this makes sense. I will add this in v5.

Thanks,
Kanchana

>
> Thanks,
> --
> Email: Herbert Xu <herbert@gondor.apana.org.au>
> Home Page: http://gondor.apana.org.au/~herbert/
> PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt

