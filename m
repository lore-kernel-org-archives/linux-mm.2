Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 88E33606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 11:21:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dmOy3yyu
Received: by kanga.kvack.org (Postfix)
	id A355B6B05B2; Tue, 22 Dec 2026 06:21:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A0C776B05B3; Tue, 22 Dec 2026 06:21:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 921D46B05B4; Tue, 22 Dec 2026 06:21:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6A2846B05B2
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 06:21:30 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 4995D14029A
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 11:21:29 +0000 (UTC)
X-FDA: 85571378298.21.713501A
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	by imf27.hostedemail.com (Postfix) with ESMTP id 5DE1C40003
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 11:21:27 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=dmOy3yyu;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf27.hostedemail.com: domain of kaleshsingh@google.com designates 209.85.214.169 as permitted sender) smtp.mailfrom=kaleshsingh@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797938487;
	b=0UPRi4Eig3X4sTfQ8S/G2Z5nq+tBAFj8TUU8TIFZkUzDkLO01BJfmMLclZ8aDtORpwghGD
	+QM1QDCtmRaNJM56fZTkkkBfIUrgiXx0b49EB+v6KqJQmkL6M1bghMNog4hF7J/HbO9Ajb
	kG+Qcrgx3roenDldf50bwsuxHo4M5Ys=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797938487;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=I7B/0cKVg9txRIXwxkjdbYQatsu3Mm14Lrds10J80jc=;
	b=1SBBeACquKAQuRjStRT1fKjZ/n+tev9KGSP8zPb/3bFMZvvzgiuAAWgwTcYUFS122426s/
	SbUhz2Ghw3o//2uYCyuXBYKYlxt4uCJnbHaKOxVSkBkxEVszPAVg5xLiPbR63+qcw1U7MJ
	glOOIi8Dwqsy1yiXErjqsBq9UuGzKr4=
ARC-Authentication-Results: i=2;
	imf27.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=dmOy3yyu;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf27.hostedemail.com: domain of kaleshsingh@google.com designates 209.85.214.169 as permitted sender) smtp.mailfrom=kaleshsingh@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f75a56b914so56875ad.0
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:21:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797938486; cv=none;
        d=google.com; s=arc-20260327;
        b=QoAIeCn4PmkkbKuppdxidEInT/cwrwD0HOq39q1/XxOkH84cLqxyb5QR3nGqaVLAye
         eMPaNmL6NXzo71i6CWpcfCzzpmHXqz1paWc09uOupo0uAxH+VzbDhWEdWZFPrKUTmNho
         ZByDfg0xEXVanJXfXb6c9pZ6KzbQSMt1Rr10IUvnfS2ZEX+LqXMtueFgToV39Wjuouza
         3W5mYp3g5K5yUSFAZ/APHM+gKhLPLRY+hsOGJTxrccGaOtufUTnhSQUpUDs5Wt6sS1hJ
         sb1by57vQgFKFc3e5+HeRtIonObPhvlHskpsXxEOux4Nk7Qo+aS87OqjGpf3B9aLhlgR
         3wUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=I7B/0cKVg9txRIXwxkjdbYQatsu3Mm14Lrds10J80jc=;
        fh=zovDHaNnmWDPyeq6qO8RfTLpksaNkrzr+/rIFFe+7UY=;
        b=szd/dLj/cf01HGPPt8wkneLp+O0zDjUtpd/ZfmfVG+jqAsJB7hJi5VDDtU9i35S1HH
         uo+WTaCkDiafYXDnB/Z8/4yYKGERQNPYzcQRjWmDpd7k45sMbtdekrToVqQh0ckKZyKD
         QriyUpx2HCk2zJq67ji3H3KTlVdjr/aigkTBBUSDAZYzVgakNWswTC9TCpByHavxvuFL
         k5FatFwfCwyxdMXstH0j6DRrB1FkNhQVuUrtyx/DCbCFMTrJaI5BNjIFJarXh9vn+31t
         qiGR+/3jjozPlZzoy+w+P4XfnMS7AwAgto1c5ASFcGBvNI7K4A79Rss4dSAFpnjsVY07
         KDtQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797938486; x=1798543286; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I7B/0cKVg9txRIXwxkjdbYQatsu3Mm14Lrds10J80jc=;
        b=dmOy3yyumZZuSnUyDnJSw8Rf10uXbrnkt+zgmjo8LKL7XNF6IOPEeZYNaKGqbbWnu2
         lMdA6IZJSEaZKVkUmc+BQZ+9ZVKqqwc+QPGqdWrbQ2cMV/RviP5Tmq9U7CavgN/aXepp
         18iYRrJqKPArQpzAp0yZdCeQo8YawlKW3Rt3a0xBV42W7JcOd6Ga1JAVca8BoZxhWdUG
         U/vpZn53oImA9E7MV24G2i5ampyNcCY/LR8Nkn04ZoO5lf2YF4m/GBlT7fAvwOP08iB3
         r5ILJ96rgPgMNtrDaNpNMhRNITGRU+nUY5+auaTFMTYlwfxjPr40tOL2Ga7z4Rb89iGD
         1m6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797938486; x=1798543286;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I7B/0cKVg9txRIXwxkjdbYQatsu3Mm14Lrds10J80jc=;
        b=xsIVArL/8ckeacOs98GOt5QzH1Bcz6x0uglfHkeLi8eTgHoxcjHb9wFHjyhmQvdACv
         yWoZ1cbJEZtrLO/yMVAyBC85ZAnAgx3ShiMgdxCS0AkTC2pcr2lS8No3ybK/IBU+JvzK
         XjWxCxXjBe+3+tbkTY5P9M8h60IIceFX4uPEADOBRJAP3rBVsYVWecwXYgmca8NL2eUj
         2xY2PEYFRbqb53GSFUBhsOpVYt9ZNc+OZM63Dm4Qh6HFBNEkw+WWX0BNCgKBLbodaJ4E
         s6ClM69XaiMqBSqa1uEXIkPBpQzxhf6BjIXcaqvos5FnsO7mvoNQsp9jUFroThilFic+
         sc6g==
X-Forwarded-Encrypted: i=1; AL+hErGHe+GgfawHkMMDpC5R1HRojO6BbHBKnPOgbT+Ll25PMt9x1mSSljgLnNBZJShUGE0nGzAUsuZONQ==@kvack.org
X-Gm-Message-State: AB4q+uEOxaghnQo9l8PEjsjyxKsJtsMKLz5P+XxTSsCZAYi6vuEY1vHG
	YQ5KhiVRBs/1eVpskLxpzXdKYNFcXUqz4kIA6sKo1SYN7VswMgXnJrmDVHaPVl6vNQRIu4Pn6xG
	NuIKjq75VMq9pMaPJdFK1aKjTpxn6Mds/pUVL6JMz
X-Gm-Gg: AZFdTZf4hYjehTh/IFsv9JSyhe0HZyrAiXE8I/pXBm9fS+1zvYocU4gGljn/ZDkBPp/
	DlWPuIlY3r+Pye/Z3Mvyq1PF1lC3ov806xs5rZM4PGJLkTs+adnstzAusdbuSObPlsROoaQ+5af
	jrK0ESMuV4G7HcO1z8Uc7f2wsPgH5X3QoOwiAd5MYweySDGnvwBCrLWmc7JDEnMf5OZ/4KdP4BR
	/pO263OIi6J6hBceatx/DrvbW3yZ4nVZ5aPGIpC6tbcv/gQNNQlZAmgb+6lbTqwQBbGDtiUsHu7
	zKplPWznwRgCJpmnLNQHI731ws53V6zh3hDD9wqJAfZdcwD+rdBkVoNN4JYX7PAI79Xs/gRHRMX
	dZfZD2/SGtQBZmcMvQYp7qKA8GG0b65bd4JbA74FHi1h/kGFd757sF54iyzb6
X-Received: by 2002:a17:903:2f81:b0:2f7:1cd1:eca5 with SMTP id
 d9443c01a7336-2f76be1f47cmr1756575ad.36.1797938485625; Tue, 22 Dec 2026
 03:21:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261222083919.1847464-1-kaleshsingh@google.com> <2026122213-energy-unlovable-adf6@gregkh>
In-Reply-To: <2026122213-energy-unlovable-adf6@gregkh>
From: Kalesh Singh <kaleshsingh@google.com>
Date: Tue, 22 Dec 2026 19:21:13 +0800
X-Gm-Features: Aa3M54rg8q9BQ-17t5wtLTJczJxQoEHt7IZ1dJz56AQD87WQR-ZuZDq8NRsgldI
Message-ID: <CAC_TJve+KiWeu7XeXM95ww9f-vnXeyeCJPU7E0EmD0o7JCckHQ@mail.gmail.com>
Subject: Re: [PATCH 6.18.y] mm/slub: tolerate faults when reading a stale free pointer
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
	Sasha Levin <sashal@kernel.org>, Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	David Rientjes <rientjes@google.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, android-mm@google.com, 
	android-kernel-team@google.com, Willy Huang <willyhuang@google.com>, 
	Martin Liu <liumartin@google.com>, Suren Baghdasaryan <surenb@google.com>, 
	Mike Rapoport <rppt@kernel.org>, Will Deacon <will@kernel.org>, Quentin Perret <qperret@google.com>, 
	Oreoluwa Babatunde <oreoluwa.babatunde@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: h6nj8ih8yq7kgyxorr4aarxfp41pa65y
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 5DE1C40003
X-HE-Tag: 1797938487-155528
X-HE-Meta: U2FsdGVkX18wXUGfmUT8cjbcJSicW4YH/5m5UiFwiwnu+HjScn+V8z9VQjEmVwOhSuHbIzjHPfi9J+qBvFmyRbXKuCd4KxT/2mOyc2PJoIWNiirrCtX8uVECS2ffZF3ij1X9o8/HLRXxcZRL5kAl/+Zx2gRaaFOgwmAo2g7yLOVBMpIfm9eRjno28kqPnHD681Cx6rH8lFYtx9Pl+CYXoWq7pb5sIhBCdoLVY+RlLGVfS3Y7WUBydFpH00gHDRFgVT6+IBtQhpI3uNPAy4gPT0qGKihKlU+Uw317fv3L2H7Pe3LT8+srv+4pvzYGRmvQEscquBZKvGEv9vvvF1M5Z0941UHUcjVEihSmssQNk6JRV2xlceWDdDpQI+xfjjGKBI7kGQwOx2DlK36O3fn02jz81nKG7kIJ70ZgCCwx2uEykHj0qN/1JsYdmop462Kk5psQjOGQil2f89opiBpSdCrk4e7zJX3ky1+HAmjo/IGA42haBMOs49u21Sd0sdImErY8Wn5pu+/z3HnKhAJGnAIvVkz+YrKxTL7MFxDMiE68SsAtb7XIYzm/8OS2mR4ZkpWooI4hzRKpZxLjFahoz+ge2PxGGurFjbbAqvJ5/tZVBkg9Cm921q8+3L7vco/f8zY2iZXoBFiYJ04B4+kwSsX6KuueWrTWdo5/lhPtAR21LzZV/uR02NOkzirbjgrFddZLbQWX3lNk6QiEVplCnk6fjpIycelFS+hUfQq2gx7OBw62xTOofoR3WFs3anHu9DEfj1GVR3yWNEx1ibPPySzEDU5ZSd/GcmRS5RX4TGlOOZPwCsDLktxot9ZopM1QmzJn0JzwgPBi/LYGTzab8IgviZg2wJt84mSEvOwb8lspNVzsr3IvfHerHTYMrmleus/qucn2xNZSdjB45GMQZC9jziZetS8AYY8Np1vAZiQNDHro8klruaBecYoTrbPuQ5zSBRpR9cYUINHhET+
 NuKlzmkr
 oM0Qp16jdtIs44fc5PY9ZvJWF+HqRFq2Thl3D9MJkVpLvWh6F/V6yCK0ww9S9QbzapglrSiaZ9amy8yjDYqVjosbgF/SX3Xg9Nm2qWfoquuYHlDkvolB/pY+OoX/6Ald8++HzsDsrbG3YiTrs6adShgtlRlSGn326TVoEhVXyyeqf0tMWvnKgvjWcYFZ4Pdh9dw2ZpjRPR4Xcsgj2eNJYdmFPqbqM3rfLpKo0NZZICN8qPYjNx+zDeDx/v6BQPJexDJ/wPyfXMnGQqdZtuHESTQEK802VQjUjBTK8BQT1E4abzWcyOMYES+jd010vlD1N8m0Csxzk97fPRRglzdzJb/hbOpLion/P8hJpOFqQkJ0y5gLgVlMPrNYofgkxEJIk7vctV45zHGJMZreqU43Atwiu+TDaSCc7AoqeLST9HKdUFIrBW4zijBmjKozIWiOn07yQ8ZO9OqMiu0mmCzoeTHJnGrLHjd/ZmTQfXwtJGhbBdD6aZi27PEhO6OfPRFZ+9/j+jKcBueFRmdET83fp811FOhjHsCUIDyZiswuI4kn23Bk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 6:13=E2=80=AFPM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> On Tue, Dec 22, 2026 at 08:39:19AM +0000, Kalesh Singh wrote:
> > [ Stable-only: commit 17c38c88294d ("slab: remove cpu (partial) slabs
> >   usage from allocation paths") removed this code in v7.0 and cannot be
> >   backported on its own. ]
>
> Why can't the whole series be backported?  Why this one-off?  It will
> cause problems in the future for other fixes and backports as well, so
> we almost never want to do this.

Hi Greg,

Thanks for the quick look.

17c38c88294d is part of a 19-patch series [1] that replaces SLUB's
per-cpu slabs with sheaves, and it depends on sheaves support added in
v6.18. Backporting the entire series to the LTS trees seems riskier
than this small fix.

The fix stays inside get_freepointer_safe(). Mainline no longer has
that function or the cpu slab code around it, so backports into this
area already need manual work, and I don't think this change makes
that any harder.

>
> And if you do want to do this, we need buy-in and review from the mm
> maintainers that this is ok.  Please get that.

Makes sense, will do. Vlastimil, Harry, would you be ok with taking
this as a stable-only fix?

[1] https://lore.kernel.org/all/20260123-sheaves-for-all-v4-0-041323d506f7@=
suse.cz/

Thanks,
Kalesh

>
> thanks,
>
> greg k-h

