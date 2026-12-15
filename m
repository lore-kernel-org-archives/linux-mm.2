Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 00DC1606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 05:08:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G7QrfY7d
Received: by kanga.kvack.org (Postfix)
	id 8EFD66B05B1; Tue, 15 Dec 2026 00:08:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8A0766B05B3; Tue, 15 Dec 2026 00:08:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7B6916B05B4; Tue, 15 Dec 2026 00:08:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 4DD926B05B1
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 00:08:16 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id ACBB112061D
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 05:08:15 +0000 (UTC)
X-FDA: 85545036150.15.A2C25C8
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id 0F7D1C000C
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 05:08:13 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=G7QrfY7d;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797311294;
	b=Ury44DbKt3IEC2CS9PvQwrGtFQYLWBm0KG/fwWlqmS2HzlR9d1sKOSt8tKhidYQOGkEGKC
	E9YWhnr+j3RhthkP7W9Yvz6urbASPAhTOBSkuNmVr+oZR+HICh54arhC+5Ynt+MLao6ZTG
	1ptC3g4G8/1SVs8VkKuZ6H+mzoR3CDM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797311294;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vXvHWnDcvvBAhkE6d9M73YYbGjj6DDvR8A0bqADaOdk=;
	b=IVmaX/xtsN84mujYqmvsY3Gv55HDxZN3FzBgDPyqmcHPCUjkvQjpTNvriFIOu5OSMSvYWn
	XyKE5zriNmS+KPxuYwIlhNf5MUgm+6IYyeWE5MIncK/m5/JaHJMUC4IABIjozEpYvGCIMK
	HddyiBLwxmMvxP1c+/UfSAm8N5SHBsM=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=G7QrfY7d;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 10DF0418AD;
	Tue, 15 Dec 2026 05:08:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6C751F00936;
	Tue, 15 Dec 2026 05:08:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797311292;
	bh=vXvHWnDcvvBAhkE6d9M73YYbGjj6DDvR8A0bqADaOdk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=G7QrfY7dp/X/g5LKm/JhfQ5eRGKxjj2ldVvsgdzz0Dv4bfFwIWF4qh9S50N/PzDgJ
	 idXdQfPkBwTNY+YD/+G2MNiiYbV+Z+rhFrRZHNFqnQi3i66VhYSK8hBNhy9FNt+3PB
	 whZRrPZhSYPdwtp/3mmb4MxmIXDSQk8cFlRtSguKDHje/3gNrYtxqenQxsRXZkIp1l
	 eDNE7ZJLkTpCadU0WE7hhRcWdEtN7ytxj4tBg08kpD2EErraj7z/F1au4aEZd2nJRB
	 baDHlXdq94ntg/mNDeXC9T7vxNiLqfPWWK/dRkaUWyKPxXKEQkwGFDIycgaVehzB5o
	 8NYxmKeOV/3Dw==
Message-ID: <sashiko-outbox-269998@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/zsmalloc: pin the module once its movable_ops are
 registered
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrew Morton" <akpm@linux-foundation.org>, "Sergey Senozhatsky" <senozhatsky@chromium.org>, "Minchan
 Kim" <minchan@kernel.org>
Cc: linux-mm@kvack.org, "David Hildenbrand" <david@kernel.org>, "Huacai Chen" <chenhuacai@kernel.org>
In-Reply-To: <43b2b2de2be74de98e7759cc2ab0ed8a.1@linux-foundation.org>
References: <43b2b2de2be74de98e7759cc2ab0ed8a.1@linux-foundation.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 05:08:12 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 0F7D1C000C
X-Rspam-User:
X-Stat-Signature: 131nj9x49o3skckt6khnmfmcq4kzpokf
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797311293-396900
X-HE-Meta: U2FsdGVkX1+roJaJCJK/mH1BHN2jneRUt1vuPk3LJYKWRaFjNVHc2IkX9TnMn1/FlbyObIGMHwgWBnmh8DwVlqo97GWmMQAGtbpv6V3sit7/WfM1FYiRjRtO8ggLRZZE1EO79rBVpfmSSXQ5dOsCuE7opnmZacwUMGQjoFzy6zFN8lZ2+R7VvwkgDd7DQJQIF+0ZmXcSrjN0OKoRaewYqOr34E4sSiDKRbD4uR5jlh4k40r+atDrC806+f37AtovjYKPLlB2TedLoc1VweEwrbTqaOSJhKbf08Nkm7FfnT1apoag7vvOHk9jlzec7/Tf7zO62s6rhg6h729gyCPVouZLsC+K6xICuDfqsz+1FdGf2SV0cjxe7fpqGmdlNDGvXVgW7ZR+uBpBSdnQKbb+NUa7qJpgRzW0WaIZk7YlO17p2jE0wfYGYJ3BL/ovFV8Li1WmQXYKWwERx3YjK7Zf94u+dAAXoPVYvXlcI3BcyOC/LWFYIP1GofHkt/K2jn+tkaoM5mwGMgMLrzOUSNC0dlNyAABt9VFULryI2PBkasyOLmVeZqqEU1Cq5ZY10iMfJzfnL+EnP3c1mRPfNhoZEDg5FFnKr52ILg1oiH3qXnQIL8MdoG8wPPVziHIBGavb/JC3/oa0vOow6FfgGiy2tIFg9fuRF9Njq7EVspxOiZHZ4Ql+JD2dWgUL4z3OVHRG52ZB8uuSQRiwlzikeVoUAoKc33TS6wOho2HC7WjU9xQ3HXGXq6I3L7uP0dRbkkXX9L3QUY12ntdDZcnVikTXDVd87w2h+n/xtKMVSMNOXj9JWGqoNyJJinzAHY//ingxXV/6cShbpN8rvgkk3bJZ8YBQPtFcfshEVvg/IBx8EzRtyodcCR98aP9tieBMoUlbRrkyQLkKEs3IY2Kr99aJnUKhbJdWAmQWuYak66N+S1IJmO3lXHIdE/C8Zq1yZx1NHM8InBYMf8Miaby6aAy
 Djb42yta
 TXysC6WgquOP9ZTG/p9uughvV6OnEhRRULwpgL2yCYWOumrjKmJNqjJwr2X465jwILt0nSmjLS2bh4dxb0D5shlURAV1rTyDDcRg8mDr0CmiDM4S9zm2kbOfXUkBxbsXaHC4Hu4yGYNuh2Zy31iwbvjKZw5WfQWFJqvZmiyxKkh2bwk8aojXNDk6rxZXQrqs73Xsj82xet/31qORaZxter/t33ZlEZQv50aWP7D8ucp4766W2ablwCDn4ovMR7fb+Rg60qyx+qQczzBU0PmBDPNQDeqcE3xNfrjxXXXDF8l4D+beOYO8/dBoR+DiD/Wd9D48JoPJOdGtdQtNT2boQA9l7r/tsioMQULNnJxUVcRFtQsXZIlNkeFuHI5LDTVU60HWot0Cm7bLPuFXJGYpMKXRv46Aa+AIf/cpfwcPRJH2zw5m2G9fUVQDtDqjj5HnFLI4/t7pAbICdipi4sMhusLIqbqpkoeEhXYEj6BMCEzFaXv/PG41s3Gdr7tZRTcm/q0rEJgvc2MtyzfXzIk9jUwi0EyG2mv2XsTKV5l1XDVeipAQYU9WKnNus/urY3otoz0ulcoybix0mdKghbZISnDRyPmnQnc/Moa22J6C9Dt9dyd8kBAu7rUaZ8NMSt8g1l/QpOUhq7AaUXCczeTAVqLAXmqx8LgLObWUPdQE6hg1sSVt9OgZnIcAwipJkTS12cCyp4jUK/CGaOizFs5j9YylVLmUKPpPEUgEgUsOpGdE6DSDsY9cXOg5LJEc2Jf12J7O02IT6Opg14qsAOKXujdfxaZ3LkSJ7WCVfLD3DU0POaH4/v7/zm4MfQGXz9SXBC0Vcevo7JUIhkmdRVSSPJGW7Fnzxsjv8orWa
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] mm/zsmalloc: commit message claims -EBUSY instead of
  -EWOULDBLOCK on rmmod
- [Low] mm/zsmalloc: __module_get() leaves zs_exit() dead and omits
  [permanent]
--

commit 5bae367ee72a95e12bd7e0bc838f40b5f986972b
Author: Andrew Morton <akpm@linux-foundation.org>

mm/zsmalloc: pin the module once its movable_ops are registered

This commit takes a module reference in zs_init() after registering
zsmalloc's movable_ops under CONFIG_COMPACTION so that unloading zsmalloc
fails while isolated pages could still outlive its ops.

> Take a module reference once the ops are registered, so that rmmod of
> zsmalloc fails with -EBUSY.  The cost is that zsmalloc cannot be removed
> again after it has been loaded.

[Severity: Low]
Does rmmod actually fail with -EWOULDBLOCK (-EAGAIN) rather than -EBUSY
here?

In delete_module(), -EBUSY is returned when mod->exit is NULL.  Because
module_exit(zs_exit) is still defined, delete_module() reaches
try_stop_module(), where try_release_module_ref() sees the refcount from
__module_get(THIS_MODULE) and returns -EWOULDBLOCK.

> diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
> index f263bd2b8d468..d50c0c249b6f0 100644
> --- a/mm/zsmalloc.c
> +++ b/mm/zsmalloc.c
> @@ -2376,6 +2376,8 @@ static int __init zs_init(void)
>  		zs_destroy_caches();
>  		return rc;
>  	}
> +	/* A page isolated for compaction can outlive this module's ops */
> +	__module_get(THIS_MODULE);
>  #endif
>  	zs_stat_init();
>  	return 0;

[Severity: Low]
Could zs_exit() and module_exit(zs_exit) be omitted under
CONFIG_COMPACTION instead of pinning the module with
__module_get(THIS_MODULE)?

Without a matching module_put(), zs_exit() and its
set_movable_ops(NULL, PGTY_zsmalloc) call become dead code for normal
unloads, and /proc/modules shows a refcount of 1 with no holder instead of
[permanent] because mod->exit is still set.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/43b2b2de2be74de98e7=
759cc2ab0ed8a.1@linux-foundation.org?part=3D1

