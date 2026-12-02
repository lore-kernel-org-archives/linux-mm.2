Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 95F99606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 10:23:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WTRSyCWa
Received: by kanga.kvack.org (Postfix)
	id 93B376B065D; Wed,  2 Dec 2026 05:23:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 913E76B067C; Wed,  2 Dec 2026 05:23:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8017F6B06A2; Wed,  2 Dec 2026 05:23:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 63EA66B065D
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 05:23:17 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id E815B80239
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:23:16 +0000 (UTC)
X-FDA: 85498655592.22.FAFFDBA
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	by imf14.hostedemail.com (Postfix) with ESMTP id 0371B100013
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:23:14 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=WTRSyCWa;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf14.hostedemail.com: domain of jiangwenxiaomi@gmail.com designates 209.85.221.53 as permitted sender) smtp.mailfrom=jiangwenxiaomi@gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796206995;
	b=20FIAJ2rlox6Q6Yl0t2A/GXbeS+mH3uUPddVakc6F4nNxJvN1j0WjVYqgcBJw3Uz88mISj
	mNN36ArI5VHFg7samj8/sUVPvF/toX0RrsNttVzs3gx5Jb+QXZp/gbTd7tP8qe3oy2dH9e
	dhANTM5zIrWLU62YEtaQSdaon3JY+lY=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796206995;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=s52JY8noihu9kLg+s4+TJDVZoCTse9gc/JkSA5S0/2Q=;
	b=p7zdJZuGGZ4vMEfpu1C3+qP5jMOuHNHmHDrj45f9vxTGO5DNN3Ul07hFucHUoPLYND8NA4
	gdBhjJqEgxsiLDnHXr4/ug228s+NaTc7Z2aI6Flqv5GFMQfH6d6BePy9To87+Lx+p9G+dJ
	fzY4GD8QTEi/91HNZMyV19lem+1u0jc=
ARC-Authentication-Results: i=2;
	imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=WTRSyCWa;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf14.hostedemail.com: domain of jiangwenxiaomi@gmail.com designates 209.85.221.53 as permitted sender) smtp.mailfrom=jiangwenxiaomi@gmail.com
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so7012174f8f.0
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 02:23:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796206993; cv=none;
        d=google.com; s=arc-20260327;
        b=cr+nJaAqS7d4QZUZPL9Kr1QU1g47wiglYK5CE3mUvl9wUhiJf/l7uvLlMPbS3aouRl
         Wls5Xsm39GuLhZlkjZ/tI9u1ZKL75+Tx25d9b65KB2tGBfC/qFKRtyROqxDxL0+dq5Sp
         pgKz23wkRMIeBE8Vf7aa/EhSR7fUg8cORc82vhEGfTqFKGHllzjVE4bHzVg9yg0W/CAY
         n9q0vPcnqm8OEseIpYYgnxLj4WsmZcvoBu/c1Y0eARqBwNZ4Vxb4W7nCYsVnMUVTerbp
         YBYWHEFfYS3focbYQlqIMbARHK+igCRB6QlqgqhKuUeQB+nMHogX+Fw7AyT24j8DUfZc
         FvZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=s52JY8noihu9kLg+s4+TJDVZoCTse9gc/JkSA5S0/2Q=;
        fh=XX+eq/kyvbVAFccm1soXd1dpLj6x/rRCJO5pSSb0ej4=;
        b=fFKtppiTfKxznBUVfOX3GUW8cilm/xTecTMUgny9LifpHaatZyjMHV50/TfqVX8Vrs
         SJTxRX9XLtWZprwj6IZkiaI53eFee6XObEkG7cqt4IuPhT2bEw2k90S+JAJ2TNpaCrs+
         3k+9qFa0o1UMetQfP+om/v9vFLSo6QqmpWeGeeaUJfLwgDxJoZZSqR+h8EwqmA+o4T23
         Q0WAFlTO/j2oj/JoUiPkrdLLxPrR/4AvbkItjAKapnwAtZjNedJr26fVRmoG2ROL/qfP
         K4Rm8Jgx7388ZYGf8botYvPJWgHavwtB+5I74L0BtsTY6T9kz2fCM60JJSUN9UIjRNsf
         tN8Q==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206993; x=1796811793; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s52JY8noihu9kLg+s4+TJDVZoCTse9gc/JkSA5S0/2Q=;
        b=WTRSyCWaT1uYRyiEitWrOZ52T3RGtDfwJXBXjud7tylkwFOOV4t5igkHIoXPQ/C/M2
         rINnbIUPDJJc3s4xiWPvggkEBp6VJ5efXLxnEIYcNK8uESQdULbSNnEUv8+z246pKFmK
         WW3UjeBqcKudBurg+xP1nlkwwbz3RKNJmqseD48JCb7vGLW9tsLhGuV6Sodoff4hRHwR
         mIuKwx/phlnkQQVUa/OLNJJk1yXC62RL441weNCFgZgTVL4wyHTccX7+eAq29rh/0//p
         37cUdO/MmPxzKbmkBSjmXMJTU3ICEeB4cnWJN88MJABbc0IP6laG7f+ruLNGRO1kXZNx
         kEGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206993; x=1796811793;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s52JY8noihu9kLg+s4+TJDVZoCTse9gc/JkSA5S0/2Q=;
        b=g33Qdh/OlkGVe6vduHNyRxZTwziQbZFu8bThCTPX22urkVohWkODAvkQ6lVymzz7xT
         FFOhylVx45J93uHaXGGwalar7CbFl9angxJb/sfjvS6dofWdHuONgBYPHrxVLvubMlof
         8Bi27m1WxIXAzuubVq2nzMe4G9Fy4uxOvoPT0QWNZ7u1vqo9sthVeb+cM9gWKGiNgA9W
         6t6Wl6v/R39MmQZ+CLoHg9LYy1quSggm3x638OWy18DtUxzUIT8uwhbKRtrfaEV+zLEK
         RhzcOdEMT7eGKQH6a5GQgTK2LrwV0sYjY/u9pPWSMppUl7KTSs1lbBOcbuats3y4/6px
         4U6A==
X-Forwarded-Encrypted: i=1; AL+hErFlJwz+1z3fPmECZUmooDibCr4MLJOAmM+fjFCv+aHXZcS6+oj+Ui+Df0JGwNETIK2i6MObnUuBVA==@kvack.org
X-Gm-Message-State: APuU4Z+9i9ppdFJHFE5TbRDIEwIRkdKdTp8DosihwXgSv08uw6DtO8Ow
	XgCnXZzsy1dAYyIKdgPKa0ONXj6h/wh9UbfMPiryA6vrYzMhWe/Oq7c4jQF30gZE0R4xKJRHsMz
	usEiQWI4jwfCEOMd/Wees5hXlio/2z60=
X-Gm-Gg: AZFdTZe4EGvZDvswSXmZ253MBt52fzAaZf3FNvV0Pu7wKjK1C86HHHR/zK1BCN20TOo
	Q9/buBRAPvtgswtAsHHorfGKlitfoO9VKTtYQ7VhooOYSybMzl8Tz+R6SneP/lDOuXm15yTjfpy
	3U5lq77WrwEdqGMrVn5CPNyY11NF7mAvvVrf4CYfGnEGrFesjMRGvNYl13LrKMteYRi0boZkkry
	CYgdC4IpzMdFRPTD8SyBlJFJHe2xHmzWvRrINBFxK9FbXFEY1R6T7ndnhba1rS8w8fHC/oFAUDS
	z3eE7Rqq57d927/99BjNXBvkljtnptxuR/1eCIo4e+BVpFRLQ61k52DtntWhY5huHpMHY0m7mhI
	MyUpXRC+KAn+hquFVVxsAqzXRl3nqxV4wHFm8KDCrkUkH5Zt0iAhSF3EfWM0=
X-Received: by 2002:a05:6000:41cb:b0:4ba:a47a:f21d with SMTP id
 ffacd0b85a97d-4baa47af4fbmr44278669f8f.1.1796206993464; Wed, 02 Dec 2026
 02:23:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261107134953.748622-1-jiangwenxiaomi@gmail.com>
 <20261107134953.748622-10-jiangwenxiaomi@gmail.com> <949c3260-6740-4dfd-9ab7-b50c3f471497@kernel.org>
 <CAHKocdEU6x7UKuQ7aSLLyFWAc=M65uDGYextPuRHwKYfk+VbyQ@mail.gmail.com>
 <cc385674-f679-44ff-9ade-de6f4d8094b5@kernel.org> <CAGsJ_4wuVMASQ=Ns2tsCj4O_Nq487+-MqV7b6AgEyxmxsUM9RA@mail.gmail.com>
In-Reply-To: <CAGsJ_4wuVMASQ=Ns2tsCj4O_Nq487+-MqV7b6AgEyxmxsUM9RA@mail.gmail.com>
From: Wen Jiang <jiangwenxiaomi@gmail.com>
Date: Wed, 2 Dec 2026 18:23:00 +0800
X-Gm-Features: Aa3M54oW9ETZHWU6G3O0A4CA_DDAT14kK5WNIroS5nztAcEj5RKT11Pahwhv7HQ
Message-ID: <CAHKocdEXb+UfSi7r+HAy+PJa+8ApmFjkK4f8f9Dh9fhYssiE4Q@mail.gmail.com>
Subject: Re: [PATCH v12 09/10] mm/vmalloc: map contiguous pages in batches for
 vmap() if possible
To: Barry Song <baohua@kernel.org>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, akpm@linux-foundation.org, catalin.marinas@arm.com, 
	will@kernel.org, urezki@gmail.com, linux-mm@kvack.org, dev.jain@arm.com, 
	ryan.roberts@arm.com, anshuman.khandual@arm.com, rppt@kernel.org, 
	leo.yan@arm.com, xueyuan.chen21@gmail.com, chleroy@kernel.org, 
	maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, ajd@linux.ibm.com, 
	jiangwen6@xiaomi.com, linux-arm-kernel@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: he7xgpygpr3m4mt169msgb1wq7uzad19
X-Rspamd-Queue-Id: 0371B100013
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796206994-761500
X-HE-Meta: U2FsdGVkX19WX5ild3H/K37wmJti9NFt6G5XXbt8YokbpfyULdIVuF+c41yP91s5cR70hGSkoC9d47sqPD+G879IIeHvQIfdjWTj5mqDnwDixwXC9Targ0Fyvtf2BISi/lCi3lPZAmXhqc/qEwQdlChTMwW/2aZbpHW4lda1TQo1ZWlvI3RsKbSiSaeEISP7cGUp9CuwvdKO55bWXR6o9X6QPs7yT+UUQQ9fvCLIR+iPhujo52Zm9G2cEgbMeYzgxtc+s1lPrtmOR2tANNFA8khlE8lxJ5PrnJosV7JMwb8P+Af8u2RHJz939kvoZhlRBROscQjFQjmSP6QgNtlVZdM7by+BgfXHX+5OarHHk3btyEUr2CmHBA6z9PKST1PasfZFIjT0OFbTxYqaAzZFt9af5PSYQrfovrC4pH84zuecQNfVlfztdExGmQp0A05gTif9u1iZI+IwSS9TWYRixPH+iaTnaP4RojCw4N2lOwfKRqtwhhXqo17hGD/Gx0v9iHc1flYU1zEJMnoHv7OawmVJXVJt5kc9V4DWezxrdbOWwB/+lJsY0pHZDttdh2Fz3Xat2dOcVyrhSbNj/3FUiCm/0907+X0AAmpdOEvz39lFebPzjbsYJQutTD07iBFrPfX0hz+TsEKFKpaky+Q2841ZOOqei9i4npoUhgmdERSIepyjIHy4/9d26L5bXC82BPdgn6kAMJW3DOSZaUdaC+l8YwXE85fTDoChrUq1akGoqlvAq8N3eBfmUVd0P5dEVK+9JrCKlsXqCHGv9kobqYxsB886h/xKiPfHjTvtu5DD6p8yHummlelO6ZCQnR2dOyHaMR5yJWwg5zTJEqQAIH6kwcwzVuVegaGVC7LIudk9emgOYFKJ7Ye1jlB+Aga0ccALMBy86NKMEXnOE29DIVxKVbtpVZ/nozeR1ot6dQ9VRTexvExKVy2BuZy7VGRULIeqDvzY8GfQn2yj+Ve
 CaGXspOS
 shyGQDulCfbGYqUnZxxPaxoRughW8WI8Rl1usSwRHm3xAxi9i1HmQENEfz2WaA7enh8S95FTGGRHcYxCnWla4V4RQIQFS0qyD7JYfwEHpRG8qmlT1H4NCxWEluhgBouRPKL0HfRZqhp+09+OxDDwEf0q2GXSS4nWaUjL4zLkqJvYLNhcbJUtJSpTYgJKU+12vyUoB83G5phAqaocE9L++jYt4Pc1VNVGPnQnQMVe+xIw428+ZYZpQbago196c4nDZQdSyRpGFKwYmW26bYmH7wYYjIqyYd8YlHXD0p7C70u0LBJgVbeG/K7gSs0djxKoMHro7I/Q3UB5kxnIx9ptn1yc2ShIpI4CmBmfdHeVNiH0/VJ40R8KO7/xayCjaZ65K0bmS/jaR7PlXzFdX3md6+TD6e/60PJqLZSeiRsqrC8DTP2e7LkdOUyPStQID13cJkIF5aByP6mcpHzMV5KrzAafCRw62YGGU826uWDbcwX7mfva2vwZHc0ybJ9PsJgKq+HQXtdyc1rkS2rqsxgrnvWxcgyADsgQnxSxwO+a9rssji09ONRW+fo5FjXim/zNMRH9cxnchof2/pG6ag5WG+4yKSJ1U+SxGsj3k/hBd/+TiTdljObq1pR6xCLuM7sujWJWlSiy/FZUHQA1is7fiU11mpGhQSFN9BmsYdkvprktzUc5J6VHkyH8x1a5KHSBAbd6S9sEZ+HrNQXvOrzmom1KGkw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2 Dec 2026 at 17:45, Barry Song <baohua@kernel.org> wrote:
>
> On Wed, Dec 2, 2026 at 5:36=E2=80=AFPM David Hildenbrand (Arm) <david@ker=
nel.org> wrote:
> [...]
>
> > >
> > > Hi David,
> > >
> > > Thanks, the analysis is right. This patch sets VM_UNINITIALIZED on th=
e
> > > area until the mapping is complete, so show_busy_info() skips it the
> > > same way vread_iter() does, and clear_vm_uninitialized_flag() orders
> > > the stores to area->pages and area->nr_pages before the flag is
> > > cleared. So this race is covered as well.
> >
> > Is this patch already upstream or could we still add Fixes and decide o=
n stable?
>
> It's still in mm-new/mm-unstable, so I think it's perfectly fine to
> add a Fixes tag?

Yes, the tag would be

Fixes: b944afc9d64d ("mm: add a VM_MAP_PUT_PAGES flag for vmap")

David, do you think it should also have Cc: stable?

Thanks,
Wen

