Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A59DB606A327
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 17:01:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lRi1fhFD
Received: by kanga.kvack.org (Postfix)
	id A88746B00EF; Sat, 12 Dec 2026 12:01:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A39DE6B05B1; Sat, 12 Dec 2026 12:01:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9759E6B05B2; Sat, 12 Dec 2026 12:01:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6DD596B00EF
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 12:01:28 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id F107DA82DD
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 17:01:27 +0000 (UTC)
X-FDA: 85535947014.12.63DF7DD
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id 62DF3C0019
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 17:01:26 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lRi1fhFD;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797094886;
	b=zCwllvK1aBFKij9qjJsAgUp8rqOpAe09CQL66XEl2IWEoLJ+RAdu+i6xk2qLjDFU+Bsmep
	sFwUNz/h8is/1ce4t4YKeiWdnkVrPzikN5GQZbBNhUSUfBoKC9kcYz6llmGjRvT23DPtKJ
	G5YdSSFoHgzlBmGvDo/WNNG2EV0DB6A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797094886;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hthAnx7M2NowGEh7gpmasxRG3PwAhSiQPVS0pIahEJQ=;
	b=pVrAtBeObqKqK3WEKEtXqBZc5hgyzqqmmslsk4YmC3h46C+4MdfHMxSNuJKD2Zf+6qIBia
	PpvyIv5qt7aAe37k40jAITz+yj6sr8un+wHmvlwq/Zgby8F8bO2eVs0XcG2kwTxwZ/35bq
	QGeIBFlC4ENEaoKZfheAWXKXjAZz/PA=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lRi1fhFD;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7497644E32;
	Sat, 12 Dec 2026 17:01:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28CA91F01566;
	Sat, 12 Dec 2026 17:01:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797094885;
	bh=hthAnx7M2NowGEh7gpmasxRG3PwAhSiQPVS0pIahEJQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lRi1fhFDF6T2J21R+JX/PT8MPHYg5C5SlMKC53peUa2rH2SzDNsrE+IA6KHlvVWB7
	 3XjqQz1LRv/v28++6eHNUlKiF7wFJb6Nr4qNee0uLSih98oBDa3aMSry+LJdAXBX7B
	 EBK0qrm37aO5kvg4WnxrlSQGc/MHwPNXGOwr2YkRdFGi0pDiy7+mWcNVRSpxzzB0B8
	 Q6QA0cJ83f695mXnEVeXYfO2QmLKM6NtnfnaFcAXc5LhRAdjjQugD4DjmAj3VW/HeF
	 anh5d8tB+iv4h4weQUbtCDbl6zh3MUtaMkdrkR4gMnSQnQ8SILbUD+ulZmrToovYoc
	 9FGHI7mkwneVA==
From: SJ Park <sj@kernel.org>
To: Enze Li <lienze@kylinos.cn>
Cc: SJ Park <sj@kernel.org>,
	shuah@kernel.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 2/2] selftests/damon: support 32-bit systems for access pattern age
Date: Sat, 12 Dec 2026 09:01:17 -0800
Message-ID: <20261212170118.159346-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261212083126.596414-3-lienze@kylinos.cn>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: pgpibjd4137g39d8r4paqc37cwersw7u
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 62DF3C0019
X-HE-Tag: 1797094886-333365
X-HE-Meta: U2FsdGVkX19+M1jV5Rglmy1w3TdzmaVi599BkLXob3mL4YlvnQqu4bvoNALEP8/RTuJviW9GfDUhaRgq/dabxdySWtX3g84nU4PgSoNNqfccho8S54FKKGpJU31frLRJ45rJNNdsi0rf8zWNb+N9moIQXHD42n/DExy6p254iXVbmePhvVbNzjE0vU1R13gB/REX1/jdeu5xdiUXs6V2gfeJ1HFxM4ixn48oWfKVemnEVzAz7haweLQVSFWQ54AF24ckiiK6MSHm3PzcQ4YP5I5j7Lc5BouEkMTYWCqhJy4gf+9IMjfqs3cihg5BW70QPQtIml+NYAuRgK/nUxG3Yww1TrbVa0DZKJXKTjKi9Pq8qyFCtrpf2yH2s3cA7sGT14D14xdrh+mmfFX+6mhFVEyhzfPPEPQXU7U3bHh4InuiYkKahpwZIobgwQAkIqKL8SmqLecfbjX4ftfiHC4Y/rYStz4AXKWrWpegcVC49I8ZuAPVZJdXqrirZ3t8zXG6WD66a7HQcUDOCtCrm3olu+LRoe7v9Hmid7yccfzYvfYWgPpdTlWKlRh+8up2+7nKOam2/seeDyuGAfuCGJ8boGiJuYXaIx5n9IJg7hiwPTb0JpoVoFy5RgeG72J5PrM+6xcIe47mq+idslwLaLnPQDTTe+IBXlUWk2Y1mfmfm/HRWDLroCbZso3muhOPvA1DXK95ZGd+8fxg3CR8eb4WrYLQUyu/ACvkJx89vRvmeCJWKI3NnatIy8AV2mYr5/ypyeb2zUnAqf9MHgZTk/XYaMc+Cq086+blBOhpsFwunfFizuIiQaoVnVj+TlQPCPq4zu7PUjI5XyG9qob1gbEUJKSpfXgVtzHO9hdmHIrV80HiNuVPA1EuQ6mkjdJ//nZg7pDgrqKRRtRZsWAWjACBPVj9xyER6kBWchHVBuDzdADcaQ19sd6+td93IFzSjVZlnuVkFe8wD3PP7s24V0f
 hz84pHlu
 guvFQqEaOqoT55FbZiJzNvCvO5HAyMDpAZwNvQVWeArwNcgNToCUf9s1uKiBN7LNeAvbzcpUDH+c/IcdBNmkUhVYcE6PHYiXxeMng3D4JZklQ+z6RdvBahTeojAEnIUI55LO9i5MQPETn8zioJwUrmXfwwS/QO7wtFijJPT8dUYwuHpDxRSH3FCnnCbSm2C/S/oOaE+lsBtZToU15KQ5wI9oDqJRHpxd7RFSWh+N4u6MidFObDd7eXll+wiuh2RrszlEoTr7wrTuelbkXA80DYNgVBR+a//LzaCzc3o4HMsgwBbrzKo4YqhCNKLXhiXelX2AUlwHNZAxA960/XTW6yqghOrOw+PyTWDBCs0oMqJ+tEai3ZU7nbMpn+HtKszMJ9JVzN55+oeEgUKCzuC+yO7x2kj7dRV3X5DHr2H0mo5E4l6ZyM4DSpQHwog==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 12 Dec 2026 16:31:26 +0800 Enze Li <lienze@kylinos.cn> wrote:

> sysfs_update_schemes_tried_regions_wss_estimation.py, damos_quota.py
> and damos_apply_interval.py set the age maximum to 2**64 - 1, which hits
> the same -ERANGE from kstrtoul() on 32-bit systems.

Good catch, thank you for sharing this, Enze.

> 
> Use _damon_sysfs.native_bit_width for the age maximum, as done for the
> size maximum.
> 
> Signed-off-by: Enze Li <lienze@kylinos.cn>
> ---
>  tools/testing/selftests/damon/damos_apply_interval.py       | 6 ++++--
>  tools/testing/selftests/damon/damos_quota.py                | 3 ++-
>  .../sysfs_update_schemes_tried_regions_wss_estimation.py    | 3 ++-
>  3 files changed, 8 insertions(+), 4 deletions(-)
> 
> diff --git a/tools/testing/selftests/damon/damos_apply_interval.py b/tools/testing/selftests/damon/damos_apply_interval.py
> index 0ad110be0fb9..b8f0c065abb2 100755
> --- a/tools/testing/selftests/damon/damos_apply_interval.py
> +++ b/tools/testing/selftests/damon/damos_apply_interval.py
> @@ -23,14 +23,16 @@ def main():
>                      _damon_sysfs.Damos(
>                          access_pattern=_damon_sysfs.DamosAccessPattern(
>                              # >= 25% access rate, >= 200ms age
> -                            nr_accesses=[5, 20], age=[2, 2**64 - 1]),
> +                            nr_accesses=[5, 20],
> +                            age=[2, 2**_damon_sysfs.native_bit_width - 1]),

What we need is ULONG_MAX.  Could we define ulong_max as
ctypes.c_ulong(-1).value in _damon_sysfs and reuse it here?

Same comment for other changes below.

FYI, damos_access_pattern->max_age_region is 'unsigned int'.  So technically
speaking, we should set this as UINT_MAX.  But the sysfs file do receive
'unsigned long'.  If we set it ULONG_MAX, ->max_age_region will simply casted
and be UINT_MAX.  Hence, this is fine in my opinion.


Thanks,
SJ

[...]

