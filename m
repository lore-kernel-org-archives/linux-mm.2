Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7A342606A31F
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 18:54:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BD8kYWy+
Received: by kanga.kvack.org (Postfix)
	id 344AD6B05B2; Thu, 31 Dec 2026 13:53:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 31BE46B05B3; Thu, 31 Dec 2026 13:53:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 259C86B05B4; Thu, 31 Dec 2026 13:53:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 002436B05B2
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 13:53:58 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 6022C14033C
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 18:53:58 +0000 (UTC)
X-FDA: 85605177756.12.D0AF856
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf13.hostedemail.com (Postfix) with ESMTP id B5B3720008
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 18:53:56 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BD8kYWy+;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798743236;
	b=U5EpG/UG14Z+13RC9G/eSWFrohBK134lOvNlkT7ffLgPtjFqR6XGz3g6o2xdM8ZSOdy1pH
	9r3pk9P/pTUYyy0Xt59qzJD7Zh6Xkh++dA+3w7GBQ4bD/vNEgQu75GO6b7sRpAc36BQARw
	N1vIJ6yqg4wdOSrrUN0SM1uaYSCSAZM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798743236;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ce3o1/SoqsNYVPP/8ynWpkcFrEvrIZAsermekGaKs4c=;
	b=5tQnJ4aPMhMb7Su+z82yqxxRqON7JwYRFeg3fIUYCTV+UFwVorMQfAS+tvHnPXihcGcVHu
	PA93f19DYk2DhKMocFjz21rYD6RQEZLdInz4uIJUkIzs7whUcuW+ndH4l7H8lPEzciNrF1
	Bay3ODHP5WVK3Bfjw8o//UilWRXxrBQ=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BD8kYWy+;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8B93A60CBA;
	Thu, 31 Dec 2026 18:53:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4D2B1F000D0;
	Thu, 31 Dec 2026 18:53:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798743235;
	bh=ce3o1/SoqsNYVPP/8ynWpkcFrEvrIZAsermekGaKs4c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BD8kYWy+eZxumkjK9pjXZkmmeHz28woS/WWQDOrbKJzedFCKvA+OUtQOETv57rBRp
	 o2XToWCB1VYiaCzMWd0HFd2BIHe6yaV9m8Nd3c3lAPPV/aXukl30rue2xLDoyTUWCu
	 DhIvTxYXXIYcVePP8eOdVaXeQ8v4DZuBYLcp8VwhHVv4JSJ2fHmmJTKeViKmsOOITG
	 s6dKF3iX8SGUvoDpi56KYOaqQtIyOImlHnkydPMfkhbZp/w95ZElBbs/9ER4C2wi8U
	 4Au1NdVI9nZpQoBhsuKGeY0CIkZFnHSKviRheUADdhwulig50gpxcNa97Ab3AVYGHH
	 e/VMCj2d7q8Sg==
Message-ID: <sashiko-outbox-294159@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] kho: read 64-bit subtree properties with
 get_unaligned()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pasha Tatashin" <tatashin@kernel.org>, akpm@linux-foundation.org, baoquan.he@linux.dev, pratyush@kernel.org, robh@kernel.org, rppt@kernel.org, saravanak@kernel.org
Cc: devicetree@vger.kernel.org, graf@amazon.com, kexec@lists.infradead.org, linux-mm@kvack.org, liveupdate@lists.linux.dev, conor+dt@kernel.org
In-Reply-To: <20261230185325.3308678-2-tatashin@kernel.org>
References: <20261230185325.3308678-1-tatashin@kernel.org>
 <20261230185325.3308678-2-tatashin@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 18:53:54 +0000
X-Stat-Signature: cnfdnfcm5np13ij74uyei9swi9wf4jr3
X-Rspam-User:
X-Rspamd-Queue-Id: B5B3720008
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798743236-717792
X-HE-Meta: U2FsdGVkX19ezAJXY38k63H0c9rFDoD67gmh8vYLvf8bWiP50wT92hf9uGvwf6iiGgZ1UkZOCTmwFP/VtvvGxK/uXrBRm97JHfut29FWObVKgZjchzJv+MVX+1HeHkMQBSxlSHMUv0v3/oWjdI1D8uySjJzv85cyYttXuxWyOtGLNfynqIN/rkOHQtlUZlECWC9wpIFt4RhM74KkB4pfVdDuds57xM7gJCyPuG1yr2pH8C5TxRVun39sbGMUMERwrSr7Dj7wNGvLM7TjUYlMtAyyMLe8NnFKsoZ6NlpcCtlTOwHQ93jDXC/GX5YBeRgxaxX/2FKb5kQEb9oahv6cc9ySZ5lRU7QV5NqZDvXLJF4nEJA107OewDwr/yNQ4qjhz52ekBhoTt6kt6loa3BcPns0Avf0VN3URbZAfxzrqbkFE80J9NjZ8/MwjbhZzlSQOrNpP4l9e06sWJkz1b+lk/WMw3z6fj1E/uNm+oOmbM5IhYixE3wUKZhxH1qFqXpHKxNW78k1Z6nHdQ7WR7mwTwzuzv+g7x4qOFTZiJ4+EeWBq+0WmLv0F4dfDmq4Ry+62bQ+5fuhAF1SRPniocTHyflnrwCrJbCYluWVBa0OKq7TI2Zd59K4OwSY6GmaOfiE2DwLdaUJhMvE6uHmh1vbSwCy+fOTiuJOBnf50BE542vNENyA7UWlM1kKOT5pZvMLrmPYJhyxtY+jhQCUopCE+ZnVIqIN4dLPyg1a7VmvmyexfO35ftYUPMlMn0SIt7W5hF5ou1FuloHSqwWIlp05+jy73MEYFtJEPbGd5VPtS3vl/2LAYA4f6Wk+x8HBMNk95X3wgpwpcSHHDTJxvyGZr/ngsNzRJ2LTGpvvmQ8DFwf9gHNterLz4W2g1AmM7xzPv+hH/0O5xlMmr52wwqP0vHmux0rdIDWEG7QBduEKTEMQXsCkTQ164kFcHIA9Y+IWXbGe8/JKDIQb9E36LoO
 P13xfVnu
 EHT03hNbIQsx33XwtJPT8N0vxUqxciUu5riuiJQlOxacBmLK001D0XNbYUP76jvChJxRSI/60I+Vfu9VoIY4ZQr+c9QdRv95NTyt6Mut8zZXr6dPcFNBXLMqT046biiCKuWSCAOhmI9e9yQDPAxjqEZailTjNDznUD/ahWtvhgtUl0/sOO/JQ0zHbYQ61VFMKCYlllcT5IIyvg5E8Z90ws6FwQoZdw4VO++2OoPwFTyJREDsKenwEkh/g5JgMVRZPzZNlsRjEbaVR81mUpzTWWdz2E2N5F1vpl69aUcNvJT1c3c7JMr+9zheu7W2pdTobldPoxnSDnc/zDwxDTUGE90M/78UHPU77NtM0pSvl0+JYP4pJayuy6GJByxvESGgPBO7m2E9SZOuydNJ/E4uTUkLjwUDF4Rvvyt4vbcCzNgoZnoAHMgsjV7nqYaMET3w5KHVRoRF/mwp6JCw0650zxSjhJNdrFoB+3UoGEtDTl2SUxttvhadYE17cPkbb8zKFCL/LdDxPuUMa/V5eLz9DHt3ylZf31O4EQ2wbNZKopNz8Oe40WWsSU3z8Y4rf/LHOh+dNzhMYNCzDlJ++xR8IDJE6aftMurbYA9DwdQKeRuACuZNGnsbJVGFv95OSHI3RYEeYA+lj7Z3FL8FforEwpyzUQJo9p0joKeoAShFGhmaLjemUOZrk8lQCjeitKQNXvfJT9HbgfKoK+AHcuZw2JqNYv8E1FHMoG4lAK/IakQQkw3waKsEFTsZpKli+CeL6BOgwVMb95qhEjHnkX9wdBZ2FhNFdcJksA1EYJCfKpYvi5koApVC/nUNaBx56IaKxTEK/QYhAzP5/IH2sW2iOwyM1qIrnWmdobRVqkO+tsNTwOBxoURQu0KLAipx6I+JxVYi2sj9O+1DPFHv/bx4dMdgKN1it0TyZwTlvphNEXAx5wyE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] kho: missing Fixes trailers for misaligned FDT load fixes
--

commit 586efd3057c44737fa66daa159b54d896596b1e8
Author: Pasha Tatashin <tatashin@kernel.org>

> kho: read 64-bit subtree properties with get_unaligned()
>
> The FDT guarantees only four-byte alignment for property values. The
> preserved-data and blob-size properties each have a 12-byte header
> and an eight-byte value. Their values are 20 bytes apart, so one is
> always misaligned for a u64 load.
>
> A regular kexec with CONFIG_UBSAN_ALIGNMENT=3Dy reports a misaligned
> load in kho_retrieve_subtree(). The same access can fault on machines
> that require naturally aligned loads.
>
> Use get_unaligned() to read both properties and to compare the saved
> address in kho_remove_subtree().
>
> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Tested-by: Chris Down <chris@chrisdown.name>

[Severity: Low]
This fixes misaligned 64-bit loads in kho_retrieve_subtree() and
kho_remove_subtree().  Should this include the corresponding Fixes tags?

  Fixes: c609c144b0e8 ("kexec: add KHO parsing support")
  Fixes: 8e068a286aef ("kho: update FDT dynamically for subtree addition/re=
moval")
  Fixes: 85e41392820f ("kho: persist blob size in KHO FDT")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230185325.3308=
678-1-tatashin@kernel.org?part=3D1

