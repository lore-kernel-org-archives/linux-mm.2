Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4DCAB606A682
	for <linux-mm@archiver.kernel.org>; Mon, 28 Dec 2026 10:56:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NV7Rfa0I
Received: by kanga.kvack.org (Postfix)
	id B270E6B05B2; Mon, 28 Dec 2026 05:56:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AD7C66B05B3; Mon, 28 Dec 2026 05:56:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9C6C76B05B4; Mon, 28 Dec 2026 05:56:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 26B836B05B2
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 05:56:45 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 9229D14025D
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 10:56:44 +0000 (UTC)
X-FDA: 85593088728.16.07829EF
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	by imf27.hostedemail.com (Postfix) with ESMTP id 8DD5240007
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 10:56:42 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=NV7Rfa0I;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf27.hostedemail.com: domain of r772577952@gmail.com designates 209.85.160.175 as permitted sender) smtp.mailfrom=r772577952@gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798455402;
	b=ByNggdImDW5sw+9MaoKlXRuOtacM3TvLuC2zAeUwkqFZstjtVfUubEEegTmxFZIwdWVjjB
	yio1t6w+/eD28HFSIfI2+58V2PAmg85KyUbhFPEG9cTjV+cfubyhvl1gh75NorKlEDBWvQ
	yeg/yO7JWeJQFzknRpjBYI7xXcTbTKc=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798455402;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=x21WjGoKB667O3y4eioFA+NVG88PLmjT0wfGdiowIes=;
	b=19Smb29Jnb1jEdGW3SYiyWoQ6i9/GllR0QTFOasrHVc0kHqqwoqGuKCeiG3mMPyZiCVL1V
	SoO9+agDHfog8IElHM6IseqzFuG5EHhoxR3flROGt5fa7q1YeUSMB4rs6uC9dNs1LO78nI
	2ijXbaQrbzdXuwSTdoz4OlAfIpC7e4g=
ARC-Authentication-Results: i=2;
	imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=NV7Rfa0I;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf27.hostedemail.com: domain of r772577952@gmail.com designates 209.85.160.175 as permitted sender) smtp.mailfrom=r772577952@gmail.com
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-56226c4b58aso19483031cf.2
        for <linux-mm@kvack.org>; Mon, 28 Dec 2026 02:56:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798455402; cv=none;
        d=google.com; s=arc-20260327;
        b=Gn/5LXecUNcep0dWPA/MdgxMu4YESuQCKil+neT0FeF+mwjhdQHtBA64A+ChMHiVzf
         HhpzdAKYzQYqIDJY9qyhX7YECuKCk63rALsXKz9TieCD4uBNNWUJU/FxzVc+vTDMKovD
         47fZ5XRPtT1jeTMnBRmZEYifxOxz/QXo1tlWX7JYp5haQ/1HvSIPfiaPvWQJ9RK2WE/o
         pKKbFGpYmhr2J5LVySPrfxm3gVjZo4ezxztFa+hh2oJZyCTVRwp5bofm5ExvZANZuscF
         vmone1Hc6rioM8j6qQPeaVY/yETq56/ClXgubHUyBFnbp0fagSLYk8RjToqwr0ge7mpo
         YJzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=x21WjGoKB667O3y4eioFA+NVG88PLmjT0wfGdiowIes=;
        fh=zhAFpwtSJ8ij2c/UMLUwxmQC+Mn5EvgEY4OAbwJdjjw=;
        b=V56PxVgyRaziFPhmbNBQCRd0loeE1Xmx8WHWJowiOtxKyRB651ouGD4w2e9pPcrNLN
         SFtgfsZBrMUp6yNnORhKxAQpoynVAaBnaEbQqkx8JRD7GqDeQ9As2hWAFmlTsTwwHHXl
         LohHm2dfmH2sZCxEpCBCBohoBhbFwqpEprXiOrP1CebrM0FQtSyg2ntDQdGNd7W+BGpB
         i+9bo7ekoTVyaFTR1bwIfk8MtYWTRVyNUT0X0jZkgfy05+Hweu2IX940oyqK5RsZNc8L
         ibd474dGb2iqHgwgZqyzaCrNATasqakd/IA+NH+Me9PufovJXV9g3u5Ac5OxWW26PMMX
         a1ag==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798455402; x=1799060202; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x21WjGoKB667O3y4eioFA+NVG88PLmjT0wfGdiowIes=;
        b=NV7Rfa0I3Mo5HgJl6zYPD9avzozaWpxz6po3gYwcBPr4mNMdCzIQkVS1UGMkzFFHJU
         e1xMTi6s1uz1tgkakYe3uyMt7EnAORANs6LBvwsnDZ2mWpVp0adBoROgpRddK+XoVwQu
         A4m5L4U3IWiIjxSK4GPNdZDgBk5i3KwAQ2uRUSzDjXSzV/8+/a3Yr9CuZd5GZjy4BV/f
         wwZXaQEpbEsNWEgaBDG15zWNWHhiZ0ft2vEpRbkpNuxkV48vYchYd+fKXHgiKJ/STIV1
         9u9F8xZF1ECzQwWx8X+K9YwU7K95btypB6LT8Q5AD0NLMpX32QLtEnNjZkYOQrbByHAp
         RdsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798455402; x=1799060202;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x21WjGoKB667O3y4eioFA+NVG88PLmjT0wfGdiowIes=;
        b=v2kuU65MS8gNpPAvT+YeerFNJ6FlhE1cjVTFhXbHyEfMmmDswb1F2JXg0AH7GrPkb0
         Rwtt9vai8Ux4WVJttNh4bBdLPlmuxY7/mYA7VntZrChB9SYwDFqZPragJ0dZLIEDVuT/
         ZFVSOS4ymLh5NR5/YqaWKdn0htXml0APgugNis1qvGhj8N2cI1kdOHxhXrasArqQbty3
         fyOdr6fFwjNcX8h7610HUg5SpPrkkmBEcP4rPwXXAydIwYAC35yXHsKfkdflOgEULy3S
         Jr/AOqZCnFse+pnfUkRlI2v1ZGSswatd/9Y+93MUnwBYjEJLmbxqlfreRBaXLh763A8i
         eoVA==
X-Forwarded-Encrypted: i=1; AL+hErFs/aq0IRjktUw6IySUb9xSwAPqNN1iTM7ssMNRtCTaLAIxTzWvbGKznlptinQrJVltYdNyi83eyA==@kvack.org
X-Gm-Message-State: AB4q+uHWfS4W9S/SgO1rm6RDCUmg2SrH1Auj1H9k0Jz9aw2RX+ESlSfE
	8BOjZFJOngltmqdohIwrjcZdd+Utx8CNSvbcNRcl3bxiRsUwyKOh5afe9ZSgJ85hQP09nOFa1K/
	0aaCon2WbJwS45Hwv3j+f1KimTZ45Rgo=
X-Gm-Gg: AZFdTZfgQo3XSQR9gG5eumdUUvJpfawc4WWwZqgOKRMnUD3Q1euSmbvW1NkeIfxE5O5
	YghdJHYXdi9M704K0Lg9iDRGNq9hC8FSpDAT0xAGHSLKszIUCvVAMj8qtWPAVcSw41rPWCyq2iX
	uGKKa2/kPBo4xF9dv27hq5pZhRURhT7U5qAEpR9tiLq5VxFYrLJggCFQUxE4KN1buy8rDEVjEZw
	P6PegERSnAwh86lvZH+DRUgElC4KDAK8G8G2OeDSRHX4f/THrwxqIr8A2IZep1elk4FjworlwZI
	uZ8reHz5o/CskssLeBMVrvf4THUDg0hWll/ZPNMvtbka4FzQMMWYCgFOE3DEC+9FtIllfuhzcrW
	4eZiwlmzKTxomU4TVDm6zT64EFwNJlsGkHz2zxuS8naNWCZoSoOvzuzH56g==
X-Received: by 2002:ac8:5716:0:b0:560:7b86:143b with SMTP id
 d75a77b69052e-5608f50efdamr342358711cf.52.1798455401530; Mon, 28 Dec 2026
 02:56:41 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261227101045.1829312-1-r772577952@gmail.com> <de2097c7-69e7-4b65-985a-f53c3cd4b717@kernel.org>
In-Reply-To: <de2097c7-69e7-4b65-985a-f53c3cd4b717@kernel.org>
From: Jiaming Zhang <r772577952@gmail.com>
Date: Mon, 28 Dec 2026 18:56:05 +0800
X-Gm-Features: Aa3M54rskyF871Zupuyk93u7EBHCwzHTPSb7evhsJEIpdolTr6yQgoGPj2PxSEU
Message-ID: <CANypQFZ2WczGyZ8PGO468zjLqOw_wJqBm9o1GHxWkbCPs0Q3ZQ@mail.gmail.com>
Subject: Re: [PATCH] mm: annotate data race on compound_info in folio_flags helpers
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: zxojmhapuzxk73pjxobw34e897dmkij4
X-Spam-Status: No, score=-1.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 8DD5240007
X-Rspamd-Server: rspam07
X-HE-Tag: 1798455402-83006
X-HE-Meta: U2FsdGVkX1+v21ALaRk3X6omboHu2C4TAf7t5G0jK7KhOFyLGTVuVqXGCYU0wscVCXdEtGV9KmXA2D7YgLOm+J1av0Jd+mQ87f/WEYkP7PqwNB/a/mAGFkjjdfkDIfMuSsMzWo7zbcmGvVQAKyl1KzhfsZTGerWOYHKaYdGc5M87zwJo99txyAlErgjmbPUSZiuoo+iJxRlnVr7tS3bz86PWgzlE9tbt/9FKyZ0EP75Z+1Q9pRHksiP/BuznN6V02InN6cDZLJtt/+mdwXiwEL3fUWwMUgKAKaJcZDlPTGrKAS5R6MPWp0WfsnXvuZ6kd/1wR+Gozo23tAV2qVZFG/RmGtrUrpbFGv/oAaSvKRNmlasOlUhSEzAaCYjfst7IAHw3hbby4rdc54fw/SNg+y8Pw5Gv1vXF2h+XhjQf+BuKI6eJueaH5bixfiBQgp2g5vE/Q6ilkPNSx67qrU4sESAGI5psCvMgPAD/hDdXO2x15MtQ59Im6kQfCaVJKs+NV38oV2ItXoKYLhTQaTrIsfE65Cz+PWSkcmyE5Uh/NrCA1wAN1XRdjhh2js5jZt8aEgQ8ux8w3xyYQz6tAY8rqkCnJNbQANd5JapYTneof9D+W12jWMVyr8WghjDzbDJDuuCqQQtN62W8nHWAEVwsSy2X2Yk7z4vQBeMUCy45s4nuKmTYVJGv+qzrTUCXTjkXfKV4klk2HdhKogMkdPukoxh/rQqPPjzHKaRW77MXb91XauP2kL7MUHHoY6g1KolSlzVMl5ACEaad8pWzV7wkBynJ+7EPTHPlB1aJ8wPT2rXkgKTNu9m7WYMgvLnCgBILYn0OU+DIfkxmRgjTlJNSlAp+j0dciwwnxUPArjz8lFk4IuqHt80tMA+Op8EL0ZYWUJJeoaqsoqQX1Nlcyx9fXeeynfqol0muWtyNn8VIGsAQFTCI9/6xATWM4Un0pLBfv9YerEOODk2plKo9a3C
 WS6DopHK
 1pAGJQwfo1g0/y4tqmnbBc/btH+0Ucp4zinJiSVJF9C8+OUb/kIipB5XjfXfYBqTCV9LjnUJndD8w+PYtp8XIFQGwTYr3qjd5y5ZZEmqwMrXJAec41y7EY3zVwCSRDEyfQdHhumXfdlqlWC3H4v+OVpk7p4VgFkIMx+CNNjo7GTgK3UjWhlF3k0QE4XzUi33dDFI8ncFpdZpsNIb8DMbvjgUh6cwKMI5DZddRvlSKzIsVLymUF70cDewoAsvW6uIuOiNN0Og4p0rsPzRnZTpuGQem86VncFOlysUUlzEbtHX7rQvhkDSZSsUawuJn8R9kPh2Pajvb24rxD0q22H7wJ6R5v8XE5XckpL4zdyeXoPX0mYbL6asaLP659BsJCQZuWziB4nI47xZGuLd5Lp+1TyvHSabyeB+DNoyJSaVm2DyWaeqCMGN90TBiMKWfP/Q5fmRDTxOWvVLL7QJZR1RsJ//immn5e4HwUQmnGwXqbaBs87sSPZIBHVyAXReZTRH/fkraZWyj7oBBTSi7c4tgYMCrzSSqu47UinfZYjWx+FeZuFhnBMSvJO6F/av7Q0S1RSLtQ1IWSvoYpYHYs+jsf7Qnz+9nDo/PGriAKUijmylDdmYstnzZgq/JYU2RKV7E3D/wEQyrTTNjprRt9MhPDlbNrTIp9gY7AhlZ4UJdNESeTJZyxDYMUyCXWw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

David Hildenbrand (Arm) <david@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=
=8828=E6=97=A5=E5=91=A8=E4=B8=80 18:42=E5=86=99=E9=81=93=EF=BC=9A
>
> On 12/27/26 11:10, Jiaming Zhang wrote:
> > When CONFIG_DEBUG_VM_PGFLAGS is enabled, const_folio_flags() and
> > folio_flags() verify that callers did not pass a tail page by reading
> > the low bit of page->compound_info:
> >
> >       VM_BUG_ON_PGFLAGS(page->compound_info & 1, page);
> >
> > In struct page, compound_info shares the same union word with
> > folio->lru.next.  Memory reclaim and LRU helpers such as
> > lru_gen_del_folio(), shrink_folio_list(), and move_folios_to_lru()
> > update folio->lru.next via list_del() and list_add().
> >
> > Other threads holding a folio reference or lock may access folio flags
> > without holding lruvec->lru_lock.  They call const_folio_flags() or
> > folio_flags() and read page->compound_info without synchronization
> > against concurrent LRU list updates.
> >
> > For every valid non-tail folio, bit 0 of that word stays clear.  This
> > race cannot trigger a false assertion or corrupt memory, but the
> > unmarked read causes many KCSAN data-race reports.
> >
> > Annotate the page->compound_info reads in const_folio_flags() and
> > folio_flags() with data_race() to silence KCSAN reports caused by
> > list_del() or list_add().
> >
> > Fixes: 4de22b2a6a74 ("mm: open-code PageTail in folio_flags() and const=
_folio_flags()")
> > Cc: stable@vger.kernel.org
>
> Stable, really? :) I don't think so.
>
> Note that we are in the holiday season, so non-urgent submissions will be=
 ignored:
>
> https://lore.kernel.org/r/78c81b25-b867-4825-babe-329090390415@kernel.org
>
> Best to follow-up after 7.5-rc1.

Sorry for the noise.  I will drop Cc stable and send v2 patch after 7.5-rc1=
.

Happy holidays! :)

Best regards,
Jiaming Zhang

