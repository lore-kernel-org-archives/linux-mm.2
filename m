Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 35BCB606A334
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 20:15:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A/iZO1Bg
Received: by kanga.kvack.org (Postfix)
	id 3469C6B05B1; Tue, 22 Dec 2026 15:15:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2F77A6B05B3; Tue, 22 Dec 2026 15:15:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1E62B6B05B4; Tue, 22 Dec 2026 15:15:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id E14016B05B1
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 15:15:23 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id C983012041E
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 20:15:21 +0000 (UTC)
X-FDA: 85572723642.12.6ADD65D
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	by imf14.hostedemail.com (Postfix) with ESMTP id A78D310001E
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 20:15:19 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="A/iZO1Bg";
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf14.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 209.85.167.52 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797970519;
	b=GyGTsNfdqcZxINWS0ZPl1vocIISWfltnKiuBZuewZQZ/zQ5QAsOCACEpK2ZE3Q8Tjrud8R
	hm5DwWNPFWPDKxiBNCtEGWqvcl50akKow59yq3BALpp5ZCKDrmv99obJbsx3hs0c0SRk7k
	9x5vQMknhnz0Om9YCr3aATkCnvYOKxc=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797970519;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BYKZBbRKAVOTm/Dcyn8TgUgb00xYmCWDberiJxtOsKQ=;
	b=gIFevAZW16mb2IP+7ZkIyT631AR7/L6rKWa0FVwYwt8uqDae7XnxEg7LTnVPAu7HSJPH4M
	/YgPlGELZYoTy0k2siCRmJnHuOxC01D4xHz09tnHNSSGZqH/VZl0HxU4P6x0zb+oINZJax
	C3w1eYM7hRKrJ6VXb1oOJk7pkl7eu9c=
ARC-Authentication-Results: i=2;
	imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="A/iZO1Bg";
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf14.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 209.85.167.52 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c5c0260906so342452e87.0
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 12:15:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797970518; cv=none;
        d=google.com; s=arc-20260327;
        b=EGFMK4ZK0kWWJIIMnbXKb6LJRcSO0jqBIy3s0k+GD5TCG217XMELrdXjyaOnSFAYFY
         FNXON5NtgXXaCPb6urI0uUyLk/Vvg38xEXe0jdmvVJ6222BiRAydr0ptKoUubjfUzwuV
         7y4P27jKlocavKwl11Pe4/+8qj7TgE82fZCvNEBAzLxMEQk/RQPGAxydjoq1arRn65ak
         lnl4nR7y/U6b0e2ZVF62m6GCvcJyuW4dDkDUm067L7MD1zbePPcfg9VRSIxr3yf36fYe
         HV/6qp7SQ4Ymn+sEVNgEjt5VWmpOBEIdfrVQsC2SDqTW3hKB5JeodXLhf6hNnCwral1t
         8rIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BYKZBbRKAVOTm/Dcyn8TgUgb00xYmCWDberiJxtOsKQ=;
        fh=KPVJR7WglCdpXgrmDmqSP3Wal93+lbPXSp0+tYDCl/4=;
        b=SA4KrA35pv2Dtl4fofm0oOuJ8aYrB8G8ItWRpmK0CLu1cXPGx/S70DrZoNnHFORz9e
         8CWFIo1tx6520FOzq/J7flTyoFaF4dYHgys0cFPLLn1hWO4/ZVh2tV66GWUNbx6ZVpk4
         es2+MnYdRAGWw6ugX0Z/z2EIg30Z5CVxd2/AyuOmMsqJkpYZyBvjAMpQ+IixL7OtHI0x
         o0LeFbpyX6ThP9TD9CHqwc4KcWlm8Cx5gAVsbZ8yX/LGzb00roilvwGVlXBfp6T/KFsm
         utNVL4V4sLpnQoZ5HrZcydSni3XuCnqUxiiFnI8ijG2d1L3xUWEorjoHQs9x1PYkEBlF
         Kp2A==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797970518; x=1798575318; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BYKZBbRKAVOTm/Dcyn8TgUgb00xYmCWDberiJxtOsKQ=;
        b=A/iZO1BgyQeLV8/eMAuW5W6ssDHAKs+Ll4bTw9Zwxr/vWElfP00G7BJB6qXSudF6z4
         x2wBc9RUkCCEqFciSRaTSjKur3Nhu5R4PAKxvtdj44if3XkOzg7N9gehpu92DUwQbJQe
         yhUFYdivsAhijVZfrzLjFHbWDuXvXr8Eg6K0QEWFvYlrDh+cMZZ4SVTnwoTN5k4qZVVf
         8MC4EqBIPkcP5s1z9V4vx7lh2+Q4oUYNa3BiHMgWk0sypqknKdjd8Wu+SFeTev3oWVcA
         8Fhepi/TpQfcKb4LSJeeaBzxSmkL3mkdFK+w2ptGRYQaU45Dd2BB+pQFxW23rZ5bkd/v
         87Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970518; x=1798575318;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BYKZBbRKAVOTm/Dcyn8TgUgb00xYmCWDberiJxtOsKQ=;
        b=CFilQ+A72iBxUkSFrONj5ZqkpuqQ781Yqt39HXyx3/maRb3ErAXRxRgNOdc5p3ro8+
         nhVWUgRmW5J2QKCbRUQbUXdJvwQJ+/s5OxnBteV1urqfYjk7UnrIu/z8hzJqh/zptG5I
         HDVhFe/xgE5BfqBrmgtefnNtyN0XaGc7VOs4Leox9rEZI4N/zQw8FXHvIKlmo+8IHDTx
         qZTxnQjGpK7Yz4eSLB2zVJJezhOVuzEC2kLEopFfMr+MyBwcsB30Cr4kuRopWOkDTIEK
         cM9MZgXX1M4gk0ME22EG89lZ1cpP8hSQRCT5IBMuy2Gq6qFC0/Lt3BuTg17dkHNzaf7d
         /mlg==
X-Forwarded-Encrypted: i=1; AL+hErEoB/WBm7QqSrcurjIy7pye3ld9x/AYTwtAnxHcM1ZqpTwXr3eVIceqTWPo7wldT0HKE8hYKh0qwA==@kvack.org
X-Gm-Message-State: AB4q+uHhOqCcPxmGtdTmJtJEl0QHidOx2E0dSTNvqxfO1bSgTXJcmCS9
	WCFm4C7Cf7bxXa0zu0kCohoMO4Bf9JnvEMeK1g41Ub6AlXLL0mjx9GdGaO90154YcSfWEaeH2oK
	nJppmkLUbMdvdhfy4AzrjScLnHS86/V8=
X-Gm-Gg: AZFdTZetGmjbqqiw581H6Su3CJpw5ImvX21QG/7zhIqTJZqd2XJwgW2E7hIXMmRvu0l
	xrR80IGRMP+SXuMyRzGx7rR79cxp38RrsrpFA2f2Vxt+ywQX46yGgH65mSTwgnY4eO8fjL2Eat/
	OAfIQYg34kwrZYb3QkbP2vTBo5DYSQD+jipGgcFkPNGzWvYI/uy3pAncnTQQleQRk/Zawi/rwes
	3eCGsFXyEcZCzGNNHAh2RboM3+f7mL2u2qjKHskiN1SO9aLTbEhj+/0bT3YEsslI5jfRXNzsJft
	0oA2RGihHNDNPfbAN5f5tthNz36iTOfNIG600rNRsOVYvnZ700xqLE3F81lj6Dw+nxHHGIMpH3W
	2FjKtdhcnI8Wa+0w7t2qnzvTaSAsXtSlBen0CW1QmDW/+6n2O7sMDIMaXzA==
X-Received: by 2002:a05:6512:3042:b0:5c3:a80f:ba1a with SMTP id
 2adb3069b0e04-5c5a3d00d2cmr813947e87.23.1797970517463; Tue, 22 Dec 2026
 12:15:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
 <ayq3lrKLGJKSF6eq@google.com> <CACpmpofnM+VO8U6XbusUmezbbW7hi4Qz1TQnmTGPMbu1OTpRrw@mail.gmail.com>
In-Reply-To: <CACpmpofnM+VO8U6XbusUmezbbW7hi4Qz1TQnmTGPMbu1OTpRrw@mail.gmail.com>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Tue, 22 Dec 2026 12:15:04 -0800
X-Gm-Features: Aa3M54pAd4leXmIOD5sT4FHAyTQgs7mu1BosiTpBcHxw0nJVF6nDsAbwvh9xavA
Message-ID: <CACpmpof3GSNBFZm03wOGsPh16cspDrTmqq1tt0XNgiC+Cf-EAA@mail.gmail.com>
Subject: Re: [PATCH v8 00/10] Batched zswap_store() framework with compression batching
To: Yosry Ahmed <yosry@kernel.org>
Cc: hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, baohua@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: dzfkmrpgftcmth1a4yzdz47stdstxz7y
X-Rspam-User:
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: A78D310001E
X-Rspamd-Server: rspam01
X-HE-Tag: 1797970519-397735
X-HE-Meta: U2FsdGVkX1/QTumKaB7fhHWcTK1c16HIUPA/WhzQxoXRBHXxFBO9Cga9m81OZYyxuVEWRzO+3Xe2MCOdKddRRNJP2QCNzawKjk0STNXJnxjTX5qnq4YoL4uZysrFk4mUxvm7BBPBUvZlkImxqwqRnHlcNb06sVqhl9MM7eK+7MEjinATKDinubq98uxlzXqBAhW4LaLw04Svp9/w/JLhiukqRgaAvjMmlQ3SVRcj77YlBGGRFJMaLZBn/hZElERrm/kGP24zeH7NY/ArQV4ixDLx4CPCRnl+wRzLPTqAWw2IbDm3kuSpgFZzqW9HvZ0DydYN/SrGILWN1bk6aWvWWAl3PyNFyi4L81t2JHgnvKb/tQhU8lll0Vv/aetL2nadBoY1z5xiMpKPZUIR9NOfK20U7WjiII+DN/o53MSgCAJD7MkTlOa6HMtaoca9aT/6paMBZ2bGU2oLv7eBvq+TdDYC2kz1+0oX9WAqpOpQnOkHLJhT3HcafN7hTbUur1Dg9J/yQGzX5anmWPxIWT27IxR8/KPNYcDoUSfsIEAxTz6uD0MS9Ej66KAsOfAaIQC9iiAwTw9luxePEpKV45LatxVzvWdP2mEr/+t1vb/Xq3th3z4b7jDC/pZjHFzoP7ajGbTAaUJ34EP2X2Cqly4ZC1PLh73ZqOwhLQt2+BOpIv2gL+n0dzfpUi+GAsEK0je+OEOWsp2pidJcrLprMqsA2Sm//0YzPqOE8+t8XGB4/LaMpByvHHkrIUnpzIeVHg8gHZWz0ZdCmvnwL4BI1I6IcG2iASKc3zNyOyjzIEtyJyrEHACjNOpK3ZFvxmwhEIQyKqdpwz22wF0TxDl3u7Zks4llr0KCfIn7d7zPBjb1J/qYK7VlFnCLipkSGhjZ8aftgSpPs9GfDei6eZh565hsjqrgomSvcaIfOSMcw6KzFwncizTi8Y/YyEWgtLZh9kfeDDWzHDUTfb+0qxtN/oM
 197rlQFD
 qFoVjKjIORchwP2p4HyIXbFnMwpkszNT1l0QwfiViJ9hi/vK6wcMNUpezrv9SGD3XzAMnND4eDNl0oKCv75urh8a7LeiZjLQGqUy0axIXF0qWqZZH+rL/pSPO0P2ee7/uddtywjs//z7ksCsLgAyMESyyRHvrZuQ4u7Xh4kjoow1Ba+hRKz9S9YeTv9YFBDhdzJhlY7IYRWv/+jxv5+dpJ7V610uhtKTO8kSoBrSlYJSINNtNyNSWiKW3mEJ8hcJUO2x9QPPFiqZQmgMFVdNODvQgF98cw3vIbi8XZWkDQWWAEKSxU8vXpXJt/g46Eqxe6xhr+F/lzDySd8HPzzcTRhwcDWWfqnaQ+U3uTSJvwL31hDXZxPZxeWm24p99iBVfvwbnpf69Fk2lp3+OTxJmG1gch3UKUkJX29cMOEoEgwftaj2D0EQm3e43j+XGUOJae5gisx+4erYQhbONn8zQA/iTQsYu4HrEu2Zsa8OG3wHPaoTaQAMlhg3Nh8KK5K1p9Cp5womkvKxeI0WTuAsqLJHJD0ufBml83Wqta/E/I3jPtlNVmaBP6gd4KzwUXDwZQA4GfpFIxfsrEU7pVxECj6fIPdluPwzR6vrPf2qS+kuxBexcPw1nhVauyuyXfG1/dqsZLNlL68SqDyj+hoS7DZGMyISRC1UI1Dixfdf+2y7mbhtsGZPqiX2I0ZDr39lzqs+94mCoWwi8SZsbNERbtbWWDg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 12:11=E2=80=AFPM Kanchana P. Sridhar
<kanchanapsridhar2026@gmail.com> wrote:
>
> On Tue, Dec 22, 2026 at 9:53=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wr=
ote:
> >
> > On Sun, Dec 20, 2026 at 10:42:28PM -0800, Kanchana P. Sridhar wrote:
> > >
> > > v8: Batched zswap_store() framework with compression batching
> > > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >
> > [..]
> >
> > > (B) Kernel build benchmark, ZSTD, on 94 CPUs with cgroup memory.high=
=3D 7G, tmpfs:
> > >     =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D
> > >     32kB, 64kB, 128kB, 2048kB mTHP sizes enabled:
> > >     =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > >
> > >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > >  Kernel build            mm-unstable    v8 zswap compress        Gain
> > >  allmodconfig, -j 94      12-17-2026         batching             v8
> > >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > >  real_s                       792.40             786.93         -0.69=
%
> > >  user_s                    45,218.93          45,223.00         +0.01=
%
> > >  sys_s                     19,609.18          19,056.00         -2.82=
%
> > >  zswpout                 308,609,490        302,862,583         -1.86=
%
> > >  zswpin                  149,674,096        146,199,176         -2.32=
%
> > >  pgmajfault              147,704,752        144,205,190         -2.37=
%
> > >  zswpwb                            0                  0
> > >  m32_zswpout                 770,122            779,214         +1.18=
%
> > >  m64_zswpout                 527,230            532,531         +1.01=
%
> > >  m128_zswpout                567,832            577,849         +1.76=
%
> > >  m2048_zswpout               238,916            233,277         -2.36=
%
> > >  mthp_swpout_fb                    0                  0
> > >  mthp_zswp_pct                50.26%             50.41%
> > >  high_events               1,509,536          1,476,912         -2.16=
%
> > >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > >
> > >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D
> > >  Kernel build, 94 processes: vmstats & zswap stats:
> > >
> > >                                mm-unstable      v8 zswap compress
> > >                                 12-17-2026               batching
> > >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D
> > >  pswpin                                  0                      0
> > >  pswpout                                 0                      0
> > >  zswpin                        149,674,096            146,199,176
> > >  zswpout                       308,609,490            302,862,583
> > >  zswpwb                                  0                      0
> > >  pgmajfault                    147,836,759            144,337,101
> > >  32kB-alloc                      3,132,638              3,131,813
> > >  32kB-zswpout                      770,122                779,214
> > >  32kB-swpout                             0                      0
> > >  32kB-swpout-fallback                    0                      0
> > >  64kB-alloc                      2,908,235              2,909,640
> > >  64kB-zswpout                      527,230                532,531
> > >  64kB-swpout                             0                      0
> > >  64kB-swpout-fallback                    0                      0
> > >  128kB-alloc                     2,581,200              2,581,140
> > >  128kB-zswpout                     567,832                577,849
> > >  128kB-swpout                            0                      0
> > >  128kB-swpout-fallback                   0                      0
> > >  2048kB-alloc                    1,564,567              1,564,578
> > >  2048kB-zswpout                    238,916                233,277
> > >  2048kB-swpout                           0                      0
> > >  2048kB-swpout-fallback                  0                      0
> > >  zswap_pool_total_size                   0                      0
> > >  zswap_pool_limit_hit                    0                      0
> > >  zswap_written_back_pages                0                      0
> > >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D
> >
> > I had my LLM try to reproduce these results and do a deep dive on the
> > source of improvements, please see the report below, which makes sense
> > to me and is inline with what I have been saying.
> >
> > TL;DR: Most kernel build improvement (which is minor, but still an
> > improvement) comes from patch 2, and there are minor improvements from
> > patch 4 that are observable via perf, but do not really move the needle
> > on kernel builds.
> >
> > Please send patches 1-4 (and address prior feedback on them) and drop
> > the rest, otherwise my NAK stands. I don't plan to spend more time
> > discussing, reviewing or testing this series until that happens. I aske=
d
> > for this too many times at this point.
> >
> > LLM report:
> >
> > I tried to reproduce the v8 kernel build results on Sapphire Rapids
> > (pinned to 96 CPUs on one NUMA node), matching the setup in the cover
> > letter (linux-7.4-rc6 allmodconfig, make -j 94 on tmpfs, memory.high=3D=
7G,
> > ZSTD, shrinker disabled, mTHP 32/64/128/2048kB).
> >
> > 1) Base vs full series (means across 8 runs each, with CoV%):
> >
> > metric        base (CoV)        full (CoV)       delta
> > --------------------------------------------------------
> > real (s)      1372.3 (6.1%)     1390.8 (1.6%)    +1.35%
> > user (s)     51440.6 (0.1%)    51468.1 (0.1%)    +0.05%
> > sys (s)      29278.8 (2.0%)    29147.9 (2.3%)    -0.45%
> > zswpout       374.1M (1.9%)     377.1M (1.8%)    +0.80%
> > zswpin        172.9M (3.7%)     177.4M (3.9%)    +2.61%
> > pgmajfault    174.1M (3.9%)     178.8M (3.8%)    +2.71%
> > high events    2.00M (6.9%)      2.06M (2.4%)    +3.44%
> >
>
> Hi Yosry,
>
> Thanks for sharing this. A quick observation: there is a significant
> slowdown in base metrics, as compared to what I see. Are you fixing
> the CPU frequency, if so, can you share the frequency at which the
> cores are running?
>
> My kernel build results (base): real 792.4s / user 45,218.93s / sys 19,60=
9.18s
> Your kernel build results (base): real 1372.3s (-73.18%) / user
> 51440.6s (-13.76%) / sys 29278.8s (-49.31%)

Correction per change % convention:

My kernel build results (base): real 792.4s / user 45,218.93s / sys 19,609.=
18s
Your kernel build results (base): real 1372.3s (+73.18%) / user
51440.6s (+13.76%) / sys 29278.8s (+49.31%)

>
> Thanks,
> Kanchana
>
> > I couldn't reproduce the wall-time, swap-volume, or page-fault
> > improvements from the cover letter, likely due to run-to-run
> > variance: even consecutive runs of the same baseline kernel varied
> > by up to 5% in zswpout, 10% in zswpin, and 12% in real time. Since
> > raw sys time tracks swap volume closely (~1,600s swing across runs),
> > a ~2% drop in swap/fault counters also accounts for most of the
> > cover letter's -2.82% raw sys time delta.
> >
> > However, adjusting sys time for total zswap pages (zswpout + zswpin,
> > accounting for the fixed non-zswap sys time of the build) does show
> > a ~1.6% (~470s) sys time reduction on full vs base.
> >
> > 2) Patch-by-patch bisection:
> >
> > Bisecting across the series shows that the entire ~1.6% reduction
> > already appears at patch 2 (storing nid in zswap_entry and switching
> > to node-agnostic kmem_cache_alloc()), with patches 3-10 adding no
> > further measurable improvement on ZSTD (all values are means):
> >
> > kernel     n   real(s)   sys(s)   zswpout  zswpin  s/Mpg*  adj sys**
> > ---------------------------------------------------------------------
> > base       8   1372.3   29278.8   374.1M   172.9M  53.54      --
> > patch 2    4   1409.6   29163.8   377.4M   177.7M  52.53    -1.65%
> > patch 3    4   1397.8   28517.5   368.4M   169.1M  53.06    -1.14%
> > patch 4    4   1426.6   28427.7   368.5M   169.9M  52.81    -1.58%
> > patch 5    4   1412.6   28935.9   374.7M   174.6M  52.68    -1.52%
> > full       8   1390.8   29147.9   377.1M   177.4M  52.57    -1.60%
> >
> > *  sys seconds per million zswap pages (zswpout + zswpin).
> > ** sys time delta vs base at equal (zswpout + zswpin) volume.
> >
> > In particular, full vs patch 2 is +0.05% (+15s, well within noise).
> > So on ZSTD, the batching framework and compression batching patches
> > (patches 3-10) do not show a measurable kernel build win over
> > patch 2 alone.
> >
> > Profiling zswap_store() with perf explains why: zstd_compress()
> > accounts for ~94% of zswap_store(), leaving only ~6% for everything
> > else. Patch 4 does cut list_lru_add() and zswap_stored_pages
> > overhead inside that remaining ~6% (shrinking total non-ZSTD work
> > in zswap_store() by ~20%), which could matter more with faster
> > compressors (e.g. LZ4 or hardware accelerators), but with ZSTD it
> > is too small to move end-to-end kernel build time.

