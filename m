Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6D513606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 09:43:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XrBaA6qW
Received: by kanga.kvack.org (Postfix)
	id 946F66B0769; Thu, 10 Dec 2026 04:43:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8F8696B076B; Thu, 10 Dec 2026 04:43:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 80DED6B076C; Thu, 10 Dec 2026 04:43:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 573996B0769
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:43:27 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 8C6134067D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:43:26 +0000 (UTC)
X-FDA: 85527585612.22.DB19895
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf20.hostedemail.com (Postfix) with ESMTP id ED2941C000A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:43:24 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XrBaA6qW;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796895805;
	b=8ixkOzHr5RQYjed6jNI9BicMFu8b+6t/yU2iLJRJNq/CFW8W5zclqHosZomTVd83G68Z6V
	UxuBtJDq1Yfk2pR4lSqm0FvcfTRaZ0YSGxKi3OoKAKMZ2o+oNDaYWNq0Pbjj72gROYfsoo
	uNbkOpI0hF5LCV5pGYCEXWWnwmc+j7c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796895805;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8dM0jxHgk/P1O5NACqNoCI9vQtZdL8ckjSmhTeTFqao=;
	b=DnCWEYd9TfQWgRliMl1eCiaZufowHpPk9BNCVqfRVPUeZK3vS8jk6/mXzGlIzleew2dpg+
	2nrA+MmMxyayFhf8wvy9DPzEtRWH1F6GxHIuM1gz9AglzVFor32Uwx1mzkRzQH0rE1NSxT
	7SHKZujJfVpiYQ9i/9oixO9d4gL/0Ro=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XrBaA6qW;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A9824624A3;
	Thu, 10 Dec 2026 09:43:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C97421F00A11;
	Thu, 10 Dec 2026 09:43:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796895803;
	bh=8dM0jxHgk/P1O5NACqNoCI9vQtZdL8ckjSmhTeTFqao=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XrBaA6qW5lClvP03gnkGP/fyefG+dNmLPWbM7SrW20g3KAfHtm8IvNQ3465UdmWHI
	 IWnDWDpGiAlomZBaLsL2BNlAmmkmwUQCVpyIXJ+EzZuNbZOF4bnUk7R+GiEkAfOHYN
	 Keu2NMlV9I+Vgp6RHq9pt20RNYGebHnxkFq3BiXFmf6Qy6OEq5vE+0kaSvu6G9TSeW
	 0pUzeamlL9tqhuRH88fkQtOU7eGPgmTSIyay8Wckci+O/yXNVSw0VDQL8ws6dGRfwy
	 u5s2R51qFvbXcKvgY7WZB8JlbxTz3NnZvV3lWS3XgcsV+EUR121KU+gowDDh8OZsrC
	 LYNGWyizvAsew==
Message-ID: <sashiko-outbox-260709@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm: shmem: don't expose 'deny' and 'force' via the
 kernel command line
Reply-To: sashiko-reviews@lists.linux.dev
To: "Baolin Wang" <baolin.wang@linux.alibaba.com>, david@kernel.org, hughd@google.com, ziy@nvidia.com
Cc: liam@infradead.org, nico.pache@linux.dev, ryan.roberts@arm.com, dev.jain@arm.com, baohua@kernel.org, lance.yang@linux.dev, usama.arif@linux.dev, kas@kernel.org, ljs@kernel.org, linux-mm@kvack.org
In-Reply-To: <5cbfef77032c2c5e69ee7b4df68d209c8e4f26c3.1796808953.git.baolin.wang@linux.alibaba.com>
References: <5cbfef77032c2c5e69ee7b4df68d209c8e4f26c3.1796808953.git.baolin.wang@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 09:43:22 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: odbyy77ww7wb5wn8ck6dekx4z9my5g9o
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: ED2941C000A
X-HE-Tag: 1796895804-97779
X-HE-Meta: U2FsdGVkX18d/239dLJsVLbyMhUqyLcrwI6ePG6JEybR3jPmPqXxYsyZ/Ceba1N/0vLJwEOjxFg5mrRLGom5046Iw10LptnQHsUp0D9lRzHSKUknNFGgNvaPKCLUY1SDs+joVSBIkVesxgqnbNf2LzOE7TBcwAK3wGav27RgA0SUvkFh37svnxM++C81wF15Y5x3/li3kfab6IB/ex2c935dbLFE6WCiGFyt1UMPiatnr8v++/l6Thx8wNme68khjQDhUpdM9GPN+oaKYb8jpFC41jz1CQj2Vz6b7Bnx5eU6OsATroydlIM6VqAeZDVIhMAOzZb8RmFk3uJ8z0NF1EPtF4Y11LJy4nWebr4A6f152xHmllVlGGXLFKl/HrxVWAAt3oZBLkfwbcaAXOAWPeP3ViBz6+rYRgHEH6+9c+rRzdK2LO/7h4sejZJ3iVL0kDOXRYCFxzAU7iBPHdEkB5cKbKLt0DZJyJx9Q98Upe6hJVk65cWFHwPCkTL/zMuKKNuPG4+I94hB9XjDlQhyRxsFpTYZDKGok4RCRpO9TKumsmYPKnuwRiae7n3XrGBUiHCdYp/CN5yuDk/YJR/3Ec2ExTMN3ia+oNt5w14LucPedTv1Zh69zabDk8jmGjQEoJu5qvk+Bwlt24dif6T4WUdqOv4yNfdUsqGs7iTziS5bSIXyDB9ER29VBQPYCx7K+lF+a4+kYm1M7lkpbwUImypa8h83suI149rDO+CS4tY34nVm/w5FFLNvda674WyglvxYr3Z605xDjw1piROQoms0i2E1ttsm8jclkGNFfayYv6wZgmSOom5/inr3zjKxwBwudcULkv/NP6S7FepW4wmx4kTKNuqVUU2dr0XYM+D4d8ktuomAX/0lX5GBbHCQAcVutQ2noSN5hzcFfbAoBndeZLDDzz/IfAM9pjlAfPrmTC8/hhHlAmivYPTjOYaHvnKAMp1JivCFpGM38+j
 IdBRNmKJ
 Ji7Z3TnTuc6M5V/P3v6jWpjZi082164zp8fplnEFmwB0aCFkj9rxIhQAW8v08SsTeXB7wJW+YAtEhOqaG3xsZgeIEfCkx0L8sJDqLcuFYMqmI/mgN/AdHn9bRG+GMtI5VE3/UqkZUNafplzDxPlbxIXNPzisby6NqpRZLE7Z4hIbU020VEKgi8HP5fGPSTEVnPKoPJl96buzQowSy7UXzuvBn/S6Vn3bcR2M6u9SR+avtGdVlo8EAFnz8hk1UHpVrd1LjPG0WHmP9gg6MMHDsLLGZbK7HpVbeTUdpBL3KxpX72NSYLAA+WzZKd9Kyhf9gvDYZuI7BQHdG6IM9+E40ZfDCB/J6x18BPl34rmN+isUVTnOSaFmXfqr9FVNJVLkh3cywfBArXSr12jg4FcT8GKkj5eYi7gcXrd8VEQoykFzbv9blTD5iT4ATsNqhqjxhynxTIAvATxmVuejFSgcCW639Y8a+xyOjTw6wX1ixW3f8ydhWmHgUeJtv+AfGmJuW+b7HcS1s1mMIMMzPFn6E0SJ3tEj6v5JVjcu7f/h/xW1zJsO2kUFgzPaY5xXwnPgVre+eaSoMXTJtualxBoF6m6ZKhmC5NM/VDpE35fLIObI1NIGfhPDOZFAGgIQFIWzUiVw3o+uZr/O/2IcgFbWgHdr7xrhSIKqBBGw2X2Ygt5v8BufnggLsNAo0fD3hbfAC4J2PwqvLX9KtCg/5mUomaC87P9RM05gWTc+RlK7SzXLGwYsofv1cRzGfOM19HedeVOU1UX3hy3alUNE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: shmem: stale deny and force options in kernel-parameters.txt
--

commit 170f6ffcc16425fb5394c1223d659f527698104d
Author: Baolin Wang <baolin.wang@linux.alibaba.com>

mm: shmem: don't expose 'deny' and 'force' via the kernel command line

This commit stops accepting the 'deny' and 'force' policies on the
transparent_hugepage_shmem=3D and transparent_hugepage_tmpfs=3D kernel comm=
and
line parameters, restricting them to the top-level shmem_enabled sysfs
interface, and updates Documentation/admin-guide/mm/transhuge.rst.

> diff --git a/Documentation/admin-guide/mm/transhuge.rst b/Documentation/a=
dmin-guide/mm/transhuge.rst
> index b187d618452f4..0a8265d1cb553 100644
> --- a/Documentation/admin-guide/mm/transhuge.rst
> +++ b/Documentation/admin-guide/mm/transhuge.rst
> @@ -389,8 +389,8 @@ is not defined within a valid ``thp_anon``, its polic=
y will default to
>  Similarly to ``transparent_hugepage``, you can control the hugepage
>  allocation policy for the internal shmem mount by using the kernel param=
eter
>  ``transparent_hugepage_shmem=3D<policy>``, where ``<policy>`` is one of =
the
> -seven valid policies for shmem (``always``, ``within_size``, ``advise``,
> -``never``, ``deny``, and ``force``).
> +four valid policies for shmem (``always``, ``within_size``, ``advise``,
> +``never``).

[Severity: Low]
Should Documentation/admin-guide/kernel-parameters.txt also be updated to
drop deny and force from transparent_hugepage_shmem=3D?  It still lists
Format: [always|within_size|advise|never|deny|force], which now
contradicts setup_transparent_hugepage_shmem() and
Documentation/admin-guide/mm/transhuge.rst.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/5cbfef77032c2c5e69e=
e7b4df68d209c8e4f26c3.1796808953.git.baolin.wang@linux.alibaba.com?part=3D1

