Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8997F606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 08:28:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=MfI6pyih
Received: by kanga.kvack.org (Postfix)
	id 6A12E6B05B6; Thu, 17 Dec 2026 03:28:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 649576B05B9; Thu, 17 Dec 2026 03:28:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4C3026B05BA; Thu, 17 Dec 2026 03:28:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E14946B05B6
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 03:28:24 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 788E514024D
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:28:24 +0000 (UTC)
X-FDA: 85552798128.02.F454DA8
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	by imf02.hostedemail.com (Postfix) with ESMTP id EA53480017
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:28:21 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=meta.com header.s=pps82601-s2048-2026-q3 header.b=MfI6pyih;
	arc=reject ("signature check failed: fail, {[1] = sig:google.com:reject}");
	spf=pass (imf02.hostedemail.com: domain of "prvs=081156ce38=alexghiti@meta.com" designates 67.231.145.42 as permitted sender) smtp.mailfrom="prvs=081156ce38=alexghiti@meta.com";
	dmarc=pass (policy=reject) header.from=meta.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=fail;
	t=1797496102;
	b=KFlT6BT92YMIvPcNxlKwrkME1kupOEDhubgbne+e7NjoS6ConJyDD3z3F8qsiaZpHD6Sck
	D9hM7Ay6kfX1xBByIs4f4lozGinKrN35S7+t6tLW35jbyn9vXIYt1A8OFAU9XEnkzaL37k
	f7iLd5eFw1bSdnxJt10VOT2pvPF7BjY=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797496102;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/4Eyx2O+FdYn+trI2IWw1R/R/Lexc7/HEg2OXJXe964=;
	b=447KyhUnpIRFcVDfgVDR5PzrXiYTrLPM1nfzoMdWnQKEmiq+HbfSO5YDD3fnerW8+oyxZ+
	9iNq+c9RuAQuaUzDiXkGFzJyb9ppGpM71h5CiGjoTIQcGRtxokm12iFk8VRXbnYzdYjOiU
	SeUSFcXjZnLWlsIaq+dR2J38aDQ5qHc=
ARC-Authentication-Results: i=2;
	imf02.hostedemail.com;
	dkim=pass header.d=meta.com header.s=pps82601-s2048-2026-q3 header.b=MfI6pyih;
	arc=reject ("signature check failed: fail, {[1] = sig:google.com:reject}");
	spf=pass (imf02.hostedemail.com: domain of "prvs=081156ce38=alexghiti@meta.com" designates 67.231.145.42 as permitted sender) smtp.mailfrom="prvs=081156ce38=alexghiti@meta.com";
	dmarc=pass (policy=reject) header.from=meta.com
Received: from pps.filterd (m0528007.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7e6Od2534865
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 00:28:20 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=/4Eyx2O+FdYn+trI2IWw1R/R/Lexc7/HEg2OX
	JXe964=; b=MfI6pyihh0FJEFzasASye0NXNnN/InV6EJVmGyjpp0FdCCk6hEmnq
	F3zrqWO0fiXeSPkuEY7ViOaEAp00RiLaCwbTv+UZseNsWkh0aOe+gd7sUkY5gC1K
	64zWcimKwQcvU8OY3evMIJbjaIMQ5YgR24+FUuANTrqPyAtrY+iBAsgGp0bAOwtU
	bJB6dlgKAoFy9DkqtCLB/OiGdrbp+mCg/HXEZRBtaTbGje5TywS+W97XWlzpYjG8
	CKitm7PzAXDQhx9Ly2EyfjHB07pgVEBaxbPIirjZlnLw2H6cRZOCPy4/SrvQKLiK
	GdpnvPAQvAokDQYKj/7lBoP0g+SAJSmLA==
Received: from mail-ed1-f71.google.com (mail-ed1-f71.google.com [209.85.208.71])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jm5bx9u8k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 00:28:20 -0800 (PST)
Received: by mail-ed1-f71.google.com with SMTP id 4fb4d7f45d1cf-6c420fce723so314515a12.3
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 00:28:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797496099; cv=none;
        d=google.com; s=arc-20260327;
        b=F+wvjZ/ezihQAb5WGKTGsy+QWk1c6tDt1LCyGszD+9/fxY4fDbb7TLamlfaZcEOY9J
         6WVcZYvDN71HNdYflsnK6OPlcGodX6CSMMUuarpo/IW0nN+fawBvSxJeYNlD2IqzT1nw
         2JnZfaCYzFmAnUjIBDTkdLkPaT8BbSiMdti71ysXzSV5pA+f40yDklMoHgX8CEpEcSep
         FQD9uVW3kqmFrb9PePwiUCc1z62POYBo7Jx2B+4WeHfaVCeGzBA2eqf/W8vtCJjk1rZB
         hUurdNp+0cFe+yQ43ctwGZoVHVzd8utWJRjPgUbctMGSaVbaZE97tpz6OXvhu64pCmwr
         U1nQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=5LjXMk5i+OJ682X7yLZkN13GxxMxJxX/ObK/KJJKVKc=;
        fh=C0KmQrtfpJ9caGjjUZxJIYoOFKwdxA5+9K+dJ1/xiYc=;
        b=gMqYDHhw3fw7pjgWjre5rG/lCOyh75Gv20ThmSA5hYJ+VVFapoAzw5gl20Hb3WKFz9
         4rY9qWQJkVoPm37H2uJmtjm9ljEIDXOSRXHlevgOZss+B/5UIHJtPQFrDfRtzGARzl3U
         FHSzjnhnI9b0uS061Yhn1q5is2ZpIcJdUnp/C+tyfjdeNxZKXxhCny+yLk3RdhUMGIQP
         slqTMMva6I1yfkb9+gebCNz3YkzfW8A/fBTI8SQ1G2r60BdFQ8S5/FSr8mBodEp0fWsW
         HZvXIf0dT+5pNqFFPTxKDMnkyztSRPgPdyqSY8005zRsqbq/kjRPnzWUkYV3Jv7vQv+O
         SRXg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496099; x=1798100899;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5LjXMk5i+OJ682X7yLZkN13GxxMxJxX/ObK/KJJKVKc=;
        b=CHcbm48m3rtdCzsQXAD9fhF4LadQ3sYTl4pmS2aRvWuP74wuY6HYlEXheHDVU2pKLD
         ebffETGw8mySmfNspbe0MjBUcoIOkxHh9+8qJHOJd6wTzoIGLtfd/R48proaWrdKZlVp
         ajCF8/J6ME9qFhcjvt44z6MpJEClHKtr2yxdA4rs53n1pWXoVCLJ3w6wmnbCFOoZiIcW
         tK9qjAv8h5UdyP4adqrXt0fCx7w8NqyK5RDygOj3ReorqgdPUFL4zCJqfzJqWQQzNYx9
         cF2YCJATJhET2Z3lxaYCWIo7nwRxKzbyJNMpqJhqrRv1/mOkBGpk5QL4soIs4qnL/mrE
         gNxw==
X-Forwarded-Encrypted: i=1; AL+hErEMAcZyqzdyn8Dj8nY2xA9OIuOTx0Q1+oH3SPxZ/SJTPzuzo6r60ZeO/j4ZwgsHZguqyfesKeJSnA==@kvack.org
X-Gm-Message-State: AB4q+uHaISS7gCFt5hoQEzI/k2SXDbN6U3Joy4cTl23d2Q4EMJjm6RIn
	Xb4zLMmWquOMnOAy4vIoQndSJsl496jQk9KECmJkt0LW/ybYBzquKE2iistW0UYvwZDIjcPXiPK
	6vwC305andkfQzGu7wbFE12D6vw1ctwE9w+ImHFZkeGfBt3HCNxo+vVlLf7IzP5OZlSIOGnUERR
	+NcNeGqqIczddgAxP+evRLcp+bhg==
X-Gm-Gg: AZFdTZeTju3vY1IkEPxpRjEFhTx2DGXuvx8lrvYp/yMnBnIDhWS06ftkISjBqD9CObR
	WCXs3YcMEnUfayo7T6hwS6dCfPhXfO5z5eS0igv46eXxiI0FUerxmzJWDUM8JsnrLgKccv/0bn9
	0N0PE2hn+D3fPz6jCKhSXzLOEg19dgAS1xnQdVd01QrI+azO7gdwTlvpIk2SHHV25Pp+Mo/jDWm
	btXnRU40lvbG2tNq6eazlfyXzcF
X-Received: by 2002:a05:6402:1d4d:b0:6c8:b1b2:d3c2 with SMTP id 4fb4d7f45d1cf-6cb3529514bmr643028a12.20.1797496098881;
        Thu, 17 Dec 2026 00:28:18 -0800 (PST)
X-Received: by 2002:a05:6402:1d4d:b0:6c8:b1b2:d3c2 with SMTP id
 4fb4d7f45d1cf-6cb3529514bmr643001a12.20.1797496098181; Thu, 17 Dec 2026
 00:28:18 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAEmasaXtmnpxcP8aWRfrYQ-L1oX=ubD=AbVDtKYCWRXCek-Y6A@mail.gmail.com>
 <20261216201442.3233098-1-usama.arif@linux.dev>
In-Reply-To: <20261216201442.3233098-1-usama.arif@linux.dev>
From: Alexandre Ghiti <alexghiti@meta.com>
Date: Thu, 17 Dec 2026 09:28:06 +0100
X-Gm-Features: Aa3M54oTz6UL6t9bEuUsAVa88ZR3hIgWrwQMq_GjlvY87fc7cR1qHRfNRYMqSQ4
Message-ID: <CAEmasaUv48acdmF-HgX5OQ8qrWtKd+MdfUxwq-jtQdYnwDKRqA@mail.gmail.com>
Subject: Re: [PATCH] mm, swap: prefer nonfull clusters when zswap is enabled
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, chrisl@kernel.org,
        kasong@tencent.com, shikemeng@huaweicloud.com, nphamcs@gmail.com,
        baoquan.he@linux.dev, baohua@kernel.org, youngjun.park@lge.com,
        alex@ghiti.fr, hannes@cmpxchg.org, yosry@kernel.org,
        chengming.zhou@linux.dev, linux-mm@kvack.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzMyBTYWx0ZWRfX1NyMUB5wXp+v
 bR/37ecmpYRCPfg1Fq++EVUbIG5jyVBL3AoXPa0+OLaFQ4EDS26pyMjh5BhYmVA9Qg6GQYPkooA
 SsASgUkb5YxTyPlECCV7NX56V2jU56g=
X-Proofpoint-GUID: bSqI3WGdkGpFP_P7uBTnnTwW3Hyorc2r
X-Authority-Analysis: v=2.4 cv=XPCl2ghE c=1 sm=1 tr=0 ts=6b239d24 cx=c_pps
 a=9KvDgq78n9V61H3VJbnhTw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=4h92JMTCafKA-fb_NiOh:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=VabnemYjAAAA:8 a=8bdKc0dmBMyd5iKKIYEA:9
 a=QEXdDO2ut3YA:10 a=j5kO0B45gQVIxiUYEfTy:22 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-ORIG-GUID: bSqI3WGdkGpFP_P7uBTnnTwW3Hyorc2r
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzMyBTYWx0ZWRfXynZFmxLxgl3Y
 L7TIrX5Gu7HFxETLM+ovzNelnxSZ1ZwYlu6DpkTVN7bYIA0ltcF+/9lefC65OF4Fj9BA4L7tScX
 wW/a3jfMgCQsH1nDuN9MlyfPQ4GOFFXBt/e6+zdGNwi8GBo4LVqaAYJWxdjpAd+a+2W/bdh8d9i
 hrzoSG9SFd2LxrQ7p+InpudyUp24foUaigbdI5VP+bPA92i3Zy2q6l9rmZt7QpuF6kUdZfaHATf
 MMQsTvuDHYOq+1BNXDMTSjRcJgS7Ome3VZavh1nDRZVAK/sVBAaLV5sVfwRmh5SKiBwbw4AZHhF
 B8hdrVYvGHzWT0XiyvyJi1OHsWkCA4+6go/oJ9UkJSH7BRtpIQqoZ11AxXtaa3Pbf/QjjwdECzc
 Aspp6i30HOMcbEacGVaPcpETcebMbiJfln4HfZ5uAqaqBxgM5S3r+0gkYECE6+kJvAoelzZbmHL
 n2L9uKTgB/4BhE081Xg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Stat-Signature: gcudyibxwe3k5j5ppsrcn1993qkojgfd
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: EA53480017
X-Rspamd-Server: rspam01
X-HE-Tag: 1797496101-899729
X-HE-Meta: U2FsdGVkX1/qZ33vDzPIiX8EixIdP9t5u9+KCe49mNCHXRwl9BEOfb2hIUH4QHaIYQq0BGLIyRNwci3c524BoVpvwG/NVplnlNSpNdE5yhg/maTFZx/G9IeyIdnvfyA+b4G/Pfo1kqVPywqvVfBuwoTwHoxwa6dGSILGHNqH8kDRleamUYAQaSlxTaGyTkb5InY1BE42VWlr4zx7SSqhy3J4dC2eUXNYd7wp7z3ruaACdumlndPgeAykwhQIDY3z6nIXZIdojqaPzK1MCeDWV8mvF2MemXeNTNSntS7eTzeUej7SLKyYu+9TBEaWdfGXrwnNoJCqS5WvcOPGqTDwYap6ORXNj/j31MkYFccXLaQKe96mAwdpIMKjRSc5LZ1UkeBGMPj1MJdBA2y4u5e19VgdTPJ1ntedM15TMmv4nwkR2C85clHS6VMyVHhwoHqOI65uVXUKJJbs3DEazHWIhE2EzJLmbcwrHy0Vno783ZIympfk+oADsr9fPJKCRa9TchjbV7knqwW8WPwRVRGVozo1d8zZMAKrSYzWD/syoetaSf1a3c4woEfI4Sh9HBgNDi+s+oDxGw4cTBBSWVbHOROCzGlQUnxQ1s0HVogIXmWu80U6+rF8o+FwZi0ZKTagd8T9DC1lTDJklegdhBuknAHu/LEKYEYxtypzmsBDxWJ2toCQ5SCtXhQIqffFCeL9EjpFVdnLgA1qDCV5IfsQMuzp4zBJtJdNnO/LZUU10hDp6JOiAI+p4BI+I9HtyfZLEP8HCrbnIrBuyDNYGsoeegQaC7JhquHhGMHhRx4svd7IWoqq6Putn5bM9jEccZNgbyczrDhp9CoFcsA2kCY+RAS8r37Ikb91tmlqYzL+E9FzHjknISAOUgs28pgPXpknnxQH2hywK9VY/63YLC6tj4cEBdcUmwbcj3giGEWLjpXmr72z3dnhvwysaWyE+6veEwo6EjUCnXgJsZz9Ugs
 4qRXVa7U
 Vc61QnqA9jyKVtBlqVBTjO3OFUbAK5BFNbeFTI4yfBt+3Wzf4I5AN/q61P/5VGTRCOKeGxpgJIaJv0LdRrl9V2VYgtdVRAp0KpAovzEzMPWS+p6dFMQwn6aEP7PUBiGOzC2RhCQLDnFEWyKsO5B8izFxrij9F3XQII4tK6r95FjbyCXUsgMO4BDVyzprDEFFqthseLcQOp5RQ/75WzlQfU25xzI3cq3s44bnYRlgONZt6jxQmGmJsIovAzkdW5PwqjiW3egjiGyq0Fb2A9nhy6HDzKbcKrnEamFBETq6BZoTxJNmA5qwQaYq7x8ep9B7Bcd1pp9kgPwllEHbxS0nE8+jy5TOeN31+DDufrpn8wjRtdrqptTqUbO4dZqIodbImLQrMgDQnX7FsDzcHQKYkHgBvySGK3FpeIBLRowByn6WzZ9jYrD6+oEBMluelKEVJgzRH/3pN4krRtISBosfq4ofyqPHaYVpjqMkOLWQ6VgkJKV4MfRl1cjgEVeqedfxTNm+cGnCxwrHwIRtRvKgp5CWChWm7T4hpA5Z41WKPXiqFQtJoepjs5EuFxq6d6yCltfgmweIizDmPPsHNG7kGBYShCgEm7bmvHaIuvjdjgpYuCbbZHLQDZIyj3ql9ASh7RW+RU963ZarBCwnNeX6i5k/NJp97dq+uz25Hq954s/vZLONYYmvauS5HRvHATZzQZNdCRPZNQ95QYHxUSRQacm5x/1kQyL8PR0xgTMH1vLto39wyyB5jBDacjg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Usama,

On Wed, Dec 16, 2026 at 9:14=E2=80=AFPM Usama Arif <usama.arif@linux.dev> w=
rote:
>
> >
> On Wed, 9 Dec 2026 10:11:05 +0100 Alexandre Ghiti <alexghiti@meta.com> wr=
ote:
>
> > Hi Usama,
> >
> > On Mon, Dec 7, 2026 at 10:07=E2=80=AFPM Usama Arif <usama.arif@linux.de=
v> wrote:
> > >
> > > >
> > > Commit 2ec6ad932675 ("mm, swap: only prefer nonfull clusters on
> > > synchronous devices") made the allocator take free clusters before
> > > nonfull ones on non-synchronous devices, so that the slots of a recla=
im
> > > batch are contiguous and their writes can be merged.
> > >
> > > With zswap, swapout normally doesn't write to the device, so there is
> > > nothing to merge. But slots still pin metadata: a cluster keeps its
> > > swap and memcg tables until all 512 of its slots are free, and the
> > > zswap xarray needs a node for every 64-slot range with an entry.
> > > Preferring free clusters spreads long-lived entries across the device,
> > > so the metadata grows with the device size rather than with the amount
> > > of swapped memory.
> > >
> > > On a Meta production host with a 256G swapfile behind zswap, replaying
> > > two hours of swap slot allocations and frees with free-first populates
> > > more than twice as many clusters as nonfull-first, ~180M of extra
> > > metadata, and it is still taking fresh clusters at the end. Left
> > > running, it would populate the whole swapfile, for 640M of swap tables
> > > alone.
> > >
> > > Let's treat zswap like a synchronous device and fill nonfull clusters
> > > first when it is enabled. Discard devices keep spreading their writes.
> > > The cost is that pages zswap still sends to the device, on a rejected
> > > store or on writeback, may merge less well.
> > >
> > > In a VM with a 768M swapfile and a mix of short- and long-lived swap
> > > entries, free-first ends up with all 384 clusters populated; with this
> > > patch, 129 are, against the 122 needed.
> > >
> > > zswap_is_enabled() can change at runtime, so evaluate the policy once
> > > per allocation attempt. Otherwise, a toggle between the two checks in
> > > cluster_alloc_swap_entry() could skip the free list entirely.
> > > ---
> > >  mm/swapfile.c | 21 +++++++++++++++------
> > >  1 file changed, 15 insertions(+), 6 deletions(-)
> > >
> > > diff --git a/mm/swapfile.c b/mm/swapfile.c
> > > index d59fa82208620a..76cae521135cee 100644
> > > --- a/mm/swapfile.c
> > > +++ b/mm/swapfile.c
> > > @@ -1024,13 +1024,20 @@ static bool __swap_cluster_alloc_entries(stru=
ct swap_info_struct *si,
> > >
> > >  /*
> > >   * Prefer a new cluster over a nonfull one if the device needs disca=
rd, to
> > > - * spread out the writes, or if it is not synchronous, to keep the s=
lots
> > > - * of a swapout batch contiguous so that its writes can be merged.
> > > + * spread out the writes, or if swapout writes directly to an asynch=
ronous
> > > + * backing device, to keep the slots of a swapout batch contiguous s=
o that its
> > > + * writes can be merged.  When zswap is enabled, swapout stores page=
s in memory
> > > + * rather than submitting contiguous device writes, so reuse nonfull=
 clusters
> > > + * first to avoid fragmenting swap tables and zswap XArray nodes acr=
oss the
> > > + * entire swapfile.
> > >   */
> > >  static bool swap_prefer_free_cluster(struct swap_info_struct *si)
> > >  {
> > > -       return (si->flags & SWP_PAGE_DISCARD) ||
> > > -              !(si->flags & SWP_SYNCHRONOUS_IO);
> > > +       if (si->flags & SWP_PAGE_DISCARD)
> > > +               return true;
> > > +       if ((si->flags & SWP_SYNCHRONOUS_IO) || zswap_is_enabled())
> > > +               return false;
> > > +       return true;
> > >  }
> > >
> > >  /* Try use a new cluster for current CPU and allocate from it. */
> > > @@ -1174,6 +1181,7 @@ static unsigned long cluster_alloc_swap_entry(s=
truct swap_info_struct *si,
> > >         struct swap_cluster_info *ci;
> > >         unsigned int order =3D likely(folio) ? folio_order(folio) : 0;
> > >         unsigned int offset =3D SWAP_ENTRY_INVALID, found =3D SWAP_EN=
TRY_INVALID;
> > > +       bool prefer_free;
> > >
> > >         /*
> > >          * Swapfile is not block device so unable
> > > @@ -1203,7 +1211,8 @@ static unsigned long cluster_alloc_swap_entry(s=
truct swap_info_struct *si,
> > >         }
> > >
> > >  new_cluster:
> > > -       if (swap_prefer_free_cluster(si)) {
> > > +       prefer_free =3D swap_prefer_free_cluster(si);
> > > +       if (prefer_free) {
> > >                 found =3D alloc_swap_scan_list(si, &si->free_clusters=
, folio, false);
> > >                 if (found)
> > >                         goto done;
> > > @@ -1215,7 +1224,7 @@ static unsigned long cluster_alloc_swap_entry(s=
truct swap_info_struct *si,
> > >                         goto done;
> > >         }
> > >
> > > -       if (!swap_prefer_free_cluster(si)) {
> > > +       if (!prefer_free) {
> > >                 found =3D alloc_swap_scan_list(si, &si->free_clusters=
, folio, false);
> > >                 if (found)
> > >                         goto done;
> > > --
> > > 2.53.1-Meta
> > >
> > >
> >
> >   For the record, Nhat suggested the same thing on my patch [1], and I
> >   measured it at the time but never posted the results. That's why my
> >   patch kept free-first for zswap: when the shrinker is enabled, most
> >   stored pages end up on the device anyway, written to the slots
> >   allocated at swapout, and nonfull-first regresses the workload under
> >   iocost.
> >
> >   The test runs mysql/sysbench in a 256M memcg, with zswap and its
> >   shrinker enabled (it wrote back ~90% of the stored pages) and iocost
> >   on an NVMe swap partition. Nonfull-first relative to free-first, 5
> >   runs each:
> >
> >     throughput                              -3%
> >     p95 latency                             +10%
> >     iocost wait                             +9%
> >     device write requests per transaction   +8%
> >     device read requests per transaction    +13%
> >     pages per write request                 -8%
> >     pages per read request                  -12%
>
>
> Thanks for the numbers. Your cgroup has writeback enabled and the pool
> isn't full, what the current version does is fill nonfull clusters
> first even though the shrinker writes most of those pages back.
>
> I could reproduce it in a VM, with a DB-like stand-in for sysbench in a
> 256M memcg, the shrinker writing back ~90% of stored pages, and iocost
> on an emulated NVMe. How much it costs depends on how full swap is. At
> 25% used, nonfull-first needed 1% more write requests and lost about 1%
> of throughput. Once swap was more than half full, so that every swapin
> frees its slot, it needed 14% more write requests and 6% more read
> requests, and lost 6% of throughput (1-4% with iocost off, depending on
> how busy the device was). The memcg size didn't make it smaller: 1G to
> 4G memcgs at the same overcommit gave the same results as 256M. How
> full was swap in your runs?

Swap was ~26% full on average and ~28% at peak.

>
> I plan to keep free-first while the shrinker is enabled for the next
> revision. In the same VM it is indistinguishable from free-first.
> With the shrinker off and nothing written back, it still keeps the
> populated clusters at the minimum (254 vs 2445 with free-first), at no co=
st.

Ok makes sense!

Thanks,

Alex

>
> >
> >   [1] https://lore.kernel.org/linux-mm/CAKEwX=3DML2oK4+8aaz89GFNgq=3DAw=
mEdXusG_EtkDNY8cbLbGtAw@mail.gmail.com/
> >
> >   Thanks,
> >
> >   Alex
> >

