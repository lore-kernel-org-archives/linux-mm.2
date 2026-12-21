Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6B25B606A335
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 09:30:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=acNu4Oxl
Received: by kanga.kvack.org (Postfix)
	id 418456B05B2; Mon, 21 Dec 2026 04:30:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3C8F76B05B3; Mon, 21 Dec 2026 04:30:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2B7636B05B4; Mon, 21 Dec 2026 04:30:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id F27716B05B2
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 04:30:22 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 8207281128
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 09:30:22 +0000 (UTC)
X-FDA: 85567469484.06.B132A63
Received: from mail-vk1-f171.google.com (mail-vk1-f171.google.com [209.85.221.171])
	by imf20.hostedemail.com (Postfix) with ESMTP id 933B31C0015
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 09:30:20 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=acNu4Oxl;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf20.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.221.171 as permitted sender) smtp.mailfrom=ryncsn@gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797845420;
	b=ThYUp/q3sVRdoAWv9BIrGrmi+kodkhmss4Gx5AgtA1P+UV8imW/BdjX37xDydcC6gqtyFb
	oXC7f8kgt6OdRovRR6SbtIADwUQcFaUiA8ASHBoWu8PR1d1BMKqxj+UVX2PQdHLVZeZdFH
	gL2LZk2FSU704FgaMLKT9QGKR9Laa+E=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797845420;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zxS+fqZuOmqXPzNRRda0fNOjWLYnzLZTLo29XcJDGw0=;
	b=LPhTIfbSG+n0JiSi3yzTx+gFtNGdKMxWrLCGB1fhiHRoBlKesZMMZpgB4VUA4ZsRh/2tK8
	eGQAFz2xI6lKNKnQzfuBNBZI2xxMR0ADC+Ld+AOefrcHY1B8hms8i0U8EVAESbn7vCmz/J
	tjNlYmqMVXidKr0zMTVwoeHzYtsyALk=
ARC-Authentication-Results: i=2;
	imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=acNu4Oxl;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf20.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.221.171 as permitted sender) smtp.mailfrom=ryncsn@gmail.com
Received: by mail-vk1-f171.google.com with SMTP id 71dfb90a1353d-5f03b268ea7so1106903e0c.1
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 01:30:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797845420; cv=none;
        d=google.com; s=arc-20260327;
        b=SodC1REjlp6W4Y08Y0X+vpHv9U3IcxmhSUcko8rv0hN7v8o2KENxxW6vK9XEwHUfpZ
         UqU+8q2W8ou9XLbK8EAjw3rFIOv7U3xg7sDDmvGwCN0FF61XiV554WYJNvoYLeibe62k
         +znMz9M4iYmbCOMovtFVfRH+RJwU/bXgb/5VjfE+k9t6lkNct8zUwur0gr0VY+PYjKNK
         iSppTwo15ymwaxx3ZJkPnF7U3rZT/ZZpRh2RwqKInnkoPrRT/wjv7F4V6A3iUGbwtAM7
         Wag2BwT1qT/08hXYqGn9tcGGIvsaN/9KScUv3Z7mwfGWU0PUF6s2XafJRnKlVbSrrwm3
         67mw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zxS+fqZuOmqXPzNRRda0fNOjWLYnzLZTLo29XcJDGw0=;
        fh=aoOVPEkZo/qkUlocU9W1ordJYUS4/OIlZrIsJsAAMWI=;
        b=QUw/TOGWehXA3GdJmkE7e4NcJKakAAcFKzCQ8oCP2237Kofm5yPaDclGMbXcbElDcV
         hRlqaOIQ1KMINEwStvXkRZooijKJwSGEoq+H6fH60POmlqu6EF68Tfe9EY5dQpfVtArx
         ZXTNfshlV7PNJGq4HP0HLddDDUYfNUAt/1B6CET+PCcmDCX4m+rtbJwabpjpR9cuRkgJ
         cMPOLEtcMaEerns/tB2hn0pn/t3jsMENS3aeqqxXiG9PpBfzG0XSbRcMs8D90howr9wc
         su7D2l3kSZKEI8Xmggl7JdhgfYw3ErgR8vRg4uQd+1V8XMLehoyymW5laPkR6RRa5gxz
         5HNg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797845420; x=1798450220; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zxS+fqZuOmqXPzNRRda0fNOjWLYnzLZTLo29XcJDGw0=;
        b=acNu4OxlOf+4ipJNe5Lc3TGqkC9t9ob779Hmu1bCa7Mkf7FYwTlffqFIFjD9exm4EU
         IQAYZYqtnP57N5LSRjGbIFmavsWGW2VH9+GwWoBAay16EATNV4c3+Da71aI6LjvHX9p+
         35/tAL9Spw0nFAZI+6Mi1yRtEN9Nau9QgqRxu8tMaQ1z0mcxvSxaEOKF6pgtgOQ3UVng
         IWgqk3JkskoFc20EnR8lloVBGHwvG0w8Sgw66LQxhOCZnAFEVh58oOIJqwuag61VI/4U
         RHqdR17cvTm3LBB0CIrsup4R60ZgKtMFesivGRHuX0s55rM9XihkUmFYieWYyhSoONGd
         KkrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845420; x=1798450220;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zxS+fqZuOmqXPzNRRda0fNOjWLYnzLZTLo29XcJDGw0=;
        b=wnd5zjLLyEU6zqBrP3LkohWHxD4bgv40X4UlQiry+m/gFPG9GAPhnunOE3PAJXj67D
         2YeTplfglcXtjU7WgvA7wGquiFB0JdcKiLDz2Rsytlg/0+AHIPyuKHJPw5TzbjF2eQL0
         2s24kaKPNfdm7k6OUtx40Scu8CRmMX053vczgaI33HOIRrzzfqMvNNJ2uOgHFOOiQntd
         n1heFt26Zn6raWrRWxB3MeJGa5l9lQ1qvHZmjpVOF3bP9i5j3lR/hLTCzIJ3ftrt2mY2
         +XXiy9wDCMlZMFTMtgXwp+mJ04SJtdx21g20rvKVxMc565p7dzKdR3kgaDxXEtUpmUFN
         JZ9Q==
X-Forwarded-Encrypted: i=1; AL+hErG4LNwA7WPoTURGl1GEGSeP1nvP7ThngXa3LWNO5qwPTLC6YToCY/nlZKnCLW7jSe1SJpfnGZUzCA==@kvack.org
X-Gm-Message-State: AB4q+uGxJKkN5aGMQn86fs0GIIuDcGFbqW63O3Iz+/6q5IsB3iS4opWM
	D/v4WABi6Tf6OKtnxdSxwrqpnf9RjO+XaYmti5nQTXlPY65zHDC4HS+17QAF3GMNu0SZR2FDCJc
	9gRqLx6bRV376OtvLoYAAQKURevViLBg=
X-Gm-Gg: AZFdTZckFdoGhwWRZoJ3Ubz6wd8zFwD+kz6ffZrBFrNGShvakNxqUkduLEezYzpbc9W
	Fo5NZfWTMBcjC8i038WMCXMAaHU9pTKuCsDLffR7TXUWM6CQ30jmh091L85YjXCbrBT4uDQ4GJ3
	FXUfid04cxYImwGZvxAJbmMA8YInPk8ucHQb9+f3G1RFpJXFeaH6flDD/oQrjFqXwSZYj6GROEs
	oKE/CMBg0bOBQs1ROBM2FbpLMg2khpn1G8wUWRjJRfPdUvSqj4flk9pWu+5Wk2qCNAKDHIdl1zO
	a5twgjzvvY8U/ASP6B6daGbMENL11Ump79Bzmvxj15ZIOu4SfsKvLnrL+S9fTJmVodV1mRDz9o0
	zf+2FqfVtfYswAEbdojtkjkCzurG0n6cnOJ6WqpiuneoI60ahOWkQHRUGJbej9MKUgYqgFvfOe2
	Gx1eprZYgxzwvQ2Q==
X-Received: by 2002:a05:6122:f1b:b0:5c9:66f7:2f23 with SMTP id
 71dfb90a1353d-5f1d886e3e5mr1765819e0c.2.1797845419682; Mon, 21 Dec 2026
 01:30:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAFb32_CnxpWywxFYmhH5BZqxx1CoYZ9XmJtDWqyyCm5TsN6dUg@mail.gmail.com>
 <179681450814.135692.1840946302951004101.b4-reply@b4> <179683307705.459353.15076767731974111661.b4-reply@b4>
 <CAFb32_DRLVQL-nfzvQjWfz+=5XSnvW2WmKM8LG4CKKVujUzAMw@mail.gmail.com>
 <179683654190.630058.17035695178112558014.b4-reply@b4> <CAFb32_Ax-zueaN69FuMF26KUnw2sJePDzXaCm1T2LgMP0SoOaA@mail.gmail.com>
In-Reply-To: <CAFb32_Ax-zueaN69FuMF26KUnw2sJePDzXaCm1T2LgMP0SoOaA@mail.gmail.com>
From: Kairui Song <ryncsn@gmail.com>
Date: Mon, 21 Dec 2026 17:29:43 +0800
X-Gm-Features: Aa3M54rg02E_Y53GoctyZEBw11ttgyZkvXA7ADfdJRmQpibGe500YVXwtXYxyTc
Message-ID: <CAMgjq7Aoe-OxozR0mcsHTACGgTxf+_FT-5obrXROg3rue4Ddug@mail.gmail.com>
Subject: Re: MGLRU: memory PSI misses swap-ins of repeatedly paged-out memory
To: Arijit Desai <arijit.desai@crusoe.ai>
Cc: Aveline Noir <jm5905938@gmail.com>, damon@lists.linux.dev, hannes@cmpxchg.org, 
	linux-mm@kvack.org, sj@kernel.org, yuzhao@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: dc7jc73t6yyaqj4eh6d3tkhtpanbj3pq
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 933B31C0015
X-Rspamd-Server: rspam07
X-HE-Tag: 1797845420-568529
X-HE-Meta: U2FsdGVkX1+b95JMXcDU/cA3/bTvaHicGSXjdbOv9RMpTjR+cpOuLTTAPQ0PyQfPedFHtV01AFk6XTBOaFZ9ORamg9n87gFFxgc85VnnA3yXX3r/dJNLwwj3PyUXeFBXBCAHVmfwyg7504EtkP8WjEKGIIAfTdjiG5jpef6nT2S30yOIE3WNO+1tb1CPYSrHc3cS3/rFcPO+nfI2+Y2nwPaPlw+QahSyJuaABbM0tjXVgr3rttkZPttBPBe0GRErinU0XiRFgoznBQwRThwudvmrLHDDkYsJukDu26l/IQwbiiIPzrVUQqHFQgUq3nTFkRyEVkCgb07K9dsJkxPqYZWn49ASDKqaI5WXu7NQsuZbqlIVXf2c1Pmpg1k357IPyuiL0ZsDNkiSNlJhi3giA8dYunNHeQCsQcAdMnl/nO02C/kgnvvM86ZVp9FKH+GFuC5lEAGfNfDkNnls8ScD1kAKliaUGSgPCYqpVRX6xJIcAPEmlGE0gZ8d8ztjhBBsGUEaITXSFUVjnl8iYsJZHHDBzbwn/UOF5NCW6nffi6AIReFu/Rib0iBhTtmLDGyBbNpEDwTRxt9KAvmriuDz2CbR0vUgS1yxqsWEVvAu7rQJM0z5l5/SNN8v+VdXQkqCUOvPzRKpT+xdaxQLBi6ZE1rM5ufG6B4eWH3rpWxy0DsXKYgTA0PwcejlTacdpbT7/C0N8yTOz29UMPekUixtd4R8GKxLUy05Y6gJ0Ww8Fh95NH7gjELx+ragoSNB1maKU/iZ3/1tM/R5eDo+uuzD51KocoQ9Tro1moEsihYO+mdOsinVrjyx0U568Gp5FkCiGkxvpt3JQOehbL4LIBtVDodCE057MF8mb86uedMb6eYIKqvA3PtTM5dliXSJnwQ7SMVbOvRYcYBbzyyg2MvW5hQ4LA2OYAl71xGg+MHvef3Re6V06dmb68kDfO2xfeWe3ERrHw72vDjZZ/QBvf6
 4SMry7oy
 XmREZCsZcjgDGZXjEhGOilcLyXlBY44vjBA36n+6r8NCSTvN04774jo3HAN5OVGZtj2KTJhHrqEZXsu08IqSK10EnMFWrGj/RqaKZwbPSUkPGog98pjhjvSlODXIWg7EZn1ws5rqFQpltemyrx+Xblt1wqNSHhlDIYUpUgNH7o9x5HaOcozgJBTChWfki5F/pSKtnTWuPF/h5xYZpXosOyAHd4vwacoQuObssyD39JU7xDpE8OsyqAQn3xWyiuumaaFI4am9ODER82BLR6AsXljGC8Dj6e7QqG0Duz13dGqBhYhjNIINfe+iJZxUsrK5V1nKfWlh2dicijk7CUt1PrXASFA0yvKXiSY9P4mhG2dqwSxxvhvD34qN9CFkGaYSC6SOeoPjLbEuNdFiEpua+bg7/jE7V1bg8GocffQ9NVCfjYwBFAb6na2dQPeU78HvQgsbiKHSB7dsrEsgEfY+sFBAC5MJywtzgO5KKrDKFkuFPd1O+be8RBNSAkHddasOW4W/Z91cB8wSgATqqiFm0a9+S4xmPCRHh7vDy5/cElBhRBTO3UzIsCYR8DZxnYHN7wKA5BVkOXMjZY1wJQkX5UG39nUNzDyt/YieEUHKkCAM2wHTwk6xuivDDUlJxAxrFdlPo1FuPItg5/YsrnzcYZnsg9AzGX+/9+9uETxaCX6IgzYs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 19, 2026 at 12:24=E2=80=AFPM Arijit Desai <arijit.desai@crusoe.=
ai> wrote:
>
> Hi Aveline,
>
> I sent the patch you asked for as an RFC on mm-unstable with FG v9:
>
> https://lore.kernel.org/all/20261219-psi6-2p-v1-0-4b87777e7d23@crusoe.ai/

I'll have a look :), Thanks!

I remember it will be even better and cleaner if, e.g. we move the
workingset marking to folio_deactivate for CLRU. For the one in
lru_gen_refault, I believe it's a problem of refault distance and not
reference bit? CLRU activates a folio if the refault distance is
short, that's what's missing there.

I deliberately left that part untouched to avoid more feature changes
in the FG series. And can this be deferred a bit? e.g. after we split
mm_inline.h, part of the content should go to mm/vmscan.h or somewhere
instead.

