Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 723F5606A32D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 10:20:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n+qcie+M
Received: by kanga.kvack.org (Postfix)
	id 863666B05BA; Thu, 17 Dec 2026 05:19:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 833C46B05BB; Thu, 17 Dec 2026 05:19:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 749FF6B05BC; Thu, 17 Dec 2026 05:19:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4FDB56B05BA
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:19:57 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 40F1914029C
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:19:56 +0000 (UTC)
X-FDA: 85553079192.09.7A904DB
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id 88DE8C0010
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:19:54 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=n+qcie+M;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797502794;
	b=g0ZT1xkywbkOqcY7Cp9J0hfTRsAfaTMLIaNQfU5475Hcdcvv9FP4Fy1R7dAzGpbtHCH8Vc
	ml7NKpw4G6HVIIIf27hpOxcFtRcSVRdSyYjeU7LLWmRbm0EXEJtriN44/XPve8EHGpS0rH
	aPdK0dIjuEbtmZvHzHG0BbP+/kvzYqs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797502794;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/HYrTV0WWq2LrcV+6KxhXnA0yLreVE7tJ3g4iY+Rsd4=;
	b=cRus2JWxJbmYk5GxeXm8dRJvMn2u9Le0ephITiMXyN2kvM10bPOfFmatcYPzQ/rHnG/iPr
	lkzWfJGUdsiy8hgj2Bcf248IPI3Ke3xS8kjNtejLyY7X3vUXcTHe6X/GQNcdzYrWw/jRfP
	234KiXl+9bCYRmulh3tOhy9bUSLX7Wg=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=n+qcie+M;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DF0C544669;
	Thu, 17 Dec 2026 10:19:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0B441F00936;
	Thu, 17 Dec 2026 10:19:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502793;
	bh=/HYrTV0WWq2LrcV+6KxhXnA0yLreVE7tJ3g4iY+Rsd4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n+qcie+MtQQuNKN79+dTsyPY8sCiCBx2+JAxNktB8GhWe3YkCVNp1gt+hGBjsZNC0
	 23Qa2kYDiyGkuHLJBbSppXDj/rmlIkJpoZl+4uDJB3+3YL3wgVQ9oHARnVr3kdnAjW
	 9VpEYr6lMjJj1w4QYO3/cn4rj9/TViuerTXrizTbe+GqYrYdtxXXe1VHfen6Xp+ATV
	 LwQWx7QCybfGrQYw8yrq0ZqZhoBkSiMizldLZyvcB8wdrTvrP8NpfRCnxDp/G+zq2s
	 /nrVGbw2pSwbk9BdK5TpjHRSG9yXi+sp7zypztuSzh/W/1pyme0x2budQ90zLaE10U
	 oDt7mamcZfjWQ==
Message-ID: <sashiko-outbox-274985@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 13/40] nitro_enclaves: Log a reached device limit at
 info level
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Graf" <graf@amazon.com>, "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Arnd
 Bergmann" <arnd@arndb.de>
Cc: "The AWS Nitro Enclaves Team" <aws-nitro-enclaves-devel@amazon.com>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Marek Szyprowski" <m.szyprowski@samsung.com>, "Robin
 Murphy" <robin.murphy@arm.com>, "Paolo Bonzini" <pbonzini@redhat.com>, "Stefano
 Garzarella" <sgarzare@redhat.com>, "Stefan Hajnoczi" <stefanha@redhat.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "David Hildenbrand" <david@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, diapop@amazon.com, mancio@amazon.com, mknaust@amazon.com, nh-open-source@amazon.com, kvm@vger.kernel.org, virtualization@lists.linux.dev, linux-mm@kvack.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <83846b60150d7e7b98242301eaadc017098185f8.1797067767.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
 <83846b60150d7e7b98242301eaadc017098185f8.1797067767.git.graf@amazon.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 10:19:52 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 88DE8C0010
X-Stat-Signature: 8xr16xoo55mo9upk5xpnptiokfyf85s4
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797502794-331072
X-HE-Meta: U2FsdGVkX1+UI9rp4A8KdNWXV9M260MetQhamFOZQ2v1Ex6Su52c+hArr4DdmtG9UasIQf2Bxji/YLk9L3Y8i0hiXLfNx3fdnV5V2IRCgLb2l+g/55VpVq8OVXGCFA1nd/crrbbBjdqfnNSyk8UQ8OKl5FW4qsgKhK5GzrdZ6RB0+qYM0pDvhFeO02ZFRgeSz9HcgXtPKQE4VAeWrmePT5LTm4H20raZMi9YmY/opUSSPcEgCHcqG2y5TaVofneQTOj7yfFUn/PyMyLDSZ/pYnC61nRRhVXmVWYyX/fPcY8XCxXiM7yt4hWNF5dnM8nGsBQBEMPh9TTnOg9E4ZpuIX1PCXw/S856IkRzCBXtZBq1rhNovE3jf73UR9Xt1GUwuWgIS76n/4btktDe6LrpUGteIHa3cWM88spu6atu8LuDH30CQf65668CIcy7PIy9FGt0KL6t8mh7oFtH09a4z2idqE9oKNiGfdg2y7SigEs8OPAXtNKvjDJfwZJQMAbmDZIvc6gynPPFJ5mvtMWuFcet0Surlh0lWeKuGW+vjMSNTBF4DE2bZ6Yj64uy+4GJKwGiMvjB3DBt2XpvhS4VSSk8ge+5DS7zHMToOzG7/8tszbS9XHnBLKHJvy046IJLFjvP9dqMrFHZ7faxs9CuKbogPCT9aHHfTCUyN9EHjz9Bhu2qtLuvQfP4afrV5yGFrWRKfUtwqPAfOxFgmTwR3GKA5H9SNsA8sVegRz3KaV0ZRqYgmyt7CkfV6l6lp1y3sUiTvoZiPou9c7PqeocvfJJUsAje7DgazcBm2Q0MpS1qCCgiu+fFU3bqWEc5ZscZVvUEKP1kOHbIQN1ABP/ucQvuu5yQD42oMFCApILAh39a5yoRjv1+D1zN4QnfDu4acFjcqzdcbaUL+zDuGwjxSxzIGTRqCRyCoA3xC5UvI1RT3ZnVUwM5xHKiT2V6kDVZSAb7tQnxrY8H1XEyP/Y
 87G15OMS
 0+zV2eDI1tPnLht1a3ottEf166EMqMJAdtKpb+yzGHHn5Mg4NJfohmIjClR6Opjzcu8B+B2RmjnsfN7PrThdT6CMlE6Lg5j+wZtTSWHhGF89wnKlvDMr9/pwvWEaiYQeKOB16AoqkkrnYL6zsuYsVQu/Ul68k4NrjfdYCtuSt04slDFapyk3XQ6afgHcl5uiFK4jR9ZUmXfE6DMcUEPpVqZmsigXlVComSdtzjoP8fi1JsUDQwZf9//7f5gfY9hmd3OmXw+a8WgYb2Ti4tne5ykHnZnZynPYTCFUxqEcutpFgwxk3CfuG0YvVB/7bX4NF/Xr1kldqqy5+dzlDrJX5JWTbS8DVOhYGi2HoXnzlSxTOdtLwDXGbyNM+r99D5BX7aYDeYf1HolCLWrDAnRotjjKxbPL8QDUKRPpYKoRQHT+WXrDUhHppzaaS0Bc64+U8W0Egu8xRMLIXBb4lhfZJc/UVBujtZXsw4nsPmZYpc8a+OQoVLibGHA9ncPJ3jbtq9iL0NApcbcOm1Bvysqqw4yyoGy7WeeeHntu2DK28I4ASuKx8pf1p0x9dviHAzWSTatDhje3lIrdmnhG/ExfNjE+ZKrJYT4GuYas7wrIhMVsb1gIhWanGaT/q5KUqwgZudTrqMSlMd28UxpnpqVntQiWTPZaR1zUmYe5frZs3KYmIJIn04d4WNrG42BoJ7mF/5uUwMMV6Ksye2/r0mVLGkmF0x4nBpUfidWi4UsGHwdQhosE6kAQx3W33zkYr+Zzz2NkHkbCNKemccJwDwW+g2mh+WX8gMoh8BILj0eQV8i4OtjhjkQ1y3lC9V67SsICKohs4
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] nitro_enclaves: ne_do_request() callers still log errors on
  device limits
--

commit c3c5aed4cd1e8e213696be038e2844e353c3b092
Author: Alexander Graf <graf@amazon.com>

nitro_enclaves: Log a reached device limit at info level

This commit changes ne_do_request() to log -ENOSPC and
-NE_ERR_TOO_MANY_ENCLAVES command replies at info level instead of error
level.

> diff --git a/drivers/virt/nitro_enclaves/ne_pci_dev.c b/drivers/virt/nitr=
o_enclaves/ne_pci_dev.c
> index a43807fb87aec..1e3dd31885231 100644
> --- a/drivers/virt/nitro_enclaves/ne_pci_dev.c
> +++ b/drivers/virt/nitro_enclaves/ne_pci_dev.c
> @@ -261,8 +261,18 @@ int ne_do_request(struct pci_dev *pdev, enum ne_pci_=
dev_cmd_type cmd_type,
>  	if (cmd_reply->rc < 0) {
>  		rc =3D cmd_reply->rc;
> =20
> -		dev_err_ratelimited(&pdev->dev, "Error in cmd process logic, cmd type=
=3D%u [rc=3D%d]\n",
> -				    cmd_type, rc);
> +		if (rc =3D=3D -ENOSPC) {
> +			dev_info_ratelimited(&pdev->dev,
> +					     "No room for cmd type=3D%u [rc=3D%d]\n",
> +					     cmd_type, rc);
> +		} else if (rc =3D=3D -NE_ERR_TOO_MANY_ENCLAVES) {
> +			dev_info_ratelimited(&pdev->dev,
> +					     "Enclave quota reached for cmd type=3D%u [rc=3D%d]\n",
> +					     cmd_type, rc);
> +		} else {
> +			dev_err_ratelimited(&pdev->dev, "Error in cmd process logic, cmd type=
=3D%u [rc=3D%d]\n",
> +					    cmd_type, rc);
> +		}

[Severity: Low]
Do the callers of ne_do_request() in ne_misc_dev.c still log these limits
at error level?

ne_do_request() still returns the negative rc to ne_create_vm_ioctl() and
the other ioctl callers, which unconditionally call dev_err_ratelimited()
on any rc < 0.  As a result, hitting -ENOSPC or -NE_ERR_TOO_MANY_ENCLAVES
still emits an error-level message right after the new info message.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797062402.gi=
t.graf@amazon.com?part=3D13

