Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6D46A606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 05:31:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bV+L71wY
Received: by kanga.kvack.org (Postfix)
	id 21BB66B05B2; Sun, 29 Nov 2026 00:31:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1CBC16B05B4; Sun, 29 Nov 2026 00:31:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 094966B05B6; Sun, 29 Nov 2026 00:31:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C6A696B05B2
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 00:31:35 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 553DE1C40F7
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:31:35 +0000 (UTC)
X-FDA: 85487034150.05.54D12BD
Received: from mail-oi2-f11.google.com (mail-oi2-f11.google.com [74.125.231.203])
	by imf28.hostedemail.com (Postfix) with ESMTP id 6098EC000C
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:31:33 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=bV+L71wY;
	spf=pass (imf28.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.231.203 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1795930293;
	b=TfI5+3Gv1QAglBPX66LudUqQE8z2CzMsEkXQPyUMfZ7mktJPPmn81eL0znpE8HsO8Vb2+R
	qJpoycyLhsCNX1D19F0A4v2aMwvO7aKUk4YVkiP9+AJPn4zthtOHeIYLdzUOSpJU/OBjKt
	3SqzLB7WZO5W7j92qFsRGLAm5E8IGrA=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795930293;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YYwSlp0zXIkMxZ/LebXv8YsavC3P7pjlzZ5pqAvztBo=;
	b=bT9VYlrdzjBxyKJR0yqrQqVo5HaD0DfmsuspZYO3qCc6f1MpbntG9Ane1l5bRFDJrlM1S+
	FJksWKpXawvNEiHFUTxWk9UZrQvN3w44uB59cE3qq5f0nsyh8beP550M+uKhanBKuMtZ2y
	bc/vMIlR2XtGUyNiGcUDPYl5dgpFofw=
ARC-Authentication-Results: i=2;
	imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=bV+L71wY;
	spf=pass (imf28.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.231.203 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-oi2-f11.google.com with SMTP id 5614622812f47-5725b4210ffso3741570b6e.1
        for <linux-mm@kvack.org>; Sat, 28 Nov 2026 21:31:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795930292; cv=none;
        d=google.com; s=arc-20260327;
        b=EPAMXYWPxTOhByzoGRMSdHNGLFqtepDPAOgSMVkLAWgfbqlbIlyhJe1UubLd+pqAQC
         UZIOSmB/PQq4zclBrasqXJsGRXJX46oEUmj6F18pvcgKSIseJdSW52AyukCX9NbBysHm
         9XdqTgTEwyUxdm51L7ZZZi5u4+IKCHxU0ISJMW6r89h3+J/VLKlZXniXIMPuawBdyHYL
         10F+xaMltaY6zlHADA4DgQEXXdx19tszptOZaEH+p38f5Cotn7J0Sh5fS22f1HITO56y
         ajVD290X6V2DATTWtUZL58/zlCBwnMKqVBWw3fFuJNXuOUSQ4fXG8JxcBss4UddjBEFB
         dyDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YYwSlp0zXIkMxZ/LebXv8YsavC3P7pjlzZ5pqAvztBo=;
        fh=PkrxmPT/M/SRq5HaLpy92RAwo0NaqIuB84LzRvpNoTU=;
        b=Hgsyg6bGBv/8aAGD+MxN9gzFqjbYWdTVjylGbYV3vSBLi+eW1aF6risbx7ntroG3WD
         CnaXVnzR7UgWO2vti+tjQmHYJ5IIvFBLoq9HyVxK34IFnOrFXma9+3wez4bZKlN2HzlC
         gGkEJG9j+othBH7XhwqxGFrxCbeFskuT6PUAPLBCzOeK4Osc7bPqtOOFGAzZTFjZ3xl0
         fuWrSFh38XXB0O2OBVFdgKipgyAvCT7nMwfGyBbgkIGQP0MKX+HgEjzqLC3nspeQMJDR
         Uajvbe6wMW7heFNGacJjNJk0XR06ATYXXzUa1KZ1ozwo/fvlziCDqsBHI8rW4UVTQBy0
         DIGw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795930292; x=1796535092; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YYwSlp0zXIkMxZ/LebXv8YsavC3P7pjlzZ5pqAvztBo=;
        b=bV+L71wYylCtsEVL/3+6jhtGAetwBg+meSK7XmfKkPhUxd5D+rXCD7Lynvj2+TwFjd
         ZzC8yjeEyeFAny4Qbm2M215prcA9Z1Q07ztZuf/dKhgZTNCVr8jrcfoN6P08dI+SSQkL
         pPcGcNSXFhuBnvvR2YnhsVJ3kTH5OUb/LUP9gB6QbVFERN9f6jlcGBaaZiVWHZ4kpJYV
         LypoR6KfVrjK7+MColSIKNC4b6c3lAxFCwgldY5pxZMnKpmbr7AzljKGHiLqYiAvJZBF
         sL1VQggZQ5jWFtEtq7bkV4Y5nSyZdcaNx7EmueDgzVAsomEXJOwWhNltl7hh2JKYlhrD
         MSQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795930292; x=1796535092;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YYwSlp0zXIkMxZ/LebXv8YsavC3P7pjlzZ5pqAvztBo=;
        b=K5nKZiV0e40tQ+2XgXVG1Bs8uD3a4H4YTmrNIiBL198sYdthjkHwA7VIECAsOIKIKv
         czE92ZUCgqA3d+Vj6WOMxKHEP8PCyx603a8NF2uSzUdX/NCAL9A8sXesp6NYIzA5SICs
         YhvXjptxytXG5pFm+NXniTbR5Lvc0eqH7jSKGtTvvDMYNJy4bQbNbk3ubD1wedmZ4V+L
         7Rhgy0ROCmtM4TBtaDfydwkheOG8JCoDljMUgRp8y7jRdGor4K6pfCEsA1S7k3o+zXfS
         vdJKOHZmyXcCPFhWY0ph660A4DPs0BHcYu9wVNI1oOEIEy4SykSmGuEreryJH+mnQWpe
         cKNg==
X-Forwarded-Encrypted: i=1; AL+hErH0dq71rH70r0O+pN1ng2HQ9dIPyZlVwACjbc/C/Ho9p/Lgnmv2dNIVXKx7YelSuoXZ28Anc1O3mA==@kvack.org
X-Gm-Message-State: APuU4Z+soi+nVwCBFu/ELcRK+A8tSdHuBdUktmCYmcAfD7DXX6FIJgdh
	R3Mj0qUvzGt9MQDn0rBUqjn/825c/dTPt+hbbRnrOirn/mam400PbRNQ9aH/bZhUHIAMl2EYgp7
	hHf2LvvCAgkux8eleuNjzpNkDc3js5Lg=
X-Gm-Gg: AZFdTZd46o9mBPkPLGut6COjOn+6sWIyiRGTD6/K4TXbBKeg5errPENUf8qHdRT75yl
	GhaAYDg1YjebfhiXHYZnX8242sq/3R8BELMV1+J2kNzYVk+3qrgtggHFouwd58Zhd2UURuTTBKp
	rbNs915QPn8vo4ainWoraCLXIAPs5WtnI9HerI2P4HlnK5qIIS2eNnsxd/Y+534UFbw3T3gvSNG
	hFiZ+DZX8ppXVYndQt+SzUMTmxfAGgJf57JjFCzqWvkKIbipyqtf2l7UkQWeXyJAlJLbFou08sI
	cslYrYRHJ4Wj6e+cjZ23MrvsgojDR20L+7u/X2TVyJLCoxDZnVoZTY1QcXce6SGvRQFqUTBFK2r
	qO+qXITmyWLBWUtO3K07d4Qy2jFfwVR4MC0YjqaC2h6Se73s3/peSb1hIrCRaNpuX95/X+KS7ye
	4ylt1VmyTvcJNa0zx2Dmz49fR84wwcVg==
X-Received: by 2002:a05:6808:4fdf:b0:571:b166:3d77 with SMTP id
 5614622812f47-57a0af33b0amr35935787b6e.27.1795930292217; Sat, 28 Nov 2026
 21:31:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261128230153.590355-1-sj@kernel.org> <20261128230153.590355-2-sj@kernel.org>
In-Reply-To: <20261128230153.590355-2-sj@kernel.org>
From: Aveline Noir <jm5905938@gmail.com>
Date: Sun, 29 Nov 2026 16:31:20 +1100
X-Gm-Features: Aa3M54rdhfeMrgE0-C-xHqNbr8cz6ObI45TbwUZe1KWQBxVoRqTk0ZRV0jvO-_U
Message-ID: <CANOyQmGWWOd_BwEW+9wuBxwQu9DZGY5mcYazWjSraLw87Act0w@mail.gmail.com>
Subject: Re: [RFC PATCH 1/2] mm/damon/Kconfig: update for features other than
 access monitoring
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 6098EC000C
X-Rspam-User:
X-Stat-Signature: 663w9g3ar5cypfmrn14bxn5rj1gc6nf1
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1795930293-507834
X-HE-Meta: U2FsdGVkX1+8hgbP9nimlUi3G/o6iHMEIclFq/cG0VVdRy4R0FVb48dL2ulyJ0w6lYlx4o7pzcQfj4Wey8kwDgqWWA4+yG0X73c1VmfL5+fNAIU+RRKFJuoqRa4Hq9vjbmv61FwrvR+7cbPztJxelsBk08SqcfZVOP3pDbFizSDV0oCaaUSjNQWi8orukJBw0DhEvEvRmVU7uhmOG/TknAurhuTU3LF3ZtHYc2KNBHISg41vqy0aglKno2g25LfrVGpoFaqa8DDbs8POjgdL0r7zgfPsultioTLjwVH71W0m+BVfXfBr6ua25imFVIBxgn3NGiDZyOPVT/ovD4camwBmi8GLIjztGkabBkJcOh94Y2Rp+KajMJTzFEWMKydTDB96tXBs7iwTb2Bu8h1vCX7EdMuuoAH+6+bmQEAZkf2iQg2E3q1yBuWHewG6pUw6sYncxW8sErQcIwg4N058zMKeEI/rJDMHRS3gJQXmNIB+yjlyc1/b1F3Lhh1s/I7KdaQA+ehQ0FA5dyu7e74Y8VRgrtVQtRKeIdIhrDzlIHp1CQJPpgnUQDplRjBFbsEVFWgkRmzsyi+s61rUAjJ0exOpckkfPoDsuxlK9TbuiOWF1m9/s5ydofcj1uC0RlsLPsd09ACw3xRRPrkr4i8NvVDFJGhAvmPDkGnHZeuGlccv1aXDytaXxMUZRFSzudFMcqb09KVdOdJSDGO424r2x53MKP023yNtH/7/2syJCzCgAr+pm1884T+pxTr90L7Bqwn8XoNhXKk8TGesIA7iZX9QnJjeIywjTcGO42+INcrTomxZWxcRCehBEpw/XmuovMW7ARiNPvftbtIp1wQGzeUsQ9Xq6haH0Ap6XUsLkOMETcMmg8Mfdoi95qAIb+aFM9t0DU2WU3EGj0kqdG6scvma5n+8+l3Wg4pbickn8u6z/WkVCZyHj8Bw0HrWynn9Dc7iN4ZUKCccvsVTKvQ
 NF++SDl+
 6hyINrTwbdXlzu7/El1mQn7R3pWKy4QLtP4u+6W0v2gvfVFbyD5XWDQLZp6sOfHAGS25W/mK0ADgepRndLmD+q/XJNYsDUbteAWdNBRsy2vBWBf9i7mQoMCtB2Fc84nTlVQP/snF2zfXbHej18qr/HUfgaZdWbODKo6BYeZTiYZVzGUuZ6KYOpVCIAJ/hXD6wJcdBB8PlF2Hez0RhmFqEdwEvTAdRDFYDFM9fXrheQ90YkUCnxw47bEMf66VIj3v/mjLHIXKptWazL90C/09CZvpf8FRZETvBGzdmVINktEz/GJKkOzj+7FOMQkp2ysTuV/mi7ySKhmxD6+gwBqFKLcZ5cwAQhaetFspIjzgM7A1eN9JT4L8lE0VLb1PQ/G7Hab7vrhQHfHT4zpbz9pW9kkFEhJ/8vklUFfQs4/uRVJHayyprVHmHB2tIWWpnKDnxAfjitWRRA97EDC3TciZOcZBNAEK0YFbYSQK0EkrakvUvggJADxc0t5qd2RGMtb78QG0Zm9oOlGMgZKU6CkCP8sFi8QBOFBv0krTYij/pP5uHLSI5r/T5gd90AN1pDolsK/LVOriCbZEvE7NYcRf4z/ZOoc0HM3j3mPhUlgNDYojzGJHLdD8HSwh07bS+GrLzn2MayWEQOifzBiglyn7HcYa+BMtknrK/DSECzg2GLYGRLyD6PyD3bjENuw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi SJ,

On Sun, Nov 29, 2026 at 10:02=E2=80=AFAM SJ Park <sj@kernel.org> wrote:
>
> DAMON was initially introduced as a data access monitoring tool.  It has
> been extended for access-aware system operations with DAMOS.  Recently
> it has further extended for general data attributes monitoring and
> attributes aware operations.  The Kconfig documentation is still
> introducing DAMON as a data access monitoring framework.  Update the
> documentation.

LGTM, so

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir

