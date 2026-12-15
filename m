Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E84BB606A336
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 02:34:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wAMty5BS
Received: by kanga.kvack.org (Postfix)
	id 042B46B00EF; Mon, 14 Dec 2026 21:34:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 01A8A6B05B3; Mon, 14 Dec 2026 21:34:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E4B536B05B6; Mon, 14 Dec 2026 21:34:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B45F96B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 21:34:45 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 492851C3BCA
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:34:45 +0000 (UTC)
X-FDA: 85544649330.27.6D0E4C9
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	by imf02.hostedemail.com (Postfix) with ESMTP id 5774E8000C
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:34:43 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=wAMty5BS;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf02.hostedemail.com: domain of ekffu200098@gmail.com designates 74.125.224.47 as permitted sender) smtp.mailfrom=ekffu200098@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797302083;
	b=qv/bsqMuglJ4Q9byc65wkB3Veev4fvWv4MTMBGsmpIFI80ymBD3wIkPmQI69jsjCTY9m0i
	OCQ8+IXCrFRwZmupPOQc+/mu+eskoPHy93EhWRzoiPzp3qhcoQoUOfw1tQ7SL4Heq6xbki
	M09KF6oPYJzpFAbv/FjA8bmiEIH2XQE=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797302083;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=B3VwLIN6ybLI7vKizZFK/h8x5GuYslZpLTcJINau6hw=;
	b=7I6AqdMGrDdPKcMAmzIoV3Nu0skcNRreq9E97uepJbGCHf0pOi/OxOnBSyIsDeRKba/+GR
	NUBOXc5ElgoYhZh5QRlNcob7I3PQYLQg20quEKuVIAx/mXIroZZKL2HBq3qx5ctElXLsQ7
	4dolQbfSyUh5yL6yVk+lgGcsWUyr+iQ=
ARC-Authentication-Results: i=2;
	imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=wAMty5BS;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf02.hostedemail.com: domain of ekffu200098@gmail.com designates 74.125.224.47 as permitted sender) smtp.mailfrom=ekffu200098@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67db3a48dc6so282494d50.3
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:34:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797302082; cv=none;
        d=google.com; s=arc-20260327;
        b=D76ttRWqvJNVAHKmu6Dswjvp+RyfB5NYaaUkgNmKK40o+Y3BCyC/VBbQSzz+HnGhl9
         oVgZSPMHWDv8Idk0slWILin844fGDUCV6QjRhpRZEZB+wv80oah5XhtiznLMjzdNtmAE
         nw5p2qgLKYVKUEgikM2I5F8bMPoMBxZPTTzdy9jUeTsdYnKPepgL3S8r0Q2c//ulToh2
         ZnzB1/1TXjjRrmGuKc7KvfOIuxyaqyugcFr6r6HU5m70Vo7KyldEbKNfNHCL5FqpF2Zg
         TeLVh34DzxkiRmt2WcH972xlCB1I3ayv3MTbltSoq9qPI64oacbei9FdOh3FfSBva9Jt
         eXDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=B3VwLIN6ybLI7vKizZFK/h8x5GuYslZpLTcJINau6hw=;
        fh=JctLRWPhOif4QVptuEVIVr/r35lrxp5PNuzHSPrgeTM=;
        b=YR/oC6oZ/K8R9pMO7oRHldF5Thtu8boaXBqPT2m+3nvOPpXk3nhiTQkm4j6BPuHo85
         HN4ktXGUYSLaJkGUn7yFdIS7p2eFJVM9//1El1ufZi1EFYO6XBDMUZ6DuVM9IEMTyoy3
         h/Qw+F+FAmi2TrWbqAsIWestH0txkKVlQgUVw3ueapau2yUn1TfO7HFAmjrtK+iA0gsK
         iTaWasQX4wRsuOmGuPGLbXjgwFMO/xi5BafKEt+F7z7LaasH3NhYgg2xGE5LAj8gB8jc
         5tl/GRpZND1oa6rvUOWdWV7XFb+L4I0yuErb7qDazz6FfuNkuEp5GJftOybg55oCisxI
         U9jQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797302082; x=1797906882; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=B3VwLIN6ybLI7vKizZFK/h8x5GuYslZpLTcJINau6hw=;
        b=wAMty5BSRsmZ5i+4JMgNNr/RcaLdJtQWEqlMMy40AlScClFfIdX+IoOCl5pYsAn38E
         EBULARN0Qrj2Q9SFK+bAzEpL6uUn9ejhaVe8LcnKjGqhTt5MXJ3FLZjfRDPY/8T+dMlN
         clbBsIMEUKZNR4kS/dc/91C7hyZpQcPzaOJbX7uNjMmAppo8/vPvBu/jeXN2JfuJxEE7
         pu+qWfUUGkaxgowouT8NMeeMUTMIOzD4sd8Tu4Zvd3VyAoumIIrqpsk2AVHWCwylwGs2
         /3oBp6fjNv9/DrTJAk0vLpdnupoOkWy3lOnyQI51wT3kVJsrn7onFriVkfnIgA1kSflJ
         63jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797302082; x=1797906882;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B3VwLIN6ybLI7vKizZFK/h8x5GuYslZpLTcJINau6hw=;
        b=lTe4AtJC24hpYe7NZyKv4HlPZCfk7eOAw+75TIIJSpOCOPui8XiL1PyKNLmoceSd1Y
         PgeUtFd4b+hRBpxEE1yBrl9vUd1a91ehXeMEAa6akvR4tD38sCdpbGjs/psiTKeBGKHU
         lUmhQGYQXb3BTZ3KXgcBosD86WUFna5Z4Dca2frligJPtAv7wD2TBavHOnLIBbjcgH5p
         iKZyT81QppHA4eydHaXltAU28gULHU+AB0qt03Won5U8fFpr+g4ZysHuYcI8tOtpRlLl
         evucZtXGadvCTRwun1N1aFFbWCgxebfU4ju8Wz0X7LC42DvhCBZ6nqoCW8Ve8eaAslNe
         64Sg==
X-Forwarded-Encrypted: i=1; AL+hErEzkxGJnQhpSikVrdWBKTV3GzWZOBj2quHHMUPNNPk82b9q5QJ3krtPjBWJQRMC5NacRakNhFJhcg==@kvack.org
X-Gm-Message-State: AB4q+uHzE2cA9uo2uVfs+wGFYzL6b6N4j+U7hEx67we2Ji1fPCaY1srA
	Wu6RPiIg68gg5p7OFm+QMLopNjb5o6b38qGKOZJoje5jhXDx96vlOZP1FmrA0ZgwBOPjivGY/8L
	40wzE108xpylD2EA+FsAwVCHYz1Mir/M=
X-Gm-Gg: AZFdTZdoQTOfbW1kgzFsw0RHjThH5R29Pn648gpmjQLOTxIaURKnDd1aHbvQ3IE0xk3
	972PkOpzsu0MZRTbHA0aZ3+5aE7DDROXBf+dJQTEP3AI5xa3CElSoSltr8pbqHrGzK12zYMWLEm
	4pJ1hX3OjVPSFG+zeFbG8eGfTXDtzrb5hbXd4FOZskgYgqFnasVcwb1zeauf0LX7+5f9l50GGeY
	m/vCgm6jSnEJ7pXpdUZYk+UNgSsS1ZvTpvJJrx9jVhdqZd/lI7jWWITdkFrmAeSxLdMbDuGCpe7
	Ob552lC32VFt/VP+HoWxRqDgvqLYWQRvvryUud59vFlj2pzuQR8bX3iTD2Z7UGQ/jxFJ8LVmo1P
	pyRVsIi71yBS2XU7OpuinGpWpLUm9Wwf1LMXQDiiPAiRyWO8ws2iFS9B+UOZfnKKrrQj5+L0f9+
	3O7NzLUYZxn7i36DccsPPD1qXOWVQThmLjtSEuMpm+N3I9eREJF7UW/5Zs9FKg14/tkNA3
X-Received: by 2002:a05:690e:4791:10b0:67b:e78c:43da with SMTP id
 956f58d0204a3-68067e1f8a1mr1705653d50.122.1797302082331; Mon, 14 Dec 2026
 18:34:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214174009.95841-1-ekffu200098@gmail.com> <20261214174009.95841-3-ekffu200098@gmail.com>
 <s7gizxnhnemalm6oam7ymm6nmwavjmykceq6v76mjg32dvtqbx@gl4ychxpujrv>
In-Reply-To: <s7gizxnhnemalm6oam7ymm6nmwavjmykceq6v76mjg32dvtqbx@gl4ychxpujrv>
From: Sang-Heon Jeon <ekffu200098@gmail.com>
Date: Tue, 15 Dec 2026 11:34:31 +0900
X-Gm-Features: Aa3M54rhNzsvn47M3X09URhP5H7j9CSse7iIl4Y_HYsQUw0Xihiak3DuOjkayTo
Message-ID: <CABFDxMHJm3EzA8oZGZUXfuqM2f8Pha366MdLA2-d+P46X+z0UQ@mail.gmail.com>
Subject: Re: [PATCH 2/2] crash: fix wrong reserved CMA size in log message
To: "Liam R. Howlett" <liam@infradead.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Baoquan He <baoquan.he@linux.dev>, 
	David Hildenbrand <david@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Frank van der Linden <fvdl@google.com>, Jiri Bohac <jbohac@suse.cz>, kexec@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	Michal Hocko <mhocko@suse.com>, Vlastimil Babka <vbabka@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: 8ggjxdij3bumzjcx97cmtcefxcmhgynq
X-Rspamd-Queue-Id: 5774E8000C
X-HE-Tag: 1797302083-431607
X-HE-Meta: U2FsdGVkX19TxdiZ7A2G1lPyJkFPjGfJ2EXMRazWQx+fUGArYFHdWqBG1EugrdAloLDSd0m79GLJd0zuwtqw4t/88ieY0Wm6ZblaZ1mdTKXINO3a66JfjcPHY8c2wLAOfKeJJZ9xuFlHSSvJgOiaZwsMhvHRmUaaCtgD/TXFPwCeItZ4bT3MyXQQgNhK4duYHOGJh4gFl5tY8YCyXC1Oj64lgH2CaKa96lr5oJPnF3tOCdPvAznHihNEVRdPO6AsUr+ZkZdHdesfvTyTFL0AT9EjOAP+TduFZQ0QtpEGO4zexX9XbjZ6lqULG3NzgcwcVdAJ81u/cDoT4uYsrJknlqE19lGJWwbmGKb0abLav3mvAwjXUkLexHEW/iM0BKLKEDnw+G/1TZRdNA0ZckRh/zxeT0MOv+40I/vNmhLMTue+H/gPQU5KxQafj5EBZ6M+AJgInZbjkwjN/uGlSdToyFNcy7qf/Fmd5GKz+bnhoO+L+kglvNQx3byxnGmeoSEoJzSwT0X+oRFH0vCGevX1wUhMd80LZvQlEyWagao5W8RRgDZwU4XY5XwsH0QoMS74lsKK749LzmlglNVmlmgtIGeBVyTV8psMANVSI4M4ZpNt+NWRybXk8gTNUYOqauZUfF670MOKNTLV40fbdddMLRBPBm3JG5qFaeSnELdDr1y3l6lU260D7r5pYwVD8DmNp5WLUYNLR+LfvUFFPWu1rKyMoSzJje+wuOuwV+ZuaBM3MrBIF3A5gBDFlOMKr1aIiXK8WPZaPpOyaf9o/h91ORTeVJuTrRFrBOyPQuJsItaejCpj52sNMeA9jcpgJcBh0N8bTsaAqMR7cdlYYSZfEv6sW5bprvrNIf1Zc7W3TBiXtALXhdXCzfjlBeCz+G/P/Brt5SuBpr+RqvVfvMhdxANfVZVxln1GfYeHQVmk8zRlf6crQ8vqyQRtPJOrUDjmlp2jadnMoswR0/hn7pm
 pLJS+WAj
 Dypt12X1YyQ7a2fbzleKyY6HYmofdpyediFR/2Dmyja5Zu3773eGYBPkRjz270dbyUOGL3sgFUnHzwUMiOouNasjQooRNRfCBMvz0AABtg+M1zsaaxr+nUxIuiAIiZ5G1cS0yXgc3F9dHDk7CnaH5YDRX6SZiGZ+z4mCAJ19OKjIlbQRPX6jTwHQHKb9jPROevBpKa+1Gg5/x2L1VPmik7twphoZZJpWkhA5hiPfT5lwyTBeAYdq5vjlSxyfqQ04p+0HB/YsGkN+hXuYLzxZNuwtU0X6abd+xBpL9Y0YuWSKQl4y+klAwMILjwiIkmCclaIpZVkQJjX56W31mjusAiIorc4fgv5QPE5o8NTUCxOLmfu1XX6h4zvWHDg8Qo32eTko/KYIT0v05tWggfCWDDHYBqhWinAtVxy99Fs/Ks+F445p1aTcdjLrhbZ0006/4OzY/x2Hpqed8B+Nrb6HgTRsxMMLhOZRF9VwAvIF3kO16aVYk3JJZ3NCBAD2oyuYCO1t6mOlIbF3a0S761YoA7v5A1bdWlA3nJPd2Cv1x2PeLEhSEXGXkXHJmzqJKdjFc/3D2q+9TaU+MxysKArQo0HGgqhEFrTFGUTFmiCkuOMnxCd5gCOGkaThsdAGTcorchIZZuze2AS8F4J4WmQz4C5PLnwNlcGUaYY4rJ7/sBu6iF9PTDeVRePv2M4ZU9OG8RUEBwT2nf4dR9Q5Qu9Et4z7PY14Ntq6w8ioE
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi, Liam

2026=EB=85=84 12=EC=9B=94 15=EC=9D=BC (=ED=99=94) =EC=98=A4=EC=A0=84 7:35, =
Liam R. Howlett <liam@infradead.org>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
>
> On 26/12/15 02:39AM, Sang-Heon Jeon wrote:
> > reserve_crashkernel_cma() prints the requested size, but the reserved
> > area is rounded up to CMA_MIN_ALIGNMENT_BYTES.
> >
> > For example, crashkernel=3D128M,cma on arm64 with 64K pages prints
> > "crashkernel CMA reserved: 128 MB in 1 ranges" but reserves 512 MB.
> >
> > So print the size of the reserved area instead of the requested size.
> >
> > Fixes: ab475510e042 ("kdump: implement reserve_crashkernel_cma")
> > Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>
>
> This just for a backport?
>
> I think this conflicts on mm-new?

Oh, I just missed the conflict with Usama's work [1], which is already
in kexec-next. I don't think a backport is needed for this. Please
drop this patch.

Sorry for the noise and Thanks for the review :)

[1] https://lore.kernel.org/all/20261106165142.2847916-1-usama.arif@linux.d=
ev/

> > ---
> >  kernel/crash_reserve.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/kernel/crash_reserve.c b/kernel/crash_reserve.c
> > index eee37a11380c..84b8d31cfc55 100644
> > --- a/kernel/crash_reserve.c
> > +++ b/kernel/crash_reserve.c
> > @@ -500,7 +500,7 @@ void __init reserve_crashkernel_cma(unsigned long l=
ong cma_size)
> >                       crashk_cma_ranges[crashk_cma_cnt].start +
> >                       cma_get_size(res) - 1;
> >               ++crashk_cma_cnt;
> > -             reserved_size +=3D request_size;
> > +             reserved_size +=3D cma_get_size(res);
> >       }
> >
> >       if (cma_size > reserved_size)
> > --
> > 2.53.0
> >

Best regards,
Sang-Heon Jeon

