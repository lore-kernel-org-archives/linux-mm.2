Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2C395606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 06:38:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PnROrYMb
Received: by kanga.kvack.org (Postfix)
	id D70AF6B05B2; Wed,  9 Dec 2026 01:38:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D21156B05B3; Wed,  9 Dec 2026 01:38:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BEA086B05B4; Wed,  9 Dec 2026 01:38:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 9E0C66B05B2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:38:35 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 2AB3240302
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:38:35 +0000 (UTC)
X-FDA: 85523490990.15.BBF1D92
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id 90AD8180005
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:38:33 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PnROrYMb;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796798313;
	b=TRdxF2fp0aqOd9gnyNopG0KXRTX6OHZNrkuaIgqncwGCBlRHdu7xehSmW/umzcu0+jdog0
	CGFaYa8mhFZ/dc/SDAlKT+9B3aiY5rjSGioWsPQJ8IYiPI68PA+j7Pfz+vHSZziXLqd+xp
	pIJm1IPoMcyAC3ZB+xMYeCTZFtBTr7Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796798313;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TDM3VS+ErHzrg7jpwuBtPoYYCp+J5AGKCHOrIULm5Wk=;
	b=Zvh7Z946VDmHiYPncBsR7s/rz0gapM0Ri3TVxhjIXtSZszl/qwdpJT+o0myIexHXrnFZhk
	fJ773tVPD7c/D03HdQcZOWNjRr6gKNK6E4Ah3I1rdpP970oHwtr9qi/8WWwmlHZ4wZYhSj
	no73Y7oyIwz0PtlTNuIoQdTfRsaXYO8=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PnROrYMb;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 19249601D1;
	Wed,  9 Dec 2026 06:38:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D6F61F0092B;
	Wed,  9 Dec 2026 06:38:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796798312;
	bh=TDM3VS+ErHzrg7jpwuBtPoYYCp+J5AGKCHOrIULm5Wk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PnROrYMb2WlJbqXUSft7HUv+eqWysCDLy2X2NGNZRqoR+eApTIu7z4QJk0FwDQjMJ
	 CHEIP7+O/e2vrNhZ0gyZEtkRBj8CE0gUa1AmSG9/jKvsJl+hjFjaKy1DM910ni4jGq
	 XIMRH9X7QtA5X0tbJ0W9XVTyOYBiWEObrBVqwtukdxPoYQUth9kf/W9TzgURrDIf53
	 5JNKvdxE9PyVeTzj80rVkN29LorxUEccbX1m1tez5LtIlFAc8/AS5qXe0XQAbcHtIv
	 8SHD44Xc0rKZeXx4ALIm+OxtuCccRjV1IBCtmxVBiLfSfeHOEG2vs2cot1cztgSpw4
	 TrnvTennfaB3A==
Message-ID: <sashiko-outbox-258138@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/8] crypto: acomp - Define a unit_size in struct
 acomp_req to enable batching mm: zswap: Set the unit size for zswap to
 PAGE_SIZE
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, davem@davemloft.net, linux-crypto@vger.kernel.org
Cc: rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org
In-Reply-To: <20261208063714.20814-2-kanchanapsridhar2026@gmail.com>
References: <20261208063714.20814-1-kanchanapsridhar2026@gmail.com>
 <20261208063714.20814-2-kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 06:38:27 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 90AD8180005
X-Stat-Signature: cequ4ibpbr9e8rgx5x31ndssyci5pkz6
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796798313-368334
X-HE-Meta: U2FsdGVkX1+mQdCyCx5KMQaZT/k1s4x2O7Wno0xtRGk2vZ3lUmdWb9P6+M4RWlkT7sFLW1tSyoRs+8TvmgflY2mwSuMAuNDngeC4Bx7mfRSGCXmR4NiNTxQitV+eqZmLHNjbOac//QswkpmuB/qKbBphLMB5rjly9SysZxbdEIfNViO0Ry75DB+iieSg8+slDAJqt6DE/2/xlURiJ2puMRc4Zpmp0NfwNoJd5Aml1k8GVog1MwcgVG4Yswr0szf3IlqVkKiupC6C5KmSvM1DC8MDbk4gHfSCu0VEA1+9T3+HJWkm69x1Fla/bUpNapeYuQh+iSak8yCA3zrscu3WXG99GoPSXf4ezQ8Fn3KdNl4JXksiPZXlTm9y1pZk0d1C8mmEAXRVZeW4SeORGlExRe5q/0pMFIDXEMWC9Z2HelrjVr9NvjwPf/U1VFwbICC3IIqAIObVbLoNXoPkbmw9neI33c0WKWPdp1+iSDJ9D7HT61XpVDZzoF4NgbPhxKI8aD56r3yxIzL4Ws+QcWIDDOb8zG21pCuJ53VjBfenjmH1Jcd2OySVBrWpJPVni19UfXotLgdn+fVgBxemE3Dlt4cz68yjvhSlHLxNsQvYddPBygQx7U/UoTUPZeyXjNZPBnisoI5L2pmdqTZ/EZ4UyR7FJfCo4Zm7Q7vpwtHZr+RiKEXr+U+l+48x/tnoUMUxya3ByVcYCck2oU1juk4A2TBHxDpogXqMKrvwsPH7BHNa3kLFwzMScPVhrdcmdTwOVZPV45XbiiyT39zZ4ilHWqIMYankx/eqSGTtsjv4ElG8jgA5oi+vQCrXz2cg3WOh0wza42CRk0sB30+cMnfr1Nw3wwwvXUWtCf0InTlqNULociBFPYJgl6VQXzTCVkZwjJU/IvjDsmXjmNxo/ZqzBDS5zJpPHlabJZ0or761/GiDv/r9Q8XTfrBhETG/IxxSUwWCgFD2SNIZ4WrwdPS
 0GPtcIZm
 CXTzHttQaKA0gNOyrV9zOLHywFYzlmcOCiYpXkZ5knOswa1GI/XK/+6SPoX0Tpd9W7W6SeeZS8Fy8XuhQRDNagcn7ztygRnrlWSBCDImidkq5884SAyLZKuM6NfKeI6k7amoW2E+ifI4saG3q/biB+58aDvlDviAREEGaDi4afsT957Yd+dTLVNGuGEEfKiAs0yHcnU7p0lhVUB3n+i04V9wRwfgIL9+RntOQsjLsNKzVucSqNFOZ7maIwSQ3k8gbJaAZgTLkWVNH1VcPcm3aKlFPKh7Vn3dVj64RPfK/5ZvnCamF/ZjbVDiXGuLqF9eCB4x2PpgoGnWud6rXo6V0colGnfcZUtQ6+wAeV+XDTFxTYRzbpfwWqNEGTBTm6Qn3NTjKfh7/Qo8QjoqzQsu5AcjgQIDi2tZhgqj/xkbxJFEyzJJctmnv1NErWrCbpTYMCcbESI7V0FuXUNmaUPv0+TwzTIChi1hpXesmXKbrUcUbLC1udKdwlAaSsfcHxnUPkZLrZvD41UB9Nxg5/obG/mevh7SzKiJkkq5WarnnuGcYRLdE2S0+2i3H6t7KY+L8m59+WUMwIrGmDVcGy6mKdtD/lPtW7NhO5+j2xSCWpTJ92GjUNKWN+NMZ5A1G7it9Nz0IRg3kYUrlowCrx3NVeynJU4ABH032Hj2MsftQsr42TMR6KEeKPFpsTWRfdQbrH4e0tY7GSz012vjwvMYS95eMmi8EnJ/7ndug+aAXwNQoDJ6AGA3FM9H1rKdQbtHlq3faFmeB4Vv9eSRRuSxzxnrdEq0k9v/AzDBnrhRHDL6eyv5kYprhi2oQ+LEu6JHy0uIAyLgIbxFPRPvQ2jYoCRqNkLMw76+rsOn2w+N1szlLmNg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: zswap: unaddressed maintainer objection to compression
  batching
--

commit 7b28f8c4a503bb2dd36d151500c45b863a040c70
Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>

crypto: acomp - Define a unit_size in struct acomp_req to enable batching m=
m: zswap: Set the unit size for zswap to PAGE_SIZE

This commit adds a unit_size field and acomp_request_set_unit_size() helper
to struct acomp_req for batching compression and decompression requests, and
sets the unit size to PAGE_SIZE in zswap_acomp_req_init().

[ ... ]

> diff --git a/mm/zswap.c b/mm/zswap.c
> index 811e240d71c8e..1def7fdcd8006 100644
> --- a/mm/zswap.c
> +++ b/mm/zswap.c
> @@ -829,6 +829,12 @@ static int zswap_acomp_req_init(struct zswap_acomp_r=
eq *areq,
>  	crypto_init_wait(&areq->wait);
>  	zswap_set_acomp_req_callback(areq->req, &areq->wait);
> =20
> +	/*
> +	 * This should be called after acomp_request_set_callback(),
> +	 * which initializes req->unit_size to 0.
> +	 */
> +	acomp_request_set_unit_size(areq->req, PAGE_SIZE);
> +
>  	mutex_init(&areq->mutex);
>  	return 0;
>  }

[Severity: Medium]
As reported by Yosry Ahmed on v2 [1], should this compression batching prep
and the acomp_request_set_unit_size() opt-in be split out from the
standalone zswap store patches?

The zswap maintainer objected to compression batching because v4 profiling
showed the synthetic usemem speedup came from zspage locality in zs_free()
rather than faster stores, and did not hold on realistic Silesia data (the
v6 Silesia results remain within noise at -0.35% sys time).

This patch adds unit_size and acomp_request_set_unit_size() to struct
acomp_req with zswap as the only in-tree user, and no in-tree crypto driver
implements batching.

[1] https://lore.kernel.org/r/auOZBtRqQGzFcbAT@google.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208063714.2081=
4-1-kanchanapsridhar2026@gmail.com?part=3D1

