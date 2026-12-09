Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 99E9C606A33E
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 06:36:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=igMrem/y
Received: by kanga.kvack.org (Postfix)
	id AAE856B05B0; Wed,  9 Dec 2026 01:36:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A5F2D6B05B1; Wed,  9 Dec 2026 01:36:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 974406B05B2; Wed,  9 Dec 2026 01:36:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 663186B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:36:58 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 273221C3789
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:36:57 +0000 (UTC)
X-FDA: 85523486874.05.EFA9C7F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf14.hostedemail.com (Postfix) with ESMTP id 8BE33100005
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:36:55 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="igMrem/y";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796798215;
	b=P7PqejS+mFvwUjvKiyR3eiSfs0hqdb720vcMgZAJL/QNidpCL420WpyFz5q5l0POqbMg3B
	eW/vu4EyN5pL4rFVCGeIPoakMd82G3vLrVKYR/VyrwJ4kRW89ZQDpE0Q3r5mj7uCWRWvm8
	41he2vrSynZGdejV9xE9jRlmq255EKc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796798215;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=50jSFAoiClvTJoMENXzYmd20Z+lPHfmJpZdWKLgNM6M=;
	b=7n1l7ueFJQmQNbDJWi81ytJpp67drcymgMDKPgCN/Fi0TyLdGj2qnug8ZkUfihLJNR/PiG
	UCUuFKM6l5iIB7ABQJ5CHb+V84qah+Zkink8m9PLJXta6KfeVh/Bc/zuL1AAcOv+SkVwH8
	l4Kk7nf352MGcRWHjJsNA6tHmF1neng=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="igMrem/y";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 16EFD61B59;
	Wed,  9 Dec 2026 06:36:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 946461F00936;
	Wed,  9 Dec 2026 06:36:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796798214;
	bh=50jSFAoiClvTJoMENXzYmd20Z+lPHfmJpZdWKLgNM6M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=igMrem/yhGYP8QeO7U+cyPeFDNudi9ZFK5DVgWg5uSo03kx3DwYpi8Ouip6UGByI+
	 46WlHf5MfujGe1Eq+RkPR9GPqjJVVWha/6xJJ1IflG4+XzKDlV5tTIRyPe4V7ubone
	 +qTNKMcF+KhcOJg1cXWbXdNptkLhVLpf4KgxwtA1ws3Vkl44mT9p8NbCligyaB/7jW
	 dw5hquEj7q89UGCaCFESoiKwA4lefQbz140/L6x6idQCK2q+rEXXzLYcDM6v50bOeU
	 mNo20/u3o0RdBSNKxpvT628F/BWVyMu/xvwDhRv4fmODnw2FX+mP/t/T3/6IqmJjJI
	 zUAxu8xmyVhwA==
From: SJ Park <sj@kernel.org>
To: liujinlong176@163.com
Cc: SJ Park <sj@kernel.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	liujinlong <liujinlong@kylinos.cn>,
	Andrew Morton <akpm@linux-foundation.org>
Subject: Re: [PATCH] damon: fix typo and whitespace
Date: Tue,  8 Dec 2026 22:36:46 -0800
Message-ID: <20261209063647.92528-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209060155.291104-1-liujinlong176@163.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: xte131ggu81mnmxwxprqu5xt9j4ryr7x
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 8BE33100005
X-HE-Tag: 1796798215-474615
X-HE-Meta: U2FsdGVkX1/UNIrA5Jj3wVI4sgZ3XybzzLGQ19BswCej8pvKRb7YlPUGVa5/Ef4a1lGUWe8tpCOmJWYyCyZAYagvQ2fshr7zrlg25gLs7m06f4kJsDZS9r0OcWKlqOdVc6F2lIFAebgWQmUCkfIrYzR1iIv4tTCe48zNIr20HDunKPA5qrau9O6GgenypSkrhOW/Kl+9wFoXHLDRFqP2H50a5U7QeJ/rae6HZdrbju+SsaTmGr12xOojeR2KnzJNGXL9HIsl5mV+ZFR1I6bMBWQ/cLkSbpc9qgs4IFOZEOlhknS84KYv0Qzp/gUek71KPKso5zu4aGio7R4a059VRd1OmbTW9Vqhy049gklPLN53Pn5iyNQRvx2W8BuAmjUrpxJw7y57g4WaJUqxf/WIIdDihWWgdJzmGEcKvQ6duQQ7egivugw01dTbHbrLgYdiF2ZW5hqsb6CVxEEZIGcQMmbT/IMWHWWKISuRIyAiRhGXNCyYTXN6I06Y5/Gxp7ZDP1JoaHtDdkgfGBI7AkO+fC1m44KCkB0XYiamzSx2OtucaVPqt3deZR4//pTMfFWEbWXxIvhI7BvFYUCbxcL0KeFSKRcEK6SychEIZoD4lwr723mRntY3n0jyZywHn6WnVlYPesXHLcQkWB3r5+ASKQIajZkSvx7be7RWzdr+j6IAIv7e+KTnInHM8+k8fypry5mBg1/WtLkXFUeZYFlX9qo+cS2dn9kKdpzk++STgKinsO7c6nqR20vt4SvlsqKTU54B1xmApZJ1T1g451LD5QpCY1Q9xM5Fjq3ZWcwuhTx4Y/CZrc7AlINceBGoKUKspx/R2YFF9GYxllyWrj8Mw5X2WifDWJVbrXGQBHzNGdsQtCaSxrgPnHk116pUGvqFEEun8Nkm8NUxBum8pl1sugx6JBshBsarQ7VFKOQNwZV6gUhyqvtQoYQWGBQSnzYnH5wRKXE1EU7KAaUQXHb
 /UCuov8G
 Jeb+QwpjpVGw6rupdrPi+NGKpsfLkgCavkkN8jJc/8muBtVpsq99vaRvQF/vuDNVIhM8cG//m6htlSMEtUnQxJAYU/LSuESt8Q5+JMx89Po32+ZffDEyqKKF4uPsR//I+a7LsLtCEPfeggIK18PE/Sv0x/MzkAJ45Z659/yFehsJihBLcSrHyInrZR66iDLCOhERzSxVlPYOBC2f2QwjQ9mb1gNLKjwDSUaDE/5U3ocZa5i/UtMQUmx1RELmtj9g7SruuLIcgpi01naF269GMFXUFhvMS4tufk/v4aKjirTjMdprBQHn4jdVoP8WNyQgUU1AIxUmPYT9q5EsbdDv7V8ufmWQ+TuSxaykF0PBvS2DZXNkjxd9S7aeevkGCs3XcD2px0xefcJxwwPVc1+Wv48/UbEimK3WLe1WCEz3YwHX4QjhWDecc5i1BEgf2SbNONdDp1Wk7cz8LUqTE5/SxnEXCvEQE5h4OTapuXJ00fDUDd36ubwCIc6o3reM5ZZHPwPwhQ8vOFRAELjKwIaxuPydCkGinVR7dq64FfD6YQcpccXoc0frEafhOJw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello liujinlong,


You forgot Cc-ing below person, who is recommended by 'get_maintainer.pl
--nogit --nogit-fallback'.  I Cc-ed him.  Please Cc all recipients who
'get_maitnainer.pl --nogit --nogit-fallback' is recommending, from the next
time.

- Andrew Morton <akpm@linux-foundation.org>

On Wed,  9 Dec 2026 14:01:55 +0800 liujinlong176@163.com wrote:

> From: liujinlong <liujinlong@kylinos.cn>
> 
> Fix "Enable of disable" typo in DAMON_STAT module parameter description
> and remove a double space in damon_probe_hits_mvsum().

Looks good to me, thank you for this patch.

> 
> Signed-off-by: liujinlong <liujinlong@kylinos.cn>

Reviewed-by: SJ Park <sj@kernel.org>

I will add this patch to damon.git for-next tree [1] after 7.5-rc1 release.
So, no action from your side is needed for now.

[1] https://origin.kernel.org/doc/html/next/mm/damon/maintainer-profile.html#key-cycle-dates


Thanks,
SJ

[...]

